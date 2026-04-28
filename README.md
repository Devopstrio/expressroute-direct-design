<div align="center">

<img src="https://raw.githubusercontent.com/Devopstrio/.github/main/assets/Browser_logo.png" height="150" alt="ERD Logo" />

<h1>ExpressRoute Direct Design</h1>

<p><strong>The Global Standard for Industrialized Hybrid Connectivity and Cloud Networking Orchestration</strong></p>

[![Platform: Azure Networking](https://img.shields.io/badge/Platform-Azure--Networking-blue.svg?style=for-the-badge&labelColor=000000)]()
[![Status: Production--Ready](https://img.shields.io/badge/Status-Production--Ready-indigo.svg?style=for-the-badge&labelColor=000000)]()
[![Security: MACsec--Encrypted](https://img.shields.io/badge/Security-MACsec--Encrypted-green.svg?style=for-the-badge&labelColor=000000)]()
[![Framework: Hybrid--Cloud](https://img.shields.io/badge/Framework-Hybrid--Cloud-ff69b4?style=for-the-badge&labelColor=000000)]()

<br/>

> **"Industrializing hybrid connectivity to enable massive throughput, ultra-low latency, and institutional-grade private networking."** 
> ExpressRoute Direct Design (ERD-D) is a flagship repository designed to enable organizations to design, deploy, secure, and govern modern hybrid network environments through secure orchestration, capacity-driven blueprints, and multi-region network reference architectures.

</div>

---

## 🏛️ Executive Summary

**ExpressRoute Direct Design (ERD-D)** is a flagship repository designed for CIOs, CTOs, and Network Leaders. As organizations embrace data-intensive workloads and mission-critical cloud migrations, the need for a unified, automated, and governed private connectivity platform becomes the critical foundation for hybrid performance and security.

This platform provides an industrialized approach to **ExpressRoute Direct Orchestration**, delivering production-ready **Network Blueprints**, **BGP Routing Governance**, **MACsec Encryption Models**, and **Capacity Forecasting Frameworks**. It supports **Azure ExpressRoute Direct** at institutional scale, enabling organizations to transition from "Standard Connectivity" to "Industrialized Private Interconnects."

---

## 💡 Why ExpressRoute Direct Matters

ExpressRoute Direct is the "high-speed arterial system" of the modern hybrid enterprise:
- **Massive Throughput**: Dedicated 10 Gbps or 100 Gbps port pairs for high-bandwidth data ingestion and synchronization.
- **Ultra-Low Latency**: Direct connectivity to Microsoft's global edge locations, bypassing the public internet.
- **Institutional Security**: Hardware-level MACsec encryption for data-in-motion across the private link.
- **Segmented Control**: Managing multiple virtual circuits across physical port pairs for complex multi-tenant or multi-subscription environments.

---

## 🚀 Business Outcomes

### 🎯 Strategic Network Impact
- **Increased Performance**: Accelerating big data analytics, HPC, and large-scale migrations through high-performance private links.
- **Reduced Cost**: Optimizing data egress spend and carrier fees through direct interconnects and dedicated bandwidth.
- **Enhanced Reliability**: Building resilient, dual-homed architectures that survive local or regional network outages.
- **Accelerated Compliance**: Providing hardware-encrypted private paths for regulated data, ensuring institutional security standards.

---

## 🏗️ Technical Stack

| Layer | Technology | Rationale |
|---|---|---|
| **Network Engine** | Python (FastAPI) | High-performance orchestration of network designs, capacity models, and routing logic. |
| **Control Plane** | Azure Networking API | Deep native integration with the Azure SDN for programmatic circuit and port management. |
| **Frontend** | React 18, Vite | Premium portal for executive dashboards, network health scorecards, and capacity insights. |
| **Automation** | Terraform + Bicep | Standardized Infrastructure as Code for global network provisioning and drift detection. |
| **Database** | PostgreSQL | Centralized repository for network inventory, BGP metadata, and compliance evidence. |
| **Observability** | Prometheus / Grafana | Real-time monitoring of link utilization, packet loss, and BGP session status. |

---

## 📐 Architecture Storytelling: 90+ Diagrams

### 1. Executive High-Level Architecture
The holistic vision of the enterprise hybrid networking journey.

```mermaid
graph TD
    User[On-Prem / Remote Users] --> Hub[Global Transit Hub]
    Hub --> ER[ExpressRoute Direct Fabric]
    ER --> Azure[Azure Multi-Region Regions]
    ER --> Security[MACsec / Firewall Zoning]
    ER --- Executive[Network Scorecards]
```

### 2. Detailed Network Topology
The internal service boundaries and management layers of the industrialized interconnect.

```mermaid
graph LR
    subgraph "Design Control Plane"
        API[Maestro API]
        Metadata[(Network Store)]
        Engine[Network Engine]
    end
    subgraph "Connectivity Plane"
        ERD[ExpressRoute Direct Port Pair]
        VNET[Hub/Spoke VNETs]
        vWAN[Azure Virtual WAN]
    end
    API --> Engine
    Engine --> Metadata
```

### 3. User to Cloud Request Path
Tracing the low-latency path from an on-premises user to a cloud-native resource.

```mermaid
sequenceDiagram
    participant User as User (DC)
    participant Edge as Customer Router
    participant ERD as ExpressRoute Direct
    participant MSEE as Microsoft Edge (MSEE)
    participant App as Cloud App
    
    User->>Edge: LAN Traffic
    Edge->>ERD: Direct Port (MACsec)
    ERD->>MSEE: Private Peering
    MSEE->>App: FastPath / VNet
    App-->>User: Low Latency Resp
```

### 4. Connectivity Control Plane
The "Brain" of the framework managing global institutional standards and network-as-code.

```mermaid
graph TD
    Hub[Maestro Hub] --> RegionA[East US Connectivity]
    Hub --> RegionB[West US Connectivity]
    Hub --> RegionC[EU West Connectivity]
    RegionA --> Policy[Institutional Guardrails]
```

### 5. Multi-Region Topology
Synchronizing institutional network standards across global Azure geographies.

```mermaid
graph LR
    RegA[Region A: US East] <-> RegB[Region B: US West]
    RegA <-> RegC[Region C: EU West]
    RegB <-> RegC
```

### 6. Global Deployment Model
Hosting network platform services close to the global backbone for performance and availability.

```mermaid
graph TD
    LB[Global Balancer] --> US[US Network Hub]
    LB --> EU[EU Network Hub]
    US --> Store[(Network Metadata)]
```

### 7. DR Failover Model
Ensuring network continuity for critical hybrid services and private peering.

```mermaid
graph LR
    Primary[Active ER Link] -->|Mirror| Standby[Passive ER Link]
    Standby -->|Heartbeat| Primary
    Primary --> Failover{System Down?}
    Failover -->|Yes| Standby
```

### 8. API Gateway Architecture
Securing and throttling the entry point for network orchestration and capacity metadata.

```mermaid
graph TD
    Req[Incoming Design Req] --> Auth[OIDC / IAM]
    Auth --> WAF[Web App Firewall]
    WAF --> Router[Service Router]
```

### 9. Monitoring Data Flow
How raw network telemetry becomes real-time health and utilization insights.

```mermaid
graph LR
    SNMP[Router / ER Metrics] --> Collector[Metrics Collector]
    Collector --> Storage[(TSDB)]
    Storage --> Dash[Grafana Hub]
```

### 10. Dashboard Analytics Flow
How raw network telemetry becomes executive institutional readiness scorecards.

```mermaid
graph TD
    Raw[Log Analytics / Metrics] --> Parser[Findings Parser]
    Parser --> Scorer[Maturity / Efficiency Scorer]
    Scorer --> Dashboard[Executive UI]
```

### 11. ExpressRoute Direct Port Pair Model
The fundamental physical building block for high-bandwidth dedicated connectivity.

```mermaid
graph LR
    Port1[Port A: 100G] --- RouterA[MSEE 1]
    Port2[Port B: 100G] --- RouterB[MSEE 2]
```

### 12. Dual Router Colocation Design
Achieving maximum resilience through physical path and device diversity at the edge.

```mermaid
graph TD
    DC[Datacenter] --> R1[Edge Router 1]
    DC --> R2[Edge Router 2]
    R1 --> P1[ERD Port 1]
    R2 --> P2[ERD Port 2]
```

### 13. Private Peering Workflow
Orchestrating the path from the customer VNet to the on-premises private network.

```mermaid
graph LR
    VNET[Azure VNet] --> GW[ER Gateway] --> Circuit[ExpressRoute Circuit] --> OnPrem[Private LAN]
```

### 14. Microsoft Peering Workflow
Enabling secure, private access to Microsoft 365, Dynamics, and Public PaaS.

```mermaid
graph LR
    User[User] --> Circuit[Circuit] --> MSPeering[Microsoft Peering] --> M365[Office 365]
```

### 15. FastPath Traffic Model
Bypassing the ExpressRoute Gateway for improved data-path performance.

```mermaid
graph TD
    MSEE[Edge Router] --> FastPath[FastPath Engine] --> VM[Virtual Machine]
```

### 16. Circuit to Gateway Topology
Defining how virtual circuits are mapped to virtual network gateways for connectivity.

```mermaid
graph LR
    Circuit[ER Circuit] --> Link[Connection] --> GW[Gateway]
```

### 17. ER Global Reach model
Interconnecting on-premises datacenters via the Microsoft global backbone.

```mermaid
graph LR
    DC1[London DC] <-> MSEE[Global Reach] <-> DC2[New York DC]
```

### 18. MACsec Encryption Flow
Standardizing hardware-level encryption for every bit of data on the physical link.

```mermaid
graph LR
    Router[Customer Router] --> MACsec[Encryption Key] --> Fiber[Encrypted Fiber] --> MSEE[Microsoft Edge]
```

### 19. Provider Handoff Architecture
Governing the demarcation point between the carrier and the enterprise network.

```mermaid
graph TD
    Carrier[Carrier Circuit] --> Demarc[Patch Panel] --> Port[ERD Port]
```

### 20. Dedicated Bandwidth Tiers
Standardizing institutional tiers for circuit provisioning (1G, 2G, 5G, 10G).

```mermaid
graph LR
    Tier1[Silver: 1G] --- Tier2[Gold: 10G] --- Tier3[Platinum: 100G]
```

### 21. Hub-spoke network model
The architectural foundation for centralized security and decentralized application spokes.

```mermaid
graph TD
    Hub[Connectivity Hub] --> SpokeA[App A]
    Hub --> SpokeB[App B]
```

### 22. Secured vWAN Topology
Leveraging Azure Virtual WAN for managed global transit and integrated security.

```mermaid
graph LR
    vWAN[vWAN Hub] --> FW[Azure Firewall] --> Branch[SD-WAN Branch]
```

### 23. Multi-hub Regional Architecture
Distributing network hubs across regions for low-latency access and regional isolation.

```mermaid
graph TD
    Hub_East[East Hub] <-> Hub_West[West Hub]
```

### 24. Shared Services Transit Model
Providing central access to DNS, AD, and Management services across the estate.

```mermaid
graph LR
    Svc[Shared Services] <-> Hub[Hub] <-> Spoke[Workload]
```

### 25. Branch to Azure path
Tracing the journey of branch traffic through SD-WAN to the Azure cloud hub.

```mermaid
graph LR
    Branch[Branch] --> SDWAN[SD-WAN] --> vWAN[Azure Hub]
```

### 26. Datacenter to Azure path
The high-speed arterial path for institutional data center synchronization.

```mermaid
graph LR
    DC[Datacenter] --> ERD[ER Direct] --> Azure[Production VNet]
```

### 27. Cross-region Transit Model
Enabling efficient communication between workloads residing in different Azure regions.

```mermaid
graph LR
    R1[Region A] <-> Peering[Global VNet Peering] <-> R2[Region B]
```

### 28. Multi-subscription Network Model
Governing network connectivity across hundreds of institutional Azure subscriptions.

```mermaid
graph TD
    MG[Management Group] --> HubSub[Hub Sub]
    MG --> AppSub[App Sub]
```

### 29. Segmented Spoke Onboarding
Standardizing how new business units are securely connected to the global hub.

```mermaid
graph LR
    NewApp[New App] --> Scan[Security Review] --> Peer[Peer to Hub]
```

### 30. DNS Hybrid Resolution Flow
Unifying DNS resolution across on-premises and multi-region Azure environments.

```mermaid
graph TD
    Req[Lookup] --> Resolver[Private Resolver] --> OnPrem[DC DNS]
```

### 31. BGP Session Topology
The logical routing foundation for ExpressRoute Direct connectivity.

```mermaid
graph LR
    EdgeA[Edge 1] <-> BGP1[BGP v4] <-> MSEE1[MSEE 1]
    EdgeB[Edge 2] <-> BGP2[BGP v4] <-> MSEE2[MSEE 2]
```

### 32. Route Advertisement Model
Defining which prefixes are announced to Azure and received from the cloud.

```mermaid
graph TD
    DC[DC Prefixes] --> Edge[Edge Router] --> Azure[Azure VNet]
```

### 33. Route Filtering Workflow
Protecting the network by filtering unauthorized or overlapping route advertisements.

```mermaid
graph LR
    Adv[Inbound Route] --> Filter[Route Map] --> Accept[Routing Table]
```

### 34. Asymmetric Routing Risk Model
Identifying and mitigating paths where traffic takes different routes for in/out.

```mermaid
graph TD
    Req[In: Path A] <-> Resp[Out: Path B] --> FW[Dropped by Firewall]
```

### 35. Active/active Traffic Flow
Maximizing link utilization by sending traffic across both ExpressRoute ports.

```mermaid
graph LR
    Port1[50% Load] --- Port2[50% Load]
```

### 36. Active/passive Failover Model
Ensuring deterministic failover by prioritizing a primary link over a standby path.

```mermaid
graph TD
    Primary[Active] --> Fail[Fail] --> Standby[Passive]
```

### 37. Summarization Strategy
Reducing routing table complexity by advertising aggregate network prefixes.

```mermaid
graph LR
    Sub[10.1.0.0/24] --> Sum[10.0.0.0/8] --> Peer[BGP Peer]
```

### 38. Default Route Governance
Managing how the "0.0.0.0/0" route is handled across the hybrid estate.

```mermaid
graph TD
    Azure[Azure] --> ForceTunnel[Force to DC] --> OnPrem[Internet Proxy]
```

### 39. NAT Egress Workflow
Providing secure internet access for cloud resources via centralized NAT gateways.

```mermaid
graph LR
    VM[VM] --> NAT[Azure NAT GW] --> Web[Internet]
```

### 40. East-west Traffic Path
Governing traffic between internal cloud workloads through centralized firewalls.

```mermaid
graph LR
    SpokeA[Source] --> HubFW[Firewall] --> SpokeB[Dest]
```

### 41. Zero trust network model
Enforcing "Never Trust, Always Verify" across every hybrid network segment.

```mermaid
graph TD
    Auth[ID Check] --> Sec[Policy Check] --> Access[Network Grant]
```

### 42. Azure Firewall Insertion Flow
Automatically routing all cross-zone traffic through the Azure Firewall for inspection.

```mermaid
graph LR
    Src[Spoke] --> UDR[User Defined Route] --> FW[Firewall]
```

### 43. IDS/IPS Service Chain Model
Deploying deep packet inspection for every bit of traffic on the ExpressRoute link.

```mermaid
graph TD
    Pkt[Packet] --> IPS[IPS Engine] --> Rule[Threat Found?]
```

### 44. DDoS Protection Workflow
Leveraging Azure's global protection to mitigate massive volumetric network attacks.

```mermaid
graph LR
    Attack[DDoS] --> Detect[Detection] --> Scrub[Global Scrubbing]
```

### 45. Micro-segmentation Topology
Isolating individual application tiers within a VNet using Network Security Groups (NSGs).

```mermaid
graph TD
    Web[Web NSG] --- App[App NSG] --- DB[DB NSG]
```

### 46. RBAC Model
Defining granular network administrator and operator roles for the design portal.

```mermaid
graph TD
    Role[NetAdmin] --> Perm[Manage Circuits]
```

### 47. Secrets Management Flow
Securing BGP authentication keys and port certificates via Azure Key Vault.

```mermaid
graph LR
    App[Engine] --> Vault[Key Vault] --> Secret[BGP Key]
```

### 48. Audit Logging Architecture
The unified path for capturing every network configuration change for compliance.

```mermaid
graph LR
    Act[NetChange] --> Log[Azure Monitor] --> Store[Log Analytics]
```

### 49. Compliance Evidence Workflow
Generating automated reports for network security audits (ISO/SOC2/PCI).

```mermaid
graph TD
    Scan[Scan] --> Report[Evidence PDF] --> Auditor[Audit Ready]
```

### 50. Incident Response Workflow
The automated playbook for responding to network outages or security breaches.

```mermaid
graph TD
    Alarm[Outage] --> Playbook[Failover] --> Notify[NOC Team]
```

### 51. Metrics Pipeline
Transforming raw router telemetry into real-time utilization and health metrics.

```mermaid
graph TD
    SNMP[SNMP/Netflow] --> Prom[Prometheus] --> Graf[Grafana]
```

### 52. Logging Architecture
The multi-layered approach to capturing network and security events.

```mermaid
graph LR
    Log[Log] --> Forwarder[Fluent] --> Hub[Loki/Monitor]
```

### 53. Tracing Model
Observing network request chains across hybrid and multi-cloud environments.

```mermaid
graph TD
    Edge[DC Edge] --> ER[Circuit] --> VNet[Azure VM]
```

### 54. Link Utilization Heatmap
Visualizing bandwidth consumption patterns across global ExpressRoute ports.

```mermaid
graph TD
    Blue[Low] --> Red[High: 90%+]
```

### 55. Capacity Forecast Workflow
Predicting future bandwidth needs based on historical growth trends.

```mermaid
graph LR
    Now[10G] --> Growth[+20%/yr] --> Forecast[Next: 100G]
```

### 56. Circuit Health Monitoring
Continuously validating BGP state, packet loss, and latency for every circuit.

```mermaid
graph TD
    Ping[Latency Check] --> Log[Store] --> Alert[Alert if >20ms]
```

### 57. SLA Reporting Model
Measuring and reporting network availability against institutional SLAs.

```mermaid
graph LR
    Uptime[99.99%] <-> Target[99.9%]
```

### 58. Change Management Lifecycle
Standardizing how network changes are requested, reviewed, and deployed.

```mermaid
graph TD
    Req[Req] --> Peer[Review] --> Deploy[TF Apply]
```

### 59. Maintenance Window Workflow
Coordinating carrier maintenance with institutional workload schedules.

```mermaid
graph LR
    Notify[Carrier Note] --> Schedule[Approved Win] --> Exec[Change]
```

### 60. Runbook Escalation Model
Defining the path from a network alert to a resolved institutional incident.

```mermaid
graph TD
    Alert[Down] --> Runbook[Step 1: Check BGP] --> Resolve[Up]
```

### 61. Executive KPI Review Cycle
Reporting network performance, cost, and risk to the Board and C-suite.

```mermaid
graph TD
    Stats[Stats] --> Deck[Executive Summary]
```

### 62. Cost Allocation Workflow
Attributing hybrid networking costs to specific business units and products.

```mermaid
graph LR
    Bill[Cloud Bill] --> Dept[Finance] --> Allocation[Net Cost]
```

### 63. Chargeback / showback model
Providing transparency into which applications are consuming expensive private links.

```mermaid
graph TD
    AppA[App 1: 5G] --- AppB[App 2: 50M]
```

### 64. Region Benchmark Comparison
Comparing the performance and cost of different Azure networking regions.

```mermaid
graph TD
    East[Cheap] <-> West[Premium]
```

### 65. Carrier Diversification Strategy
Mitigating risk by using multiple independent carriers for ExpressRoute Direct.

```mermaid
graph LR
    Port1[Carrier A] --- Port2[Carrier B]
```

### 66. Sustainability Dashboard Flow
Visualizing the carbon footprint of global hybrid networking infrastructure.

```mermaid
graph TD
    Power[Usage] --> CO2[Carbon Metric]
```

### 67. Quarterly Roadmap Cadence
Reviewing network platform evolution and alignment with business strategy.

```mermaid
graph TD
    Q1[Foundation] --> Q4[Automation]
```

### 68. Board Reporting Model
Communicating hybrid network strategy and risk posture to non-technical leaders.

```mermaid
graph LR
    Strategy[Strategy] --> Risk[Risk Mitigation]
```

### 69. Network Maturity Roadmap
The journey from "Basic VPN" to "Industrialized Global Interconnect."

```mermaid
graph LR
    S1[VPN] --> S4[Elite ERD]
```

### 70. Continuous Improvement Loop
The engine for evolving the network based on real-world performance data.

```mermaid
graph LR
    Watch[Monitor] --> Adapt[Optimization]
```

### 71. Multi-cloud Interconnect Model
Architecting high-speed private links between Azure, AWS, and GCP.

```mermaid
graph LR
    Azure[Azure] <-> Equinix[Edge Hub] <-> AWS[AWS]
```

### 72. AWS Direct Connect comparison
Strategic comparison of Azure ER Direct vs AWS Direct Connect architectures.

```mermaid
graph TD
    ERD[ER Direct] <-> DX[Direct Connect]
```

### 73. GCP Cloud Interconnect comparison
Strategic comparison of Azure ER Direct vs GCP Cloud Interconnect.

```mermaid
graph TD
    ERD[ER Direct] <-> GCI[Cloud Interconnect]
```

### 74. SD-WAN cloud edge pattern
Integrating SD-WAN controllers with Azure vWAN for automated branch connectivity.

```mermaid
graph LR
    SDWAN[Controller] --> API[vWAN API] --> Route[Update Routes]
```

### 75. Edge site connectivity model
Extending the institutional network to factory floors and retail locations.

```mermaid
graph TD
    Edge[Edge Site] --> Hub[Cloud Hub]
```

### 76. Sovereign region design
Architecture for highly regulated or government-isolated network environments.

```mermaid
graph LR
    Gov[Gov Region] <-> Com[Commercial Hub]
```

### 77. M&A network integration flow
Rapidly connecting acquired company networks to the institutional hub.

```mermaid
graph TD
    Acq[Acquisition] --> Audit[Risk Audit] --> Connect[ER Link]
```

### 78. AI traffic optimization concept
Using machine learning to dynamically route traffic based on real-time latency.

```mermaid
graph LR
    AI[Model] --> Route[Optimize Path]
```

### 79. Automation closed-loop model
Self-healing network infrastructure that remediates issues without human input.

```mermaid
graph TD
    Issue[BGP Down] --> Engine[Heal] --> Success[Recovered]
```

### 80. Innovation Portfolio Roadmap
Planning the next 36 months of hybrid network platform evolution.

```mermaid
graph TD
    Now[Now] --> Year3[AI-Native Net]
```

### 81. Terraform provisioning workflow
The automated path for creating and updating global network infrastructure.

```mermaid
graph LR
    Plan[Plan] --> Apply[Apply] --> Live[Live Net]
```

### 82. Drift detection model
Continuously validating that the live network matches the Terraform state.

```mermaid
graph TD
    Live[Live] <-> State[TF State] --> Alert[Drift!]
```

### 83. Backup config lifecycle
Protecting the source of truth for router and network configurations.

```mermaid
graph LR
    Active[Live] --> Backup[Git Store]
```

### 84. Route leak prevention model
Guarding against misconfigured BGP advertisements that can disrupt the internet.

```mermaid
graph TD
    Adv[Adv] --> Guard[Prefix List] --> Safe[Announce]
```

### 85. QoS prioritization workflow
Ensuring mission-critical traffic (Voice/ERP) gets priority over bulk data.

```mermaid
graph LR
    Voice[High Prio] --- Data[Low Prio]
```

### 86. Packet inspection chain
The sequence of security checks for every network packet entering Azure.

```mermaid
graph TD
    Pkt[Packet] --> FW[Firewall] --> IPS[IPS] --> App[VM]
```

### 87. Service provider demarc model
Defining the physical and logical boundaries of carrier responsibility.

```mermaid
graph LR
    DC[Enterprise DC] <-> Demarc[Demarc] <-> ISP[Carrier Network]
```

### 88. Latency baseline model
Measuring and tracking the "speed of light" across the global private backbone.

```mermaid
graph TD
    Target[20ms] <-> Actual[18ms]
```

### 89. Tenant baseline comparison
Comparing the network posture of multiple tenants against a gold standard.

```mermaid
graph TD
    Baseline[Gold] <-> T1[Tenant A]
```

### 90. Global NOC operating model
The institutional structure for 24/7 global hybrid network operations.

```mermaid
graph LR
    Follow[Follow the Sun] --- NOC[Global Center]
```

---

## 🔬 Hybrid Networking Methodology

### 1. The ERD-D Pillars
Our platform is built on four core pillars:
- **Performance**: Maximizing throughput and minimizing latency through direct interconnects.
- **Resilience**: Designing dual-homed, multi-region paths that ensure 99.99% availability.
- **Security**: Enforcing hardware-level encryption and Zero Trust zoning at the edge.
- **Automation**: Eliminating manual network configuration through standardized IaC.

### 2. Connectivity Strategy
We provide a strategic framework for choosing the right connectivity path based on workload sensitivity, bandwidth requirements, and compliance constraints.

---

## 🚦 Getting Started

### 1. Prerequisites
- **Azure Subscription** with permissions for ExpressRoute Direct.
- **Terraform** & **Bicep** (latest versions).
- **Python** (3.11+) for the network engine.

### 2. Local Setup
```bash
# Clone the repository
git clone https://github.com/Devopstrio/expressroute-direct-design.git
cd expressroute-direct-design

# Start the Design Control Plane
docker-compose up --build
```
Access the Portal at `http://localhost:3000`.

---

## 🛡️ Governance & Security
- **Security by Design**: Deep integration with Azure Firewall and MACsec encryption.
- **Compliance Ready**: Built-in evidence generation for network security audits.
- **Audit Ready**: Every change is captured in a centralized log for institutional review.

---
<sub>&copy; 2026 Devopstrio &mdash; Engineering the Future of Industrialized Hybrid Connectivity.</sub>
