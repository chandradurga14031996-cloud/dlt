"""Evaluate a trusted saved SSAN checkpoint on real prepared MIT-BIH data only."""
import argparse, sys, json, hashlib
from pathlib import Path
import numpy as np
import torch
from sklearn.metrics import classification_report, confusion_matrix, accuracy_score, f1_score
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "ref" / "src"))
from importantonlymit_paper_ready_v4 import Proposed_SSAN_Model

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--checkpoint", required=True)
    p.add_argument("--data", required=True)
    p.add_argument("--protocol", choices=["intra","inter"], required=True)
    p.add_argument("--out", required=True)
    a=p.parse_args()
    ck=torch.load(a.checkpoint,map_location="cpu",weights_only=True)
    meta=ck.get("protocol") if isinstance(ck,dict) else None
    if not meta:
        raise ValueError("Checkpoint protocol unknown; establish provenance before evaluation.")
    if (a.protocol=="intra" and "intra" not in meta.lower()) or (a.protocol=="inter" and "inter" not in meta.lower()):
        raise ValueError(f"Checkpoint protocol mismatch: {meta}")
    hp=ck.get("hyperparameters",{})
    model=Proposed_SSAN_Model(max_timesteps=hp.get("T_max",10),early_exit_t=hp.get("early_exit_t",3),beta=hp.get("beta",0.9))
    model.load_state_dict(ck["model_state_dict"],strict=True)
    dev=torch.device("cuda" if torch.cuda.is_available() else "cpu")
    model.to(dev).eval()
    with np.load(a.data,allow_pickle=False) as d:
        x=d["waveforms"]; rr=d["rr_features"]; y=d["labels"]; rec=d["record_ids"]; peaks=d["peak_samples"]
    expected=np.array([17983,544,1388,156] if a.protocol=="intra" else [44198,1835,3218,388])
    if y.ndim!=1 or not np.issubdtype(y.dtype,np.integer) or not np.isin(y,[0,1,2,3]).all(): raise ValueError("Invalid labels")
    if x.shape!=(len(y),180) or rr.shape!=(len(y),6) or rec.shape!=y.shape or peaks.shape!=y.shape or not np.array_equal(np.bincount(y,minlength=4),expected): raise ValueError("Dataset mismatch")
    if not np.isfinite(x).all() or not np.isfinite(rr).all(): raise ValueError("Nonfinite data")
    preds=[]; scores=[]; steps=[]
    with torch.inference_mode():
        for i in range(0,len(y),128):
            pred,t,score,_,_=model(torch.as_tensor(x[i:i+128],dtype=torch.float32,device=dev).unsqueeze(1),torch.as_tensor(rr[i:i+128],dtype=torch.float32,device=dev))
            preds.extend(pred.cpu().numpy()); scores.extend(score.cpu().numpy()); steps.append((len(pred),t))
            if i%1024==0: print(i,len(y),flush=True)
    pred=np.asarray(preds)
    out=Path(a.out); out.mkdir(parents=True,exist_ok=False)
    np.savez_compressed(out/"predictions.npz",labels=y,predictions=pred,scores=np.asarray(scores),record_ids=rec,peak_samples=peaks)
    result={"protocol":meta,"accuracy":accuracy_score(y,pred),"macro_f1":f1_score(y,pred,average="macro",labels=[0,1,2,3]),"confusion_matrix":confusion_matrix(y,pred,labels=[0,1,2,3]).tolist(),"class_metrics":classification_report(y,pred,labels=[0,1,2,3],output_dict=True,zero_division=0),"mean_timesteps":sum(n*t for n,t in steps)/len(y),"checkpoint_sha256":hashlib.sha256(Path(a.checkpoint).read_bytes()).hexdigest(),"dataset_sha256":hashlib.sha256(Path(a.data).read_bytes()).hexdigest()}
    (out/"summary.json").write_text(json.dumps(result,indent=2))
    print(json.dumps(result,indent=2))
if __name__=="__main__": main()
