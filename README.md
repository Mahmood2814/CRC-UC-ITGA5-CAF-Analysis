# CRC-UC-ITGA5-CAF-Analysis
R scripts, processed datasets, statistical analyses and molecular modelling files for the study of cancer-associated fibroblasts and ITGA5 in colorectal cancer and ulcerative colitis.
## Research Workflow

```mermaid
flowchart TD

    A["GSE39582: CRC Discovery Cohort<br/>584 Expression Profiles"]
    B["WGCNA and CAF Characterization"]
    C["Top 100 CAF-Associated Genes"]
    D["CAF Subtypes: CMS, MMR and TNM"]
    E["TCGA-COAD Assessment"]
    F["Cross-Disease Gene Intersection"]
    G["GSE206285<br/>839 UC-Upregulated Genes"]
    H["DiSignAtlas<br/>1000 CRC-Upregulated Genes"]
    I["11 Shared Candidate Genes"]
    J["ITGA5 Prioritization"]
    K["Single-Cell Transcriptomics"]
    L["Cellular Characterization"]
    M["STRING Protein Association Network"]
    N["HDOCK Molecular Docking"]
    O["ITGA5-1241: Shiva-1"]
    P["ITGA5-3736: GA-W4"]
    Q["300 ns Molecular Dynamics"]
    R["RMSD, RMSF, Rg and SASA"]
    S["Contacts, PCA, FEL and DCCM"]
    T["MM/PBSA Binding Energetics"]
    U["Computational Evaluation of ITGA5-Peptide Interactions"]

    A --> B
    B --> C
    B --> D
    C --> E
    C --> F
    G --> F
    H --> F
    F --> I
    I --> J
    K --> L
    L --> J
    J --> M
    J --> N
    N --> O
    N --> P
    O --> Q
    P --> Q
    Q --> R
    Q --> S
    Q --> T
    R --> U
    S --> U
    T --> U

    classDef dataset fill:#DCEBFA,stroke:#3973AC,color:#123456
    classDef analysis fill:#D5F0EA,stroke:#348C80,color:#164E43
    classDef target fill:#FCE5CD,stroke:#C47B26,color:#663C12
    classDef simulation fill:#E8DDF5,stroke:#8055B0,color:#452568
    classDef result fill:#DDEED8,stroke:#508B42,color:#234C1D

    class A,G,H,K dataset
    class B,C,D,E,F,L analysis
    class I,J,M target
    class N,O,P,Q simulation
    class R,S,T,U result
```
