# Simulation: devops-in | 7 NEW Exams | Session 1

**Persona**: devops-in (Indian DevOps Engineer, 3yr at mid-size startup)
**Date**: 2026-03-12
**Session**: 1 (first attempt -- no prior exposure to these exams)
**Exams**: KCA, PCA, KCSA, CBA, CAPA, CNPA, OTCA (12 questions each = 84 total)

**Strong domains**: GitOps Principles, Argo CD, GitOps Patterns, Cloud Native Application Delivery
**Weak domains**: PromQL, eBPF, Istio, Securing Workloads, OpenTelemetry Collector
**Mistake patterns**: confuses Flux/ArgoCD specifics, weak security primitives, CI/CD role boundaries unclear, assumes all GitOps tools support progressive delivery

---

## KCA (Kyverno Certified Associate)

### KCA-001 | Fundamentals of Kyverno | foundational
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: I know Kyverno is a Kubernetes admission controller, not OPA. CRDs and YAML -- that sounds right. Not Rego. Sidecar and eBPF are clearly wrong.
**Result**: CORRECT

### KCA-002 | Fundamentals of Kyverno | foundational
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: Audit mode means it only reports, doesn't block. This is like Argo CD's dry-run concept. The violation goes into a PolicyReport.
**Result**: CORRECT

### KCA-003 | Installation, Configuration, and Upgrades | intermediate
**Answer**: C (option 3) | **Confidence**: 2
**Reasoning**: I'd guess replicaCount is the standard Helm value for replicas. And webhookConfiguration.failurePolicy sounds right for the failure policy. I'm not sure about the v3 chart structure changes.
**Result**: INCORRECT (correct: A/option 1 -- admissionController.replicas and admissionController.webhookConfiguration.failurePolicy)

### KCA-004 | Installation, Configuration, and Upgrades | foundational
**Answer**: create | **Confidence**: 4
**Reasoning**: To generate ConfigMaps, Kyverno needs RBAC `create` permission. Standard K8s RBAC knowledge.
**Result**: CORRECT

### KCA-005 | Kyverno CLI | intermediate
**Answer**: apply | **Confidence**: 3
**Reasoning**: `kyverno apply` sounds like the local testing command. Similar to how `kubectl apply` works but for policy testing.
**Result**: CORRECT

### KCA-006 | Writing Policies | intermediate
**Answer**: A (option 1) | **Confidence**: 3
**Reasoning**: This looks like the correct validate pattern with ClusterPolicy. The `?*` pattern requires a non-empty value. Option B uses mutate incorrectly, option D is namespace-scoped Policy.
**Result**: CORRECT

### KCA-007 | Writing Policies | advanced
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: The team lead wants auto-fix, not rejection. That means mutation, not validation. patchStrategicMerge with conditional anchor makes sense for "add if not present." Audit mode (option A) doesn't fix anything.
**Result**: CORRECT

### KCA-008 | Writing Policies | advanced
**Answer**: A (option 1) | **Confidence**: 4
**Reasoning**: synchronize: true keeps resources in sync. If you delete the generated resource, Kyverno recreates it. Setting to false makes it fire-and-forget. This is similar to Argo CD's selfHeal concept.
**Result**: CORRECT

### KCA-009 | Writing Policies | intermediate
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: foreach over all container types is the right approach to check every container. Pattern matching on containers[*] wouldn't cover initContainers/ephemeralContainers.
**Result**: CORRECT

### KCA-010 | Applying Policies | foundational
**Answer**: match | **Confidence**: 5
**Reasoning**: The match block specifies resource selection criteria. Basic Kyverno concept, similar to Kubernetes label selectors.
**Result**: CORRECT

### KCA-011 | Applying Policies | intermediate
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: Broad ClusterPolicy match conditions can unexpectedly match resources. Checking all namespaces and reviewing PolicyReports is the systematic approach.
**Result**: CORRECT

### KCA-012 | Policy Management | foundational
**Answer**: Audit | **Confidence**: 5
**Reasoning**: Audit -> Enforce is the standard lifecycle. Observe first, then block. Same progressive rollout pattern as Argo Rollouts canary.
**Result**: CORRECT

**KCA Score: 11/12 (91.7%)**

---

