# CCA Seed Examples Review - 2026-03-12

## Summary

- **Total questions**: 8
- **PASS**: 5 (CCA-001, CCA-002, CCA-004, CCA-005, CCA-007)
- **REVISE**: 2 (CCA-003, CCA-006)
- **FAIL**: 1 (CCA-008)

Overall quality: **Good with critical fixes needed**. The majority of questions are technically sound with well-crafted distractors. Two questions need minor revisions for completeness/ambiguity, and one must be rewritten due to an incorrect annotation key.

---

## Per-Question Review

### CCA-001 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 4 |
| Ambiguity check | 5 |

**Verdict**: PASS

Agent=DaemonSet, Operator=Deployment roles correctly described. All four distractors systematically swap deployment model and responsibilities. Clean terminology reversal pattern. Minor note: could be bumped to "foundational" since this is core architectural knowledge, but "intermediate" is acceptable.

---

### CCA-002 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 4 |
| Ambiguity check | 5 |

**Verdict**: PASS

Excellent scenario framing using a Calico-to-Cilium migration context. The eBPF vs iptables distinction is technically precise. Distractor C (nftables) is creative and targets a plausible confusion between eBPF and netfilter replacement technologies. Distractor D (userspace proxy) is clearly wrong but believable for someone unfamiliar with kernel-space eBPF processing.

---

### CCA-003 | REVISE

| Criterion | Score |
|---|---|
| Technical accuracy | 3 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 4 |
| Ambiguity check | 4 |

**Verdict**: REVISE

