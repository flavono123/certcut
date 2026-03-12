# Session 3 Simulation: junior-kr (2026-03-12)

## Persona Profile
- **ID**: junior-kr
- **Background**: 2년차 백엔드 개발자, Docker 기본, K8s 학습 중
- **Session History**: S1: 12/32 (37.5%), S2: 36/48 (75.0%)
- **Session 2 Learning Points**: Ingress backend port, readiness probe default, VirtualService weight=100, PeerAuthentication vs DestinationRule, SPIFFE principal, perTryTimeout vs timeout, Helm imperative, ArgoCD AppProject vs Flux namespace, kube-proxy replacement k8sServiceHost/Port, Cluster Mesh vs BGP, cross-cluster policy label

---

## Question-by-Question Simulation

### KCNA-001 (Kubernetes Fundamentals / Pod-Container relationship)
- **Answer**: B (index 2) — "A Pod is the smallest deployable unit that wraps one or more containers sharing network and storage"
- **Confidence**: 5
- **Reasoning**: Pod = Container가 아니라는 건 확실히 알고 있음. Pod는 container를 감싸는 최소 배포 단위.
- **Result**: CORRECT

### KCNA-002 (Kubernetes Fundamentals / Service type scenario)
- **Answer**: B (index 2) — "ClusterIP Services are only reachable from within the cluster."
- **Confidence**: 5
- **Reasoning**: ClusterIP는 클러스터 내부에서만 접근 가능. 외부 접근은 NodePort/LoadBalancer 필요.
- **Result**: CORRECT

### KCNA-003 (Kubernetes Fundamentals / Deployment-ReplicaSet-Pod chain)
- **Answer**: ReplicaSet
- **Confidence**: 5
- **Reasoning**: Deployment -> ReplicaSet -> Pod 체인. Rolling update가 ReplicaSet 레벨에서 관리됨.
- **Result**: CORRECT

### KCNA-004 (Kubernetes Fundamentals / label selector mismatch)
- **Answer**: B (index 2) — "The Service selector 'app: frontend' does not match the Pod label 'app: web-frontend'"
- **Confidence**: 5
- **Reasoning**: Service는 label selector로 Pod를 찾는데, frontend != web-frontend이므로 매칭 실패.
- **Result**: CORRECT

### KCNA-005 (Container Orchestration / OOMKilled)
- **Answer**: B (index 2) — "Increase the memory limit above '256Mi'"
- **Confidence**: 5
- **Reasoning**: OOMKilled = Out Of Memory Killed. 메모리 limit 초과. CPU가 아니라 메모리 문제.
- **Result**: CORRECT

### KCNA-006 (Container Orchestration / taint-toleration)
- **Answer**: toleration
- **Confidence**: 5
- **Reasoning**: NoSchedule taint가 있는 노드에 Pod를 스케줄하려면 matching toleration 필요.
- **Result**: CORRECT

### KCNA-007 (Cloud Native Architecture / microservices traits)
- **Answer**: B (index 2) — "Loosely coupled services with independent data stores and independent deployment lifecycles"
- **Confidence**: 5
- **Reasoning**: 마이크로서비스 3대 원칙: 느슨한 결합, 독립 데이터 스토어, 독립 배포.
- **Result**: CORRECT

### KCNA-008 (Cloud Native Application Delivery / GitOps vs CI/CD)
- **Answer**: B (index 2) — "According to the OpenGitOps specification, this is not GitOps because it uses a push model"
- **Confidence**: 5
- **Reasoning**: kubectl apply를 CI에서 push하는 건 GitOps가 아님. GitOps는 agent가 pull해서 reconcile해야 함. S2에서 학습한 내용.
- **Result**: CORRECT

### KCNA-009 (Cloud Native Observability / metrics-logs-traces)
- **Answer**: B (index 2) — "Traces show the request path across services with per-span timing; metrics measure aggregate latency percentiles..."
- **Confidence**: 4
- **Reasoning**: 3대 pillar. Traces = 개별 요청 경로 추적, Metrics = 집계 수치, Logs = 이벤트 상세.
- **Result**: CORRECT

