# 시뮬레이션 피드백: multi-exam / junior-kr / 2026-03-12

## 페르소나 정보
- **ID**: junior-kr
- **프로필**: 2년차 백엔드 개발자, Docker 기본 사용, K8s 미경험, 클라우드 네이티브 개념 학습 중
- **Strong domains**: 없음
- **Weak domains**: 전체 (*)
- **예상 초기 readiness**: 25%
- **실수 패턴**: terminology confusion, imperative/declarative 혼동, YAML syntax 실수, 기본 개념 과신

---

## 1. 문제별 시뮬레이션 결과

### KCNA (8문제)

#### KCNA-001 (Pod vs Container 관계)
- **선택**: B (정답)
- **신뢰도**: 3/5
- **근거**: "Docker 써봤으니까 컨테이너는 알겠는데... Pod가 컨테이너를 감싸는 거라고 어디서 들은 것 같아요. A가 맞나 싶기도 한데 Pod 안에 여러 컨테이너가 들어갈 수 있다는 게 기억나서 B 고를게요."
- **결과**: ✅ 정답

#### KCNA-002 (ClusterIP 외부 접근 불가)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 2/5
- **근거**: "외부에서 접근이 안 된다... readiness probe가 없으면 Service가 Pod를 못 찾는다고 들은 것 같은데? 근데 문제에서 Pods are running and healthy라고 했으니... 아 그래도 readiness probe 없으면 안 되지 않나? A로 할게요."
- **결과**: ❌ 오답 (Service type 개념 미숙 — ClusterIP/NodePort/LoadBalancer 구분 못 함. 문제에서 "healthy"라는 힌트를 놓침)

#### KCNA-003 (Deployment → ??? → Pod)
- **선택**: "ReplicaSet" (정답)
- **신뢰도**: 2/5
- **근거**: "Deployment가 직접 Pod를 관리하는 거 아니었나? 아 근데 ReplicaSet이라는 게 있다고 유튜브에서 봤는데... 확신은 없지만 ReplicaSet으로 써볼게요."
- **결과**: ✅ 정답

#### KCNA-004 (Service selector 라벨 불일치 YAML)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 1/5
- **근거**: "YAML을 자세히 봐야 하는데... port 80이고 targetPort 8080인데, 이게 같아야 되는 거 아닌가? 포트가 다르면 안 되지 않나? A인 것 같은데."
- **결과**: ❌ 오답 (port vs targetPort 차이 모름. YAML 읽기 능력 부족으로 selector 라벨 불일치를 발견 못함)

#### KCNA-005 (OOMKilled 해결)
- **선택**: B (정답)
- **신뢰도**: 4/5
- **근거**: "OOM은 Out of Memory잖아요! Docker 쓸 때도 메모리 부족하면 죽는 거 봤어요. 메모리 limit을 올려야죠."
- **결과**: ✅ 정답 (Docker 경험이 도움됨)

#### KCNA-006 (Taint → ??? 필요)
- **선택**: "toleration" (정답)
- **신뢰도**: 1/5
- **근거**: "Taint... toleration... 이게 뭐였지? 아 taint가 노드에 뭔가 붙이는 거고, 그걸 허용하려면 toleration이라고 했던 것 같은데. 맞나? 일단 toleration이라고 써볼게요."
- **결과**: ✅ 정답 (용어를 어렴풋이 기억)

#### KCNA-007 (마이크로서비스 특성 조합)
- **선택**: B (정답)
- **신뢰도**: 3/5
- **근거**: "마이크로서비스는 느슨한 결합이 핵심이라고 배웠어요. 독립적인 DB, 독립적인 배포... B가 맞는 것 같아요. C도 비슷해 보이는데 shared database는 아닌 것 같고."
- **결과**: ✅ 정답

#### KCNA-008 (GitOps — push vs pull, OpenGitOps 기준)
- **선택**: A (오답, 정답: C)
- **신뢰도**: 3/5
- **근거**: "Git에 저장하고 자동으로 배포하면 GitOps 아닌가요? CI 파이프라인에서 kubectl apply 하면 되는 거잖아요. A가 맞는 것 같은데."
- **결과**: ❌ 오답 (push-based CI/CD를 GitOps로 착각 — 전형적인 초보자 실수)

**KCNA 소계: 5/8 (62.5%)**

---

### ICA (8문제)

