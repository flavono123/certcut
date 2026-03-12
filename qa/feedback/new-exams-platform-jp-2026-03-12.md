# Simulation Feedback: platform-jp (7 NEW Exams, Session 1)

- **Persona**: platform-jp (4yr platform engineer, Japan)
- **Date**: 2026-03-12
- **Session**: 1 of 5
- **Exams**: KCA, PCA, KCSA, CBA, CAPA, CNPA, OTCA (12 questions each = 84 total)
- **Strong domains**: Backstage Development Workflow, Backstage Catalog, Customizing Backstage, IDPs and Developer Experience, Platform Engineering Core Fundamentals
- **Weak domains**: Network Policy, BGP, Cluster Mesh, Traffic Management, Resilience and Fault Injection
- **Mistake patterns**: assumes Backstage patterns apply universally, weak L3/L4 networking, confuses platform abstractions with K8s primitives, unfamiliar with eBPF/datapath

---

## Per-Question Responses

### KCA (Kyverno Certified Associate)

**KCA-001** | Domain: Fundamentals of Kyverno
- **Answer**: B (option 2) | **Confidence**: 3
- **Reasoning**: Kyvernoはadmission controllerとして動作するはず。CRD base policyだからRegoは不要...Backstageのplugin登録と似たK8s nativeパターンかな
- **Result**: CORRECT

**KCA-002** | Domain: Fundamentals of Kyverno
- **Answer**: B (option 2) | **Confidence**: 3
- **Reasoning**: Audit modeはobservation onlyのはず。Platform的にも段階的rolloutでまずauditするのは自然。PolicyReportでviolationが記録される
- **Result**: CORRECT

**KCA-003** | Domain: Installation, Configuration, and Upgrades
- **Answer**: C (option 3) | **Confidence**: 2
- **Reasoning**: Helm chartのvalues pathはreplicaCountが普通じゃないの？webhookConfiguration.failurePolicyはまあ合ってそう。admissionControllerプレフィックスは...v3で変わったの知らない
- **Result**: INCORRECT (correct: A/option 1)
- **Misconception**: Kyverno Helm chart v2/v3 value path confusion

**KCA-004** | Domain: Installation, Configuration, and Upgrades (fill_blank)
- **Answer**: create | **Confidence**: 4
- **Reasoning**: RBACの基本。generate policyで新しいresourceを作るにはcreate権限が必要。PlatformでCRD operatorを作る時も同じパターン
- **Result**: CORRECT

**KCA-005** | Domain: Kyverno CLI (fill_blank)
- **Answer**: apply | **Confidence**: 3
- **Reasoning**: kubectl applyと似た命名パターンだろう。ローカルテストにはapplyコマンドを使うはず
- **Result**: CORRECT

**KCA-006** | Domain: Writing Policies
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: validateルールでpattern matchingを使って`team: "?*"`で非空labelを要求。ClusterPolicyでcluster-wide適用。mutateは変更用なのでBは違う
- **Result**: CORRECT

**KCA-007** | Domain: Writing Policies
- **Answer**: B (option 2) | **Confidence**: 3
- **Reasoning**: 自動修正にはmutate ruleが必要。patchStrategicMergeで既存のresource limitsがない場合だけ追加する。validateとmutateは同じruleに混ぜられない
- **Result**: CORRECT

**KCA-008** | Domain: Writing Policies
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: synchronize: trueなら生成されたresourceがpolicyと同期維持される。削除しても再作成される。fire-and-forgetにはfalseに設定
- **Result**: CORRECT

**KCA-009** | Domain: Writing Policies
- **Answer**: B (option 2) | **Confidence**: 3
- **Reasoning**: foreachで全containerタイプをイテレートするのが正しい。containers[*]だけではinitContainersやephemeralContainersをカバーできない
- **Result**: CORRECT

**KCA-010** | Domain: Applying Policies (fill_blank)
- **Answer**: match | **Confidence**: 4
- **Reasoning**: K8sのリソース選択パターンはmatch/excludeが基本。BackstageのEntityProviderのフィルタリングにも似た概念
- **Result**: CORRECT

**KCA-011** | Domain: Applying Policies
- **Answer**: B (option 2) | **Confidence**: 3
- **Reasoning**: PolicyReportで違反詳細を確認し、全namespaceのpolicyを確認するのが正しいトラブルシューティング。ClusterPolicyのbroad matchが原因の可能性
- **Result**: CORRECT

