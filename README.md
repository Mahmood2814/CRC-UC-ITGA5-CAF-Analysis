## Research Workflow

```mermaid
flowchart TD

    A["GSE39582<br/>CRC cohort (n=584)"]
    B["WGCNA + CAF scoring"]
    C["Top 100 CAF genes"]
    D["CAF subtype analysis<br/>CMS, MMR, TNM"]
    E["TCGA-COAD validation"]

    F["GSE206285<br/>UC upregulated genes"]
    G["DiSignAtlas<br/>CRC upregulated genes"]
    H["Cross-disease overlap"]
    I["11 shared genes"]

    J["Single-cell analysis"]
    K["Cell-type characterization"]
    L["ITGA5 prioritization"]

    M["STRING network"]
    N["HDOCK docking"]
    O["ITGA5-1241<br/>Shiva-1"]
    P["ITGA5-3736<br/>GA-W4"]

    Q["300 ns molecular dynamics"]
    R["RMSD, RMSF, Rg, SASA"]
    S["Contacts, PCA, FEL, DCCM"]
    T["MM/PBSA"]

    U["Computational evaluation<br/>of ITGA5-peptide interactions"]

    A --> B
    B --> C
    B --> D
    C --> E
    C --> H
    F --> H
    G --> H
    H --> I
    J --> K
    K --> L
    I --> L
    L --> M
    L --> N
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
```
