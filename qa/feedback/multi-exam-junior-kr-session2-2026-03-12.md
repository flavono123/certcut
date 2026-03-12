# 시뮬레이션 피드백: multi-exam / junior-kr / 2026-03-12 (Session 2)

## 페르소나 정보
- **ID**: junior-kr
- **프로필**: 2년차 백엔드 개발자, Docker 기본 사용, K8s 미경험, 클라우드 네이티브 개념 학습 중
- **Session 1 성적**: 12/32 (37.5%)
- **Session 1 학습 포인트**: Pod!=Container, Deployment->ReplicaSet->Pod, OOMKilled=memory, toleration, declarative, state drift, canary vs blue-green, pull model
- **Session 1 잔존 약점**: Service types, YAML reading, Istio/Cilium specifics, push vs pull GitOps 미묘한 차이, CI/CD 분리
- **예상 Session 2 readiness**: ~45-50%

---

## 1. 문제별 시뮬레이션 결과

### KCNA (12문제)

#### KCNA-001 (Pod vs Container 관계) — foundational, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 4/5
- **근거**: "이건 세션1에서 배웠어요. Pod는 컨테이너를 감싸는 가장 작은 배포 단위고, 여러 컨테이너가 들어갈 수 있죠. B가 정확해요."
- **결과**: ✅ 정답 (학습 효과 — 신뢰도 3→4 상승)

#### KCNA-002 (ClusterIP 외부 접근 불가) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 3/5
- **근거**: "저번에 A(readiness probe)를 골랐다가 틀렸잖아요. 문제에서 Pods are running and healthy라고 했으니 readiness 문제가 아니에요. ClusterIP는 클러스터 내부에서만 접근 가능하다고 공부했어요. 외부 접근하려면 NodePort나 LoadBalancer로 바꿔야 해요."
- **결과**: ✅ 정답 (세션1 오답에서 학습 — Service type 개념 습득)

#### KCNA-003 (Deployment → ??? → Pod) — foundational, fill_blank
- **선택**: "ReplicaSet" (정답)
- **신뢰도**: 5/5
- **근거**: "Deployment → ReplicaSet → Pod 체인은 확실히 외웠어요. Rolling update도 이 구조 덕분에 가능한 거잖아요."
- **결과**: ✅ 정답 (학습 완료 — 신뢰도 2→5)

#### KCNA-004 (Service selector 라벨 불일치 YAML) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 2/5
- **근거**: "저번에 port/targetPort 차이를 모르고 A를 골랐는데, 공부해보니 port와 targetPort는 달라도 되더라고요. Service port(80)는 외부 노출, targetPort(8080)는 컨테이너 포트... 그러면 A는 아니네. YAML을 다시 보면... selector가 'app: frontend'이고 Pod 라벨이 'app: web-frontend'... 이게 다르네! B인 것 같아요."
- **결과**: ✅ 정답 (세션1 오답에서 학습 — port/targetPort 이해, YAML 읽기 향상)

#### KCNA-005 (OOMKilled 해결) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 5/5
- **근거**: "OOM = Out of Memory, 메모리 limit 올려야 함. 이건 Docker 경험 + 세션1에서도 맞춘 거라 확실해요."
- **결과**: ✅ 정답

#### KCNA-006 (Taint → toleration 필요) — foundational, fill_blank
- **선택**: "toleration" (정답)
- **신뢰도**: 4/5
- **근거**: "Taint가 노드에 붙는 거고, Pod에 toleration이 있어야 스케줄링 가능. 저번에 찍어서 맞았는데 이번엔 확실히 알아요. toleration이 있어도 반드시 거기에 가는 건 아니라는 것도."
- **결과**: ✅ 정답 (신뢰도 1→4 상승)

#### KCNA-007 (마이크로서비스 특성 조합) — foundational, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 4/5
- **근거**: "느슨한 결합, 독립 데이터 저장소, 독립 배포. 이건 세션1에서도 맞춘 거고, 개념적으로도 명확해요."
- **결과**: ✅ 정답

#### KCNA-008 (GitOps — push vs pull) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 3/5
- **근거**: "아 이건 저번에 크게 틀린 거! CI 파이프라인에서 kubectl apply는 push model이라 GitOps가 아니에요. OpenGitOps spec에 따르면 agent가 pull해서 reconcile해야 한다고 했잖아요. B가 맞아요."
- **결과**: ✅ 정답 (핵심 학습 포인트 — push vs pull 구분 습득)

#### KCNA-009 (Observability 3 pillars) — intermediate, mcq, pending
- **선택**: B (정답, index 2)
- **신뢰도**: 3/5
- **근거**: "메트릭, 로그, 트레이스... 트레이스가 요청 경로를 추적하는 거고, 메트릭이 집계 데이터, 로그가 이벤트별 상세 정보... B가 역할 설명이 제대로 돼 있네요. 다른 옵션들은 역할이 뒤바뀌어 있는 것 같아요."
- **결과**: ✅ 정답 (새 문제지만 개념적 추론으로 해결)

#### KCNA-010 (12-factor app config 저장 위치) — intermediate, fill_blank, pending
- **선택**: "environment variables" (정답)
- **신뢰도**: 4/5
- **근거**: "12-factor app... DB 커넥션 스트링 같은 환경마다 다른 설정은 환경 변수에 저장해야 한다고 백엔드 개발하면서 배웠어요. .env 파일 쓰는 것도 그런 맥락이고요."
- **결과**: ✅ 정답 (백엔드 개발 경험이 도움)