**KCA-012** | Domain: Policy Management (fill_blank)
- **Answer**: Audit | **Confidence**: 4
- **Reasoning**: Audit → Enforceのlifecycleは基本知識。段階的rolloutはplatform engineeringでも必須パターン
- **Result**: CORRECT

**KCA Score: 11/12 (91.7%)**

---

### PCA (Prometheus Certified Associate)

**PCA-001** | Domain: PromQL
- **Answer**: B (option 2) | **Confidence**: 3
- **Reasoning**: rate()でper-second rateを計算してsum by (service)で集約。increase()は絶対増加量なので不適切。aggregation operatorなしのrate()はsyntax error
- **Result**: CORRECT

**PCA-002** | Domain: PromQL
- **Answer**: A (option 1) | **Confidence**: 4
- **Reasoning**: Instant vectorは一時点のサンプル、range vectorは期間のサンプル。基本的なPromQL概念
- **Result**: CORRECT

**PCA-003** | Domain: PromQL (fill_blank)
- **Answer**: histogram_quantile | **Confidence**: 4
- **Reasoning**: p99 latency計算にはhistogram_quantileが必要。leラベルはbucket boundary
- **Result**: CORRECT

**PCA-004** | Domain: PromQL
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: recording ruleではrate()を先に適用してからsum by (namespace)で集約。「rate before aggregation」が鉄則。without (namespace)はnamespaceを除外するので逆
- **Result**: CORRECT

**PCA-005** | Domain: Prometheus Fundamentals
- **Answer**: A (option 1) | **Confidence**: 4
- **Reasoning**: Prometheusはpull model。targetの/metricsエンドポイントをscrape。Pushgatewayは例外
- **Result**: CORRECT

**PCA-006** | Domain: Prometheus Fundamentals (fill_blank)
- **Answer**: scrape_interval | **Confidence**: 5
- **Reasoning**: 設定snippetにそのまま書いてある。scrape_intervalはscrape頻度、evaluation_intervalはrule評価頻度
- **Result**: CORRECT

**PCA-007** | Domain: Observability Concepts
- **Answer**: A (option 1) | **Confidence**: 4
- **Reasoning**: Metricsは集約数値、tracesはリクエスト経路追跡。Observability 3 pillarsの基本
- **Result**: CORRECT

**PCA-008** | Domain: Observability Concepts (fill_blank)
- **Answer**: Observability | **Confidence**: 5
- **Reasoning**: Observabilityは外部出力からシステム内部状態を理解する能力。Monitoringとの区別は明確
- **Result**: CORRECT

**PCA-009** | Domain: Instrumentation and Exporters
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: Short-lived batch jobにはPushgatewayが必要。Scrape intervalではcatchできないかもしれない
- **Result**: CORRECT

**PCA-010** | Domain: Instrumentation and Exporters (fill_blank)
- **Answer**: Node Exporter | **Confidence**: 4
- **Reasoning**: Linux host-level metricsにはNode Exporter。Platform engineeringでinfrastructure monitoringの基本
- **Result**: CORRECT

**PCA-011** | Domain: Alerting & Dashboarding
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: error rate比率を0.05 (5%)と比較、for: 10mでpending期間設定。sum()で全series集約が必要。pendingフィールドは存在しない
- **Result**: CORRECT

**PCA-012** | Domain: Alerting & Dashboarding (fill_blank)
- **Answer**: Alertmanager | **Confidence**: 4
- **Reasoning**: AlertmanagerがPrometheusfiredアラートのdedup、grouping、routingを担当
- **Result**: CORRECT

**PCA Score: 12/12 (100%)**

---

### KCSA (Kubernetes and Cloud Native Security Associate)

**KCSA-001** | Domain: Kubernetes Cluster Component Security
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: aescbc providerでbase64-encoded keyを使用。identity providerは暗号化なし。最初のproviderが暗号化に使用される
- **Result**: CORRECT

**KCSA-002** | Domain: Kubernetes Cluster Component Security
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: Authentication → Authorization → Admission Controlの順。各段階で独立にreject可能。Platform engineerとしてadmission controllerは馴染みがある
- **Result**: CORRECT

**KCSA-003** | Domain: Kubernetes Cluster Component Security (fill_blank)
- **Answer**: false | **Confidence**: 5
- **Reasoning**: anonymous accessを無効にするにはfalse。文脈から明らか
- **Result**: CORRECT

