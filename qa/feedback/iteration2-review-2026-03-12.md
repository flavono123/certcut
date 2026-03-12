# Iteration 2 Review Summary — 2026-03-12

## Scope
Reviewed 16 pending questions across 4 exams:
- KCNA-009 to KCNA-012
- ICA-009 to ICA-012
- CGOA-009 to CGOA-012
- CCA-009 to CCA-012

## Verdicts

| ID | Exam | Domain | Difficulty | Verdict | Accuracy | Distractors | Style | Difficulty | Ambiguity |
|----|------|--------|------------|---------|----------|-------------|-------|------------|-----------|
| KCNA-009 | KCNA | Cloud Native Observability | intermediate | **PASS** | 5 | 5 | 5 | 5 | 5 |
| KCNA-010 | KCNA | Cloud Native Architecture | intermediate | **PASS** | 5 | N/A | 4 | 4 | 4 |
| KCNA-011 | KCNA | Kubernetes Fundamentals | advanced | **PASS** | 5 | 5 | 5 | 5 | 5 |
| KCNA-012 | KCNA | Container Orchestration | advanced | **PASS** | 5 | 5 | 5 | 5 | 5 |
| ICA-009 | ICA | Installation & Configuration | advanced | **REVISE** | 4 | 5 | 5 | 3 | 4 |
| ICA-010 | ICA | Securing Workloads | advanced | **PASS** | 5 | 5 | 5 | 5 | 5 |
| ICA-011 | ICA | Traffic Management | advanced | **PASS** | 5 | 5 | 5 | 5 | 5 |
| ICA-012 | ICA | Installation & Configuration | intermediate | **PASS** | 5 | 4 | 5 | 5 | 5 |
| CGOA-009 | CGOA | Tooling | intermediate | **PASS** | 5 | 5 | 5 | 5 | 5 |
| CGOA-010 | CGOA | Tooling | advanced | **PASS** | 5 | 5 | 5 | 5 | 5 |
| CGOA-011 | CGOA | GitOps Principles | intermediate | **PASS** | 5 | N/A | 5 | 5 | 5 |
| CGOA-012 | CGOA | Tooling | advanced | **REVISE** | 3 | 4 | 5 | 5 | 2 |
| CCA-009 | CCA | Installation and Configuration | advanced | **PASS** | 5 | 5 | 5 | 5 | 5 |
| CCA-010 | CCA | BGP and External Networking | advanced | **PASS** | 5 | 5 | 5 | 5 | 5 |
| CCA-011 | CCA | Network Policy | advanced | **PASS** | 5 | 5 | 5 | 4 | 5 |
| CCA-012 | CCA | Cluster Mesh | advanced | **PASS** | 5 | 5 | 5 | 5 | 5 |

## Summary Statistics
- **PASS**: 14/16 (87.5%)
- **REVISE**: 2/16 (12.5%)
- **FAIL**: 0/16 (0%)

## REVISE Details

### ICA-009 — Difficulty Mismatch
**Issue**: Labeled "advanced" but tests foundational Istio knowledge (namespace label for sidecar injection). Every Istio tutorial covers this in step 1. The question also does not account for revision-based installs where `istio-injection=enabled` alone may not work.

**Fix**: Either downgrade to "intermediate", or rewrite to test a genuinely advanced scenario such as revision-based canary upgrade where `istio.io/rev=<tag>` is required, or debugging injection failures due to webhook configuration conflicts.

### CGOA-012 — Ambiguity (AC2 violation)
**Issue**: Both Option B (Flux in-cluster with namespace isolation + RBAC) and Option C (ArgoCD per-cluster with AppProject) defensibly satisfy all 5 constraints. The dismissal of Flux on constraint (5) — "Flux lacks AppProject-equivalent RBAC" — understates Flux v2's officially documented multi-tenancy model (namespace-scoped CRDs + Kubernetes RBAC). Two defensibly correct answers is an AC2 violation.

**Fix**: Add a constraint explicitly requiring a single CRD-level RBAC boundary for per-team access (repos, namespaces, resource types), which uniquely maps to ArgoCD's AppProject. Alternatively, reframe as a comparative question about ArgoCD vs Flux architectural differences without implying one is "correct."

## Advanced Difficulty Verification
The iteration brief specified that advanced questions should be genuinely harder than foundational/intermediate. Assessment:

- **KCNA-011** (advanced): Requires tracing Ingress -> Service -> Pod port mapping across YAML. Clearly harder than KCNA-001/004.
- **KCNA-012** (advanced): Tests multiple concepts simultaneously (readiness probe defaults, liveness vs readiness, minReadySeconds). Clearly harder.
- **ICA-010** (advanced): AuthorizationPolicy with SPIFFE principals, implicit deny-by-default behavior. Genuinely advanced.
- **ICA-011** (advanced): Timeout/perTryTimeout/attempts coordination. Genuinely advanced.
- **ICA-009** (advanced): **FAILS this check** — sidecar injection namespace labeling is intermediate at best.
- **CGOA-010** (advanced): Multi-layered reasoning about Helm + GitOps + ArgoCD/Flux differences. Genuinely advanced.
- **CGOA-012** (advanced): Complex multi-constraint architecture decision. Genuinely advanced (but ambiguous).
- **CCA-009** (advanced): kube-proxy replacement with Helm values + post-install action. Genuinely advanced.
- **CCA-010** (advanced): BGP control plane with CiliumBGPPeeringPolicy. Genuinely advanced.
- **CCA-011** (advanced): Default-allow + empty-endpointSelector fix. Some overlap with CCA-004 but scenario complexity adds value.
- **CCA-012** (advanced): Cross-cluster identity labels in CiliumNetworkPolicy. Genuinely advanced.

## YAML Verification
- All Istio YAML uses `networking.istio.io/v1` (ICA-010 uses `security.istio.io/v1`) -- CORRECT
- All Cilium YAML uses `cilium.io/v2` -- CORRECT
- KCNA-011 Ingress uses `networking.k8s.io/v1` -- CORRECT
- No v1beta1 or v1alpha3 in correct answers
- All field names and structures verified against official specs

## Fill-blank Ambiguity Verification
- **KCNA-010** ("environment variables"): Unambiguous given explicit 12-factor methodology reference. ConfigMaps/Secrets are K8s implementations, not the methodology's answer.
- **CGOA-011** ("versioned and immutable"): Unambiguous — force-push, rebase, tag deletion all specifically violate immutability.

## domain-hints.json Feedback
1. **Add misconception** for ICA Installation domain: "sidecar injection is automatic across all namespaces once Istio is installed" (source: ICA-009)
2. **Add misconception** for CGOA Tooling domain: "Flux and ArgoCD have identical multi-tenancy models" — they differ: AppProject (ArgoCD) vs namespace isolation + K8s RBAC (Flux)
3. **Strengthen distractor pattern** for CCA Network Policy: "security-focused CNI implies default-deny" is a high-value misconception that appeared in both CCA-004 and CCA-011
4. **Add reference pattern** for CCA BGP domain: `https://docs.cilium.io/en/stable/network/bgp-control-plane/` — CiliumBGPPeeringPolicy is under-represented in existing patterns