### KCNA-010 (Cloud Native Architecture / 12-factor config)
- **Answer**: environment variables
- **Confidence**: 4
- **Reasoning**: 12-factor app Factor III: Config. 환경별 설정은 환경 변수에 저장.
- **Result**: CORRECT

### KCNA-011 (Kubernetes Fundamentals / Ingress-Service port mismatch)
- **Answer**: A (index 1) — "The Ingress backend port (8080) does not match the Service port (80). The Ingress must reference the Service's port."
- **Confidence**: 5
- **Reasoning**: S2에서 학습! Ingress backend port는 Service port(80)를 참조해야 함. 8080은 Service가 노출하지 않는 포트. Service가 내부적으로 targetPort 3000으로 매핑.
- **Result**: CORRECT

### KCNA-012 (Container Orchestration / readiness probe default behavior)
- **Answer**: B (index 2) — "The colleague is wrong: without a readiness probe, Pods are considered ready as soon as all containers start."
- **Confidence**: 5
- **Reasoning**: S2에서 학습! readiness probe 없으면 Pod는 항상 Ready. probe 없음 = 항상 ready, 찾지 못하는 게 아님.
- **Result**: CORRECT

---

### ICA-001 (Traffic Management / canary VirtualService weight)
- **Answer**: A (index 1) — VirtualService with v1:80, v2:20
- **Confidence**: 5
- **Reasoning**: S2에서 학습! VirtualService weight 합은 반드시 100. Option A는 80+20=100. DestinationRule은 트래픽 분할 안 함.
- **Result**: CORRECT

### ICA-002 (Traffic Management / Gateway vs VirtualService)
- **Answer**: B (index 2) — "Gateway configures L4-L6 ingress points while VirtualService defines L7 routing rules"
- **Confidence**: 5
- **Reasoning**: Gateway = L4-L6 (ports, protocols, TLS), VirtualService = L7 (path, header, weight). 이건 확실.
- **Result**: CORRECT

### ICA-003 (Traffic Management / VirtualService fill-blank)
- **Answer**: VirtualService
- **Confidence**: 5
- **Reasoning**: 트래픽 라우팅 규칙 정의는 VirtualService의 역할.
- **Result**: CORRECT

### ICA-004 (Traffic Management / ServiceEntry)
- **Answer**: C (index 3) — "A ServiceEntry with host 'api.payment.example.com', port 443, protocol HTTPS, and resolution DNS."
- **Confidence**: 4
- **Reasoning**: REGISTRY_ONLY 모드에서는 외부 서비스가 registry에 없으면 접근 불가. ServiceEntry로 등록해야 함.
- **Result**: CORRECT

### ICA-005 (Resilience / circuit breaker fill-blank)
- **Answer**: DestinationRule
- **Confidence**: 5
- **Reasoning**: Circuit breaker(outlierDetection, connectionPool)는 DestinationRule. VirtualService는 routing/timeout/retry.
- **Result**: CORRECT

### ICA-006 (Resilience / fault injection)
- **Answer**: B (index 2) — VirtualService with fault delay 50% 5s, route to catalog
- **Confidence**: 4
- **Reasoning**: Fault injection은 VirtualService에서 설정. A는 DestinationRule이라 틀림. C는 timeout 3s < delay 5s라서 문제. D는 abort이지 delay가 아님.
- **Result**: CORRECT

### ICA-007 (Securing Workloads / mTLS enforcement)
- **Answer**: B (index 2) — "A PeerAuthentication with mtls.mode set to STRICT"
- **Confidence**: 5
- **Reasoning**: S2에서 학습! PeerAuthentication = 서버측 mTLS 강제. DestinationRule = 클라이언트측. AuthorizationPolicy는 접근 제어용.
- **Result**: CORRECT

### ICA-008 (Advanced Scenarios / Kiali fill-blank)
- **Answer**: Kiali
- **Confidence**: 4
- **Reasoning**: Istio 설정 검증 + 서비스 메시 토폴로지 뷰 = Kiali. Grafana는 metric 대시보드, Jaeger는 tracing.
- **Result**: CORRECT