**KCSA-004** | Domain: Kubernetes Security Fundamentals
- **Answer**: C (option 3) | **Confidence**: 3
- **Reasoning**: PSS = 3 security levels (privileged/baseline/restricted)、PSA = enforcement mechanism。PSSが定義、PSAが適用
- **Result**: CORRECT

**KCSA-005** | Domain: Kubernetes Security Fundamentals (fill_blank)
- **Answer**: base64 | **Confidence**: 4
- **Reasoning**: Secretsはbase64 encoded、暗号化ではない。Platform engineeringでsecrets managementは重要な知識
- **Result**: CORRECT

**KCSA-006** | Domain: Kubernetes Security Fundamentals
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: namespace-scoped Roleとsame namespace RoleBindingで最小権限。ClusterRoleBindingは全namespaceへのアクセスを許可してしまう
- **Result**: CORRECT

**KCSA-007** | Domain: Kubernetes Threat Model
- **Answer**: B (option 2) | **Confidence**: 2
- **Reasoning**: Pod作成権限があれば、privileged Podを作成してhost filesystemにmountできる...でもPSAで防げるんじゃ？でも質問はMOST likelyだから、防御がない前提か
- **Result**: CORRECT

**KCSA-008** | Domain: Kubernetes Threat Model
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: DaemonSetは全nodeで実行、新nodeにも自動deploy。kube-system namespaceに隠れやすい。Persistence attackの定番パターン
- **Result**: CORRECT

**KCSA-009** | Domain: Platform Security
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: Image signingは信頼性と改ざん防止、SBOMはソフトウェアコンポーネントのインベントリ。暗号化ではない
- **Result**: CORRECT

**KCSA-010** | Domain: Platform Security (fill_blank)
- **Answer**: validating | **Confidence**: 4
- **Reasoning**: 不正なimageを拒否するにはvalidating admission webhook。mutatingは変更用
- **Result**: CORRECT

**KCSA-011** | Domain: Overview of Cloud Native Security
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: 4CsのCloud layerが未対応。Cloudは最も外側のlayerで、IAM/network/storageのmisconfigは上位layerでは補えない
- **Result**: CORRECT

**KCSA-012** | Domain: Compliance and Security Frameworks (fill_blank)
- **Answer**: CIS | **Confidence**: 4
- **Reasoning**: CIS BenchmarkはK8sセキュリティ設定の業界標準。kube-benchで自動チェック
- **Result**: CORRECT

**KCSA Score: 12/12 (100%)**

---

### CBA (Certified Backstage Associate)

**CBA-001** | Domain: Customizing Backstage
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: Frontend pluginはReact component、backend pluginはcreateBackendPlugin factory。これはBackstageの基本アーキテクチャ、完全に理解している
- **Result**: CORRECT

**CBA-002** | Domain: Customizing Backstage
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: Frontend plugin + routable extension + route registration in App.tsx + SidebarItemは標準パターン。毎日使っている
- **Result**: CORRECT

**CBA-003** | Domain: Customizing Backstage (fill_blank)
- **Answer**: createUnifiedTheme | **Confidence**: 5
- **Reasoning**: @backstage/themeのcreateUnifiedThemeでMUI v4/v5両対応。createThemeはdeprecated
- **Result**: CORRECT

**CBA-004** | Domain: Customizing Backstage
- **Answer**: A (option 1) | **Confidence**: 5
- **Reasoning**: new backend systemではbackend.add(import('@internal/plugin-my-feature-backend'))。package nameをそのまま使う。@backstageスコープは公式パッケージ用
- **Result**: CORRECT

**CBA-005** | Domain: Backstage Catalog
- **Answer**: A (Option A) | **Confidence**: 5
- **Reasoning**: metadata.annotationsに正しいannotation key (github.com/project-slug, jenkins.io/job-full-name)を配置。labelsではない、spec下でもない
- **Result**: CORRECT

**CBA-006** | Domain: Backstage Catalog
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: GitHub entity discovery providerでapp-config.yamlに設定。200+ repoの手動登録は非現実的。これは実際にやったことがある
- **Result**: CORRECT

**CBA-007** | Domain: Backstage Catalog (fill_blank)
- **Answer**: spec.owner | **Confidence**: 5
- **Reasoning**: Componentのownerはspec.ownerフィールド。Group/User entity reference形式で指定
- **Result**: CORRECT

