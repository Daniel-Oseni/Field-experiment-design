library(readxl)
library(FielDHub)

dat1 <- read_excel("Lima bean for Victory Iwu..xlsx", sheet = "Sheet3")
dat1

entry <- dat1$`Accession No.`

treatment_list1 <- data.frame(list(Entry = entry, Accession = dat1$`Accession No.`))

plan1 <- square_lattice(t = 144, r = 3, k = 8, plotNumber = 101, 
                        seed = 435, data = treatment_list1)
plot(plan1)


FieldBook1 <- plan1$fieldBook
View(FieldBook1)
writexl::write_xlsx(FieldBook1, path = "Fieldbook1.xlsx")