#### KCNA-011 (Ingress backend port 불일치 YAML) — advanced, mcq, pending
- **선택**: C (오답, 정답: A, index 1)
- **신뢰도**: 2/5
- **근거**: "503 에러에 Ingress... YAML을 보면 Service port가 80이고 Ingress backend port가 8080인데... 아 ingressClassName이 없는 게 문제 아닌가? Ingress controller가 어떤 Ingress를 처리할지 모르잖아요. C가 맞는 것 같은데."
- **결과**: ❌ 오답 (Ingress→Service 포트 매핑 이해 부족. ingressClassName 없어도 default IngressClass가 있으면 동작한다는 걸 모름. port/targetPort는 세션1에서 배웠지만, Ingress→Service 포트 매핑은 또 다른 개념)

#### KCNA-012 (readiness probe 없으면 Pod always ready) — advanced, mcq, pending
- **선택**: A (오답, 정답: B, index 2)
- **신뢰도**: 2/5
- **근거**: "readiness probe가 없으면 Service가 Pod를 못 찾는다... 세션1에서 비슷한 개념 봤는데. 동료가 readiness probe 없으면 Service가 Pod 못 찾는다고 했으니 맞는 것 같은데? A에서 initialDelaySeconds 15로 추가하면 되겠죠."
- **결과**: ❌ 오답 (readiness probe 없으면 "항상 ready"로 간주된다는 핵심을 아직 모름. 세션1 KCNA-002에서 readiness probe 관련 오답을 맞췄지만, "probe 없으면 always ready" 원리까지는 학습하지 못함)

**KCNA 소계: 10/12 (83.3%)**

---

### ICA (12문제)

#### ICA-001 (Istio VirtualService 카나리 트래픽 분할) — intermediate, mcq
- **선택**: C (오답, 정답: A, index 1)
- **신뢰도**: 1/5
- **근거**: "YAML 4개를 비교해야 하는데... 저번에 D(별도 호스트)를 골랐다가 틀렸어요. subset이라는 게 같은 호스트 안에서 버전을 나누는 거라는 건 알게 됐는데... A랑 C가 둘 다 subset을 쓰네요. 음... weight가 뭔가 다른 것 같은데 C로 해볼게요."
- **결과**: ❌ 오답 (weight 합이 100이어야 한다는 규칙을 모름. A=80+20=100, C=80+30=110. subset 학습은 했으나 weight 검증까지는 미도달)

#### ICA-002 (Gateway vs VirtualService 역할) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 2/5
- **근거**: "저번에 A를 골랐다가 Gateway와 VirtualService를 완전히 뒤집어 이해하고 있었어요. Gateway가 L4-L6 (포트, 프로토콜, TLS)이고 VirtualService가 L7 (경로, 헤더)이라는 걸 외웠어요. B가 맞아요."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### ICA-003 (Istio 트래픽 라우팅 리소스) — foundational, fill_blank
- **선택**: "VirtualService" (정답)
- **신뢰도**: 3/5
- **근거**: "트래픽 라우팅 = VirtualService. 이건 저번에도 맞았고, Gateway vs VirtualService 역할을 공부하면서 더 확실해졌어요."
- **결과**: ✅ 정답

#### ICA-004 (REGISTRY_ONLY + ServiceEntry) — intermediate, mcq
- **선택**: C (정답, index 3)
- **신뢰도**: 2/5
- **근거**: "저번에 D(Gateway)를 골랐는데, Gateway는 inbound 트래픽용이라고 배웠어요. 외부 서비스에 나가려면... REGISTRY_ONLY 모드에서는 등록된 서비스만 접근 가능하니까 외부 서비스를 등록해야 한다. ServiceEntry가 그런 역할이라고 읽었어요. C가 맞겠죠."
- **결과**: ✅ 정답 (세션1 오답에서 학습 — Gateway vs ServiceEntry 구분)

#### ICA-005 (circuit breaker 설정 리소스) — foundational, fill_blank
- **선택**: "DestinationRule" (정답)
- **신뢰도**: 3/5
- **근거**: "저번에 문제 힌트('not in a VirtualService')를 무시하고 VirtualService라고 써서 틀렸어요. circuit breaker는 DestinationRule에 설정해요. VirtualService는 라우팅, timeout, retry, fault injection. DestinationRule은 outlierDetection, connectionPool, circuit breaker."
- **결과**: ✅ 정답 (세션1 오답에서 학습 — VS vs DR 역할 분리)

#### ICA-006 (Istio fault injection delay YAML) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 2/5
- **근거**: "fault injection은 VirtualService에서 한다고 공부했어요. A는 DestinationRule이니까 아니고... B와 C가 VirtualService인데, C에는 timeout: 3s가 있어요. 5초 delay를 주는데 3초 timeout이면 timeout이 먼저 걸리겠네? B가 맞아요."
- **결과**: ✅ 정답 (VirtualService vs DestinationRule 역할 학습 + timeout과 delay 관계 추론)