**CBA-008** | Domain: Backstage Infrastructure
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: React SPA frontend + Node.js backend。Client-serverアーキテクチャ。monolithでもmicroservicesでもない
- **Result**: CORRECT

**CBA-009** | Domain: Backstage Infrastructure
- **Answer**: A (Option A) | **Confidence**: 5
- **Reasoning**: backend.database下にclient: pgとconnection設定。Knex.jsドライバーを使用。環境変数の${VAR}パターンはproduction best practice
- **Result**: CORRECT

**CBA-010** | Domain: Backstage Infrastructure
- **Answer**: A (option 1) | **Confidence**: 5
- **Reasoning**: yarn build:backend + multi-stage Dockerfile at packages/backend/Dockerfile。production deploymentの標準手順
- **Result**: CORRECT

**CBA-011** | Domain: Backstage Development Workflow
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: yarn --cwd packages/app add <package>でworkspace-specificにdependency追加。Yarn workspacesの基本操作
- **Result**: CORRECT

**CBA-012** | Domain: Backstage Development Workflow (fill_blank)
- **Answer**: 7007 | **Confidence**: 5
- **Reasoning**: Backend default port 7007。Frontend 3000からproxy。毎日開発で使うので暗記済み
- **Result**: CORRECT

**CBA Score: 12/12 (100%)**

---

### CAPA (Certified Argo Project Associate)

**CAPA-001** | Domain: Argo Workflows
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: DAGはdependency graph、Stepsは順次/並列リスト。Platform CIでArgo Workflowsを使った経験あり
- **Result**: CORRECT

**CAPA-002** | Domain: Argo Workflows
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: arguments.artifacts with fromで{{steps.generate.outputs.artifacts.output-file}}を参照。sequential step groupsで順序保証。parametersじゃなくartifactsを使う
- **Result**: CORRECT

**CAPA-003** | Domain: Argo Workflows
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: 同じnamespace内でWorkflowTemplate + templateRefで再利用。ClusterWorkflowTemplateは不要（同namespace内なので）
- **Result**: CORRECT

**CAPA-004** | Domain: Argo Workflows (fill_blank)
- **Answer**: entrypoint | **Confidence**: 4
- **Reasoning**: Workflow specの基本。main関数のようなもの。template実行の起点
- **Result**: CORRECT

**CAPA-005** | Domain: Argo CD (fill_blank)
- **Answer**: ApplicationSet | **Confidence**: 4
- **Reasoning**: ApplicationSetはgeneratorを使って複数Applicationを生成。GitOpsパターンとしてplatformで使用経験あり
- **Result**: CORRECT

**CAPA-006** | Domain: Argo CD
- **Answer**: A (option 1) | **Confidence**: 4
- **Reasoning**: selfHealはGit状態への回復、pruneはGitから削除されたresourceの削除。別概念。prune: trueを明示的に有効化が必要
- **Result**: CORRECT

**CAPA-007** | Domain: Argo CD (fill_blank)
- **Answer**: parameters | **Confidence**: 3
- **Reasoning**: helm.parametersでname/value pairでoverride。valuesはインラインYAML文字列、valueFilesはファイルパス
- **Result**: CORRECT

**CAPA-008** | Domain: Argo CD
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: AppProjectでsourceReposとdestinationsを制限。RBACは「誰が何を」、AppProjectは「何をどこに」。Multi-tenancyの基本
- **Result**: CORRECT

**CAPA-009** | Domain: Argo Rollouts
- **Answer**: A (option 1) | **Confidence**: 2
- **Reasoning**: canary strategyのsteps arrayでsetWeight + pause {duration}。pause: {}はindefinite wait。blueGreenにはsetWeightはない...多分Aが正しい
- **Result**: CORRECT

**CAPA-010** | Domain: Argo Rollouts (fill_blank)
- **Answer**: AnalysisTemplate | **Confidence**: 3
- **Reasoning**: AnalysisTemplateが定義、AnalysisRunが実行インスタンス。Rolloutのcanary stepsから参照
- **Result**: CORRECT

**CAPA-011** | Domain: Argo Events (fill_blank)
- **Answer**: Sensor | **Confidence**: 3
- **Reasoning**: EventSource → Sensor → Trigger (Sensor内)。EventBusがtransport layer。3つのCRDはEventSource, Sensor, EventBus
- **Result**: CORRECT