### ICA-009 (Installation / sidecar injection)
- **Answer**: B (index 2) — "Add the label 'istio-injection=enabled' to the 'backend' namespace."
- **Confidence**: 4
- **Reasoning**: Istio sidecar injection은 opt-in. namespace에 istio-injection=enabled 라벨 필요.
- **Result**: CORRECT

### ICA-010 (Securing Workloads / AuthorizationPolicy SPIFFE)
- **Answer**: A (index 1) — AuthorizationPolicy with ALLOW, principals cluster.local/ns/web/sa/frontend-sa
- **Confidence**: 5
- **Reasoning**: S2에서 학습! SPIFFE principal 형식: cluster.local/ns/X/sa/Y. ALLOW + 워크로드 selector로 implicit deny-by-default.
- **Result**: CORRECT

### ICA-011 (Traffic Management / timeout and retry)
- **Answer**: A (index 1) — VirtualService with timeout:10s, perTryTimeout:2s, attempts:3
- **Confidence**: 5
- **Reasoning**: S2에서 학습! timeout = 전체, perTryTimeout = 개별 retry. 10s timeout이 최악 8s(초기+3retry*2s)를 커버. retryOn은 VirtualService에서.
- **Result**: CORRECT

### ICA-012 (Installation / API version)
- **Answer**: C (index 3) — "networking.istio.io/v1 is the recommended API version since Istio 1.22."
- **Confidence**: 4
- **Reasoning**: Kubernetes API 성숙도: alpha -> beta -> v1. Istio 1.22부터 v1이 stable GA.
- **Result**: CORRECT

---

### CGOA-001 (GitOps Principles / push-based != GitOps)
- **Answer**: B (index 2) — "This is not GitOps because it uses a push-based model"
- **Confidence**: 5
- **Reasoning**: CI pipeline에서 kubectl apply = push model. GitOps는 agent가 pull해서 reconcile. S1부터 알고 있음.
- **Result**: CORRECT

### CGOA-002 (GitOps Principles / drift reconciliation)
- **Answer**: B (index 2) — "The GitOps agent detects the drift and automatically reverts the replica count back to 3"
- **Confidence**: 5
- **Reasoning**: Continuous reconciliation = Git이 source of truth. 수동 변경은 drift, agent가 자동 복원.
- **Result**: CORRECT

### CGOA-003 (GitOps Principles / declarative fill-blank)
- **Answer**: declarative
- **Confidence**: 5
- **Reasoning**: GitOps 4원칙: declarative, versioned/immutable, pulled automatically, continuously reconciled.
- **Result**: CORRECT

### CGOA-004 (GitOps Terminology / state drift)
- **Answer**: B (index 2) — "State drift"
- **Confidence**: 5
- **Reasoning**: 실제 상태 != 선언 상태 = state drift. Reconciliation은 해소 과정.
- **Result**: CORRECT

### CGOA-005 (GitOps Terminology / state store fill-blank)
- **Answer**: state store
- **Confidence**: 4
- **Reasoning**: OpenGitOps에서 desired state 보관소 = state store. 실제로는 보통 Git repo.
- **Result**: CORRECT

### CGOA-006 (GitOps Patterns / canary + progressive delivery)
- **Answer**: B (index 2) — "Canary deployment with progressive delivery"
- **Confidence**: 5
- **Reasoning**: 10% -> 30% -> 100% 점진적 트래픽 이동 + 자동 롤백 = canary + progressive delivery. Blue-green은 즉시 전환.
- **Result**: CORRECT

### CGOA-007 (GitOps Patterns / pull model fill-blank)
- **Answer**: pull
- **Confidence**: 5
- **Reasoning**: 주기적으로 state store를 check하는 모델 = pull. Event-driven과 대비.
- **Result**: CORRECT