#### ICA-001 (Istio VirtualService 카나리 트래픽 분할)
- **선택**: D (오답, 정답: A)
- **신뢰도**: 1/5
- **근거**: "Istio YAML은 처음 보는데... 다 비슷해 보여요. D는 reviews-v2라는 별도 호스트를 쓰니까 직관적으로 v2 서비스에 보내는 것 같은데? subset이 뭔지 모르겠어요."
- **결과**: ❌ 오답 (Istio subset 개념 모름, YAML 차이 분석 불가)

#### ICA-002 (Gateway vs VirtualService 역할)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 2/5
- **근거**: "Gateway가 문 같은 거니까 라우팅 규칙을 정하는 거 아닌가? VirtualService가 가상 서비스니까 포트나 프로토콜 설정... 아 잘 모르겠지만 A로."
- **결과**: ❌ 오답 (Gateway와 VirtualService 역할을 정확히 뒤집어서 이해 — terminology reversal에 그대로 걸림)

#### ICA-003 (Istio 트래픽 라우팅 리소스 이름)
- **선택**: "VirtualService" (정답)
- **신뢰도**: 2/5
- **근거**: "path-based routing, header matching... 이런 라우팅을 하는 리소스? VirtualService라는 이름이 라우팅 느낌이 나니까 이걸로."
- **결과**: ✅ 정답 (이름에서 유추)

#### ICA-004 (REGISTRY_ONLY + ServiceEntry)
- **선택**: D (오답, 정답: C)
- **신뢰도**: 1/5
- **근거**: "외부 API에 접근하려면... Gateway로 포트 열어야 하지 않나? HTTPS니까 443 포트에 TLS passthrough... D가 맞는 것 같은데."
- **결과**: ❌ 오답 (ServiceEntry 개념 모름, Gateway를 외부 접근 전반에 사용하는 것으로 오해)

#### ICA-005 (circuit breaker 설정 리소스)
- **선택**: "VirtualService" (오답, 정답: "DestinationRule")
- **신뢰도**: 2/5
- **근거**: "circuit breaker 설정... 트래픽 관련이면 VirtualService 아닌가? 문제에서 '~가 아닌'이라고 했는데 그게 VirtualService래... 아 그러면 DestinationRule? 근데 VirtualService가 더 익숙하니까 이걸로."
- **결과**: ❌ 오답 (문제의 힌트("not in a VirtualService")를 읽었지만 무시하고 익숙한 용어 선택)

#### ICA-006 (Istio fault injection delay YAML)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 1/5
- **근거**: "DestinationRule에 faultInjection... fault를 주입하려면 destination에서 해야 하지 않나? 트래픽이 도착하는 곳에서 지연을 넣는 게 맞는 것 같은데."
- **결과**: ❌ 오답 (VirtualService vs DestinationRule 역할 구분 불가, Istio 리소스 체계 전반적으로 혼동)

#### ICA-007 (mTLS 적용 리소스)
- **선택**: D (오답, 정답: B)
- **신뢰도**: 1/5
- **근거**: "mTLS... mutual TLS... DestinationRule에 tls 설정이 있다고 들은 것 같은데? D가 그런 내용이니까 D로."
- **결과**: ❌ 오답 (DestinationRule의 TLS 설정은 클라이언트 측이고, 서버 측 mTLS 강제는 PeerAuthentication이라는 구분을 모름)

#### ICA-008 (Istio 메시 시각화 도구)
- **선택**: "Grafana" (오답, 정답: "Kiali")
- **신뢰도**: 2/5
- **근거**: "대시보드... 모니터링 대시보드면 Grafana 아닌가요? 그라파나가 제일 유명하잖아요. Kiali는 들어본 적 없는데."
- **결과**: ❌ 오답 (Grafana와 Kiali 구분 못함, Kiali 자체를 모름)

**ICA 소계: 1/8 (12.5%)**

---

### CGOA (8문제)

#### CGOA-001 (CI/CD vs GitOps — push vs pull)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 3/5
- **근거**: "Git에 매니페스트 저장하고 merge하면 자동 배포... 이게 GitOps 아닌가? 자동화되어 있잖아요."
- **결과**: ❌ 오답 (KCNA-008과 동일한 실수 반복 — push-based = GitOps 착각)

#### CGOA-002 (drift 발생 시 GitOps agent 행동)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 2/5
- **근거**: "누가 수동으로 바꿨으면 알려주는 게 맞지 않나요? 자동으로 되돌리면 위험할 수 있잖아요. 사람이 확인하고 Git을 업데이트하는 게 안전하지 않을까."
- **결과**: ❌ 오답 (continuous reconciliation의 "자동 교정" 원칙 미이해. 실무 감각으로 "수동 확인이 안전하다"고 판단)

