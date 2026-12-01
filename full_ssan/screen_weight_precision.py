"""Inference-only precision screening. Not a bit-exact RTL reference.
Run on trusted checkpoints and a DEVELOPMENT validation partition, not the final test set.
"""
import argparse, copy, hashlib, json, sys
from pathlib import Path
import numpy as np
import torch
from sklearn.metrics import accuracy_score, f1_score, confusion_matrix
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"ref"/"src"))
from importantonlymit_paper_ready_v4 import Proposed_SSAN_Model

def quantize(t,bits):
    limit=2**(bits-1)-1
    peak=t.abs().max().item()
    if peak==0: return t.clone(),0
    exponent=int(np.ceil(np.log2(peak/limit)))
    scale=2.0**exponent
    return (t/scale).round().clamp(-limit,limit)*scale,exponent

def evaluate(model,x,rr,y,device):
    preds=[]
    with torch.inference_mode():
        for i in range(0,len(y),128):
            p,*_=model(torch.tensor(x[i:i+128],device=device,dtype=torch.float32).unsqueeze(1),torch.tensor(rr[i:i+128],device=device,dtype=torch.float32))
            preds.extend(p.cpu().tolist())
    return {"accuracy":float(accuracy_score(y,preds)),"macro_f1":float(f1_score(y,preds,labels=[0,1,2,3],average="macro",zero_division=0)),"class_f1":f1_score(y,preds,labels=[0,1,2,3],average=None,zero_division=0).tolist(),"confusion_matrix":confusion_matrix(y,preds,labels=[0,1,2,3]).tolist()}

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--checkpoint",required=True)
    p.add_argument("--validation",required=True)
    p.add_argument("--out",required=True)
    p.add_argument("--confirm-development-only",action="store_true",required=True)
    a=p.parse_args()
    ck=torch.load(a.checkpoint,map_location="cpu",weights_only=True)
    hp=ck.get("hyperparameters",{})
    base=Proposed_SSAN_Model(max_timesteps=hp.get("T_max",10),early_exit_t=hp.get("early_exit_t",3),beta=hp.get("beta",0.9))
    base.load_state_dict(ck["model_state_dict"],strict=True)
    base.eval()
    with np.load(a.validation,allow_pickle=False) as d:
        x=d["waveforms"]; rr=d["rr_features"]; y=d["labels"]
    if x.shape!=(len(y),180) or rr.shape!=(len(y),6) or not np.isin(y,[0,1,2,3]).all() or not np.isfinite(x).all() or not np.isfinite(rr).all(): raise ValueError("Invalid validation data")
    if len(np.unique(y))!=4: raise ValueError("Validation must contain all four classes")
    dev=torch.device("cuda" if torch.cuda.is_available() else "cpu")
    out=Path(a.out); out.mkdir(parents=True,exist_ok=False)
    results={"warning":"Weight-only quantization with floating-point execution; no hardware accuracy or power claim. Development partition provenance must be verified separately.","checkpoint_sha256":hashlib.sha256(Path(a.checkpoint).read_bytes()).hexdigest(),"validation_sha256":hashlib.sha256(Path(a.validation).read_bytes()).hexdigest(),"runs":{}}
    for bits in [None,16,12,8]:
        m=copy.deepcopy(base)
        scales={}
        if bits:
            with torch.no_grad():
                for name,mod in m.named_modules():
                    if isinstance(mod,(torch.nn.Conv1d,torch.nn.Linear)):
                        q,e=quantize(mod.weight,bits)
                        mod.weight.copy_(q); scales[name+".weight"]=e
        key="float" if bits is None else str(bits)
        result=evaluate(m.to(dev),x,rr,y,dev)
        result["weight_scale_exponents"]=scales
        results["runs"][key]=result
        (out/"precision_screen.json").write_text(json.dumps(results,indent=2))
        print(key,json.dumps(result),flush=True)
        del m
if __name__=="__main__": main()
