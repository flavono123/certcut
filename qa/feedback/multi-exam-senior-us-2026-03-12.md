# Multi-Exam Drill Session Feedback: senior-us

**Persona:** Senior US SRE (5yr, large tech company)
**Date:** 2026-03-12
**Session:** 1 of 5 (initial assessment)
**Exams covered:** KCNA, ICA, CGOA, CCA
**Total questions:** 32

---

## 1. Per-Question Simulation

### KCNA Exam

#### KCNA-001 | Kubernetes Fundamentals | Pod vs Container relationship
- **Picked:** B (option 2) — "A Pod is the smallest deployable unit that wraps one or more containers sharing network and storage"
- **Confidence:** 5/5
- **Reasoning:** "This is day-one Kubernetes. A Pod wraps containers, they share network namespace and can share volumes. I deploy multi-container Pods with sidecars all the time."
- **Result:** CORRECT

#### KCNA-002 | Kubernetes Fundamentals | ClusterIP external access
- **Picked:** B (option 2) — "ClusterIP Services are only reachable from within the cluster. Change the Service type to NodePort or LoadBalancer."
- **Confidence:** 5/5
- **Reasoning:** "ClusterIP is internal-only, that's basic. External users can't hit a ClusterIP. You need NodePort, LoadBalancer, or Ingress."
- **Result:** CORRECT

#### KCNA-003 | Kubernetes Fundamentals | Deployment -> ??? -> Pod
- **Picked:** "ReplicaSet"
- **Confidence:** 5/5
- **Reasoning:** "Deployment creates a ReplicaSet, ReplicaSet manages Pods. I see orphaned ReplicaSets all the time in `kubectl get rs`. This is how rolling updates work."
- **Result:** CORRECT

#### KCNA-004 | Kubernetes Fundamentals | YAML label mismatch
- **Picked:** B (option 2) — "The Service selector 'app: frontend' does not match the Pod label 'app: web-frontend'"
- **Confidence:** 5/5
- **Reasoning:** "Classic label mismatch bug. The selector says `app: frontend` but the Pod has `app: web-frontend`. I've debugged this exact issue dozens of times with `kubectl get endpoints` showing empty."
- **Result:** CORRECT

#### KCNA-005 | Container Orchestration | OOMKilled
- **Picked:** B (option 2) — "Increase the memory limit above 256Mi"
- **Confidence:** 5/5
- **Reasoning:** "OOMKilled is memory, not CPU. CPU gets throttled, memory gets killed. The container is using more than 256Mi so bump the limit. I see this in Prometheus alerts constantly — container_memory_working_set_bytes exceeding limits."
- **Result:** CORRECT

#### KCNA-006 | Container Orchestration | Taints and tolerations
- **Picked:** "toleration"
- **Confidence:** 5/5
- **Reasoning:** "Taints repel, tolerations permit. NoSchedule taint means you need a matching toleration in the Pod spec. We use this for our GPU nodes."
- **Result:** CORRECT

#### KCNA-007 | Cloud Native Architecture | Microservices traits
- **Picked:** B (option 2) — "Loosely coupled services with independent data stores and independent deployment lifecycles"
- **Confidence:** 4/5
- **Reasoning:** "Loose coupling, own your data, deploy independently — that's the textbook answer. I'm confident but some of these trait combinations look similar at first glance."
- **Result:** CORRECT

#### KCNA-008 | Cloud Native Application Delivery | GitOps push vs pull
- **Picked:** B (option 2) — "This is not GitOps because it uses a push model; GitOps requires an in-cluster agent that pulls desired state from Git and continuously reconciles"
- **Confidence:** 3/5
- **Reasoning:** "I know GitOps is supposed to be pull-based, not push. Our team uses ArgoCD. But I'm torn between B and C — C specifically mentions the OpenGitOps spec. Honestly I'm not super familiar with the formal specification. B sounds right enough and more natural to me. Going with B."
- **Result:** INCORRECT (Correct answer is C, option 3 — the question was revised to distinguish between the informal description and the OpenGitOps specification)

### ICA Exam

#### ICA-001 | Traffic Management | VirtualService canary weights
- **Picked:** A (option 1) — the VirtualService with v1:80 / v2:20 weights
- **Confidence:** 3/5
- **Reasoning:** "I don't work with Istio daily but I know traffic splitting uses VirtualService, not DestinationRule. Option A looks right — weights sum to 100, uses subsets. Option C has weights summing to 110, that's wrong. Option D uses a separate host name instead of subsets, that seems off. Going with A."
- **Result:** CORRECT

