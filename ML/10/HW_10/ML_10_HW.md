# ML Zoomcamp 2026 — Homework 10: Kubernetes and Model Serving

Notebook: [`ML_HW10.ipynb`](./ML_HW10.ipynb)

Official: [`materials/homework.md`](./materials/homework.md) (reference copy — do not edit)  
Upstream: https://github.com/DataTalksClub/machine-learning-zoomcamp/tree/main/cohorts/2026/homework/10-kubernetes  
**Course form (graded answers):** https://courses.datatalks.club/ml-zoomcamp-2026/homework/hw10  

**Homework URL (paste into form `homework_url`):**  
https://github.com/zakard114/ZoomCamp/tree/cursor/ml-2026-hw03-setup/ML/10/HW_10

---

## Form answers

| # | Answer |
|---|--------|
| 1 | **0.770** |
| 2 | (environment notes only — not graded) |
| 3 | **Pod** |
| 4 | **ClusterIP** |
| 5 | **kind load docker-image** |
| 6 | **9696** |
| 7 | **app: subscription** |
| 8 | **3** |
| 9 | (reflection — not graded) |

---

## Setup

- Shared `ML\.venv` junction, nbclassic port **8897**, E: caches, no `!pip`
- Image: `zoomcamp-model:2026-hw10` built from [`ML/05/HW_05`](../../05/HW_05/)
- Test client: [`ML/05/HW_05/q6_test.py`](../../05/HW_05/q6_test.py) → `localhost:9696`
- Cluster: `kind create cluster --name mlzoomcamp-2026` (context `kind-mlzoomcamp-2026`)
- Manifests: `deployment.yaml`, `service.yaml`, `hpa.yaml` (Service maps **port 80 → targetPort 9696**)

Before `docker build` / `kind`:

```powershell
. E:\IT_SPACES\AI\scripts\use_e_drive.ps1
```

---

## Q1 — local container `conversion_probability`

Build/run from `ML/05/HW_05`, then `python q6_test.py` (tol **0.005**, three decimals).

**Answer:** **0.770**

---

## Q2 — kind / kubectl (notes)

Recorded locally; not a graded multiple-choice answer.

---

## Q3 — smallest deployable unit

**Answer:** **Pod**

---

## Q4 — `kubernetes` service TYPE

```bash
kubectl get services --context kind-mlzoomcamp-2026
```

**Answer:** **ClusterIP**

---

## Q5 — load image into kind

```bash
kind load docker-image zoomcamp-model:2026-hw10 --name mlzoomcamp-2026
```

**Answer:** **kind load docker-image**

---

## Q6 — container port

```bash
kubectl describe deployment subscription --context kind-mlzoomcamp-2026
```

**Answer:** **9696** (`Port: 9696/TCP`, readiness `/health` on 9696)

---

## Q7 — service selector

Service manifest selector routes to the deployment pods.

**Answer:** **app: subscription**

**Verification** (`port-forward` uses **service port 80**, not 9696):

```bash
kubectl port-forward service/subscription 9696:80 --context kind-mlzoomcamp-2026
python ../../05/HW_05/q6_test.py
```

**Output:**

```python
{'conversion_probability': 0.769799, 'conversion': True}
```

(matches Q1 within tolerance)

---

## Q8 — HPA `maxReplicas`

From `hpa.yaml`: `minReplicas: 1`, `maxReplicas: 3`.

**Answer:** **3**

```bash
kubectl apply -f hpa.yaml --context kind-mlzoomcamp-2026
```

`cpu: <unknown>` on kind without metrics-server is infrastructure-only, not the graded field.

---

## Clean up

```bash
kind delete cluster --name mlzoomcamp-2026
```