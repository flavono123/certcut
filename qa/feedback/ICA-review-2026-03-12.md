# ICA Seed Examples Review - 2026-03-12

## Summary

| ID | Domain | Style | Format | Difficulty | Verdict | Tech | Distractor | Style | Difficulty | Ambiguity |
|----|--------|-------|--------|------------|---------|------|------------|-------|------------|-----------|
| ICA-001 | Traffic Management | yaml_config | mcq | intermediate | REVISE | 4 | 5 | 5 | 4 | 4 |
| ICA-002 | Traffic Management | terminology_reversal | mcq | intermediate | PASS | 5 | 5 | 5 | 4 | 5 |
| ICA-003 | Traffic Management | scenario_based | fill_blank | foundational | PASS | 5 | n/a | 3 | 5 | 4 |
| ICA-004 | Traffic Management | scenario_based | mcq | intermediate | PASS | 5 | 5 | 5 | 4 | 5 |
| ICA-005 | Resilience | yaml_config | fill_blank | intermediate | REVISE | 5 | n/a | 2 | 3 | 4 |
| ICA-006 | Resilience | scenario_based | mcq | intermediate | PASS | 5 | 5 | 5 | 5 | 5 |
| ICA-007 | Securing Workloads | terminology_reversal | mcq | intermediate | PASS | 5 | 5 | 5 | 5 | 5 |
| ICA-008 | Advanced Scenarios | scenario_based | fill_blank | foundational | REVISE | 5 | n/a | 3 | 5 | 3 |

**Overall: 5 PASS, 3 REVISE, 0 FAIL**

## Detailed Review

### ICA-001: Canary Deployment VirtualService (REVISE)

**Technical accuracy (4/5):** The correct answer is functionally correct -- VirtualService with weighted routes and subsets is the right approach. However, the correct answer uses `networking.istio.io/v1beta1` while since Istio 1.22 (2024), `networking.istio.io/v1` is the recommended API version. For an exam taken in 2026, v1 should be the default.

**Distractor plausibility (5/5):** Excellent distractors. Option B (DestinationRule with fake `weightedRouting` field) targets the core misconception. Option C (weights sum to 110) tests attention to detail. Option D (v1alpha3 + separate host instead of subsets) combines two errors plausibly.

**Issues:**
- Correct answer and all VirtualService options should use `networking.istio.io/v1` as the apiVersion
- Option D explanation says v1alpha3 is "deprecated" -- technically it is still supported, just legacy/not recommended
- `overall_explanation` point (4) says "prefer v1beta1 API version" -- should say "prefer v1 API version"

**Suggested fix:** Update option A to `networking.istio.io/v1`. Keep option D as v1alpha3 to test awareness of legacy versions. Update explanation wording.

---

### ICA-002: Gateway vs VirtualService (PASS)

**Technical accuracy (5/5):** Perfectly accurate. Gateway handles L4-L6, VirtualService handles L7. The explanation correctly describes how they work together.

**Distractor plausibility (5/5):** Option A is a clean reversal (classic terminology_reversal pattern). Options C and D are plausible to beginners who haven't grasped the separation of concerns.

**Style conformance (5/5):** Textbook terminology reversal style -- answer options use reversed/swapped terminology combinations.

No issues. This is one of the strongest questions in the set.

---

### ICA-003: VirtualService Fill-in-the-Blank (PASS with notes)

**Technical accuracy (5/5):** VirtualService is unambiguously the correct answer given the description.

**Style conformance (3/5):** Declared style is `scenario_based_style` but the question is a straight definition fill-in-the-blank with no scenario context (no user role, no problem to solve, no multi-sentence setup). This is effectively a terminology recall question.

**Ambiguity check (4/5):** Low risk -- the combination of "path-based routing, header matching, AND weighted traffic splitting" uniquely identifies VirtualService. No other Istio resource does all three.

**Note:** `acceptableAnswers` includes "virtual service" (two words) which is technically not the resource name but is reasonable for fill_blank leniency.

---

### ICA-004: ServiceEntry for External Access (PASS)

**Technical accuracy (5/5):** When `outboundTrafficPolicy` is `REGISTRY_ONLY`, ServiceEntry is required to register external services. All distractors are correctly explained.

**Distractor plausibility (5/5):** Each distractor targets a different misconception -- DestinationRule (knows destination but doesn't register it), VirtualService (routes but doesn't register), Gateway (ingress not egress). All are resources candidates might confuse.