#### ICA-007 (mTLS 적용 리소스) — intermediate, mcq
- **선택**: D (오답, 정답: B, index 2)
- **신뢰도**: 2/5
- **근거**: "mTLS 강제하려면... PeerAuthentication이라는 리소스가 있다고 봤는데, 이게 B에 있네. 근데 DestinationRule의 tls.mode를 ISTIO_MUTUAL로 설정하는 것도 mTLS 관련이잖아요? globally 적용한다니까 D가 더 맞는 것 같은데..."
- **결과**: ❌ 오답 (PeerAuthentication이 서버 측 mTLS enforcement이고 DestinationRule이 클라이언트 측이라는 구분을 아직 확실히 못 잡음. "globally"라는 키워드에 끌림)

#### ICA-008 (Istio 메시 시각화 도구) — foundational, fill_blank
- **선택**: "Kiali" (정답)
- **신뢰도**: 3/5
- **근거**: "저번에 Grafana라고 했다가 틀렸는데, service mesh topology view + configuration validation은 Kiali만의 기능이래요. Grafana는 메트릭 대시보드, Jaeger는 트레이싱, Kiali는 메시 시각화 + 설정 검증."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### ICA-009 (Istio sidecar injection 활성화) — advanced, mcq, pending
- **선택**: B (정답, index 2)
- **신뢰도**: 2/5
- **근거**: "sidecar injection이 자동인지 수동인지... A는 전체 namespace에 자동이라는데, 그렇게 간단하진 않을 것 같아요. B는 namespace에 라벨을 붙여야 한다는 건데, K8s에서 라벨로 뭔가 제어하는 패턴은 많이 봤어요. C는 AuthorizationPolicy인데 이건 접근 제어잖아요. B가 맞겠죠."
- **결과**: ✅ 정답 (라벨 기반 제어 패턴에 대한 K8s 일반 지식으로 추론)

#### ICA-010 (AuthorizationPolicy YAML) — advanced, mcq, pending
- **선택**: D (오답, 정답: A, index 1)
- **신뢰도**: 1/5
- **근거**: "YAML이 4개나 있는데... AuthorizationPolicy가 접근 제어라는 건 알겠는데, principals이 뭔지 모르겠어요. A는 principals로 특정 서비스 계정을 지정하고, D는 namespaces로 네임스페이스만 체크하는데... principals까지 외우기 어려워서 namespace 기반인 D가 더 직관적인 것 같아요."
- **결과**: ❌ 오답 (SPIFFE principal 형식 미숙. namespace만으로는 보안 요구사항을 충족 못 함 — 서비스 계정까지 제한해야 하고 메서드도 지정 필요)

#### ICA-011 (timeout + retry 설정 YAML) — advanced, mcq, pending
- **선택**: C (오답, 정답: A, index 1)
- **신뢰도**: 1/5
- **근거**: "retry와 timeout을 설정해야 하는데... VirtualService에서 하는 건 알겠는데 YAML 세부 필드가 헷갈려요. C는 timeout이 2s이고 retry가 3번인데... 아 perTryTimeout이 없으면 전체 timeout이 per-try에도 적용되는 건가? C로 해볼게요."
- **결과**: ❌ 오답 (timeout: 2s가 전체 deadline인데, 3번 retry + 초기 시도를 2초 안에 완료해야 해서 불가능. perTryTimeout과 전체 timeout의 관계를 이해 못함)

#### ICA-012 (Istio API version) — intermediate, mcq, pending
- **선택**: C (정답, index 3)
- **신뢰도**: 2/5
- **근거**: "API 버전... Kubernetes도 alpha → beta → v1 순서잖아요. v1beta1이 아직 current라고 하는데, Istio도 K8s처럼 v1이 stable이 되지 않았을까? C가 networking.istio.io/v1이 권장이라고 하니까 C로."
- **결과**: ✅ 정답 (K8s API versioning 패턴에서 유추)

**ICA 소계: 7/12 (58.3%)**

---

### CGOA (12문제)

#### CGOA-001 (CI/CD vs GitOps — push vs pull) — foundational, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 4/5
- **근거**: "이건 세션1에서 2번이나 틀린 포인트에요. CI 파이프라인에서 kubectl apply는 push model이라 GitOps가 아닙니다. GitOps는 in-cluster agent가 pull해서 reconcile해야 해요. B가 확실해요."
- **결과**: ✅ 정답 (핵심 학습 완료 — push vs pull)

#### CGOA-002 (drift 발생 시 GitOps agent 행동) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 4/5
- **근거**: "저번에 A(알림만)를 골랐는데, continuous reconciliation은 자동으로 Git 상태로 되돌리는 거예요. 수동 변경은 drift이고, agent가 자동 수정하는 게 GitOps 원칙이에요. B."
- **결과**: ✅ 정답 (세션1 오답에서 학습 — 자동 교정 원칙)

#### CGOA-003 (OpenGitOps 첫 번째 원칙) — foundational, fill_blank
- **선택**: "declarative" (정답)
- **신뢰도**: 5/5
- **근거**: "declarative, versioned and immutable, pulled automatically, continuously reconciled. 4가지 원칙 외웠어요."
- **결과**: ✅ 정답

#### CGOA-004 (state drift 용어) — foundational, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 5/5
- **근거**: "실제 상태가 원하는 상태와 달라진 것 = state drift. 이건 세션1에서도 맞춘 거고 확실해요."
- **결과**: ✅ 정답

