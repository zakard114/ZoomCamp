# ML Zoomcamp 2026 — Homework 10: Kubernetes and Model Serving

Notebook: [`ML_HW10.ipynb`](./ML_HW10.ipynb)

Official: [`materials/homework.md`](./materials/homework.md) (do not edit)  
Upstream: https://github.com/DataTalksClub/machine-learning-zoomcamp/tree/main/cohorts/2026/homework/10-kubernetes  
Submit (tabs): https://datatalks.club/courses/ml-zoomcamp/10-kubernetes/homework/intro  
Submit (form): https://courses.datatalks.club/ml-zoomcamp-2026/homework/hw10  

**Homework URL (`homework_url` on form):**  
https://github.com/zakard114/ZoomCamp/tree/main/ML/10/HW_10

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
| 9 | (reflection — free text on form) |

---

## Setup

Shared ML Zoomcamp `.venv` (junction). nbclassic on port **8897**. E: caches only. No `!pip`.

- Image: `zoomcamp-model:2026-hw10` from [`ML/05/HW_05`](../../05/HW_05/)
- Client: [`ML/05/HW_05/q6_test.py`](../../05/HW_05/q6_test.py) → API on `localhost:9696`
- Manifests: `deployment.yaml`, `service.yaml`, `hpa.yaml`
- Cluster: `kind create cluster --name mlzoomcamp-2026` (context `kind-mlzoomcamp-2026`)
- Launch: `.\run-nbclassic.ps1`

```powershell
. E:\IT_SPACES\AI\scripts\use_e_drive.ps1
```

---

## Q1 — local container `conversion_probability`

**Question:** Run the container and `q6_test.py`. Report `conversion_probability` to three decimal places (tolerance ±0.005).

```powershell
cd E:\IT_SPACES\AI\ZoomCamp\ML\05\HW_05
docker build -t zoomcamp-model:2026-hw10 .
docker run --rm -p 9696:9696 zoomcamp-model:2026-hw10
```

Other terminal:

```powershell
cd E:\IT_SPACES\AI\ZoomCamp\ML\05\HW_05
E:\IT_SPACES\AI\ZoomCamp\ML\.venv\Scripts\python.exe q6_test.py
```

**Output:**

```text
{'conversion_probability': 0.769799..., 'conversion': ...}
```

**Answer:** **0.770**

---

## Q2 — kind / kubectl versions (notes only)

**Question:** Record `kind --version` and `kubectl version --client`. Not graded as multiple choice.

```powershell
kind --version
kubectl version --client
```

**Answer:** (notes in notebook / terminal log — no form choice)

---

## Q3 — smallest deployable unit

**Question:** What is the smallest deployable computing unit that Kubernetes creates and manages?

- Node
- Pod
- Deployment
- Service

**Answer:** **Pod**

---

## Q4 — default `kubernetes` service TYPE

**Question:** After creating the cluster, what is the `TYPE` of the service named `kubernetes`?

- NodePort
- ClusterIP
- ExternalName
- LoadBalancer

```powershell
kubectl get services --context kind-mlzoomcamp-2026
```

**Answer:** **ClusterIP**

---

## Q5 — load local image into kind

**Question:** Which command loads the host-built image into the named kind cluster?

- `kind create cluster`
- `kind build node-image`
- `kind load docker-image`
- `kubectl apply`

```powershell
kind load docker-image zoomcamp-model:2026-hw10 --name mlzoomcamp-2026
```

**Answer:** **kind load docker-image**

---

## Q6 — container port

**Question:** What `containerPort` is set on the API container in `deployment.yaml`?

- `80`
- `8080`
- `9000`
- `9696`

```powershell
kubectl apply -f deployment.yaml --context kind-mlzoomcamp-2026
kubectl describe deployment subscription --context kind-mlzoomcamp-2026
```

**Output (excerpt):**

```text
Port:           9696/TCP
Readiness:      http-get http://:9696/health
```

**Answer:** **9696**

---

## Q7 — service selector

**Question:** Which selector value routes traffic to the deployment?

- `app: api`
- `app: subscription`
- `app: lead-scoring`
- `app: zoomcamp-model`

```powershell
kubectl apply -f service.yaml --context kind-mlzoomcamp-2026
kubectl port-forward service/subscription 9696:80 --context kind-mlzoomcamp-2026
```

Other terminal:

```powershell
cd E:\IT_SPACES\AI\ZoomCamp\ML\05\HW_05
E:\IT_SPACES\AI\ZoomCamp\ML\.venv\Scripts\python.exe q6_test.py
```

**Output:**

```text
{'conversion_probability': 0.769799, 'conversion': True}
```

**Answer:** **app: subscription** (probability matches Q1 within tolerance)

---

## Q8 — HPA `maxReplicas`

**Question:** What `maxReplicas` is declared in `hpa.yaml`?

- `1`
- `2`
- `3`
- `4`

```yaml
# hpa.yaml (excerpt)
maxReplicas: 3
```

```powershell
kubectl apply -f hpa.yaml --context kind-mlzoomcamp-2026
```

**Answer:** **3**  
(CPU `unknown` without metrics-server on kind is infrastructure status, not the graded answer.)

---

## Reflection (form Q9)

**Prompt:** Describe one practical idea you took from this module.  
**Answer:** *(fill on course form — optional copy here after submit)*

---

## Learning in Public

Optional links (up to 7 on form). Tag `#mlzoomcamp`. Remove secrets before posting.

---

## Clean up

```powershell
kind delete cluster --name mlzoomcamp-2026
```