**Issues**:
1. **Missing DNS egress rule**: In production, `toFQDNs` requires a companion egress rule allowing DNS resolution (port 53 to kube-dns). Without this, the FQDN policy silently fails because Cilium cannot intercept DNS responses to learn IP-to-FQDN mappings. The "correct" option A is structurally valid but would not work as deployed. See [official docs](https://docs.cilium.io/en/stable/security/dns/) where every `toFQDNs` example includes a DNS allow rule.
2. **Minor**: `matchName: api.example.com` technically works, but strict FQDN convention uses a trailing dot (`api.example.com.`).

**Suggested fix** (pick one):
- **Option A**: Add a DNS allow rule to option A's YAML (second egress entry allowing port 53 to kube-system/kube-dns)
- **Option B**: Add to the question stem: "Assume DNS egress to kube-dns is already permitted by an existing policy."

Distractors are excellent: K8s NetworkPolicy with toFQDNs (invalid), nodeSelector+ingress swap, toEndpoints misuse.

---

### CCA-004 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 3 |
| Difficulty appropriateness | 5 |
| Ambiguity check | 4 |

**Verdict**: PASS

Technically correct: no policy = allow-all, following Kubernetes NetworkPolicy semantics. `acceptableAnswers` cover reasonable variations. Style note: declared as `scenario_based_style` but reads as direct knowledge recall -- more fitting as `terminology_reversal_style`. Acceptable for a foundational fill_blank. Consider adding "allowed" and "permit all" to acceptableAnswers for robustness.

---

### CCA-005 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 4 |
| Difficulty appropriateness | 4 |
| Ambiguity check | 5 |

**Verdict**: PASS

Confirmed by official docs: Cilium uses per-node Envoy proxy for L7 traffic and eBPF for L3/L4. Option D is a particularly strong distractor targeting the "sidecarless = zero proxy" misconception, which is explicitly called out in the misconceptionTargeted field. Option B correctly identifies the Envoy proxy exists but wrongly claims equivalent overhead. Well constructed.

---

### CCA-006 | REVISE

| Criterion | Score |
|---|---|
| Technical accuracy | 4 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 3 |
| Difficulty appropriateness | 4 |
| Ambiguity check | 3 |

**Verdict**: REVISE

**Issues**:
1. **Answer ambiguity**: "hash map" is just one type of BPF map. Cilium uses multiple map types (hash maps, LPM trie maps, array maps, per-CPU maps). The question implies a single data structure. A test-taker who knows eBPF well might answer "LPM trie" (used for CIDR matching) and be marked wrong.
2. **Generic CS confusion**: "hash map" without the "BPF" qualifier could be confused with any hash table implementation.

**Suggested fix**:
- Change primary answer to "BPF map" or "map" (more encompassing)
- Reword the blank to make "map" the natural completion: "...because eBPF programs use efficient ________ lookups instead of linear rule chain traversal" (answer: "map" or "BPF map")
- OR narrow the question to explicitly ask about the *data structure abstraction* eBPF uses: "eBPF programs store lookup data in kernel-space data structures called BPF ________" (answer: "maps")

---

### CCA-007 | PASS

| Criterion | Score |
|---|---|
| Technical accuracy | 5 |
| Distractor plausibility | 5 |
| Style conformance | 5 |
| Difficulty appropriateness | 4 |
| Ambiguity check | 5 |

**Verdict**: PASS

Cluster Mesh service merging by name+namespace is correctly described. Strong scenario: multi-region HA for a payment service is realistic. Distractors are well-crafted: option A is a real alternative but not Cilium-native, option C confuses network policy with routing/service discovery, option D is factually wrong. Explanation correctly notes the requirement for same name+namespace.

---

### CCA-008 | FAIL

| Criterion | Score |
|---|---|
| Technical accuracy | 1 |
| Distractor plausibility | N/A (fill_blank) |
| Style conformance | 4 |
| Difficulty appropriateness | 4 |
| Ambiguity check | 1 |

**Verdict**: FAIL

**Critical error**: The annotation key in the question is factually wrong.

- **Question states**: `________.network.cilium.io/proxy-visibility`
- **Actual annotation (Cilium >= 1.13)**: `policy.cilium.io/proxy-visibility`
- **Legacy annotation (Cilium < 1.13)**: `io.cilium.proxy-visibility`

The `.network` segment does not exist in either version of the annotation. The answer "policy" would produce `policy.network.cilium.io/proxy-visibility`, which is not a valid Cilium annotation. This question has no correct answer as written.

**Required rewrite**: Either:
- Fix the template to `________.cilium.io/proxy-visibility` (answer: "policy")
- Or restructure as MCQ with full annotation strings as options

Reference: [Layer 7 Protocol Visibility docs](https://docs.cilium.io/en/stable/observability/visibility/)

---

## Domain Coverage Assessment

| CCA Domain | Weight | Questions | Coverage |
|---|---|---|---|
| Architecture (20%) | 0.20 | 2 (CCA-001, CCA-002) | Good |
| Network Policy (18%) | 0.18 | 2 (CCA-003, CCA-004) | Good |
| Service Mesh (16%) | 0.16 | 1 (CCA-005) | Minimal |
| Network Observability (10%) | 0.10 | 1 (CCA-008) | Blocked (FAIL) |
| Installation and Configuration (10%) | 0.10 | 0 | **Missing** |
| Cluster Mesh (10%) | 0.10 | 1 (CCA-007) | Minimal |
| eBPF (10%) | 0.10 | 1 (CCA-006) | Minimal |
| BGP and External Networking (6%) | 0.06 | 0 | **Missing** |

**Gaps**: No questions for Installation/Configuration or BGP/External Networking domains. Service Mesh, Cluster Mesh, and eBPF have only 1 question each. Future generation rounds should prioritize these gaps.

---

## domain-hints.json Feedback for CCA

### Suggested additions to `CCA.Architecture.misconceptions`:
- `{ "wrong": "Cilium uses nftables as a modern replacement for iptables", "correct": "Cilium uses eBPF, which is entirely separate from the netfilter framework (iptables/nftables)", "severity": "medium" }` -- based on CCA-002 distractor effectiveness

### Suggested additions to `CCA.Network Policy.misconceptions`:
- `{ "wrong": "toFQDNs만으로 FQDN egress가 동작", "correct": "toFQDNs는 DNS egress 허용 rule과 함께 사용해야 함 (port 53 to kube-dns)", "severity": "high" }` -- discovered during CCA-003 review

### Suggested additions to `CCA.Network Policy.distractorPatterns`:
- "toFQDNs 정책에서 DNS allow rule 누락"

### New domain section needed: `CCA.Network Observability`:
```json
{
  "misconceptions": [
    { "wrong": "L7 visibility requires full network policy changes", "correct": "policy.cilium.io/proxy-visibility annotation으로 정책 변경 없이 L7 가시성 활성화 가능", "severity": "medium" },
    { "wrong": "proxy-visibility annotation이 network.cilium.io 도메인", "correct": "올바른 annotation은 policy.cilium.io/proxy-visibility (>= 1.13) 또는 io.cilium.proxy-visibility (< 1.13)", "severity": "high" }
  ],
  "distractorPatterns": [
    "annotation 도메인 오류 (network.cilium.io vs cilium.io)",
    "Hubble CLI 명령어 플래그 혼동",
    "L4 vs L7 visibility 범위 혼동"
  ],
  "scenarioTemplates": [
    "HTTP 트래픽 디버깅: proxy-visibility annotation 설정",
    "Hubble로 DNS 쿼리 모니터링: DNS visibility 활성화"
  ],
  "keyTerms": ["Hubble", "proxy-visibility", "L7 visibility", "Hubble CLI", "Hubble UI", "flow", "verdict"],
  "referencePatterns": ["https://docs.cilium.io/en/stable/observability/"]
}
```

### New domain section needed: `CCA.Service Mesh`:
```json
{
  "misconceptions": [
    { "wrong": "Sidecarless means zero proxy components", "correct": "Cilium은 per-node Envoy proxy를 L7 처리에 사용, sidecar 제거일 뿐 proxy 자체가 없는 것은 아님", "severity": "high" },
    { "wrong": "Cilium service mesh가 Envoy 없이 L7 처리 가능", "correct": "L3/L4는 eBPF, L7 (HTTP routing, gRPC LB 등)은 per-node Envoy가 처리", "severity": "medium" }
  ],
  "distractorPatterns": [
    "per-pod sidecar를 Cilium 답으로 제시",
    "모든 트래픽이 eBPF에서 처리된다는 주장",
    "per-node proxy overhead가 per-pod sidecar와 동등하다는 주장"
  ],
  "scenarioTemplates": [
    "Istio에서 Cilium service mesh로 마이그레이션",
    "L7 traffic management: CiliumEnvoyConfig 설정",
    "mTLS 설정: WireGuard vs IPsec"
  ],
  "keyTerms": ["sidecarless", "per-node Envoy", "CiliumEnvoyConfig", "Gateway API", "Ingress", "WireGuard", "IPsec"],
  "referencePatterns": ["https://docs.cilium.io/en/stable/network/servicemesh/"]
}
```

---

## Score Summary

| ID | Accuracy | Distractors | Style | Difficulty | Ambiguity | Verdict |
|---|---|---|---|---|---|---|
| CCA-001 | 5 | 5 | 5 | 4 | 5 | PASS |
| CCA-002 | 5 | 5 | 5 | 4 | 5 | PASS |
| CCA-003 | 3 | 5 | 5 | 4 | 4 | REVISE |
| CCA-004 | 5 | N/A | 3 | 5 | 4 | PASS |
| CCA-005 | 5 | 5 | 4 | 4 | 5 | PASS |
| CCA-006 | 4 | N/A | 3 | 4 | 3 | REVISE |
| CCA-007 | 5 | 5 | 5 | 4 | 5 | PASS |
| CCA-008 | 1 | N/A | 4 | 4 | 1 | FAIL |

**Average scores** (excluding N/A): Accuracy 4.1, Distractors 5.0, Style 4.3, Difficulty 4.1, Ambiguity 4.0

Sources:
- [Cilium DNS-Based Policies](https://docs.cilium.io/en/stable/security/dns/)
- [Cilium Layer 7 Protocol Visibility](https://docs.cilium.io/en/stable/observability/visibility/)
- [Cilium Service Mesh](https://docs.cilium.io/en/stable/network/servicemesh/index.html)
- [Cilium Network Policy Language](https://docs.cilium.io/en/stable/security/policy/language/)
