# A code to query only cenobamate in RPDR medication.txt data
# Library and Path setting ------------------------------------------------
library(readr)
library(dplyr)
library(stringr)
library(lubridate)

file_path <- "/Users/yj/Partners HealthCare Dropbox/Yeo-Jun Yoon/Cenobamate studies/Cenobamate_outpatients/JL140_20251204_114811_BWH_Med.txt"


# Read file ---------------------------------------------------------------

med_df <- read_delim(
  file = file_path,
  delim = "|",
  col_types = cols(.default = "c")
)


# Filter cenobamate and Xcopri --------------------------------------------
ceno_df <- med_df %>%
  filter(
    str_detect(
      Medication,
      regex("cenobamate|xcopri", ignore_case = TRUE)
    )
  )

ceno_sorted <- ceno_df %>%
  mutate(
    Medication_Date_parsed = mdy(Medication_Date)
  ) %>%
  arrange(EMPI, Medication_Date_parsed, Medication_Date_Detail)  # EMPI별, 오래된 날짜부터



# 저장 (EMPI별로 정렬된 결과)
write.csv(ceno_sorted, "cenobamate_filtered.csv", row.names = FALSE)
print(ceno_df)