#### CGOA-003 (OpenGitOps 첫 번째 원칙)
- **선택**: "declarative" (정답)
- **신뢰도**: 4/5
- **근거**: "what vs how... declarative가 '뭘 원하는지' 설명하는 거고 imperative가 '어떻게 하는지'인 거잖아요. 이건 알아요!"
- **결과**: ✅ 정답

#### CGOA-004 (state drift 용어)
- **선택**: B (정답)
- **신뢰도**: 4/5
- **근거**: "실제 상태가 원하는 상태와 달라진 거... drift가 '표류'라는 뜻이니까 state drift가 맞겠죠?"
- **결과**: ✅ 정답

#### CGOA-005 (state store 용어)
- **선택**: "Git repository" (오답, 정답: "state store")
- **신뢰도**: 3/5
- **근거**: "desired state를 저장하고, versioning, immutability... 이게 Git repository 아닌가요? 근데 문제 끝에 'Git repository'라고 써있네... 그러면 다른 용어가 있나? 음... 그냥 Git repository라고 쓸게요."
- **결과**: ❌ 오답 (문제 끝부분의 힌트를 읽었지만 "state store"라는 공식 용어를 모름)

#### CGOA-006 (카나리 + progressive delivery)
- **선택**: B (정답)
- **신뢰도**: 4/5
- **근거**: "트래픽을 10%, 30%, 100% 점진적으로 보내고 문제 있으면 롤백... 이건 카나리 배포죠! blue-green은 한번에 전환하는 거고."
- **결과**: ✅ 정답

#### CGOA-007 (pull model 빈칸)
- **선택**: "pull" (정답)
- **신뢰도**: 3/5
- **근거**: "클러스터 안에서 state store를 주기적으로 확인... event-driven이 아니라 polling 같은 거네. pull model이겠죠."
- **결과**: ✅ 정답

#### CGOA-008 (CI vs CD 경계)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 2/5
- **근거**: "CI가 빌드하고 바로 클러스터에 배포하고, CD가 실패 감지하고 롤백... 이게 맞지 않나? CI/CD 파이프라인이 원래 그런 거잖아요."
- **결과**: ❌ 오답 (CI가 클러스터에 직접 배포하는 모델을 당연시함. GitOps에서의 CI/CD 분리 개념 미숙)

**CGOA 소계: 4/8 (50%)**

---

### CCA (8문제)

#### CCA-001 (Cilium agent vs operator 역할)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 1/5
- **근거**: "Cilium agent가 뭔지도 잘 모르겠는데... agent라는 이름이니까 한 개만 있고 전체를 관리하는 거 아닌가? operator가 각 노드에서 실행되는 거 같은데."
- **결과**: ❌ 오답 (agent/operator 개념 자체를 모르고, 이름에서 역할을 잘못 유추)

#### CCA-002 (Cilium eBPF vs iptables)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 2/5
- **근거**: "iptables는 들어봤어요. Cilium도 iptables 쓰고 거기에 eBPF를 얹는 거 아닌가? A가 그런 내용이네요."
- **결과**: ❌ 오답 (iptables가 기본이고 eBPF가 추가라고 착각 — 문제가 정확히 노리는 misconception)

#### CCA-003 (CiliumNetworkPolicy FQDN egress YAML)
- **선택**: B (오답, 정답: A)
- **신뢰도**: 1/5
- **근거**: "NetworkPolicy는 Kubernetes 기본 리소스잖아요? networking.k8s.io/v1이면 K8s 표준이고 안전할 것 같은데. cilium.io/v2는 처음 봐요."
- **결과**: ❌ 오답 (K8s 표준 NetworkPolicy가 toFQDNs를 지원하지 않는다는 걸 모름)

#### CCA-004 (정책 미적용 시 기본 동작)
- **선택**: "deny-all" (오답, 정답: "allow-all")
- **신뢰도**: 2/5
- **근거**: "보안이면 기본적으로 다 막는 거 아닌가요? zero trust라는 말도 있잖아요. 아무 정책 안 만들면 다 차단이 기본이겠죠."
- **결과**: ❌ 오답 (보안 원칙과 K8s 기본 동작 혼동 — "보안이니까 deny가 기본"이라는 잘못된 가정)

