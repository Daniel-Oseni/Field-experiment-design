library(readxl)
library(FielDHub)

dat <- read_excel("Lima bean for Victory Iwu..xlsx", sheet = "Sheet2")
dat

entry <- dat$`Accession No.`

treatment_list <- data.frame(list(Entry = entry, Accession = dat$`Accession No.`))

plan <- alpha_lattice(t = 96, k = 8 , r = 3,  plotNumber = 101,
                      seed = 324,  data = treatment_list)
plot(plan)

FieldBook <- plan$fieldBook
View(FieldBook)
writexl::write_xlsx(FieldBook, path = "Fieldbook.xlsx")