**Style conformance (5/5):** Multi-sentence scenario with a concrete problem (connection refused), specific configuration context (REGISTRY_ONLY), and a clear "which resource" question.

This is the best question in the set. Excellent scenario design.

---

### ICA-005: Circuit Breaker Resource (REVISE)

**Technical accuracy (5/5):** DestinationRule is unambiguously the resource for circuit breaker settings (outlierDetection, connectionPool).

**Style conformance (2/5):** Declared `yaml_config_style` but the question contains zero YAML or configuration content. It is a plain terminology fill-in-the-blank. Should either be rewritten with a YAML snippet or reclassified.

**Difficulty appropriateness (3/5):** Declared `intermediate` but this is foundational-level recall. The question literally says "not in a VirtualService" which narrows the answer to DestinationRule for anyone who knows the two main Istio networking resources.

**Suggested fix:** Option A: Change style to `terminology_reversal_style` and difficulty to `foundational`. Option B: Rewrite as yaml_config_style -- show a partial DestinationRule YAML with `kind: _____` as the blank.

---

### ICA-006: Fault Injection Delay (PASS)

**Technical accuracy (5/5):** All YAML is valid VirtualService fault injection syntax. The `fault.delay` field structure with `percentage.value` and `fixedDelay` matches the Istio HTTPFaultInjection.Delay spec precisely.

**Distractor plausibility (5/5):** Outstanding distractor design:
- Option A: DestinationRule with fake `faultInjection` field (tests resource confusion)
- Option C: Correct fault injection + conflicting 3s timeout (tests understanding of timeout/delay interaction)
- Option D: abort instead of delay (tests abort vs delay distinction)

**Style conformance (5/5):** Scenario + YAML options. Perfect hybrid of scenario_based and yaml_config styles.

**Minor note:** All options use v1beta1; could be updated to v1 for currency, but since all options use the same version, it does not affect correctness.

---

### ICA-007: PeerAuthentication for mTLS (PASS)

**Technical accuracy (5/5):** PeerAuthentication with `mtls.mode: STRICT` is the correct resource for enforcing mTLS at namespace scope. All distractor explanations are accurate.

**Distractor plausibility (5/5):** Each distractor represents a real Istio resource that candidates commonly confuse with mTLS enforcement:
- AuthorizationPolicy (access control, not authentication mode)
- RequestAuthentication (JWT/end-user auth, not peer auth)
- DestinationRule (client-side TLS, not server-side enforcement)

**Ambiguity check (5/5):** Only one defensible answer. The distinction between "enforcing what the server accepts" (PeerAuthentication) vs "configuring how the client connects" (DestinationRule) is clearly tested.

---

### ICA-008: Kiali Observability Tool (REVISE)

**Technical accuracy (5/5):** Kiali is indeed the Istio-specific dashboard for mesh topology, traffic flow, and configuration validation.

**Style conformance (3/5):** Declared `scenario_based_style` but there is no scenario -- just a factual statement about Envoy sidecar capabilities followed by a fill-in-the-blank.

**Ambiguity check (3/5):** While Kiali is the intended and best answer, the question mentions "service mesh topology view" and "real-time traffic flow" which some candidates might associate with Grafana dashboards (which can show topology in some Istio setups). The "configuration validation" mention is Kiali's unique differentiator but appears at the end of the description and could be overlooked.

**Suggested fix:** Emphasize configuration validation more prominently (e.g., "validates Istio resource configurations and displays misconfigurations"). Add "Kiali dashboard" to acceptableAnswers.

---

## Domain Coverage Assessment

### ICA Exam Domains vs Seed Examples

| Domain | Weight | Questions | Coverage |
|--------|--------|-----------|----------|
| Istio Installation, Upgrade & Configuration | 7% | 0 | MISSING |
| Traffic Management | 40% | 4 (ICA-001 to ICA-004) | Good |
| Resilience and Fault Injection | 20% | 2 (ICA-005, ICA-006) | Adequate |
| Securing Workloads | 20% | 1 (ICA-007) | Needs more |
| Advanced Scenarios | 13% | 1 (ICA-008) | Needs more |