#### CCA-005 (Cilium sidecarless 서비스 메시 장점)
- **선택**: D (오답, 정답: C)
- **신뢰도**: 1/5
- **근거**: "sidecar 없이... 그러면 프록시 자체가 필요 없는 거 아닌가? eBPF가 L3부터 L7까지 다 처리하는 게 아닐까. D가 그런 내용이네."
- **결과**: ❌ 오답 (L7 처리에 여전히 per-node Envoy가 필요하다는 걸 모름)

#### CCA-006 (eBPF 효율적 조회 방식)
- **선택**: "hash map" (정답)
- **신뢰도**: 2/5
- **근거**: "linear traversal 대신 효율적인 lookup... 자료구조에서 hash map이 O(1)이니까? 프로그래밍 기초는 아는데 eBPF는 모르지만 hash map으로 써볼게요."
- **결과**: ✅ 정답 (CS 기초 지식이 도움됨)

#### CCA-007 (Cilium Cluster Mesh)
- **선택**: A (오답, 정답: B)
- **신뢰도**: 2/5
- **근거**: "두 클러스터 간 로드밸런싱이면 외부 로드밸런서가 필요하지 않나? 클러스터 간 통신을 직접 하는 건 불가능할 것 같은데."
- **결과**: ❌ 오답 (Cluster Mesh 개념 모름, 클러스터 간 통신은 반드시 외부 LB가 필요하다는 잘못된 가정)

#### CCA-008 (L7 visibility annotation — fail 상태 문제)
- **선택**: "policy" (정답)
- **신뢰도**: 1/5
- **근거**: "annotation 키를 채우라는 건데... 뭐가 들어가야 하지? policy? security? 문맥상 policy 같은데 찍어볼게요."
- **결과**: ✅ 정답 (운으로 맞춤. 단, 이 문제 자체가 fail 상태 — annotation 키가 실제와 다름)

**CCA 소계: 2/8 (25%)**

---

## 2. Readiness 점수 요약

| 시험 | 정답 | 총 문제 | Readiness | 판정 |
|------|------|---------|-----------|------|
| KCNA | 5/8 | 8 | **62.5%** | BORDERLINE |
| ICA | 1/8 | 8 | **12.5%** | NOT_YET |
| CGOA | 4/8 | 8 | **50.0%** | NOT_YET |
| CCA | 2/8 | 8 | **25.0%** | NOT_YET |
| **전체** | **12/32** | **32** | **37.5%** | **NOT_YET** |

### 5세션 trajectory 예측

| 시험 | 세션1 | 세션2 | 세션3 | 세션4 | 세션5 | 비고 |
|------|-------|-------|-------|-------|-------|------|
| KCNA | 62.5% | 68% | 75% | 78% | 82% | Docker 경험 기반으로 빠른 향상 예상. K8s 기초 개념 학습 곡선이 상대적으로 낮음 |
| ICA | 12.5% | 20% | 30% | 38% | 45% | Istio 자체가 완전히 미경험 영역. 5세션으로는 합격선 도달 어려움 |
| CGOA | 50.0% | 58% | 65% | 72% | 76% | GitOps 개념은 직관적이라 학습 속도 빠를 것. push/pull 구분만 잡으면 급상승 |
| CCA | 25.0% | 30% | 38% | 45% | 50% | eBPF/Cilium은 K8s 경험 없이는 체감 어려움. 이론 암기 위주 학습 필요 |

**KCNA만 5세션 내 합격 readiness(>75%) 도달 가능성 있음.**
다른 시험은 기초 K8s 경험이 선행되어야 readiness 상승 가능.

---

## 3. 모호한 문제 (Ambiguous Questions)

### 3-1. KCNA-008 (GitOps push vs pull)
- **모호 포인트**: 옵션 B와 C가 거의 동일한 내용을 담고 있는데 "OpenGitOps specification 기준"이라는 한정이 C에만 있음. 시험 응시자 입장에서 B도 맞는 것 같은데 C가 정답인 이유를 알기 어려움.
- **판정**: 진짜 모호함 — B와 C 사이에서 "어느 쪽이 더 정확한가"를 판단하는 것은 지식이 아니라 출제 의도 파악 능력을 테스트하는 것.

### 3-2. ICA-008 (Kiali vs Grafana)
- **모호 포인트**: "service mesh topology view"와 "configuration validation"이 Kiali-specific이라는 걸 모르면 Grafana를 고를 수밖에 없음. 질문이 Kiali의 unique 기능을 충분히 부각하지 않음.
- **판정**: 지식 부족에 가까우나, "configuration validation" 키워드가 핵심 힌트라는 것이 불분명함.