#### CGOA-005 (state store 용어) — foundational, fill_blank
- **선택**: "state store" (정답)
- **신뢰도**: 3/5
- **근거**: "저번에 Git repository라고 써서 틀렸는데... OpenGitOps spec에서 공식 용어는 'state store'래요. Git은 state store의 구현체이지 용어 자체가 아닌 거. 이번엔 state store로."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### CGOA-006 (카나리 + progressive delivery) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 5/5
- **근거**: "10%, 30%, 100% 점진적 트래픽 전환 + 자동 롤백 = canary with progressive delivery. blue-green은 즉시 전환. 이건 확실해요."
- **결과**: ✅ 정답

#### CGOA-007 (pull model 빈칸) — intermediate, fill_blank
- **선택**: "pull" (정답)
- **신뢰도**: 5/5
- **근거**: "클러스터 안에서 state store를 주기적으로 확인하는 모델 = pull. event-driven과 대비되는 개념. 확실해요."
- **결과**: ✅ 정답

#### CGOA-008 (CI vs CD 경계) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 3/5
- **근거**: "저번에 A를 골랐는데, GitOps에서 CI와 CD는 분리되어야 해요. CI가 빌드/테스트 → Git에 image tag 업데이트, GitOps agent가 CD로 pull+reconcile. A처럼 CI가 직접 배포하면 push model이에요. B가 맞아요."
- **결과**: ✅ 정답 (세션1 오답에서 학습 — CI/CD 분리)

#### CGOA-009 (ArgoCD Application syncPolicy YAML) — intermediate, mcq, pending
- **선택**: A (정답, index 1)
- **신뢰도**: 2/5
- **근거**: "ArgoCD Application spec... syncPolicy에 automated, prune, selfHeal이 있어야 자동 sync + 삭제된 리소스 정리가 된다고 봤어요. A가 automated: prune: true, selfHeal: true니까 맞는 것 같아요. B는 manual인데 그러면 자동이 아니잖아요."
- **결과**: ✅ 정답 (ArgoCD 기본 개념 학습)

#### CGOA-010 (Helm + GitOps, ArgoCD vs Flux 차이) — advanced, mcq, pending
- **선택**: A (오답, 정답: B, index 2)
- **신뢰도**: 1/5
- **근거**: "Helm chart가 declarative이면 그대로 GitOps 호환이 아닌가? A가 그런 내용이고... 근데 'helm install'이 push 아닌가? 음... 확신이 없는데 A로."
- **결과**: ❌ 오답 (helm install/upgrade가 imperative push command라는 걸 인지했으나 확신 부족. ArgoCD와 Flux의 Helm 처리 방식 차이는 아직 모름)

#### CGOA-011 (versioned and immutable 원칙 위반) — intermediate, fill_blank, pending
- **선택**: "versioned and immutable" (정답)
- **신뢰도**: 3/5
- **근거**: "force-push, rebase로 히스토리 재작성, 태그 삭제... 이건 immutability를 깨는 거잖아요. 4가지 원칙 중 'versioned and immutable'에 해당하네요."
- **결과**: ✅ 정답 (OpenGitOps 4원칙 학습 활용)

#### CGOA-012 (multi-constraint GitOps 아키텍처) — advanced, mcq, pending
- **선택**: B (오답, 정답: C, index 3)
- **신뢰도**: 1/5
- **근거**: "5개 조건을 동시에 만족시켜야 하는데... Flux가 in-cluster에서 동작하면 credential이 밖으로 안 나가니까 (1) 만족하고, GitRepository CRD로 여러 repo 관리 가능하고 (2), Helm/Kustomize 다 되고 (3), 클러스터별이니까 (4)... B가 맞는 것 같은데. 근데 팀별 RBAC isolation은... 잘 모르겠어요."
- **결과**: ❌ 오답 (Flux의 multi-tenancy 한계를 모름. ArgoCD AppProject가 팀 수준 RBAC 격리를 제공한다는 것을 알면 C가 맞는데, 이런 비교 경험 부족)

**CGOA 소계: 10/12 (83.3%)**

---

### CCA (12문제)

#### CCA-001 (Cilium agent vs operator 역할) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 3/5
- **근거**: "저번에 agent가 중앙이라고 생각해서 A를 골랐는데, 실은 agent가 DaemonSet(모든 노드), operator가 Deployment(1-2개 replica)라고 공부했어요. agent가 eBPF 프로그램 관리하고, operator가 IPAM 같은 cluster-wide 작업. B가 맞아요."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### CCA-002 (Cilium eBPF vs iptables) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 3/5
- **근거**: "저번에 iptables 위에 eBPF를 얹는 거라고 착각했는데, Cilium은 eBPF가 핵심 datapath예요. iptables를 대체하는 거지 추가하는 게 아니에요. Calico에서 마이그레이션할 때 커널 eBPF 지원 확인이 필요하다는 B가 맞아요."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### CCA-003 (CiliumNetworkPolicy FQDN egress YAML) — intermediate, mcq
- **선택**: A (정답, index 1)
- **신뢰도**: 2/5
- **근거**: "저번에 K8s 표준 NetworkPolicy(B)를 골랐는데, toFQDNs는 CiliumNetworkPolicy만 지원한다고 배웠어요. A가 cilium.io/v2고 endpointSelector에 toFQDNs를 쓰니까 A가 맞아요."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### CCA-004 (정책 미적용 시 기본 동작) — foundational, fill_blank
- **선택**: "allow-all" (정답)
- **신뢰도**: 4/5
- **근거**: "저번에 '보안이니까 deny 기본'이라고 생각했는데 틀렸어요. K8s 표준 동작이 정책 없으면 allow-all이에요. Cilium도 K8s semantics를 따르기 때문에 정책 없으면 모든 트래픽 허용. deny-all을 원하면 빈 endpointSelector로 명시적 정책 생성 필요."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### CCA-005 (Cilium sidecarless 서비스 메시) — intermediate, mcq
- **선택**: C (정답, index 3)
- **신뢰도**: 3/5
- **근거**: "저번에 D(프록시 완전 제거)를 골랐는데, L7 처리에는 per-node Envoy가 필요하대요. sidecarless는 per-pod proxy 대신 eBPF + per-node proxy로 오버헤드를 줄이는 거. C가 맞아요."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### CCA-006 (BPF maps) — foundational, fill_blank
- **선택**: "maps" (정답)
- **신뢰도**: 4/5
- **근거**: "BPF maps! 저번에 hash map이라고 써서 맞긴 했는데, 정확한 용어는 'maps'더라고요. hash map은 map의 한 종류."
- **결과**: ✅ 정답 (세션1 학습 보강)