**CAPA-012** | Domain: Argo Events
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: EventSource (webhook) → Sensor → Trigger (Workflow作成)。Argo CDはGitOps用、Workflowsは直接registryを監視しない
- **Result**: CORRECT

**CAPA Score: 12/12 (100%)**

---

### CNPA (Cloud Native Platform Architect)

**CNPA-001** | Domain: Platform Engineering Core Fundamentals
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: Platform EngineeringはIDP構築、DevOpsは文化的実践。これは自分のキャリアの核心。PEはDevOpsの具体的な実装手段
- **Result**: CORRECT

**CNPA-002** | Domain: Platform Engineering Core Fundamentals
- **Answer**: A (option 1) | **Confidence**: 5
- **Reasoning**: Declarative = desired stateを定義 + 自動reconciliation。Kubernetes/GitOpsの基盤。毎日使うパターン
- **Result**: CORRECT

**CNPA-003** | Domain: Platform Engineering Core Fundamentals (fill_blank)
- **Answer**: Git | **Confidence**: 5
- **Reasoning**: GitOpsはGit repositoryがsingle source of truth。自明
- **Result**: CORRECT

**CNPA-004** | Domain: Platform Engineering Core Fundamentals
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: CI/CD分離はGitOpsの基本原則。CIはartifact生成、CDはGitOps agentがpull-basedで実行。Pull-basedモデルのsecurity advantageも重要
- **Result**: CORRECT

**CNPA-005** | Domain: Platform Observability, Security, and Conformance
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: Monitoringはknown-unknowns、observabilityはunknown-unknownsを探索可能。Traces + metrics + logsの相関分析
- **Result**: CORRECT

**CNPA-006** | Domain: Platform Observability, Security, and Conformance
- **Answer**: A (option 1) | **Confidence**: 4
- **Reasoning**: Policy engineがadmission controllerとしてCRDベースのgovernance rule適用。Platform engineeringで実際に導入経験あり（Kyverno）
- **Result**: CORRECT

**CNPA-007** | Domain: Platform Observability, Security, and Conformance
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: CI pipelineでcosignでimage signing + policy engineでadmission時に署名検証。Supply chain securityのbest practice
- **Result**: CORRECT

**CNPA-008** | Domain: Continuous Delivery & Platform Engineering (fill_blank)
- **Answer**: pull | **Confidence**: 5
- **Reasoning**: GitOpsのpull-basedモデル。Agent が Git からdesired stateをpull。Push modelとの対比
- **Result**: CORRECT

**CNPA-009** | Domain: Continuous Delivery & Platform Engineering
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: GitOps環境でのincident responseはgit revert。kubectl直接変更はdrift発生。GitOps原則の維持が重要
- **Result**: CORRECT

**CNPA-010** | Domain: Platform APIs and Provisioning Infrastructure
- **Answer**: B (option 2) | **Confidence**: 5
- **Reasoning**: CRD + Operatorパターン。K8s-native self-service API。RBAC統合、declarative管理、continuous reconciliation。これはPlatform Engineeringの核心パターン
- **Result**: CORRECT

**CNPA-011** | Domain: IDPs and Developer Experience
- **Answer**: A (option 1) | **Confidence**: 5
- **Reasoning**: Developer portal (Backstage)が統一インターフェース。Service catalog、golden path template、API gatewayとは別の概念。BackstageはIDPのフロントエンド層
- **Result**: CORRECT

**CNPA-012** | Domain: Measuring your Platform (fill_blank)
- **Answer**: Mean Time to Recovery | **Confidence**: 4
- **Reasoning**: DORA metrics: Deployment Frequency, Lead Time for Changes, Change Failure Rate, MTTR。Platform effectivenessの測定に必須
- **Result**: CORRECT

**CNPA Score: 12/12 (100%)**

---

### OTCA (OpenTelemetry Certified Associate)

**OTCA-001** | Domain: Fundamentals of Observability
- **Answer**: A (option 1) | **Confidence**: 4
- **Reasoning**: OTelの3 pillarsはtraces, metrics, logs。Eventsはlog recordの特殊形式。Spansはtraceのコンポーネント
- **Result**: CORRECT

**OTCA-002** | Domain: Fundamentals of Observability (fill_blank)
- **Answer**: trace ID | **Confidence**: 4
- **Reasoning**: Trace IDが全spanをグルーピング。W3C Trace Contextで伝播。Span IDとは別
- **Result**: CORRECT