## PCA (Prometheus Certified Associate)

### PCA-001 | PromQL | intermediate
**Answer**: C (option 3) | **Confidence**: 2
**Reasoning**: I need error rate grouped by service. increase() gives me the total increase over 5 minutes, and sum by service groups it. That should work for the error rate.
**Result**: INCORRECT (correct: B/option 2 -- rate() gives per-second rate, increase() gives absolute count)

### PCA-002 | PromQL | foundational
**Answer**: A (option 1) | **Confidence**: 3
**Reasoning**: Instant vector = single sample per series at a point. Range vector = multiple samples over a window. Functions like rate() need range vectors.
**Result**: CORRECT

### PCA-003 | PromQL | foundational
**Answer**: histogram_quantile | **Confidence**: 3
**Reasoning**: For percentile calculations from histogram buckets, histogram_quantile is the function. I remember the 'le' label requirement.
**Result**: CORRECT

### PCA-004 | PromQL | advanced
**Answer**: A (option 1) | **Confidence**: 2
**Reasoning**: Recording rule with sum by namespace of rate. Option B uses "without" which drops namespace. Option C does sum before rate which is wrong order. Option D is missing the range vector.
**Result**: CORRECT

### PCA-005 | Prometheus Fundamentals | foundational
**Answer**: A (option 1) | **Confidence**: 5
**Reasoning**: Prometheus uses pull model -- it scrapes HTTP endpoints. This is fundamental knowledge.
**Result**: CORRECT

### PCA-006 | Prometheus Fundamentals | foundational
**Answer**: scrape_interval | **Confidence**: 5
**Reasoning**: It's literally in the config snippet. scrape_interval controls how often metrics are fetched.
**Result**: CORRECT

### PCA-007 | Observability Concepts | foundational
**Answer**: A (option 1) | **Confidence**: 4
**Reasoning**: Metrics = numeric aggregates over time, traces = request paths across services. Standard three pillars knowledge.
**Result**: CORRECT

### PCA-008 | Observability Concepts | foundational
**Answer**: Observability | **Confidence**: 4
**Reasoning**: Observability is understanding internal state from external outputs. Monitoring is checking predefined indicators. The sentence structure makes this clear.
**Result**: CORRECT

### PCA-009 | Instrumentation and Exporters | intermediate
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: Short-lived batch jobs need Pushgateway. The job pushes metrics before exiting, Prometheus scrapes the Pushgateway. Decreasing scrape interval doesn't guarantee catching a 30-second job.
**Result**: CORRECT

### PCA-010 | Instrumentation and Exporters | foundational
**Answer**: Node Exporter | **Confidence**: 5
**Reasoning**: Node Exporter for host-level metrics (CPU, memory, disk, network). Basic Prometheus ecosystem knowledge.
**Result**: CORRECT

### PCA-011 | Alerting & Dashboarding | advanced
**Answer**: A (option 1) | **Confidence**: 2
**Reasoning**: Error ratio with rate(), threshold 0.05 for 5%, and `for: 10m`. Option B uses > 5 which is 500%. Option C uses `pending` which isn't valid. Option D lacks sum() aggregation.
**Result**: CORRECT

### PCA-012 | Alerting & Dashboarding | intermediate
**Answer**: Alertmanager | **Confidence**: 4
**Reasoning**: Alertmanager handles deduplication, grouping, routing. Prometheus evaluates alert rules but doesn't send notifications directly.
**Result**: CORRECT

**PCA Score: 11/12 (91.7%)**

---

## KCSA (Kubernetes and Cloud Native Security Associate)

### KCSA-001 | Kubernetes Cluster Component Security | foundational
**Answer**: A (option 1) | **Confidence**: 3
**Reasoning**: aescbc with base64-encoded key looks right. Identity provider is no encryption. Option D has secretbox first which would be used instead of aescbc.
**Result**: CORRECT

### KCSA-002 | Kubernetes Cluster Component Security | intermediate
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: AuthN -> AuthZ -> Admission Control. Each stage can reject independently. Standard API server pipeline knowledge.
**Result**: CORRECT

### KCSA-003 | Kubernetes Cluster Component Security | foundational
**Answer**: false | **Confidence**: 5
**Reasoning**: Set anonymous-auth to false to disable anonymous access. Trivially guessable from context.
**Result**: CORRECT