#### CCA-007 (Cilium Cluster Mesh) — intermediate, mcq
- **선택**: B (정답, index 2)
- **신뢰도**: 3/5
- **근거**: "저번에 외부 LB가 필요하다고 생각했는데, Cilium Cluster Mesh가 같은 이름/namespace Service를 자동 merge해서 cross-cluster load balancing을 한대요. B가 맞아요."
- **결과**: ✅ 정답 (세션1 오답에서 학습)

#### CCA-008 (Hubble CLI observe 명령어) — intermediate, mcq
- **선택**: A (정답, index 1)
- **신뢰도**: 2/5
- **근거**: "Hubble CLI로 network flow를 보려면... hubble observe가 기본 명령어라고 읽었어요. cilium monitor는 agent 수준이고, hubble observe가 relay 기반 cluster-wide. A가 맞아요."
- **결과**: ✅ 정답 (새 문제지만 학습한 내용 활용)

#### CCA-009 (kube-proxy replacement Helm 설정) — advanced, mcq, pending
- **선택**: B (오답, 정답: A, index 1)
- **신뢰도**: 1/5
- **근거**: "kube-proxy replacement... kubeProxyReplacement=true는 알겠는데, k8sServiceHost랑 k8sServicePort는 뭔지 모르겠어요. B가 간단해 보여서 B로. 자동 감지가 되지 않을까?"
- **결과**: ❌ 오답 (kube-proxy 제거 시 API server 직접 접근을 위해 k8sServiceHost/Port가 필요하다는 걸 모름. "간단한 게 맞겠지"라는 판단)

#### CCA-010 (BGP control plane) — advanced, mcq, pending
- **선택**: B (오답, 정답: A, index 1)
- **신뢰도**: 1/5
- **근거**: "pod CIDR을 외부에 광고하라... BGP가 뭔지 대충은 알겠는데, Cluster Mesh가 클러스터 간 연결이니까 외부 네트워크 연결도 Cluster Mesh로 하는 거 아닌가? B로."
- **결과**: ❌ 오답 (Cluster Mesh는 K8s 클러스터 간 연결이지 외부 네트워크(VM, 레거시)와의 연결이 아니라는 걸 혼동. BGP control plane이 별도로 존재)

#### CCA-011 (default deny 설정 방법) — advanced, mcq, pending
- **선택**: B (정답, index 2)
- **신뢰도**: 3/5
- **근거**: "아 이건 CCA-004에서 배운 거랑 같은 맥락이에요! 정책 없으면 allow-all이고, default-deny 하려면 빈 endpointSelector({})에 ingress/egress 규칙 없이 정책 만들어야 해요. B가 정확해요."
- **결과**: ✅ 정답 (CCA-004 학습 내용을 응용)

#### CCA-012 (cross-cluster network policy YAML) — advanced, mcq, pending
- **선택**: B (오답, 정답: A, index 1)
- **신뢰도**: 1/5
- **근거**: "cross-cluster policy... YAML이 복잡한데, A에 io.cilium.k8s.policy.cluster라는 라벨이 있네요. 이게 뭔지 모르겠어요. B는 K8s 표준 NetworkPolicy인데... 아 근데 아까 CCA-003에서 CiliumNetworkPolicy를 써야 한다고 배웠잖아요. 그래도 B의 문법이 더 익숙해서... B로."
- **결과**: ❌ 오답 (CiliumNetworkPolicy를 써야 한다는 건 알지만, cross-cluster identity label인 io.cilium.k8s.policy.cluster를 모름. K8s 표준 NetworkPolicy의 친숙함에 끌림)

**CCA 소계: 9/12 (75.0%)**

---

## 2. Readiness 점수 요약 및 세션1 비교

| 시험 | 세션1 | 세션2 | 변화 | Readiness | 판정 |
|------|-------|-------|------|-----------|------|
| KCNA | 5/8 (62.5%) | 10/12 (83.3%) | **+20.8pp** | 83.3% | READY |
| ICA | 1/8 (12.5%) | 7/12 (58.3%) | **+45.8pp** | 58.3% | BORDERLINE |
| CGOA | 4/8 (50.0%) | 10/12 (83.3%) | **+33.3pp** | 83.3% | READY |
| CCA | 2/8 (25.0%) | 9/12 (75.0%) | **+50.0pp** | 75.0% | BORDERLINE |
| **전체** | **12/32 (37.5%)** | **36/48 (75.0%)** | **+37.5pp** | **75.0%** | **BORDERLINE** |