**Gaps:**
- **Installation, Upgrade & Configuration (7%)**: Zero coverage. Need at least 1 question on `istioctl install` profiles, Helm installation, or sidecar injection configuration.
- **Securing Workloads (20%)**: Only 1 question (mTLS). Missing: AuthorizationPolicy rules, RequestAuthentication/JWT, RBAC for service access.
- **Advanced Scenarios (13%)**: Only 1 question (observability tools). Missing: multi-cluster, debugging/troubleshooting (istioctl analyze, proxy-status), Sidecar resource for limiting scope.

### Difficulty Distribution

| Level | Count | Percentage |
|-------|-------|------------|
| foundational | 2 | 25% |
| intermediate | 6 | 75% |
| advanced | 0 | 0% |

No advanced-level questions. The ICA exam has a 75% passing score, so advanced questions testing edge cases and complex scenarios are needed.

### Format Distribution

| Format | Count | Percentage |
|--------|-------|------------|
| mcq | 5 | 62.5% |
| fill_blank | 3 | 37.5% |

Reasonable mix. Matches the intermediate mastery range in difficulty-calibration.json (mcq: 50%, fill_blank: 50%).

---

## domain-hints.json Feedback for ICA

### New Misconceptions to Add

**Traffic Management:**
```json
{
  "wrong": "v1beta1이 현재 권장 API 버전",
  "correct": "Istio 1.22부터 networking.istio.io/v1이 권장, v1beta1은 지원되지만 legacy",
  "severity": "medium"
}
```

**Securing Workloads (new section needed):**
```json
{
  "wrong": "AuthorizationPolicy로 mTLS를 강제할 수 있다",
  "correct": "mTLS 강제는 PeerAuthentication, AuthorizationPolicy는 접근 제어",
  "severity": "high"
},
{
  "wrong": "RequestAuthentication이 서비스 간 인증 담당",
  "correct": "RequestAuthentication은 JWT 기반 end-user 인증, 서비스 간은 PeerAuthentication",
  "severity": "high"
},
{
  "wrong": "DestinationRule의 tls.mode가 서버 측 mTLS 강제",
  "correct": "DestinationRule tls.mode는 클라이언트 측 설정, 서버 측 강제는 PeerAuthentication",
  "severity": "high"
}
```

### New Distractor Patterns

**Traffic Management:**
- `networking.istio.io/v1alpha3` vs `v1beta1` vs `v1` API version confusion in YAML options
- Separate host names (e.g., `reviews-v2`) instead of subsets within the same host

**Resilience and Fault Injection:**
- Timeout value shorter than injected fault delay (creates subtle interaction bug)
- `fault.abort` vs `fault.delay` confusion (error injection vs latency injection)

### New Scenario Templates

**Securing Workloads (new section):**
- Namespace mTLS enforcement: PeerAuthentication STRICT mode
- Service-level authorization: AuthorizationPolicy with source principal matching
- JWT validation at ingress: RequestAuthentication + AuthorizationPolicy combination
- mTLS migration: PERMISSIVE to STRICT transition

**Istio Installation (new section):**
- Sidecar injection not working: namespace label `istio-injection=enabled`
- Profile selection: `default` vs `demo` vs `minimal`
- istioctl analyze: detecting configuration errors

---

## Overall Quality Assessment

**Strengths:**
- Technical accuracy is consistently high (4-5/5 across all questions)
- Distractor design is excellent for MCQs -- each wrong answer targets a specific, documented misconception
- Explanations are thorough, educational, and accurately distinguish between Istio resources
- Good misconception coverage for the VirtualService/DestinationRule confusion axis

**Weaknesses:**
- 3 out of 8 questions have style classification mismatches (fill_blank questions declared as yaml_config or scenario_based)
- No advanced-level questions; the set is skewed toward intermediate
- Missing coverage for Installation/Upgrade domain entirely
- Securing Workloads domain is underrepresented (1 question for a 20% weight domain)
- API version is outdated -- should use v1 instead of v1beta1

**Recommendations:**
1. Fix the 3 REVISE items (ICA-001 API version, ICA-005 style/difficulty, ICA-008 ambiguity)
2. Add 4-6 more questions to cover gaps: Installation (1-2), Securing Workloads (2-3), Advanced Scenarios (1-2)
3. Add at least 2 advanced-level questions (e.g., Sidecar resource scope limiting, multi-cluster routing, AuthorizationPolicy with complex conditions)
4. Globally update YAML examples from v1beta1 to v1
5. Ensure fill_blank questions match their declared style or reclassify them