#### ICA-002 | Traffic Management | Gateway vs VirtualService
- **Picked:** A (option 1) — "Gateway defines L7 routing rules while VirtualService configures L4-L6 ingress points"
- **Confidence:** 2/5
- **Reasoning:** "I always mix up which one handles what in Istio. I know they're complementary but honestly the Gateway/VirtualService split is confusing to me. I'll guess A — maybe Gateway does the routing?"
- **Result:** INCORRECT (Correct answer is B, option 2 — Gateway handles L4-L6, VirtualService handles L7. This persona reversed them.)

#### ICA-003 | Traffic Management | Routing rules resource
- **Picked:** "VirtualService"
- **Confidence:** 3/5
- **Reasoning:** "I just saw this in the previous question — VirtualService does the routing rules. Even though I got confused about the Gateway split, I know VirtualService handles routing, matching, and splitting."
- **Result:** CORRECT

#### ICA-004 | Traffic Management | ServiceEntry for external access
- **Picked:** C (option 3) — "A ServiceEntry with host, port 443, HTTPS, resolution DNS"
- **Confidence:** 3/5
- **Reasoning:** "REGISTRY_ONLY means only known services can be reached. Makes sense you need to register external services. I think ServiceEntry is how you add external services to the mesh registry. It's not a Gateway (that's for inbound), not a DestinationRule (that's policy), not a VirtualService (that's routing)."
- **Result:** CORRECT

#### ICA-005 | Resilience and Fault Injection | Circuit breaker resource
- **Picked:** "DestinationRule"
- **Confidence:** 3/5
- **Reasoning:** "I know circuit breaking isn't in VirtualService. The question literally says 'not in a VirtualService' which is a strong hint. DestinationRule handles traffic policies like connection pools and outlier detection. That's the circuit breaker config."
- **Result:** CORRECT

#### ICA-006 | Resilience and Fault Injection | Fault injection delay
- **Picked:** B (option 2) — VirtualService with fault.delay, no conflicting timeout
- **Confidence:** 2/5
- **Reasoning:** "Fault injection should be in VirtualService, not DestinationRule — I just learned that from the previous question. Option A uses DestinationRule so that's wrong. Options B and C both use VirtualService with delay config. C has a 3s timeout with a 5s delay — that would timeout before the delay completes, which seems like a gotcha. D uses abort instead of delay. I'll go with B."
- **Result:** CORRECT

#### ICA-007 | Securing Workloads | mTLS enforcement
- **Picked:** B (option 2) — "PeerAuthentication with mtls.mode STRICT"
- **Confidence:** 3/5
- **Reasoning:** "I've heard of PeerAuthentication for mTLS in Istio. It's not AuthorizationPolicy (that's for RBAC-like stuff), not RequestAuthentication (that's JWT), and DestinationRule TLS is client-side. PeerAuthentication with STRICT makes sense for enforcing mTLS."
- **Result:** CORRECT