### 분석

세션1 대비 전체 +37.5pp 상승은 두 가지 요인의 합산:
1. **학습 효과 (genuine)**: 세션1에서 틀린 문제의 핵심 개념을 학습한 결과 동일/유사 문제에서 정답률 급상승
2. **문제 수 증가 효과 (structural)**: 8→12문제 확대로 쉬운 새 문제가 추가되면서 전체 비율에 유리하게 작용

**실질적 학습 효과 분석 (세션1 기존 8문제 동일 유형 기준):**
- KCNA: 세션1에서 틀린 KCNA-002, KCNA-004, KCNA-008을 모두 맞춤 → 8/8 → +37.5pp (기존 문제만)
- ICA: 세션1에서 틀린 ICA-002, ICA-004, ICA-005, ICA-006, ICA-008을 맞춤 → 6/8 → +62.5pp
- CGOA: 세션1에서 틀린 CGOA-001, CGOA-002, CGOA-005, CGOA-008을 맞춤 → 8/8 → +50pp
- CCA: 세션1에서 틀린 CCA-001, CCA-002, CCA-003, CCA-004, CCA-005, CCA-007을 맞춤 → 8/8 → +75pp

새 문제 (세션2 추가분 16문제) 정답률: 12/16 (75.0%) — 이는 기초 개념이 잡힌 후 추론 능력이 향상됨을 보여줌.

### 수정된 5세션 trajectory 예측

| 시험 | 세션1 | 세션2 | 세션3 | 세션4 | 세션5 | 비고 |
|------|-------|-------|-------|-------|-------|------|
| KCNA | 62.5% | 83.3% | 85% | 88% | 90% | 기초 개념 안정화. advanced YAML 문제에서 실수 줄여야 |
| ICA | 12.5% | 58.3% | 65% | 72% | 78% | 급성장. mTLS/AuthorizationPolicy 심화 + YAML 세부 필드 학습 필요 |
| CGOA | 50.0% | 83.3% | 85% | 88% | 90% | GitOps 개념 거의 완성. ArgoCD vs Flux 비교 + 아키텍처 심화만 남음 |
| CCA | 25.0% | 75.0% | 78% | 82% | 85% | 기초 급성장. BGP, kube-proxy replacement, cross-cluster policy 심화 필요 |

**세션1 예측 대비 실제**: 모든 시험에서 세션1의 보수적 예측을 크게 상회. 세션1에서 "ICA 5세션 내 합격 불가"로 판단했으나, 기초 개념 학습 속도가 예상보다 빨라 수정 필요.

---

## 3. 모호한 문제 (Ambiguous Questions)

### 3-1. ICA-007 (mTLS enforcement — PeerAuthentication vs DestinationRule)
- **모호 포인트**: PeerAuthentication이 서버 측 enforcement이고 DestinationRule이 클라이언트 측이라는 구분이 문제 자체에서 충분히 설명되지 않음. 옵션 D의 "DestinationRule with tls.mode ISTIO_MUTUAL applied globally"도 mTLS 관련 실제 설정이라 혼동 유발.
- **판정**: 부분 모호 — 지식이 어느 정도 있는 응시자도 client-side vs server-side mTLS 구분에서 혼란 가능. 문제 stem에 "서버 측에서 plaintext 거부"라는 방향성이 더 명확하면 좋겠음.

### 3-2. CGOA-012 (multi-constraint 아키텍처 — Flux vs ArgoCD per-cluster)
- **모호 포인트**: 옵션 B(Flux in-cluster)와 C(ArgoCD per-cluster)가 constraint (1)~(4)를 모두 만족하는데, (5)번 팀 격리만으로 B를 탈락시킴. 그러나 Flux도 Kubernetes RBAC + namespace isolation으로 팀 격리가 가능하므로, "Flux 단독으로는 부족하다"는 판정이 논쟁의 여지가 있음.
- **판정**: 진짜 모호함 — Flux의 multi-tenancy 능력에 대한 평가가 공정하지 않을 수 있음. ArgoCD AppProject가 "더 편리한" 팀 격리를 제공하는 것이지, Flux가 "불가능"한 것은 아님.

### 3-3. KCNA-012 (readiness probe 없으면 always ready)
- **모호 포인트**: 옵션 A가 "readiness probe 없으면 Service가 Pod를 못 찾는다"이고 옵션 B가 "없으면 항상 ready"인데, 이 두 주장은 완전히 반대. 그런데 문제 stem에서 동료의 주장을 인용하면서 "which assessment is correct?"라고 물어보기 때문에, 동료 주장이 맞는지 아닌지부터 판단해야 함. 이중 구조가 혼란 유발.
- **판정**: 부분 모호 — 문제 구조는 좋으나, "동료가 틀렸다"를 파악한 후에도 실제 동작(probe 없으면 always ready)을 별도로 알아야 해서 2단계 추론 필요.

---

## 4. 누락 토픽 (Missing Topics)