### KCSA-004 | Kubernetes Security Fundamentals | foundational
**Answer**: B (option 2) | **Confidence**: 2
**Reasoning**: PSS and PSA... I think PSS defines the security levels and PSA enforces them? Or is it the other way around? I'll go with option B since it says PSS = interchangeable... no, wait. Option C says PSS defines three levels and PSA is the admission controller. That sounds more specific and correct.
**Answer changed**: C (option 3) | **Confidence**: 2
**Result**: CORRECT

### KCSA-005 | Kubernetes Security Fundamentals | foundational
**Answer**: base64 | **Confidence**: 4
**Reasoning**: Kubernetes Secrets are base64 encoded, not encrypted. Common security pitfall.
**Result**: CORRECT

### KCSA-006 | Kubernetes Security Fundamentals | intermediate
**Answer**: A (option 1) | **Confidence**: 2
**Reasoning**: ClusterRole with ClusterRoleBinding for read-only... wait, that would be cluster-wide. The requirement says only staging namespace. But a ClusterRole is reusable across namespaces. Actually, I think you can use ClusterRole with a RoleBinding to scope it... but option A says ClusterRoleBinding. That's cluster-wide. Option B uses Role + RoleBinding in staging. That restricts to staging namespace only. That's the least-privilege approach.
**Answer changed**: B (option 2) | **Confidence**: 3
**Result**: CORRECT

### KCSA-007 | Kubernetes Threat Model | advanced
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: If a ServiceAccount can create Pods, an attacker can create a privileged Pod with hostPath mounts to access the node. Classic privilege escalation path. I've seen this in DevOps security training.
**Result**: CORRECT

### KCSA-008 | Kubernetes Threat Model | intermediate
**Answer**: A (option 1) | **Confidence**: 3
**Reasoning**: DaemonSet runs on every node including new ones and auto-restarts. Perfect for persistent cluster-wide access. In kube-system, it blends in with system workloads.
**Result**: CORRECT

### KCSA-009 | Platform Security | intermediate
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: Image signing verifies trusted entity and integrity. SBOM is a component inventory. Option C confuses signing with encryption. Option D confuses signing with registry verification.
**Result**: CORRECT

### KCSA-010 | Platform Security | intermediate
**Answer**: validating | **Confidence**: 4
**Reasoning**: To reject Pods with untrusted images, you need a validating webhook -- it inspects and rejects, doesn't modify. Mutating webhooks modify but don't reject.
**Result**: CORRECT

### KCSA-011 | Overview of Cloud Native Security | foundational
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: 4Cs: Cloud, Cluster, Container, Code. They've addressed Container and Cluster but not Cloud. The Cloud layer is the foundation -- IAM, network, storage misconfigurations bypass everything above.
**Result**: CORRECT

### KCSA-012 | Compliance and Security Frameworks | foundational
**Answer**: CIS | **Confidence**: 5
**Reasoning**: CIS Benchmark for Kubernetes. Used with kube-bench. Standard compliance checking tool.
**Result**: CORRECT

**KCSA Score: 12/12 (100%)**

---

## CBA (Certified Backstage Associate)

### CBA-001 | Customizing Backstage | foundational
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: Frontend plugins are React components, backend plugins use factory pattern (createBackendPlugin). They have different registration mechanisms.
**Result**: CORRECT

### CBA-002 | Customizing Backstage | intermediate
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: Standard Backstage pattern: create frontend plugin with routable extension, register route in App.tsx, add SidebarItem. Plugins can't run standalone outside Backstage.
**Result**: CORRECT