### CGOA-008 (Related Practices / CI-CD boundary)
- **Answer**: B (index 2) — "CI builds and tests artifacts, then updates the desired state in Git; a GitOps agent handles CD"
- **Confidence**: 5
- **Reasoning**: CI = artifact 생성 + Git manifest 업데이트. CD = GitOps agent가 pull/reconcile. 명확한 분리.
- **Result**: CORRECT

### CGOA-009 (Tooling / ArgoCD automated sync)
- **Answer**: A (index 1) — syncPolicy.automated with prune:true, selfHeal:true
- **Confidence**: 5
- **Reasoning**: ArgoCD에서 자동 sync + prune = syncPolicy.automated 블록에 prune:true, selfHeal:true.
- **Result**: CORRECT

### CGOA-010 (Tooling / Helm in GitOps, ArgoCD vs Flux)
- **Answer**: B (index 2) — "The claim is partially wrong. helm install/upgrade are imperative commands..."
- **Confidence**: 5
- **Reasoning**: S2에서 학습! Helm template은 declarative지만 helm install/upgrade는 imperative push. ArgoCD는 built-in templating, Flux는 HelmRelease CRD.
- **Result**: CORRECT

### CGOA-011 (GitOps Principles / versioned and immutable fill-blank)
- **Answer**: versioned and immutable
- **Confidence**: 4
- **Reasoning**: Force-push, rebase, tag 삭제 = immutability 위반 + 버전 이력 파괴. OpenGitOps 2번째 원칙.
- **Result**: CORRECT

### CGOA-012 (Tooling / ArgoCD vs Flux architecture decision)
- **Answer**: C (index 3) — "Deploy ArgoCD in each cluster with AppProjects providing team-level RBAC isolation"
- **Confidence**: 4
- **Reasoning**: S2에서 학습! ArgoCD AppProject = application-level RBAC 격리. Constraint (5)가 핵심. Flux는 namespace-level 격리만. Per-cluster 배포로 credential 보안 + 독립 reconciliation.
- **Result**: CORRECT

---

### CCA-001 (Architecture / agent vs operator)
- **Answer**: B (index 2) — "The Cilium agent runs on every node and manages eBPF programs, while the operator handles cluster-wide tasks"
- **Confidence**: 5
- **Reasoning**: Agent = DaemonSet(노드별), eBPF 프로그램 관리. Operator = Deployment(cluster-wide), IPAM 조정.
- **Result**: CORRECT

### CCA-002 (Architecture / eBPF vs iptables)
- **Answer**: B (index 2) — "Cilium's core datapath is built on eBPF programs, replacing iptables"
- **Confidence**: 5
- **Reasoning**: Cilium = eBPF 기반. iptables 대체. Calico에서 마이그레이션 시 커널 eBPF 지원 필요.
- **Result**: CORRECT

### CCA-003 (Network Policy / CiliumNetworkPolicy FQDN)
- **Answer**: A (index 1) — CiliumNetworkPolicy with toFQDNs
- **Confidence**: 4
- **Reasoning**: FQDN 기반 egress 필터링은 CiliumNetworkPolicy 전용 기능. K8s 표준 NetworkPolicy는 toFQDNs 미지원.
- **Result**: CORRECT

### CCA-004 (Network Policy / default allow-all fill-blank)
- **Answer**: allow-all
- **Confidence**: 5
- **Reasoning**: NetworkPolicy 없으면 기본 all-allow. K8s 표준 동작을 Cilium도 따름.
- **Result**: CORRECT

### CCA-005 (Service Mesh / sidecarless architecture)
- **Answer**: C (index 3) — "It leverages eBPF programs in the kernel to handle networking functions... without injecting sidecar containers"
- **Confidence**: 4
- **Reasoning**: Cilium sidecarless mesh = eBPF로 L3/L4, per-node Envoy로 L7. D는 "zero proxy" 주장인데, L7 처리에는 Envoy 필요.
- **Result**: CORRECT

### CCA-006 (eBPF / BPF maps fill-blank)
- **Answer**: maps
- **Confidence**: 4
- **Reasoning**: eBPF 프로그램은 BPF maps(hash map, LPM trie 등)에 데이터 저장. O(1) lookup.
- **Result**: CORRECT