### 3-3. CGOA-005 (state store 빈칸)
- **모호 포인트**: 문제 자체에 "In practice, this is most commonly implemented using a Git repository"라고 써있어서, 답이 "Git repository"가 아니라 "state store"라는 것이 혼란스러움. 둘 다 맞아 보임.
- **판정**: 진짜 모호함 — "Git repository"가 acceptableAnswers에 없는 것이 문제.

### 3-4. CCA-008 (proxy-visibility annotation — fail 상태)
- **모호 포인트**: 이 문제는 reviewNotes에서 **CRITICAL ERROR (fail)** 판정을 받은 문제. annotation 키 자체가 실제 Cilium과 다름(`policy.network.cilium.io/proxy-visibility`가 아니라 `policy.cilium.io/proxy-visibility`가 정확). 답이 뭐든 문제 자체가 잘못됨.
- **판정**: 출제 오류로 인한 모호함 — 시뮬레이션에서 제외하는 게 맞음.

---

## 4. 누락 토픽 (Missing Topics)

### KCNA
- **Cloud Native Observability** 도메인 문제 없음 (로깅, 메트릭, 트레이싱 기초)
- **Kubernetes Security Fundamentals** 없음 (RBAC, ServiceAccount, PSS/PSA)
- **Cloud Native Architecture** 서브토픽 중 12-factor app, autoscaling 관련 없음

### ICA
- **Istio Installation, Upgrade & Configuration** 도메인 없음 (istioctl, profile, revision 관리)
- **Traffic Management** 중 request timeout/retry 설정 문제 없음
- **Securing Workloads** 중 AuthorizationPolicy 심화 없음

### CGOA
- **Tooling** 도메인 없음 (ArgoCD vs Flux 비교, Helm + GitOps 패턴)
- **GitOps Patterns** 중 multi-tenancy, multi-cluster GitOps 없음
- **Secrets Management** in GitOps (Sealed Secrets, SOPS, external-secrets) 없음

### CCA
- **BGP and External Networking** 도메인 없음
- **Network Policy** 중 L7 policy (HTTP method/path 기반) 심화 없음
- **Architecture** 중 Hubble 아키텍처 및 사용법 없음

---

## 5. 문제 품질 피드백 (응시자 관점)

### 5-1. 너무 쉬운 문제 (주니어에게도)
- **KCNA-005** (OOMKilled): Docker 경험만 있어도 OOM = 메모리라는 건 바로 알 수 있음. 난이도 foundational로 하향 제안.
- **CGOA-003** (declarative 빈칸): 3개 원칙을 이미 보여주고 "what vs how" 설명까지 있어서 정답이 너무 뻔함.
- **CGOA-004** (state drift 용어): 4개 선택지가 너무 명확히 구분됨. "drift"라는 단어 자체가 힌트.

### 5-2. 지나치게 어려운 문제 (niche 지식 요구)
- **ICA-001** (VirtualService YAML 4개 비교): Istio 미경험자에게는 YAML 4개를 비교하는 것 자체가 불가능. subset 개념, weight 합산, API 버전 차이를 한 문제에서 모두 테스트하는 건 과함.
- **CCA-003** (CiliumNetworkPolicy FQDN): K8s NetworkPolicy와 CiliumNetworkPolicy 차이, toFQDNs vs toEndpoints 구분 등 Cilium-specific 지식이 3개 이상 필요.
- **CCA-008** (proxy-visibility annotation): fail 상태 문제이지만, 정상이었어도 특정 annotation 키를 외우는 건 시험보다는 레퍼런스 참조 영역.

### 5-3. 표현이 혼란스러운 문제
- **KCNA-008**: 옵션 B와 C의 차이가 "OpenGitOps specification" 언급 유무뿐. 동일 내용의 두 옵션이 있으면 응시자는 함정 문제로 인식함.
- **ICA-005**: 문제에 "~가 아닌(not in a VirtualService)"이라고 힌트를 줬는데, 이러면 소거법으로 푸는 게 아니라 답을 직접 알려주는 것. 힌트가 너무 강함.
- **CGOA-005**: "In practice, this is most commonly implemented using a Git repository"가 답을 방해하는 정보로 작용. 이 문장을 설명(explanation)으로 옮기는 게 나음.

---

## 6. domain-hints 개선 제안