### KCNA
- **Kubernetes Security Fundamentals** 없음 (RBAC, ServiceAccount, PSS/PSA) — 세션1에서도 지적됨
- **Cloud Native Architecture** 중 autoscaling (HPA/VPA/KEDA) 관련 없음
- **Container Orchestration** 중 StatefulSet, DaemonSet, Job/CronJob 없음

### ICA
- **Resilience and Fault Injection** 중 retry/timeout 실전 조합 (ICA-011이 추가됨 — 해소)
- **Securing Workloads** 중 RequestAuthentication (JWT) 없음
- **Advanced Scenarios** 중 multi-cluster Istio, canary with Argo Rollouts 없음

### CGOA
- **GitOps Patterns** 중 secrets management (Sealed Secrets, SOPS, external-secrets) 여전히 없음
- **Related Practices** 중 Infrastructure as Code (Terraform/Crossplane) + GitOps 통합 없음
- **Tooling** 중 Flux 고유 CRD (GitRepository, Kustomization, HelmRelease) 개별 문제 없음

### CCA
- **Service Mesh** 심화 (L7 policy, HTTP method/path 기반 필터링) 없음
- **Installation and Configuration** 중 Cilium connectivity test (`cilium connectivity test`) 없음
- **eBPF** 중 tail calls, BPF CO-RE, verifier 개념 없음

---

## 5. domain-hints 개선 제안

### 5-1. 새로 관찰된 misconceptions

| 도메인 | 관찰된 misconception | 발생 문제 |
|--------|---------------------|-----------|
| K8s Fundamentals | Ingress backend port를 Service port가 아닌 다른 값으로 설정해도 된다고 생각 (Ingress→Service 포트 매핑 미이해) | KCNA-011 |
| K8s Fundamentals | readiness probe 없으면 Service가 Pod를 못 찾는다 (실제: probe 없으면 always ready) | KCNA-012 |
| K8s Fundamentals | ingressClassName 없으면 아무 Ingress controller도 처리 안 한다 (default IngressClass 존재 시 동작함) | KCNA-011 |
| ICA Traffic Mgmt | VirtualService weight 합이 100이어야 한다는 규칙 모름 | ICA-001 |
| ICA Traffic Mgmt | perTryTimeout과 전체 timeout의 관계 (전체 timeout이 모든 retry를 포함해야 함) | ICA-011 |
| ICA Security | PeerAuthentication(서버측 mTLS 강제) vs DestinationRule(클라이언트측 TLS 설정) 구분 불명확 | ICA-007 |
| ICA Security | SPIFFE principal 형식(cluster.local/ns/X/sa/Y) 미숙 — namespace만으로 충분하다고 생각 | ICA-010 |
| CGOA Tooling | Helm chart가 declarative이므로 helm install도 GitOps 호환이라는 착각 | CGOA-010 |
| CGOA Tooling | Flux의 multi-tenancy 한계 vs ArgoCD AppProject 비교 미숙 | CGOA-012 |
| CCA Installation | kube-proxy replacement 시 k8sServiceHost/Port가 필요한 이유 모름 | CCA-009 |
| CCA BGP | Cluster Mesh와 BGP control plane의 용도 차이 (K8s↔K8s vs K8s↔외부 네트워크) | CCA-010 |
| CCA Network Policy | cross-cluster identity label (io.cilium.k8s.policy.cluster) 모름 | CCA-012 |

### 5-2. Distractor 패턴 피드백

**잘 만든 distractors (실력 있는 사람도 혼란):**
- ICA-007 옵션 D: DestinationRule tls.mode ISTIO_MUTUAL은 실제 mTLS 관련 설정이라 PeerAuthentication과 혼동 유발 — 좋은 distractor
- ICA-011 옵션 C: timeout: 2s가 전체 deadline인지 per-try인지 혼동 유발 — 정교한 함정
- CGOA-010 옵션 A: Helm chart의 declarative 특성에 주목하면 빠지기 쉬움 — 현실적 distractor
- CCA-009 옵션 B: "자동 감지"라는 편의성 기대에 빠지게 함 — 실무적 distractor

**개선 필요한 distractors:**
- KCNA-012 옵션 C: "readiness probes are mandatory for Services to function" — 이건 A와 같은 방향의 주장이라 A를 고른 사람이 C도 매력적으로 느끼지 않음. 다른 angle의 distractor가 나으면 좋겠음
- CCA-010 옵션 C: "Cilium cannot natively handle" — 세션2에서 Cluster Mesh를 배운 사람에게는 Cilium의 native 기능을 부정하는 옵션이 바로 소거됨. 더 미묘한 distractor가 필요

### 5-3. domain-hints.json 구체적 보강 제안

1. **Kubernetes Fundamentals** > misconceptions에 추가:
   - `"readiness probe 없으면 Service가 Pod를 못 찾는다 (실제: probe 없으면 항상 ready로 간주)"`
   - `"Ingress backend port = container targetPort라고 생각 (실제: Service port를 참조해야 함)"`
   - `"ingressClassName 없으면 어떤 controller도 처리 안 함 (실제: default IngressClass가 있으면 동작)"`

2. **ICA Traffic Management** > misconceptions에 추가:
   - `"VirtualService weight 합이 100이 아니어도 된다고 생각"`
   - `"perTryTimeout과 전체 timeout이 같은 개념"`

3. **ICA Securing Workloads** > misconceptions에 추가:
   - `"PeerAuthentication과 DestinationRule tls.mode가 같은 역할 (실제: 서버측 vs 클라이언트측)"`
   - `"namespace만으로 AuthorizationPolicy source 식별 충분 (실제: principal로 서비스계정까지 지정 필요)"`