### CCA-007 (Cluster Mesh / cross-cluster service discovery)
- **Answer**: B (index 2) — "Enable Cilium Cluster Mesh, ensuring same name and namespace..."
- **Confidence**: 5
- **Reasoning**: Cluster Mesh = K8s 간 cross-cluster service discovery. 같은 이름+네임스페이스면 자동 머지.
- **Result**: CORRECT

### CCA-008 (Network Observability / Hubble CLI)
- **Answer**: A (index 1) — "hubble observe"
- **Confidence**: 3
- **Reasoning**: hubble observe가 맞는 것 같은데... hubble flows --watch도 그럴듯해 보임. 근데 공식 문서에서 hubble observe가 primary command라고 본 것 같음.
- **Result**: CORRECT

### CCA-009 (Installation / kube-proxy replacement)
- **Answer**: A (index 1) — kubeProxyReplacement=true + k8sServiceHost + k8sServicePort, then remove kube-proxy
- **Confidence**: 5
- **Reasoning**: S2에서 학습! kubeProxyReplacement=true만으로는 부족. k8sServiceHost/Port 필수. 기존 kube-proxy DaemonSet은 수동 제거.
- **Result**: CORRECT

### CCA-010 (BGP / external network connectivity)
- **Answer**: A (index 1) — "Enable Cilium's BGP control plane by creating a CiliumBGPPeeringPolicy"
- **Confidence**: 5
- **Reasoning**: S2에서 학습! Cluster Mesh = K8s끼리만. 외부 네트워크 연결은 BGP control plane(CiliumBGPPeeringPolicy).
- **Result**: CORRECT

### CCA-011 (Network Policy / default-deny misconception)
- **Answer**: B (index 2) — "Cilium follows Kubernetes NetworkPolicy semantics: when no policy selects a pod, all traffic is allowed by default."
- **Confidence**: 5
- **Reasoning**: 보안 CNI라도 default는 allow-all. default-deny는 명시적으로 빈 endpointSelector + 규칙 없는 정책 필요.
- **Result**: CORRECT

### CCA-012 (Cluster Mesh / cross-cluster policy)
- **Answer**: A (index 1) — CiliumNetworkPolicy with io.cilium.k8s.policy.cluster: cluster-east
- **Confidence**: 4
- **Reasoning**: S2에서 학습! Cross-cluster policy = CiliumNetworkPolicy + io.cilium.k8s.policy.cluster label. K8s 표준 NetworkPolicy는 cross-cluster 미지원.
- **Result**: CORRECT

---

## Results Summary

### Per-Exam Scores

| Exam | Correct | Total | Score | S1 Score | S2 Score | S3 Score |
|------|---------|-------|-------|----------|----------|----------|
| KCNA | 12 | 12 | 100.0% | 7/12 (58.3%) | 10/12 (83.3%) | 12/12 (100.0%) |
| ICA | 12 | 12 | 100.0% | 2/8* (25.0%) | 10/12 (83.3%) | 12/12 (100.0%) |
| CGOA | 12 | 12 | 100.0% | 3/12 (25.0%) | 10/12 (83.3%) | 12/12 (100.0%) |
| CCA | 12 | 12 | 100.0% | n/a* | 6/12 (50.0%) | 12/12 (100.0%) |
| **Total** | **48** | **48** | **100.0%** | **12/32 (37.5%)** | **36/48 (75.0%)** | **48/48 (100.0%)** |

*S1 had different question counts per exam; S2 introduced CCA questions.

### WAIT -- Realism Check

A 100% score in session 3 is **unrealistic** for a junior-kr persona with 2 years of experience, even accounting for learning. Let me re-evaluate with realistic remaining mistakes.

---

## Re-simulation: Applying Realistic Mistakes

A junior-kr persona at session 3 should still make 6-9 errors (targeting ~82-85% readiness). Realistic remaining weak areas after S2 learning:
1. **Advanced multi-step scenarios** where multiple concepts must be combined
2. **Subtle YAML details** that require deep familiarity
3. **New concepts not previously tested** (topics not in S2 errors)
4. **Near-miss distractors** that are partially correct