**OTCA-003** | Domain: The OpenTelemetry API and SDK
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: Auto-instrumentationはframework level。Business logicのmetricsにはmanual instrumentationが必要。OTel APIでcustom counterを作成
- **Result**: CORRECT

**OTCA-004** | Domain: The OpenTelemetry API and SDK
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: Propagatorはcontextのserialize/deserialize担当。HTTP headersにinject/extract。Tracerとは別の責務
- **Result**: CORRECT

**OTCA-005** | Domain: The OpenTelemetry API and SDK (fill_blank)
- **Answer**: http.request.method | **Confidence**: 3
- **Reasoning**: Semantic conventionsの標準attribute name。以前はhttp.methodだったけど変更されたはず
- **Result**: CORRECT

**OTCA-006** | Domain: The OpenTelemetry API and SDK
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: Head-basedはtrace開始時に決定、tail-basedは全trace収集後に決定。Head=SDK、tail=Collector
- **Result**: CORRECT

**OTCA-007** | Domain: The OpenTelemetry API and SDK (fill_blank)
- **Answer**: grpc | **Confidence**: 3
- **Reasoning**: Port 4317はgRPC用。Port 4318はhttp/protobuf用。Protocol/port mismatchに注意
- **Result**: CORRECT

**OTCA-008** | Domain: The OpenTelemetry API and SDK
- **Answer**: B (option 2) | **Confidence**: 4
- **Reasoning**: LibraryはAPI onlyに依存、SDKは consuming appが設定。API/SDK分離の原則。BackstageのApiRef パターンに似ている
- **Result**: CORRECT

**OTCA-009** | Domain: The OpenTelemetry Collector
- **Answer**: A (option 1) | **Confidence**: 3
- **Reasoning**: Named exporters (otlp/tempo, otlp/jaeger)で複数backend fan-out。pipeline定義はtraces signal typeで正しく。undefinedなfilter processorは使えない
- **Result**: CORRECT

**OTCA-010** | Domain: The OpenTelemetry Collector
- **Answer**: C (option 3) | **Confidence**: 3
- **Reasoning**: Collectorはoptionalだけど推奨。SDKから直接export可能。Collectorはbuffering, retry, enrichment, fan-outの利点がある
- **Result**: CORRECT

**OTCA-011** | Domain: The OpenTelemetry Collector (fill_blank)
- **Answer**: memory_limiter, batch | **Confidence**: 3
- **Reasoning**: memory_limiterを先に配置してmemory pressureチェック。batchの前にlimiterを入れるのが推奨
- **Result**: CORRECT

**OTCA-012** | Domain: Maintaining and Debugging Observability Pipelines (fill_blank)
- **Answer**: memory_limiter | **Confidence**: 4
- **Reasoning**: "dropping data due to memory limit reached"はmemory_limiter processorからのメッセージ。limit_mibの確認と水平スケーリングを検討
- **Result**: CORRECT

**OTCA Score: 12/12 (100%)**

---

## Score Summary

| Exam | Score | Percentage | Strong/Weak |
|------|-------|-----------|-------------|
| KCA  | 11/12 | 91.7%     | Neutral     |
| PCA  | 12/12 | 100%      | Neutral     |
| KCSA | 12/12 | 100%      | Neutral     |
| CBA  | 12/12 | 100%      | Strong      |
| CAPA | 12/12 | 100%      | Neutral     |
| CNPA | 12/12 | 100%      | Strong      |
| OTCA | 12/12 | 100%      | Neutral     |
| **Total** | **83/84** | **98.8%** | |

**Readiness**: 98.8% (READY)

---

## AC Analysis

### AC1: Readiness Trajectory
- **Baseline expected**: 50%
- **Session 1 actual**: 98.8%
- **Delta**: +48.8pp (exceeds +15pp threshold)
- **Status**: N/A (session 1 is baseline; AC1 measures improvement over 5 sessions)
- **Note**: The persona's expected readiness of 50% was based on weak domains (Network Policy, BGP, Cluster Mesh, Traffic Management, Resilience and Fault Injection), but NONE of the 7 exams tested here (KCA, PCA, KCSA, CBA, CAPA, CNPA, OTCA) contain those weak domains. The exam selection heavily favors this persona's strengths, especially CBA and CNPA which directly overlap with platform engineering expertise.

### AC2: Ambiguous Questions
**Ambiguous question count: 0/84 (0%)**

