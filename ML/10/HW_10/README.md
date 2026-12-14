# Homework 10 — Kubernetes and Model Serving (2026)

| File | Role |
|------|------|
| [`ML_10_HW.md`](./ML_10_HW.md) | Answers, commands, evidence |
| [`ML_HW10.ipynb`](./ML_HW10.ipynb) | Optional working notebook |
| `deployment.yaml`, `service.yaml`, `hpa.yaml` | kind manifests (2026 cohort) |
| `materials/` | Official reference copy — do not edit |

**Image:** `zoomcamp-model:2026-hw10` — build from [`ML/05/HW_05`](../05/HW_05/)  
**API check:** [`q6_test.py`](../05/HW_05/q6_test.py) on `http://localhost:9696`  
**Cluster:** `kind create cluster --name mlzoomcamp-2026`

## Reproduce (from repo root)

```bash
cd ML/05/HW_05
docker build -t zoomcamp-model:2026-hw10 .
docker run --rm -p 9696:9696 zoomcamp-model:2026-hw10
# other terminal:
python q6_test.py

cd ../10/HW_10
kind load docker-image zoomcamp-model:2026-hw10 --name mlzoomcamp-2026
kubectl apply -f deployment.yaml --context kind-mlzoomcamp-2026
kubectl apply -f service.yaml --context kind-mlzoomcamp-2026
```

Official wording: [`materials/homework.md`](./materials/homework.md).