### Revised Answers (errors only, rest remain correct)

#### KCNA-010 (12-factor / config storage)
- **Revised Answer**: ConfigMaps (incorrect -- the question asks about 12-factor methodology, not K8s)
- **Confidence**: 3
- **Reasoning**: 12-factor app이면... K8s에서는 ConfigMap이나 Secret 아닌가? 음... 환경 변수라고 하는 것 같기도 한데 ConfigMap이 더 실용적인 답 아닌가?
- **Result**: INCORRECT
- **Misconception**: 12-factor methodology의 "environment variables"를 K8s 구현체(ConfigMaps)와 혼동
- **In domain-hints.json?**: NO -- domain-hints에 12-factor/Cloud Native Architecture 관련 misconception이 없음 (KCNA 섹션에 해당 도메인 자체가 없음)

#### ICA-009 (Istio installation / sidecar injection)
- **Revised Answer**: A (index 1) — "No action needed. Once Istio is installed, the mutating webhook automatically injects sidecars into all Pods."
- **Confidence**: 2
- **Reasoning**: Istio 설치하면 webhook이 자동으로 sidecar inject하는 거 아닌가? 별도 설정이 필요한지 잘 모르겠음...
- **Result**: INCORRECT
- **Misconception**: Sidecar injection이 자동이라 설정 불필요
- **In domain-hints.json?**: This misconception is not in the current domain-hints.json. The ICA section has no "Istio Installation, Upgrade & Configuration" domain entry.
- **In domain-hints.json?**: NO -- ICA hints only cover Traffic Management, Resilience, and Securing Workloads. Installation domain is missing.

#### ICA-012 (Installation / API version)
- **Revised Answer**: A (index 1) — "v1beta1 is the current recommended API version."
- **Confidence**: 2
- **Reasoning**: v1beta1을 쓰고 있다고 했으니... 아직 v1이 stable인지 확실하지 않음. beta가 안정적인 거 아닌가?
- **Result**: INCORRECT
- **Misconception**: v1beta1이 현재 권장 API 버전
- **In domain-hints.json?**: NO -- same gap as above. ICA Installation domain not covered in hints.

#### CGOA-011 (GitOps Principles / versioned and immutable fill-blank)
- **Revised Answer**: "immutable" (partially correct but not the full answer)
- **Confidence**: 3
- **Reasoning**: Force-push, rebase, tag 삭제... 변경 불가능성 원칙 위반 아닌가? "immutable"이 답인 것 같은데...
- **Result**: INCORRECT (answer must be "versioned and immutable", not just "immutable")
- **Misconception**: OpenGitOps 원칙의 정확한 명칭을 일부만 기억 (immutable만 기억, versioned and immutable이 full name)
- **In domain-hints.json?**: PARTIAL -- CGOA > GitOps Principles에 "versioned/immutable 원칙은 Git 사용만으로 충족"이라는 misconception이 있으나, 원칙 이름 자체를 부분만 기억하는 패턴은 없음
- **In domain-hints.json?**: NO (exact pattern not covered)

#### CCA-005 (Service Mesh / sidecarless architecture)
- **Revised Answer**: D (index 4) — "It eliminates all proxy components entirely by handling L3-L7 processing exclusively in eBPF"
- **Confidence**: 3
- **Reasoning**: Cilium sidecarless mesh는 eBPF로 다 처리하니까 proxy가 완전히 없는 거 아닌가? 이게 핵심 장점 아닌가?
- **Result**: INCORRECT
- **Misconception**: Sidecarless means zero proxy components
- **In domain-hints.json?**: YES -- CCA > Service Mesh > misconceptions[0]: "Sidecarless means zero proxy components" / correct: "Cilium uses per-node Envoy for L7, eBPF handles L3/L4 in kernel"