### 6-1. 새로 관찰된 misconceptions

| 도메인 | 관찰된 misconception | 발생 문제 |
|--------|---------------------|-----------|
| K8s Fundamentals | port와 targetPort가 같아야 한다고 생각 | KCNA-004 |
| K8s Fundamentals | "healthy pods" 상태에서도 readiness probe가 원인이라고 판단 | KCNA-002 |
| ICA Traffic Mgmt | "이름이 라우팅 느낌이면 라우팅 리소스"라는 직감적 판단 (Gateway가 라우팅, VirtualService가 가상 서비스) | ICA-002 |
| ICA Resilience | 문제 힌트를 읽어도 익숙한 용어를 선택하는 경향 ("not in VirtualService"를 보고도 VirtualService 선택) | ICA-005 |
| CCA Architecture | "agent = 중앙 집중 관리자"라는 잘못된 직감 (DaemonSet vs Deployment 모델 모름) | CCA-001 |
| CCA Network Policy | 보안 = default deny라는 잘못된 가정 | CCA-004 |
| GitOps | Git에 저장 + 자동 배포 = GitOps라는 공식 (push model도 GitOps로 착각) — 반복 발생 | KCNA-008, CGOA-001 |
| Multi-cluster | 클러스터 간 통신은 반드시 외부 LB 필요라는 가정 | CCA-007 |

### 6-2. Distractor 패턴 피드백

**너무 뻔한 distractors (즉시 소거 가능):**
- KCNA-005 옵션 D: "limits를 0으로 설정" — 아무리 초보자여도 리소스를 0으로 설정하는 게 해결책이라 생각하기 어려움.
- CGOA-004 옵션 D: "Feedback loop" — state drift와 feedback loop를 혼동하는 사람은 거의 없음.

**너무 그럴듯한 distractors (실력 있는 사람도 혼란):**
- KCNA-008 옵션 B vs C: 사실상 동일 내용에 "OpenGitOps specification" 한정 유무만 다름. 이건 distractor가 아니라 정답 후보 2개.
- ICA-007 옵션 D: DestinationRule의 tls.mode는 실제 관련 설정이라 mTLS를 공부한 사람도 혼동할 수 있음 — 이건 잘 만든 distractor.

### 6-3. domain-hints.json 구체적 보강 제안

1. **Kubernetes Fundamentals** > misconceptions에 추가:
   - `"port와 targetPort가 반드시 동일해야 한다"`
   - `"healthy pods여도 readiness probe가 없으면 Service에 연결 안 된다"` (실제로는 readiness probe 없으면 항상 ready)

2. **GitOps Principles** > misconceptions에 추가:
   - `"Git에 저장 + 자동 배포 = GitOps (push model 포함)"` — 이미 존재하지만, **반복 출현** 표시하여 비중 강화 필요

3. **ICA Traffic Management** > distractorPatterns에 추가:
   - `"리소스 이름의 직관적 해석으로 역할 유추 (Gateway=routing, VirtualService=virtual service setup)"`

4. **CCA Network Policy** > misconceptions에 추가:
   - `"보안 시스템이므로 default deny가 기본일 것이라는 가정"`
   - `"Kubernetes NetworkPolicy가 CiliumNetworkPolicy의 모든 기능을 지원한다"`

5. **CCA Architecture** > misconceptions에 추가:
   - `"agent = 중앙 집중 관리자, operator = 노드별 실행자 (실제는 반대)"`

---

## 7. 종합 소감 (페르소나 기준)

> 저는 Docker 정도만 써본 2년차 개발자인데요, KCNA는 공부하면 합격할 수 있을 것 같아요. OOM이나 Pod/Container 같은 건 Docker 경험이 도움이 됐고, 마이크로서비스 같은 개념 문제도 괜찮았어요. 근데 ICA랑 CCA는... Istio나 Cilium을 한 번도 안 써봤으면 감도 못 잡겠어요. YAML을 4개씩 비교하라는 문제는 읽는 것 자체가 부담스러웠고요. CGOA는 개념 위주라서 공부만 하면 금방 올릴 수 있을 것 같은데, push/pull 차이를 확실히 잡아야 할 것 같아요. 전체적으로 K8s를 실제로 써보지 않으면 이론만으로는 한계가 있다는 걸 느꼈습니다.

---

*생성일: 2026-03-12*
*페르소나: junior-kr (주니어 한국 개발자)*
*시뮬레이션 세션: 1/5 (admission + drill 1)*