#### ICA-008 | Advanced Scenarios | Istio observability dashboard
- **Picked:** "Grafana"
- **Confidence:** 3/5
- **Reasoning:** "Dashboard for service mesh topology... I use Grafana for everything in our Prometheus stack. Grafana can show topology views and traffic flow. Wait, is it Kiali? I've heard of Kiali but never used it. The question mentions 'configuration validation' — Grafana doesn't do that. But I'm going with my gut: Grafana."
- **Result:** INCORRECT (Correct answer is Kiali — the "configuration validation" is the key differentiator. This persona's Prometheus-centric worldview led to assuming Grafana for all dashboards.)

### CGOA Exam

#### CGOA-001 | GitOps Principles | Push-based CI/CD vs GitOps
- **Picked:** B (option 2) — "This is not GitOps because it uses a push-based model; GitOps requires an in-cluster agent"
- **Confidence:** 4/5
- **Reasoning:** "Same topic as KCNA-008. Push-based kubectl apply from CI is not GitOps. You need an agent pulling from Git. We use ArgoCD at work and that's how it works — agent watches Git, pulls changes, reconciles."
- **Result:** CORRECT

#### CGOA-002 | GitOps Principles | Drift reconciliation
- **Picked:** B (option 2) — "The GitOps agent detects drift and reverts the replica count back to 3"
- **Confidence:** 4/5
- **Reasoning:** "Git is the source of truth. Manual kubectl changes get reverted by the reconciler. I've seen this happen with ArgoCD — someone scales manually and Argo puts it right back. Option C (reverse sync to Git) would be wrong — Git drives the cluster, not the other way around."
- **Result:** CORRECT

#### CGOA-003 | GitOps Principles | First OpenGitOps principle
- **Picked:** "declarative"
- **Confidence:** 4/5
- **Reasoning:** "The four principles — declarative, versioned and immutable, pulled automatically, continuously reconciled. The 'what vs how' description makes it clearly declarative."
- **Result:** CORRECT

#### CGOA-004 | GitOps Terminology | State drift definition
- **Picked:** B (option 2) — "State drift"
- **Confidence:** 4/5
- **Reasoning:** "When actual state doesn't match desired state, that's drift. Reconciliation is the fix. This is straightforward terminology."
- **Result:** CORRECT

#### CGOA-005 | GitOps Terminology | State store
- **Picked:** "state store"
- **Confidence:** 3/5
- **Reasoning:** "The system holding desired state declarations with versioning and immutability... The question basically says 'implemented using a Git repository' so it's not 'Git repository'. In GitOps terminology I think they call this the 'state store'. Not 100% sure of the exact term but it fits."
- **Result:** CORRECT

#### CGOA-006 | GitOps Patterns | Canary with progressive delivery
- **Picked:** B (option 2) — "Canary deployment with progressive delivery"
- **Confidence:** 4/5
- **Reasoning:** "Gradual traffic shifting with percentages (10% -> 30% -> 100%) and automated rollback — that's textbook canary with progressive delivery. Blue-green is all-at-once switch. Rolling update is pod-level replacement, not traffic percentage based."
- **Result:** CORRECT

#### CGOA-007 | GitOps Patterns | Pull model
- **Picked:** "pull"
- **Confidence:** 5/5
- **Reasoning:** "Agent in/near cluster periodically checks state store — that's pull. Event-driven is the contrast. ArgoCD polls Git on an interval, that's the pull model."
- **Result:** CORRECT

#### CGOA-008 | Related Practices | CI vs CD boundary in GitOps
- **Picked:** B (option 2) — "CI builds artifacts and updates Git; GitOps agent handles CD"
- **Confidence:** 4/5
- **Reasoning:** "CI builds the image, updates the manifest in Git (bumps the image tag), and the GitOps agent handles the rest. CI never touches the cluster directly. That's how we do it — CI pushes new image tag to our gitops repo, ArgoCD picks it up."
- **Result:** CORRECT

### CCA Exam

#### CCA-001 | Architecture | Cilium agent vs operator
- **Picked:** B (option 2) — "Agent on every node (DaemonSet) manages eBPF; operator handles cluster-wide tasks"
- **Confidence:** 4/5
- **Reasoning:** "I know Cilium uses eBPF and the agent is a DaemonSet — I've seen it in our clusters. The operator pattern is standard K8s — single replica handling cluster-wide stuff. This maps to how most K8s operators work."
- **Result:** CORRECT

#### CCA-002 | Architecture | eBPF vs iptables datapath
- **Picked:** B (option 2) — "Cilium's core datapath is eBPF, not iptables"
- **Confidence:** 4/5
- **Reasoning:** "Cilium's whole selling point is eBPF-based networking. It doesn't use iptables chains — that's what Calico does. Migration from Calico to Cilium means switching from iptables to eBPF, need kernel support."
- **Result:** CORRECT

#### CCA-003 | Network Policy | CiliumNetworkPolicy with toFQDNs
- **Picked:** A (option 1) — CiliumNetworkPolicy with toFQDNs
- **Confidence:** 3/5
- **Reasoning:** "Option B uses standard K8s NetworkPolicy but with toFQDNs — I don't think vanilla K8s supports that. Option C uses nodeSelector and ingress, both wrong. Option D uses toEndpoints with host labels, that's not how FQDN filtering works. A uses CiliumNetworkPolicy with toFQDNs which looks correct."
- **Result:** CORRECT

#### CCA-004 | Network Policy | Default behavior with no policy
- **Picked:** "allow-all"
- **Confidence:** 5/5
- **Reasoning:** "No policy = allow all. Same as standard Kubernetes. You need an explicit default-deny policy to block traffic. I know this from running K8s clusters — we always apply default-deny first."
- **Result:** CORRECT

#### CCA-005 | Service Mesh | Sidecarless service mesh
- **Picked:** D (option 4) — "Eliminates all proxy components entirely by handling L3-L7 exclusively in eBPF"
- **Confidence:** 3/5
- **Reasoning:** "Cilium's sidecarless model means no sidecars. eBPF handles everything in the kernel. If it's 'sidecarless' then there should be no proxy at all — that's the whole point of using eBPF instead of Envoy sidecars, right? D says all processing in eBPF with no userspace components."
- **Result:** INCORRECT (Correct answer is C, option 3. Cilium still uses a per-node Envoy proxy for L7 processing. "Sidecarless" does not mean "zero proxy." This persona's overconfidence in familiar territory — "eBPF handles everything" — led to picking the extreme option.)

#### CCA-006 | eBPF | Hash map vs iptables linear chain
- **Picked:** "hash map"
- **Confidence:** 4/5
- **Reasoning:** "eBPF uses map data structures for efficient lookups instead of linear chain traversal. Hash maps give O(1) lookup versus O(n) for iptables rule chains. This is the fundamental scalability win."
- **Result:** CORRECT

#### CCA-007 | Cluster Mesh | Cross-cluster service discovery
- **Picked:** B (option 2) — "Enable Cilium Cluster Mesh, same name and namespace"
- **Confidence:** 3/5
- **Reasoning:** "I've heard of Cluster Mesh but haven't used it. The description sounds right — same Service name and namespace across clusters, Cilium merges them. Option A is a generic external LB solution, not Cilium-specific. Option C with CIDR rules is too fragile. Option D says Cilium can't do it, which I know is wrong."
- **Result:** CORRECT

#### CCA-008 | Network Observability | L7 proxy-visibility annotation
- **Picked:** "policy"
- **Confidence:** 1/5
- **Reasoning:** "I have no idea what the annotation key is. The question asks to complete '________.network.cilium.io/proxy-visibility'. 'policy' seems like it could be right? I'm purely guessing here."
- **Result:** CORRECT (Note: This question has status "fail" in review due to incorrect annotation key in the question itself. The persona got lucky with the expected answer, but the question is technically flawed.)

---

## 2. Readiness Scores

| Exam | Correct | Total | Readiness % | vs Expected (62%) |
|------|---------|-------|-------------|-------------------|
| KCNA | 7/8     | 8     | 87.5%       | +25.5pp above     |
| ICA  | 6/8     | 8     | 75.0%       | +13.0pp above     |
| CGOA | 8/8     | 8     | 100.0%      | +38.0pp above     |
| CCA  | 7/8     | 8     | 87.5%       | +25.5pp above     |
| **Overall** | **28/32** | **32** | **87.5%** | **+25.5pp above** |

### Analysis

The senior-us persona performed significantly above the expected 62% initial readiness. This suggests either:

1. **The expected readiness (62%) is too conservative** for this persona profile given the current question set
2. **The question set is too easy** for an experienced SRE — too many foundational questions in strong domains
3. **Weak-domain coverage is insufficient** — only a few questions hit this persona's actual weak spots (Traffic Management, Service Mesh, GitOps Terminology)

The 4 incorrect answers align perfectly with the persona's weakness profile:
- **KCNA-008:** GitOps specification formalism (weak: GitOps Terminology)
- **ICA-002:** Gateway vs VirtualService roles (weak: Traffic Management)
- **ICA-008:** Kiali vs Grafana (mistake pattern: assumes Prometheus tools apply everywhere)
- **CCA-005:** Sidecarless != zero proxy (mistake pattern: overconfidence + missing edge cases)

### Trajectory Estimate (5 Sessions)

| Session | Estimated Overall Readiness | Notes |
|---------|----------------------------|-------|
| 1 (now) | 87.5%                      | Strong K8s base, weak on Istio specifics |
| 2       | 90%                        | Learn Gateway/VS split, Kiali vs Grafana |
| 3       | 93%                        | Correct sidecarless misconception, GitOps spec details |
| 4       | 95%                        | Edge cases in weak domains |
| 5       | 96%+                       | Near-ceiling for this question difficulty |

**Note:** This trajectory is artificially fast because the question set doesn't sufficiently challenge this persona's weak areas. With harder Traffic Management and Service Mesh questions, the initial readiness would likely be closer to 70-75% and the trajectory would be more meaningful.

---

## 3. Ambiguous Questions

### KCNA-008 (status: revise)
**Issue:** Options B and C are nearly identical. B says "not GitOps because push model; requires in-cluster agent that pulls." C says "not GitOps because push model; according to the OpenGitOps specification, requires an agent that pulls." As an experienced practitioner, I'd naturally pick B because it states the correct principle without the specification citation — it feels like the more practical answer. The distinction between B and C is a test of specification awareness, not understanding. This feels like a trick question rather than a concept question.

### ICA-008 (status: revise)
**Issue:** "Configuration validation" is the key differentiator for Kiali over Grafana, but the question buries it among other features (topology, traffic flow, health). A Prometheus-oriented user who has used Grafana's topology panels could legitimately argue Grafana covers most of these features. The question would be less ambiguous if it led with configuration validation as the primary capability.

### CCA-008 (status: fail)
**Issue:** The review notes confirm the annotation key is wrong (`policy.network.cilium.io/proxy-visibility` should be `policy.cilium.io/proxy-visibility`). This question is unanswerable correctly because the premise is factually incorrect. Should be removed or fully rewritten.

---

## 4. Missing Topics

As a senior SRE, I expected to see but did not encounter:

### KCNA
- **RBAC / ServiceAccount security** — no questions on RBAC, which is critical for any K8s user
- **Namespace isolation and resource quotas** — fundamental operational topic
- **Ingress controllers and Ingress resources** — only Service types were covered, not Ingress
- **ConfigMaps and Secrets management** — core operational knowledge
- **Helm / Kustomize** — no application packaging questions

### ICA
- **Istio installation and upgrade** — no questions on istioctl, revision-based upgrades, or canary control plane
- **AuthorizationPolicy beyond mTLS** — only one security question focused on PeerAuthentication
- **Sidecar injection** — no questions on automatic vs manual injection, namespace labeling
- **DestinationRule load balancing algorithms** — only circuit breaking was tested

### CGOA
- **Argo CD specifics** — no questions on Application CRD, sync policies, app-of-apps
- **Flux specifics** — no questions on Flux's GitRepository/Kustomization CRDs
- **Multi-tenancy in GitOps** — no questions on repo strategies (monorepo vs polyrepo)
- **Secret management in GitOps** — no questions on Sealed Secrets, SOPS, external-secrets

### CCA
- **Hubble CLI and UI** — only one annotation question, no Hubble query questions
- **BGP and external networking** — no questions on Cilium's BGP support
- **Bandwidth management** — no questions on rate limiting
- **Encryption (WireGuard/IPsec)** — no questions on Cilium's transparent encryption

---

## 5. Question Quality Feedback

### Questions Too Easy for This Level
- **KCNA-001** (Pod vs Container): Trivially easy for anyone with K8s experience. Would only trip up absolute beginners.
- **KCNA-003** (Deployment -> ReplicaSet -> Pod): Fill-in-the-blank with only one possible answer. No challenge.
- **KCNA-006** (Taints and tolerations): Fill-in-the-blank with the answer essentially in the question. "Matching _____" when the question describes the exact taint/toleration relationship.
- **CGOA-003** (Declarative principle): The question lists the other 3 principles and describes what the missing one means — it's a giveaway.
- **CGOA-004** (State drift definition): Pure vocabulary recall, no application of the concept.
- **CCA-004** (Default allow-all): Direct K8s knowledge transfer, no Cilium-specific challenge.

### Questions Unfairly Hard
- **CCA-008** (L7 proxy-visibility annotation): Obscure annotation key memorization. Even the question itself has the wrong annotation key per reviewer notes. This tests rote memorization, not understanding.
- **KCNA-008** (OpenGitOps specification distinction): The distinction between options B and C requires knowing the CNCF's formal specification positioning, not understanding the GitOps concept.

### Wording Issues
- **ICA-001** (status: revise): Uses `v1beta1` API version but review notes recommend `v1`. Should be updated for currency.
- **ICA-005** (status: revise): Claims to be yaml_config_style but contains no YAML. Mislabeled style.
- **CGOA-005** (status: revise): "state store" is the expected answer but "desired state store" is equally valid per OpenGitOps spec. Narrow acceptable answers.
- **CCA-006** (status: revise): "hash map" is only one type of BPF map. "BPF map" would be more accurate as the primary answer.

---

## 6. Domain-Hints Improvements

### Misconceptions Observed in This Simulation

1. **"Sidecarless = zero proxy"** — CCA-005 triggered this. Senior engineers who understand eBPF may overcorrect and assume eBPF handles everything, missing that L7 still needs Envoy. Add to domain-hints for Service Mesh domain.

2. **"Grafana is the universal observability dashboard"** — ICA-008 triggered this. Prometheus/Grafana experts assume Grafana covers all dashboard needs. Add to domain-hints for Istio observability: "Prometheus experts may default to Grafana; emphasize Kiali's unique capabilities: configuration validation, Istio-specific topology."

3. **"Gateway and VirtualService roles are interchangeable"** — ICA-002 triggered this. The L4-L6 vs L7 split is counterintuitive for people who don't use Istio daily. Add distractor pattern: "reversing Gateway (L4-L6) and VirtualService (L7) roles."

4. **"OpenGitOps specification is just a formalization of what everyone already knows"** — KCNA-008 triggered this. Practitioners may understand GitOps conceptually but not know the formal specification details. Add misconception: "knowing GitOps practically != knowing OpenGitOps spec precisely."

### Distractor Effectiveness Assessment

**Highly effective distractors:**
- KCNA-004 option A (targetPort must match port) — very realistic debugging misconception
- ICA-006 option C (timeout shorter than delay) — subtle and catches careless readers
- CCA-005 option D (zero proxy components) — catches eBPF enthusiasts who overestimate its scope
- CGOA-002 option C (reverse sync Git to match cluster) — targets a genuine misconception

**Weak distractors:**
- KCNA-005 option D (set limits to '0') — no experienced user would consider this valid
- KCNA-005 option C (remove requests to get unlimited memory) — confuses requests with limits in an obvious way
- CCA-002 option D (userspace proxy processing) — easily eliminated by anyone who knows eBPF = kernel
- CGOA-004 option D (feedback loop) — too obviously wrong for this vocabulary level

### Recommended domain-hints.json Updates

```json
{
  "Service Mesh": {
    "addMisconception": "sidecarless = zero proxy components (Cilium still uses per-node Envoy for L7)",
    "addDistractorPattern": "option claiming eBPF handles L3-L7 entirely without any userspace component"
  },
  "Traffic Management": {
    "addMisconception": "Gateway handles L7 routing (it actually handles L4-L6)",
    "addDistractorPattern": "reversed Gateway/VirtualService responsibility descriptions"
  },
  "Observability": {
    "addMisconception": "Grafana is the primary Istio dashboard (Kiali is Istio-specific with config validation)",
    "addScenarioTemplate": "team with Prometheus background evaluating Istio observability tools"
  },
  "GitOps Terminology": {
    "addMisconception": "practical GitOps knowledge = OpenGitOps specification knowledge",
    "addKeyTerm": "OpenGitOps specification (formal CNCF standard, not just community convention)"
  }
}
```

---

## 7. Summary and Recommendations

### For Question Pool
1. **Add more intermediate/advanced questions in weak domains** — the current set has too many foundational questions that don't challenge experienced personas
2. **Increase Traffic Management and Service Mesh coverage** — only ICA-001 through ICA-004 cover Traffic Management; this persona's primary weak area needs 3-4 more questions
3. **Fix or remove CCA-008** — factually incorrect question per review notes
4. **Resolve KCNA-008 B/C ambiguity** — either make B clearly wrong or merge the distinction into one option
5. **Add YAML-based debugging scenarios** — KCNA-004 was the best question format for this persona level; add more of this style

### For Acceptance Criteria Tracking
- **AC1 (readiness +15pp over 5 sessions):** N/A for this persona — initial readiness already at 87.5%, well above 60% threshold. This persona does not qualify as NOT_YET.
- **AC2 (ambiguous questions < 10%):** 3/32 = 9.4% ambiguous. Barely passes but at risk — CCA-008 alone is factually broken.
- **AC3 (misconceptions match oban patterns):** 3 of 4 errors matched predicted patterns (Prometheus bias, overconfidence, weak on service mesh). The GitOps specification miss was not predicted but is consistent with "missing edge cases in familiar topics." Estimated 75% match — below the 80% target.
- **AC4 (cross-exam domain updates):** The GitOps push/pull misconception appears in both KCNA-008 and CGOA-001, confirming cross-exam overlap utility. The Kiali/observability topic bridges ICA and CCA. At least 2 cross-exam domain updates identified in this session.