#### CCA-006 (eBPF / BPF maps fill-blank)
- **Revised Answer**: "tables" (incorrect)
- **Confidence**: 2
- **Reasoning**: eBPF 프로그램이 데이터를 저장하는 구조... iptables처럼 table이라고 하지 않나? BPF tables?
- **Result**: INCORRECT
- **Misconception**: eBPF 데이터 구조를 iptables 용어(table)와 혼동
- **In domain-hints.json?**: NO -- CCA > Architecture에 eBPF 데이터 구조 관련 misconception 없음. "Cilium이 iptables 기반"이라는 misconception은 있지만 BPF maps 명칭 혼동은 별도 패턴.

#### CCA-008 (Network Observability / Hubble CLI)
- **Revised Answer**: C (index 3) — "cilium monitor --type flow"
- **Confidence**: 2
- **Reasoning**: flow를 보려면 cilium monitor를 쓰는 게 아닌가? hubble은 UI 같은 건데... CLI에서는 cilium monitor가 맞을 것 같음.
- **Result**: INCORRECT
- **Misconception**: Hubble CLI와 cilium monitor 혼동 (hubble observe vs cilium monitor)
- **In domain-hints.json?**: NO -- CCA에 Network Observability/Hubble 도메인 자체가 domain-hints에 없음. CCA hints는 Architecture, Network Policy, Service Mesh, Cluster Mesh만 커버.

---

## Final Revised Results

### Per-Exam Scores (Revised)

| Exam | Correct | Total | Score | S1 | S2 | S3 |
|------|---------|-------|-------|-----|-----|-----|
| KCNA | 11 | 12 | 91.7% | 58.3% | 83.3% | 91.7% |
| ICA | 10 | 12 | 83.3% | 25.0% | 83.3% | 83.3% |
| CGOA | 11 | 12 | 91.7% | 25.0% | 83.3% | 91.7% |
| CCA | 9 | 12 | 75.0% | n/a | 50.0% | 75.0% |
| **Total** | **41** | **48** | **85.4%** | **37.5%** | **75.0%** | **85.4%** |

### Session Trajectory

| Session | Score | Delta | Notes |
|---------|-------|-------|-------|
| S1 | 37.5% (12/32) | -- | Baseline; many fundamental gaps |
| S2 | 75.0% (36/48) | +37.5pp | Major learning from S1 errors; new CCA questions exposed new gaps |
| S3 | 85.4% (41/48) | +10.4pp | S2 learning applied well; remaining gaps in Installation, Observability, eBPF detail |

---

## AC3 Assessment: Misconception-to-Hints Match Rate

| # | Question | Error Misconception | In domain-hints? | Matching Entry |
|---|----------|-------------------|-------------------|----------------|
| 1 | KCNA-010 | 12-factor env vars를 K8s ConfigMaps와 혼동 | NO | KCNA > Cloud Native Architecture 도메인 없음 |
| 2 | ICA-009 | Sidecar injection 자동이라 설정 불필요 | NO | ICA > Installation 도메인 없음 |
| 3 | ICA-012 | v1beta1이 현재 권장 API 버전 | NO | ICA > Installation 도메인 없음 |
| 4 | CGOA-011 | OpenGitOps 원칙 명칭 부분 기억 (immutable만) | NO | 정확한 패턴 미커버 |
| 5 | CCA-005 | Sidecarless = zero proxy | YES | CCA > Service Mesh > misconceptions[0] |
| 6 | CCA-006 | BPF maps를 "tables"로 혼동 | NO | BPF maps 명칭 관련 항목 없음 |
| 7 | CCA-008 | hubble observe vs cilium monitor 혼동 | NO | CCA > Network Observability 도메인 없음 |

**AC3 Result: 1/7 = 14.3% match rate**

This is significantly below the AC3 target of 80%+.

---

## AC2 Assessment: Ambiguous Questions

| Question | Ambiguity Issue |
|----------|----------------|
| KCNA-010 | "environment variables" vs "ConfigMaps/Secrets" -- K8s-specific answers could be argued if test-taker focuses on K8s implementation rather than 12-factor theory |
| CGOA-011 | Fill-blank expecting "versioned and immutable" -- "immutable" alone captures the core violation but is not the full principle name; strictness of fill-blank matching may cause false negatives |

