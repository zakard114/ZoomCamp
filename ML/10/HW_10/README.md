# Homework 10 — Kubernetes and Model Serving (2026)

| File | Role |
|------|------|
| [`ML_HW10.ipynb`](./ML_HW10.ipynb) | Working notebook |
| [`ML_10_HW.md`](./ML_10_HW.md) | Form answers + commands + evidence |
| `deployment.yaml`, `service.yaml`, `hpa.yaml` | Executable manifests (2026 cohort) |
| `materials/` | Official reference copies — do not edit |
| `run-nbclassic.ps1` / `run-nbclassic.sh` | nbclassic on port **8897** |

**Homework URL (form):** https://github.com/zakard114/ZoomCamp/tree/main/ML/10/HW_10  

**Submit (tabs):** https://datatalks.club/courses/ml-zoomcamp/10-kubernetes/homework/intro  

**Submit (form):** https://courses.datatalks.club/ml-zoomcamp-2026/homework/hw10  

Official upstream: https://github.com/DataTalksClub/machine-learning-zoomcamp/tree/main/cohorts/2026/homework/10-kubernetes

**Docker image:** `zoomcamp-model:2026-hw10` from [`ML/05/HW_05`](../../05/HW_05/)  
**Test client:** [`q6_test.py`](../../05/HW_05/q6_test.py) on `localhost:9696`  
**Cluster:** `kind create cluster --name mlzoomcamp-2026`

```powershell
. E:\IT_SPACES\AI\scripts\use_e_drive.ps1
cd E:\IT_SPACES\AI\ZoomCamp\ML\05\HW_05
docker build -t zoomcamp-model:2026-hw10 .
```

Shared `ML\.venv` junction — no `!pip`, no classic `jupyter notebook`.