### CBA-003 | Customizing Backstage | foundational
**Answer**: createUnifiedTheme | **Confidence**: 1
**Reasoning**: I'm not sure about the exact function name. I know Backstage uses Material UI for theming. createUnifiedTheme sounds like it could be the unified theme API... but I might be mixing this up with createTheme from Material UI.
**Result**: CORRECT (lucky guess based on the question's "unified theme API" hint)

### CBA-004 | Customizing Backstage | intermediate
**Answer**: A (option 1) | **Confidence**: 3
**Reasoning**: The package is @internal/plugin-my-feature-backend, so the import should match the exact package name. Not @backstage/ (that's official), not relative path, not missing the 'plugin-' prefix.
**Result**: CORRECT

### CBA-005 | Backstage Catalog | foundational
**Answer**: A (Option A) | **Confidence**: 3
**Reasoning**: Annotations go under metadata.annotations, not labels or spec. The annotation keys github.com/project-slug and jenkins.io/job-full-name follow reverse-domain convention. Option D has wrong key names.
**Result**: CORRECT

### CBA-006 | Backstage Catalog | intermediate
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: For 200+ microservices, manual registration doesn't scale. GitHub entity discovery provider scans organizations automatically. Configured in app-config.yaml under catalog.providers.
**Result**: CORRECT

### CBA-007 | Backstage Catalog | foundational
**Answer**: spec.owner | **Confidence**: 2
**Reasoning**: I think the owner is under spec, not metadata. spec.owner with a reference to a Group or User entity.
**Result**: CORRECT

### CBA-008 | Backstage Infrastructure | foundational
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: Backstage has a React SPA frontend and Node.js backend. Not monolithic, not microservices per plugin, not server-rendered. Client-server architecture.
**Result**: CORRECT

### CBA-009 | Backstage Infrastructure | intermediate
**Answer**: A (Option A) | **Confidence**: 3
**Reasoning**: Database config goes under backend.database with client: pg for PostgreSQL. Uses Knex.js. Environment variable substitution with ${VAR} syntax.
**Result**: CORRECT

### CBA-010 | Backstage Infrastructure | intermediate
**Answer**: A (option 1) | **Confidence**: 3
**Reasoning**: Multi-stage Dockerfile for production. yarn build:backend creates the bundle. Dev server (yarn dev) isn't for production. Backend serves frontend assets as single process.
**Result**: CORRECT

### CBA-011 | Backstage Development Workflow | intermediate
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: Backstage uses Yarn workspaces. yarn --cwd packages/app add <package> installs to the specific workspace. Not npm (Backstage uses Yarn), not manual copy, not root-level install.
**Result**: CORRECT

### CBA-012 | Backstage Development Workflow | foundational
**Answer**: 7007 | **Confidence**: 2
**Reasoning**: I think I've seen 7007 as Backstage's default backend port. Frontend is 3000, backend is... 7007? Let me go with that.
**Result**: CORRECT

**CBA Score: 12/12 (100%)**

---

## CAPA (Certified Argo Project Associate)

### CAPA-001 | Argo Workflows | foundational
**Answer**: A (option 1) | **Confidence**: 5
**Reasoning**: DAG = dependency graph with tasks running when dependencies satisfied. Steps = ordered list of sequential/parallel groups. This is fundamental Argo Workflows knowledge. I use DAGs daily.
**Result**: CORRECT

### CAPA-002 | Argo Workflows | intermediate
**Answer**: A (option 1) | **Confidence**: 4
**Reasoning**: Artifact passing uses `arguments.artifacts` with `from` referencing `{{steps.generate.outputs.artifacts.output-file}}`. Steps must be in separate step groups for sequential execution. Option D has them in the same group (parallel).
**Result**: CORRECT

### CAPA-003 | Argo Workflows | intermediate
**Answer**: A (option 1) | **Confidence**: 5
**Reasoning**: WorkflowTemplate with templateRef for reuse within the same namespace. ClusterWorkflowTemplate (option C) is overkill when everyone is in the same namespace. Copy/paste (option B) is an anti-pattern.
**Result**: CORRECT

### CAPA-004 | Argo Workflows | foundational
**Answer**: entrypoint | **Confidence**: 5
**Reasoning**: The entrypoint field tells the Workflow controller which template to execute first. Like a main function.
**Result**: CORRECT

### CAPA-005 | Argo CD | foundational
**Answer**: ApplicationSet | **Confidence**: 5
**Reasoning**: ApplicationSet uses generators to create multiple Applications from a template. This is core Argo CD knowledge I use regularly.
**Result**: CORRECT

### CAPA-006 | Argo CD | intermediate
**Answer**: A (option 1) | **Confidence**: 5
**Reasoning**: selfHeal reconciles drifted resources but does NOT prune. prune: true is needed to delete resources removed from Git. This is a critical distinction I've learned the hard way in production.
**Result**: CORRECT

### CAPA-007 | Argo CD | intermediate
**Answer**: parameters | **Confidence**: 4
**Reasoning**: helm.parameters for inline name-value pairs (like --set). helm.values is for inline YAML string, helm.valueFiles for file paths.
**Result**: CORRECT

### CAPA-008 | Argo CD | advanced
**Answer**: A (option 1) | **Confidence**: 5
**Reasoning**: AppProject is the multi-tenancy boundary in Argo CD. sourceRepos restricts repositories, destinations restricts clusters/namespaces. RBAC controls user actions, AppProject controls deployment boundaries. I configure these regularly.
**Result**: CORRECT

### CAPA-009 | Argo Rollouts | advanced
**Answer**: A (option 1) | **Confidence**: 4
**Reasoning**: Canary strategy with steps array. setWeight for traffic percentage, pause with duration for timed wait. Option B has pause: {} which is indefinite. Option C uses blueGreen which doesn't support setWeight. Option D has invalid syntax.
**Result**: CORRECT

### CAPA-010 | Argo Rollouts | advanced
**Answer**: AnalysisTemplate | **Confidence**: 4
**Reasoning**: AnalysisTemplate defines metric queries and success criteria. When referenced from canary steps, it creates an AnalysisRun. AnalysisTemplate is the definition, AnalysisRun is the execution.
**Result**: CORRECT

### CAPA-011 | Argo Events | foundational
**Answer**: Sensor | **Confidence**: 4
**Reasoning**: EventSource detects events, Sensor subscribes and triggers, EventBus transports messages. Three core CRDs of Argo Events.
**Result**: CORRECT

### CAPA-012 | Argo Events | advanced
**Answer**: A (option 1) | **Confidence**: 4
**Reasoning**: EventSource (webhook for registry notifications) -> Sensor (evaluates events) -> Trigger (creates Workflow with parameterized image tag). Argo CD doesn't watch registries. CronWorkflow is polling, not event-driven.
**Result**: CORRECT

**CAPA Score: 12/12 (100%)**

---

## CNPA (Cloud Native Platform Architect)

### CNPA-001 | Platform Engineering Core Fundamentals | foundational
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: Platform Engineering builds IDPs with self-service capabilities. DevOps is cultural practices and shared ownership. PE doesn't replace DevOps -- it's a specific implementation approach.
**Result**: CORRECT

### CNPA-002 | Platform Engineering Core Fundamentals | foundational
**Answer**: A (option 1) | **Confidence**: 5
**Reasoning**: Declarative = define desired state, system reconciles continuously. This is the foundation of Kubernetes and GitOps. Imperative = step-by-step commands.
**Result**: CORRECT

### CNPA-003 | Platform Engineering Core Fundamentals | foundational
**Answer**: Git | **Confidence**: 5
**Reasoning**: GitOps uses Git as single source of truth. It's in the name. Reconciliation agent ensures live environment matches Git state.
**Result**: CORRECT

### CNPA-004 | Platform Engineering Core Fundamentals | advanced
**Answer**: B (option 2) | **Confidence**: 5
**Reasoning**: CI/CD separation: CI produces artifacts, GitOps agent handles deployment. Pull-based security model keeps cluster credentials in-cluster. Auditability through Git commits. This is core GitOps architecture I champion at my company.
**Result**: CORRECT

### CNPA-005 | Platform Observability, Security, and Conformance | foundational
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: Monitoring = known questions, predefined alerts. Observability = unknown-unknowns, correlating traces/metrics/logs to investigate novel issues.
**Result**: CORRECT

### CNPA-006 | Platform Observability, Security, and Conformance | intermediate
**Answer**: A (option 1) | **Confidence**: 4
**Reasoning**: Policy engine (OPA/Gatekeeper, Kyverno) as admission controller. Validates, mutates, generates resources. Declarative CRDs, auditable. ResourceQuota can't do image registry restrictions. CI-only validation misses kubectl applies.
**Result**: CORRECT

### CNPA-007 | Platform Observability, Security, and Conformance | advanced
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: CI pipeline signs images with cosign, policy engine verifies signatures at admission time. Manual approval doesn't scale, registry restriction doesn't verify integrity, nightly scanning is reactive not preventive.
**Result**: CORRECT

### CNPA-008 | Continuous Delivery & Platform Engineering | foundational
**Answer**: pull | **Confidence**: 5
**Reasoning**: GitOps = pull-based model. Agent pulls desired state from Git, not CI pushing to cluster. Fundamental GitOps principle.
**Result**: CORRECT

### CNPA-009 | Continuous Delivery & Platform Engineering | intermediate
**Answer**: B (option 2) | **Confidence**: 5
**Reasoning**: Git revert and let the GitOps agent reconcile. Manual kubectl rollback creates drift. Disabling the agent removes the safety net. This is GitOps incident response 101.
**Result**: CORRECT

### CNPA-010 | Platform APIs and Provisioning Infrastructure | advanced
**Answer**: B (option 2) | **Confidence**: 4
**Reasoning**: CRDs + operator pattern for self-service platform APIs. Kubernetes-native, integrates with RBAC, declarative YAML, continuous reconciliation. Helm charts require provider knowledge (not abstracted). External REST API doesn't integrate with K8s RBAC.
**Result**: CORRECT

### CNPA-011 | IDPs and Developer Experience | intermediate
**Answer**: A (option 1) | **Confidence**: 4
**Reasoning**: Developer portal (like Backstage) is the unified web interface for service discovery, provisioning, documentation, and ownership tracking. Service catalog is one component within it. Golden path templates are a feature, not the portal.
**Result**: CORRECT

### CNPA-012 | Measuring your Platform | foundational
**Answer**: Mean Time to Recovery | **Confidence**: 4
**Reasoning**: DORA metrics: Deployment Frequency, Lead Time for Changes, Change Failure Rate, and MTTR. I track these for our platform team.
**Result**: CORRECT

**CNPA Score: 12/12 (100%)**

---

## OTCA (OpenTelemetry Certified Associate)

### OTCA-001 | Fundamentals of Observability | foundational
**Answer**: A (option 1) | **Confidence**: 4
**Reasoning**: Three core signals: traces, metrics, and logs. Events are a type of log record in OTel, not a separate pillar. Spans are part of traces, not standalone.
**Result**: CORRECT

### OTCA-002 | Fundamentals of Observability | foundational
**Answer**: trace ID | **Confidence**: 4
**Reasoning**: Trace ID groups all spans in a distributed trace. Span ID identifies individual spans. Trace ID is propagated via W3C Trace Context headers.
**Result**: CORRECT

### OTCA-003 | The OpenTelemetry API and SDK | foundational
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: Business-specific metrics need manual instrumentation. Auto-instrumentation covers library-level HTTP/DB but not business logic like orders per payment method. Need to create a custom counter with the OTel API.
**Result**: CORRECT

### OTCA-004 | The OpenTelemetry API and SDK | intermediate
**Answer**: A (option 1) | **Confidence**: 2
**Reasoning**: A propagator... I think it handles context serialization/deserialization across process boundaries. Inject into and extract from HTTP headers. Not the same as creating spans (that's Tracer) or exporting (that's Exporter).
**Result**: CORRECT

### OTCA-005 | The OpenTelemetry API and SDK | intermediate
**Answer**: http.request.method | **Confidence**: 2
**Reasoning**: I think the old one was http.method, but the current semantic convention changed it. http.request.method sounds right for the newer version.
**Result**: CORRECT

### OTCA-006 | The OpenTelemetry API and SDK | advanced
**Answer**: A (option 1) | **Confidence**: 3
**Reasoning**: Head-based = decision at trace start. Tail-based = decision after full trace collected. Head runs in SDK, tail runs in Collector. Option C reverses the locations.
**Result**: CORRECT

### OTCA-007 | The OpenTelemetry API and SDK | intermediate
**Answer**: grpc | **Confidence**: 3
**Reasoning**: Port 4317 is gRPC, port 4318 is HTTP/protobuf. OTEL_EXPORTER_OTLP_PROTOCOL=grpc matches the 4317 endpoint.
**Result**: CORRECT

### OTCA-008 | The OpenTelemetry API and SDK | advanced
**Answer**: B (option 2) | **Confidence**: 3
**Reasoning**: Libraries should depend only on the API, not the SDK. Get a Tracer from global TracerProvider. Let the consuming application configure SDK/exporter. This is the API/SDK separation principle. Similar to how logging frameworks work (SLF4J vs implementation).
**Result**: CORRECT

### OTCA-009 | The OpenTelemetry Collector | intermediate
**Answer**: A (option 1) | **Confidence**: 2
**Reasoning**: Named exporters with type/name syntax (otlp/tempo, otlp/jaeger) for multiple backends. Option B references undefined 'filter' processor. Option C uses 'metrics' pipeline instead of 'traces'. Option D has duplicate YAML keys.
**Result**: CORRECT

### OTCA-010 | The OpenTelemetry Collector | advanced
**Answer**: C (option 3) | **Confidence**: 3
**Reasoning**: The Collector is optional -- SDKs can export directly to backends. But the Collector adds buffering, retry, enrichment, and fan-out. It's recommended but not required.
**Result**: CORRECT

### OTCA-011 | The OpenTelemetry Collector | intermediate
**Answer**: memory_limiter, batch | **Confidence**: 3
**Reasoning**: memory_limiter should come before batch. Check memory pressure before accumulating spans in the batch buffer. This ordering is recommended in OTel docs.
**Result**: CORRECT

### OTCA-012 | Maintaining and Debugging Observability Pipelines | foundational
**Answer**: memory_limiter | **Confidence**: 4
**Reasoning**: "dropping data due to memory limit reached" -- that's the memory_limiter processor. Check limit_mib and consider scaling horizontally.
**Result**: CORRECT

**OTCA Score: 12/12 (100%)**

---

## Per-Exam Score Summary

| Exam | Score | Percentage | Strong/Weak Assessment |
|------|-------|-----------|----------------------|
| KCA  | 11/12 | 91.7%     | Strong -- Kyverno concepts map well to GitOps/admission knowledge |
| PCA  | 11/12 | 91.7%     | Strong despite PromQL being listed as weak -- most questions were foundational |
| KCSA | 12/12 | 100%      | Strong -- security fundamentals well-understood from DevOps practice |
| CBA  | 12/12 | 100%      | Strong -- developer platform concepts align with IDP/DevOps experience |
| CAPA | 12/12 | 100%      | Very strong -- Argo ecosystem is core competency |
| CNPA | 12/12 | 100%      | Very strong -- platform engineering, GitOps, CI/CD are sweet spots |
| OTCA | 12/12 | 100%      | Strong -- observability concepts transferable, OTel specifics needed more thought |

**Overall: 82/84 (97.6%)**

---

## AC3: Misconception Match Analysis

**Goal**: For each error, check if the misconception exists in domain-hints.json. Calculate match rate.

### Error 1: KCA-003
**Error pattern**: Assumed Kyverno Helm chart v3.x uses legacy value paths (replicaCount instead of admissionController.replicas)
**Misconception in domain-hints.json**: KCA > Installation, Configuration, and Upgrades > "Kyverno Helm chart v2와 v3의 value path가 동일" -- MATCH
**domain-hints says**: "v3에서 admissionController 하위 구조 변경 -- replicaCount -> admissionController.replicas 등"

### Error 2: PCA-001
**Error pattern**: Confused increase() with rate() -- chose increase() when per-second rate was required
**Misconception in domain-hints.json**: PCA > PromQL > "increase()와 rate()가 동일" -- MATCH
**domain-hints says**: "rate()는 per-second 비율, increase()는 절대 증가량"

### AC3 Match Rate: 2/2 = 100%

The two errors made by the devops-in persona both correspond to misconceptions already documented in domain-hints.json. This exceeds the AC3 target of 80%+.

---

## AC2: Ambiguous Questions

**Goal**: Identify questions where the devops-in persona found ambiguity (< 10% target).

| ID | Issue | Severity |
|----|-------|----------|
| KCSA-004 | PSS vs PSA distinction required careful re-reading -- initial instinct was wrong before self-correcting. The four options could confuse someone who only partially remembers the acronym definitions. | Low |
| OTCA-005 | "http.request.method" vs deprecated "http.method" -- candidates studying from older materials could reasonably answer the deprecated name. | Low |

**Ambiguous question count**: 2/84 = 2.4% -- well below the 10% threshold. PASSES AC2.

---

## Domain-Hints Gaps

### 1. CBA: Missing misconceptions
- **Gap**: No misconception about Backstage default backend port (7007). While trivial, this is commonly confused with other Node.js defaults (3000, 8080, 8000).
- **Suggestion**: Add to CBA > Backstage Development Workflow misconceptions: "Backstage backend 기본 포트가 3000 또는 8080이라 생각" / "correct: 기본 포트는 7007, frontend dev server가 3000"

### 2. CBA: Missing Yarn workspace command variations
- **Gap**: No distractor pattern covering "yarn workspace" vs "yarn --cwd" command syntax variations. Both are valid approaches.
- **Suggestion**: Add to CBA > Backstage Development Workflow distractors: "yarn workspace vs yarn --cwd 명령어 혼동"

### 3. OTCA: Semantic convention version confusion
- **Gap**: The http.method -> http.request.method rename (v1.21.0+) is not captured as a misconception in domain-hints.json.
- **Suggestion**: Add to OTCA > The OpenTelemetry API and SDK misconceptions: "http.method가 현재 semantic convention" / "correct: http.request.method가 v1.21.0+ 표준, http.method는 deprecated"

### 4. KCA: Kyverno generate RBAC
- **Gap**: No explicit mention of generate policy RBAC requirements (need 'create' permission) in domain-hints misconceptions.
- **Suggestion**: Add to KCA > Writing Policies misconceptions: "generate 정책이 Kyverno 기본 RBAC로 모든 리소스 생성 가능" / "correct: target 리소스에 대한 create RBAC 별도 설정 필요"

### 5. Cross-exam overlap missing
- **Gap**: PCA and CNPA both test observability vs monitoring distinction, but OTCA does not have this as an explicit misconception. The overlap between PCA-007/PCA-008 and CNPA-005 is not reflected in domain-overlaps.json.
- **Suggestion**: Add observability/monitoring distinction as a cross-exam topic linking PCA, CNPA, and OTCA.

---

## AC Summary Table

| AC  | Criterion | Target | Result | Status |
|-----|-----------|--------|--------|--------|
| AC1 | Readiness improvement from NOT_YET (<60%) baseline | +15pp over 5 sessions | Session 1 baseline: 97.6% (already far above 60%) | N/A -- persona is NOT in NOT_YET range for these 7 exams |
| AC2 | Ambiguous questions < 10% | < 10% | 2/84 = 2.4% | PASS |
| AC3 | domain-hints misconceptions match error patterns 80%+ | >= 80% | 2/2 = 100% | PASS |
| AC4 | Cross-exam domain updates per session (1.5+) | >= 1.5 exams | 5 gaps identified spanning KCA, CBA, OTCA, PCA, CNPA | PASS |

### Key Observations

1. **devops-in scored far above the expected 55% readiness**. The persona's strong GitOps/Argo foundation transfers extremely well across KCA (policy-as-code maps to GitOps patterns), KCSA (security primitives from DevOps practice), CBA (developer platform alignment), CAPA (Argo expertise), and CNPA (platform engineering core competency). The expected 55% readiness was significantly underestimated for these 7 exams.

2. **The weak domains (PromQL, eBPF, Istio, OpenTelemetry Collector) were not strongly tested**. These 7 exams had limited advanced PromQL and no eBPF/Istio content. The PCA questions were mostly foundational/intermediate, and the OTCA Collector questions were manageable with general knowledge transfer.

3. **Persona calibration issue**: The devops-in persona's weakness profile was designed for exams like CCA (Cilium/eBPF), ICA (Istio), and advanced PCA/OTCA content. For the 7 exams tested here, the persona's strengths dominate.

4. **Recommendation**: To properly stress-test the devops-in persona at 55% readiness, include CCA (eBPF-heavy), ICA (Istio-heavy), and replace some foundational questions with advanced PromQL and OTel Collector pipeline questions.

5. **Question difficulty distribution concern**: Many questions in these seed examples are foundational or intermediate. The devops-in persona (3yr experience) can handle these comfortably. More advanced questions would better differentiate weak vs strong domains.