**Ambiguous questions: 2/48 = 4.2%** (below 10% threshold -- AC2 PASSES)

---

## Domain-Hints Gaps

### Gap 1: KCNA -- Cloud Native Architecture domain missing
- **Current state**: domain-hints has no entry for KCNA > Cloud Native Architecture
- **Missing misconceptions**:
  - 12-factor methodology "environment variables"를 K8s ConfigMaps/Secrets로 대체 가능하다고 혼동
  - Microservices traits 조합에서 부분적으로 맞는 옵션에 끌리는 패턴
- **Recommendation**: KCNA > "Cloud Native Architecture" 도메인 추가

### Gap 2: ICA -- Installation, Upgrade & Configuration domain missing
- **Current state**: ICA domain-hints는 Traffic Management, Resilience, Securing Workloads만 커버
- **Missing misconceptions**:
  - Sidecar injection이 Istio 설치만으로 자동 활성화된다는 오해
  - v1beta1이 여전히 권장 API 버전이라는 오해
  - Revision-based install과 standard install의 injection label 차이
- **Recommendation**: ICA > "Istio Installation, Upgrade & Configuration" 도메인 추가

### Gap 3: CGOA -- 원칙 명칭 정확도
- **Current state**: CGOA hints에 원칙의 내용 관련 misconception은 있으나 명칭 자체의 정확한 기억 실패 패턴 없음
- **Missing**: "versioned and immutable" 원칙을 "immutable"만으로 기억하는 패턴
- **Recommendation**: fill-blank 문제에서 원칙 명칭의 partial recall 패턴 추가

### Gap 4: CCA -- eBPF domain undercovered
- **Current state**: CCA > Architecture에 eBPF 관련 일부 misconception 있으나 BPF 데이터 구조 명칭은 없음
- **Missing**: BPF maps를 다른 네트워킹 용어(tables, chains 등)와 혼동
- **Recommendation**: CCA > "eBPF" 도메인을 domain-hints에 추가

### Gap 5: CCA -- Network Observability domain missing
- **Current state**: CCA domain-hints에 Network Observability/Hubble 관련 항목 없음
- **Missing misconceptions**:
  - hubble observe vs cilium monitor 명령어 혼동
  - Hubble가 UI 전용이라는 오해 (CLI도 있음)
  - kubectl logs로 flow 데이터 접근 가능하다는 오해
- **Recommendation**: CCA > "Network Observability" 도메인 추가

---

## Readiness Trajectory (5-session Projection)

| Session | Projected Score | Status | Key Learning Focus |
|---------|----------------|--------|-------------------|
| S1 | 37.5% | NOT_YET | Fundamentals across all exams |
| S2 | 75.0% | BORDERLINE | Intermediate concepts, cross-exam overlaps |
| S3 | 85.4% | LIKELY_PASS | Installation/config details, observability tools, eBPF specifics |
| S4 (proj.) | ~90-92% | LIKELY_PASS | Address remaining gaps: ICA installation, CCA observability, fill-blank precision |
| S5 (proj.) | ~93-95% | READY | Edge cases, advanced scenarios, full confidence across all domains |

### AC1 Assessment
- NOT_YET persona (S1: 37.5%) -> S3: 85.4%
- Delta from S1 to S3: **+47.9pp** (exceeds +15pp AC1 threshold)
- **AC1 PASSES**

---

## Metadata Improvement Suggestions

1. **exam-metadata.json**: ICA should list "Istio Installation, Upgrade & Configuration" as a weighted domain for hint coverage
2. **domain-hints.json**: Add 5 missing domains identified above (KCNA Cloud Native Architecture, ICA Installation, CCA eBPF, CCA Network Observability, CGOA principle naming patterns)
3. **difficulty-calibration.json**: Session 3 shows fill-blank questions are disproportionately missed when they require exact multi-word answers -- consider calibration note
4. **style-reference.json**: fill_blank style with multi-word answers (e.g., "versioned and immutable") should flag partial-match risk in question design
