# ML Zoomcamp 2026 — Homework 9: Serverless Deep Learning

Notebook: [`ML_HW09.ipynb`](./ML_HW09.ipynb)

Official: [`materials/homework.md`](./materials/homework.md) (do not edit)  
Submit: https://courses.datatalks.club/ml-zoomcamp-2026/homework/hw09

---

## Form answers

| # | Answer |
|---|--------|
| 1 | **output** |
| 2 | **200x200** |
| 3 | **-1.056** |
| 4 | **0.728** |
| 5 | **public.ecr.aws/lambda/python:3.13** |
| 6 | **0.728** |

---

## Setup

Shared ML Zoomcamp `.venv` (junction). nbclassic on port **8895**. E: caches only. No `!pip` / `!wget`.

- Assets: `hair_classifier_v1.onnx`, `hair_classifier_v1.onnx.data`, `sample.jpeg` (SHA in `asset_manifest.json`; not in git)
- Handler: `lambda_function.py` + `smoke_test.py`
- Container: `Dockerfile` / `requirements-lambda.txt` (Q5–Q6; AWS optional, not graded)
- Launch: `.\run-nbclassic.ps1`

---

## Q1 — ONNX output node name

**Question:** What is the output node name?

- `output`
- `sigmoid`
- `softmax`
- `prediction`

```python
session = ort.InferenceSession("hair_classifier_v1.onnx", providers=["CPUExecutionProvider"])
session.get_outputs()
```

**Output:**

```text
outputs: [('output', ['s77', 1], 'tensor(float)')]
```

**Answer:** **output**

---

## Q2 — target size

**Question:** What target size does `prepare_image` use?

- `64x64`
- `128x128`
- `200x200`
- `256x256`

**Output:**

```text
image = image.resize((200, 200), Image.Resampling.BILINEAR)
```

**Answer:** **200x200**

---

## Q3 — normalized input

**Question:** `tensor[0, 0, 0, 0]` after `prepare_image(sample.jpeg)`, three decimals (tol 0.01).

**Output:**

```text
shape: (1, 3, 200, 200)
R[0,0,0,0]: -1.056
```

**Answer:** **-1.056**

---

## Q4 — local ONNX inference

**Question:** `straight` probability from CPU ONNX on the sample URL, three decimals (tol 0.02).

**Output:**

```text
raw: [[0.72769666]]
probability: 0.728
```

**Answer:** **0.728**

---

## Q5 — Lambda base image

**Question:** Which runtime base image is declared in the Dockerfile?

- `public.ecr.aws/lambda/python:3.9`
- `public.ecr.aws/lambda/python:3.11`
- `public.ecr.aws/lambda/python:3.13`
- `python:3.13-slim-bookworm`

**Output:**

```text
FROM public.ecr.aws/lambda/python:3.13@sha256:0fc65c4c9bace18ce7cb5b670119b847140a9c1c45f2b24d06ce4e35bef0a9be
```

**Answer:** **public.ecr.aws/lambda/python:3.13**

---

## Q6 — container straight_probability

**Question:** Invoke the local Lambda container; report `straight_probability` to three decimals (tol 0.02). Must match Q4.

**Output:**

```text
straight_probability (3 decimals): 0.728
```

**Answer:** **0.728**