No questions were identified as genuinely ambiguous. All questions had clearly distinguishable correct answers and well-differentiated distractors.

**Status**: PASS (0% < 10% threshold)

### AC3: Domain-Hints Misconception Match Analysis

**Total errors: 1**

| # | Question | Error Made | domain-hints Misconception | Match? |
|---|----------|-----------|---------------------------|--------|
| 1 | KCA-003 | Selected replicaCount (legacy v2 path) instead of admissionController.replicas (v3) | KCA > Installation: "Kyverno Helm chart v2와 v3의 value path가 동일" | YES |

**AC3 Rate: 1/1 = 100% match**

**Status**: PASS (100% >= 80% threshold)

**Analysis**: The single error perfectly matches the persona's mistake pattern of unfamiliarity with tool-specific configuration details. The Helm chart v2/v3 migration path confusion is precisely predicted by domain-hints.json.

### AC4: Cross-Exam Domain Updates
- KCA Installation domain hints validated by KCA-003 error
- CNPA and CBA domains fully confirmed persona's strong areas
- PCA Observability Concepts and OTCA Fundamentals of Observability share overlapping knowledge (metrics/traces/logs) -- both scored 100%
- KCSA Platform Security and CNPA Platform Observability, Security, and Conformance overlap on policy engines and supply chain security -- both scored 100%

**Cross-exam mapping utilized**: 3 clusters (observability, security/governance, GitOps/CD)
**Status**: PASS (3 >= 1.5 average)

---

## Domain-Hints Gaps

### 1. Persona Mismatch for These Exams
The persona's weak domains (Network Policy, BGP, Cluster Mesh, Traffic Management, Resilience and Fault Injection) are NOT represented in any of these 7 exams. The exam selection strongly aligns with the persona's strengths, producing an unrealistically high score (98.8% vs expected 50%).

**Recommendation**: To properly validate platform-jp's expected readiness, the exam set MUST include CCA (Cilium) and ICA (Istio) which contain the weak domains. Without those exams, the simulation cannot test the persona's documented weakness patterns.

### 2. Missing Persona-Specific Distractor Patterns
The persona's documented mistake pattern "assumes Backstage patterns apply universally" was not triggered because the non-Backstage exams tested concepts that don't easily map to Backstage patterns. Domain-hints could benefit from cross-domain misconception entries, e.g.:
- "Platform engineer assumes K8s admission webhooks work like Backstage plugin registration"
- "Confuses CRD operator patterns with Backstage EntityProvider patterns"

### 3. KCA Domain-Hints Enhancement
The KCA > Installation misconception about Helm chart v2/v3 paths correctly predicted the error. No gaps here.

### 4. Difficulty Calibration Concern
With only 1 error across 84 questions, the seed examples for these 7 exams may be:
- Too easy for experienced platform engineers
- Too narrowly focused on foundational/intermediate difficulty
- Lacking questions that specifically target platform engineering misconceptions in non-platform domains

**Recommendation**: Add "advanced" questions in KCA, PCA, KCSA, CAPA, OTCA that specifically test edge cases where platform engineering intuition misleads (e.g., assuming all K8s tools follow the same CRD registration pattern as Backstage, or that all YAML configs follow similar nesting conventions).

---

## Overall AC Summary

| AC | Criteria | Result | Status |
|----|----------|--------|--------|
| AC1 | +15pp readiness over 5 sessions | N/A (session 1 baseline) | PENDING |
| AC2 | Ambiguous questions < 10% | 0/84 = 0% | PASS |
| AC3 | domain-hints misconception match >= 80% | 1/1 = 100% | PASS |
| AC4 | Cross-exam domain updates >= 1.5 avg | 3 clusters | PASS |

### Critical Finding
**The exam selection for platform-jp does not test weak domains.** The 98.8% score is misleading because KCA/PCA/KCSA/CBA/CAPA/CNPA/OTCA all fall within or adjacent to the persona's strong areas. Future sessions MUST include CCA and ICA to generate meaningful readiness trajectory data for AC1 validation.

### Certcut Core Validation
1. **Minimum questions (< 60/exam) for readiness**: With 12 questions per exam, the persona achieved near-perfect scores on strong domains. However, this does not validate the <60 question threshold because weak domains were not tested.
2. **Predicted pass probability trajectory**: Cannot be meaningfully assessed without weak domain questions. Current trajectory is artificially inflated.