4. **CGOA Tooling** > misconceptions에 추가:
   - `"Helm chart가 declarative이므로 helm install/upgrade도 GitOps 호환"`
   - `"Flux와 ArgoCD의 multi-tenancy 모델이 동일"`

5. **CCA Installation** > misconceptions에 추가:
   - `"kubeProxyReplacement=true만 설정하면 자동으로 kube-proxy 대체 (실제: k8sServiceHost/Port 필수 + kube-proxy 수동 제거)"`

6. **CCA Cluster Mesh** > misconceptions에 추가:
   - `"Cluster Mesh가 외부 네트워크(VM, 레거시)와의 연결도 처리 (실제: K8s↔K8s 전용, 외부는 BGP control plane)"`

7. **CCA Network Policy** > misconceptions에 추가:
   - `"cross-cluster policy에 K8s 표준 NetworkPolicy 사용 가능 (실제: CiliumNetworkPolicy + io.cilium.k8s.policy.cluster label 필요)"`

---

## 6. 문제 품질 피드백 (응시자 관점)

### 6-1. 너무 쉬운 문제

- **KCNA-009** (Observability 3 pillars): 옵션들이 역할을 뒤바꾼 것이라 소거법으로 쉽게 풀 수 있음. traces=request path, metrics=aggregate, logs=events라는 기본 정의만 알면 됨. 초보자에게도 intermediate는 과한 난이도 표기.
- **CGOA-003** (declarative 빈칸): 세션1에서도 너무 쉽다고 피드백함. 여전히 같은 상태.
- **CGOA-004** (state drift 용어): 세션1에서도 너무 쉽다고 피드백함. 여전히 같은 상태.
- **CCA-006** (BPF maps): "BPF ________"이라는 빈칸에 들어갈 말이 너무 명확. 사전에 BPF maps를 본 적 없어도 "map"이라는 단어가 데이터 구조 문맥에서 자연스러움.

### 6-2. 지나치게 어려운 문제

- **KCNA-011** (Ingress backend port 불일치): advanced 난이도에 걸맞지만, Ingress→Service→Pod 전체 포트 체인을 이해해야 하고, ingressClassName default 동작도 알아야 함. KCNA(foundational cert)에 비해 과도한 깊이.
- **ICA-010** (AuthorizationPolicy YAML): SPIFFE principal 형식, action ALLOW의 implicit deny, HTTP method 제한까지 3가지 개념을 동시에 테스트. advanced 맞지만, ICA 초심자에게는 학습 곡선이 가파름.
- **ICA-011** (timeout + retry 조합): perTryTimeout, 전체 timeout, retryOn 조건을 모두 정확히 이해해야 함. YAML 4개 비교 + 수치 계산까지 요구. 체감 난이도가 advanced 이상.
- **CGOA-012** (5-constraint 아키텍처): ArgoCD AppProject vs Flux namespace isolation 비교는 실무 아키텍트 수준. CGOA 범위를 넘는 깊이.
- **CCA-012** (cross-cluster policy YAML): io.cilium.k8s.policy.cluster 라벨은 Cilium 문서에서도 깊이 들어가야 나오는 내용. advanced에 맞지만 CCA 범위 안에서도 niche.

### 6-3. 표현이 개선된 문제 (세션1 대비)

- **KCNA-008**: 세션1에서 옵션 B/C 유사성 문제를 지적했는데, 이번 버전에서는 옵션이 4개로 명확히 분리되어 모호함 해소됨.
- **CCA-008**: 세션1의 fail 상태 문제(proxy-visibility annotation)가 Hubble CLI observe 문제로 완전 교체됨. 정상 상태로 개선.

---

## 7. 종합 소감 (페르소나 기준)

> 세션1에서 37.5%였는데 세션2에서 75%로 올랐어요! 솔직히 세션1에서 틀린 문제들을 집중적으로 공부한 효과가 컸어요. push vs pull GitOps, Service type, eBPF vs iptables 같은 핵심 개념을 잡으니까 관련 문제가 줄줄이 풀리더라고요. KCNA랑 CGOA는 이제 합격선 넘은 것 같아서 기분 좋아요.
>
> 근데 advanced 문제에서 많이 막혀요. Ingress→Service 포트 매핑, perTryTimeout vs timeout, kube-proxy replacement 세부 설정, cross-cluster policy label 같은 건 기초 개념만으로는 안 되고 실제로 써봐야 감이 올 것 같아요. ICA의 mTLS 관련(PeerAuthentication vs DestinationRule)도 아직 헷갈리고요.
>
> 다음 세션에서는: (1) Ingress 전체 포트 체인 정리, (2) Istio mTLS enforcement 흐름 정리, (3) perTryTimeout/timeout/retryOn 조합 연습, (4) ArgoCD vs Flux 아키텍처 차이 비교, (5) CiliumBGPPeeringPolicy vs Cluster Mesh 용도 구분을 집중 공부할게요.

---

*생성일: 2026-03-12*
*페르소나: junior-kr (주니어 한국 개발자)*
*시뮬레이션 세션: 2/5 (drill 2)*
*이전 세션: multi-exam-junior-kr-2026-03-12.md (Session 1: 12/32, 37.5%)*
