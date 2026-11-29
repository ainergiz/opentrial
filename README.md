# opentrial

My goal with opentrial is to unify all publicly available clinical trial data in one clean place and build the tooling for agent swarms to mine it deeply.

My bet is that there are major undiscovered findings buried in this data patterns beyond the bandwidth of any single research group, even with SOTA LLMs. And even when private groups find them, incentives rarely push them to publish. Autonomous swarms paired with an open community can go far deeper, surfacing efficacy, safety, and repurposing signals that were missed or never announced.

Clinical trials today are opaque and hard to reason about. Let's make them visible with opentrial.

> **Status:** Active private build. Public data release, Python SDK, MCP server, and benchmarks coming soon.
>
> Open to contributors and suggestions

## current lakehouse inventory (`30` Schemas · `784` Tables/Views)

| Domain | Highlights |
|---|---|
| **Clinical Trials & History** | `613k` ClinicalTrials.gov records, `116` monthly AACT point-in-time snapshots (`2017–2026`), `44k` EU CTR, `13k` EU CTIS, 5 additional global registries, `2.43M` trial–paper links |
| **Regulatory & Protocol Docs** | `21M` FAERS reports, `265k` FDA labels, `1.5M+` FDA review pages, `140k+` EMA EPAR pages, `3.44M` redacted CT.gov protocol/SAP pages, `3,022` structured SAP designs, CRL & regulatory dossiers |
| **AMR & Microbiome** | `8.08M` rows across `75` tables: `892k` clinical isolate genotype–MICs, `72.5k` AMR plasmids, CARD/AMRFinderPlus/ResFinder/WHO *Mtb*/FungAMR, β-lactamase alleles, phage/CRISPR, `8k` AMPs, gut collateral damage, pharmacomicrobiomics, MIBiG BGCs, CO-ADD & Gram-negative eNTRy permeation |
| **MedChem, SAR & 3D Structures** | ChEMBL 37, Open Targets `26.09`, FDA UNII/MONDO/HGNC/RxNorm, `55k` halogen MMPs, `35k` chiral switches, `11.4k` degraders, `46.9k` PDBbind+ rows (v2020/R1, `k_off` kinetics, CASF-2016, PLANET) |
| **Pharmacology, ADMET & PGx** | `68` translational atlases (`6.49M` rows: Monte Carlo PTA, site PK, TDM, organ toxicity, FDA shortages, β-lactam R1 cross-reactivity) + `391k` PharmGKB/ClinPGx rows |
| **Open Literature** | `41.5M` PubMed records, `808k` PMC articles, `10,609` verbatim-verified CC-BY/CC0 clinical evidence extractions across 10 disjoint ID/AMR/pharmacology corpora |
| **Benchmarks & Eval** | `41` leak-free ML benchmarks (`1.31M` rows, strict scaffold/sequence/temporal splits) + verifiable RL environments |

### licence model

All ingested data is tracked at row level under three fail-closed tiers:

- `commercial_permissive` — US Gov public domain, CC0, CC BY
- `share_alike` — CC BY-SA (e.g., ChEMBL 37)
- `research_only` — Academic / non-commercial (e.g., PharmGKB/ClinPGx, PDBbind+, AGORA2, BioLiP, BindingDB)

Personal contact/author PII, raw unredacted trial PDFs, and restricted third-party vocabularies (MedDRA, SNOMED CT) are excluded from public releases.

## roadmap

- [ ] Expand coverage: OpenAlex, USPTO PatentsView, SEC EDGAR, NHANES, FDA review OCR backfill, and pending academic sources (UMLS, HMDB, WHO ICTRP, DrugBank, COSMIC/OncoKB)
- [ ] Publish clean `commercial_permissive` DuckDB/Parquet snapshot & academic build manifests
- [ ] Open-source the fail-closed Python SDK & MCP server
- [ ] Release leak-free clinical-translation ML benchmark suite
- [ ] Run open multi-agent discovery sweeps (AMR salvage combinations, outcome-switching audits, FDA/EMA divergence, living clinical reviews)
