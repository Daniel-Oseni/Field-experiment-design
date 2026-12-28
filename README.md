# Field-experiment-design
Randomized field layouts for 48 lima bean accessions in R, using FielDHub alpha lattice and incomplete block designs (288 and 432 plots).

## Objective
Plan a field experiment that compares 48 lima bean accessions under different treatment levels. The aim was to:

- randomize every accession and treatment combination, with 3 replications, so the layout is free of bias;
- group plants into small incomplete blocks of 8, so variation inside the screen house (such as light, temperature and position) is controlled better than with large blocks;
- produce a ready-to-use **fieldbook** (plot number, replicate, block, accession and treatment for every plant) and a picture of the layout.

## Data
- **Input:** an Excel workbook listing the lima bean accessions. There are **48 accessions**, from `TPl-1` to `TPl-2461`.
- **Controls:** 2 of the 48 accessions are controls. They are randomized and replicated exactly like every other accession. 
- **Treatments:** `T1`, `T2` (and `T3` in the second design).
- **Design lists:** `Sheet2` holds the 96 accession and treatment combinations used by the alpha lattice script, and `Sheet3` holds the 144 combinations used by the second script.
 
| | Design 1 | Design 2 |
|---|---|---|
| Role | Main plan | Back-up plan (bigger screen house) |
| Accessions | 48 | 48 |
| Treatments | 2 (T1, T2) | 3 (T1, T2, T3) |
| Combinations to randomize (t) | 96 | 144 |
| Plants per accession | 6 | 9 |
| Total plants | 288 | 432 |

## Methods
 
Both scripts follow the same five steps:
 
1. Read the accession list with `readxl`.
2. Build a treatment list data frame from the `Accession No.` column.
3. Randomize with a FielDHub function, using a fixed seed so the result can be reproduced.
4. Plot the layout.
5. Export the fieldbook to Excel with `writexl`.
 
| Setting | Design 1: alpha lattice | Design 2: lattice |
|---|---|---|
| Script | `2_trt.R` | `3_trt.R` |
| FielDHub function | `alpha_lattice()` | `square_lattice()` |
| Treatments (t) | 96 | 144 |
| Replications (r) | 3 | 3 |
| Block size (k) | 8 plants | 8 plants |
| Blocks per replication | 12 | 18 |
| Total blocks | 36 | 54 |
| Total plants (plots) | 288 | 432 |
| Layout | 24 rows × 12 columns | 36 rows × 12 columns |
| Starting plot number | 101 | 101 |
| Seed | 324 | 435 |
| Locations | 1 | 1 |
| Fieldbook | `Fieldbook_2_trt.xlsx` | `Fieldbook_3_trt.xlsx` |
| Layout plot | `Plot_2_trt.png` | `Plot_3_trt.png` |

Each plot holds one plant, so the number of plots equals the number of plants.
 
**Why incomplete blocks?** With 96 or 144 combinations, a single block per replication would be very large and uneven. Splitting each replication into small blocks of 8 plants keeps plants in similar conditions together, which lowers experimental error.
 
**Fieldbook columns**
 
| Column | Meaning |
|---|---|
| `ID` | Row number in the fieldbook |
| `LOCATION` | Location number (1) |
| `PLOT` | Plot (plant) number |
| `REP` | Replication (1 to 3) |
| `IBLOCK` | Incomplete block within the replication |
| `UNIT` | Position of the plant inside its block (1 to 8) |
| `ENTRY` | Lima bean accession |
| `TREATMENT` | Treatment level (T1, T2 or T3) |

## Key findings
 
I checked both fieldbooks to confirm the designs came out as planned.
 
| Check | Design 1 | Design 2 |
|---|---|---|
| Plants expected (48 accessions × treatments × 3 replications) | 288 | 432 |
| Rows in fieldbook | 288 | 432 |
| Every accession and treatment combination appears exactly 3 times | Yes (96 of 96) | Yes (144 of 144) |
| Each combination appears once in every replication | Yes | Yes |
| All 48 accessions in the list are present | Yes | Yes |
| Every block has exactly 8 plants | Yes (36 blocks) | Yes (54 blocks) |
| Plot numbers are unique | Yes (101 to 396) | Yes (101 to 532) |
 
### Layouts
 
FielDHub titles these pictures "Field Layout", but they show the arrangement of plants in the screen house.
 
**Design 1: alpha lattice, 24 × 12**
 
![Alpha lattice layout](Plot_2_trt.png)
 
**Design 2: lattice design, 36 × 12**
 
![Lattice design layout](Plot_3_trt.png)
 
Each coloured cell is one plot (one plant), labelled with the accession and its treatment (for example `TPl-1607_T2`). The thick black lines separate the replications.
 
## How to reproduce
 
1. Install R and RStudio, then install the packages:
 
```r
install.packages(c("readxl", "FielDHub", "writexl"))
```
 
2. Put the Excel workbook in the same folder as the scripts. The scripts read it by name in line 4, so keep the file name and the code in step.
3. Run `2_trt.R` for Design 1 and `3_trt.R` for Design 2. The key calls are:
 
```r
# Design 1: alpha lattice
plan <- alpha_lattice(t = 96, k = 8, r = 3, plotNumber = 101,
                      seed = 324, data = treatment_list)
 
# Design 2: lattice design
plan1 <- square_lattice(t = 144, r = 3, k = 8, plotNumber = 101,
                        seed = 435, data = treatment_list1)
```
 
4. Each script plots the layout and saves the fieldbook as `Fieldbook.xlsx` (Design 1) and `Fieldbook1.xlsx` (Design 2). The copies kept in this repository are named `Fieldbook_2_trt.xlsx` and `Fieldbook_3_trt.xlsx`.
 
Using the same seed with the same package version gives the same layout.

## Limitations and next steps
 
- **Design 2 is not a true square lattice.** A square lattice needs the block size to equal the square root of the number of treatments, so 144 treatments would need blocks of 12 (12 blocks of 12 per replication). This design uses blocks of 8 (18 per replication), so it behaves like an alpha-type incomplete block design. Next step: re-run `3_trt.R` with `k = 12`, or rename the design.
- **Treatments are randomized as part of the entry list.** Each accession and treatment combination is placed as its own entry. If a treatment has to be applied to a whole bench or section of the screen house, a split-plot design may suit better.
