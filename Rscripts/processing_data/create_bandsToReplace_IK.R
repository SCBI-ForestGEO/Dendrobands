## getting a list of all trees that need new bands

library(tidyverse)

masterSheet <- read_csv("C:/Users/kennedyia/OneDrive - Smithsonian Institution/Documents/GitHub/Dendrobands/data/scbi.dendroAll_2026.csv")

dendro_trees <- read_csv("C:/Users/kennedyia/OneDrive - Smithsonian Institution/Documents/GitHub/Dendrobands/data/dendro_trees.csv")
head(masterSheet)

# first filtering to just rows with string "RE" in codes (which indicates it needs a band replaced), and then keeping just one row per tag.
re_tags <- masterSheet %>%
  filter(str_detect(codes, regex("\\bRE\\b", ignore_case = TRUE))) %>%
  arrange(tag, desc(year), desc(month), desc(day)) %>%  # most recent RE row first
  distinct(tag, .keep_all = TRUE) %>%                   # one row per tag
  select(tag, sp, quadrat, measure, dbh, new.band, codes, notes)

# just the vector of unique tag numbers
re_tag_list <- re_tags$tag

# next cross-reference with dendro_trees.csv the bands that are meant to be removed from the data

#merging dendro end year on to re_tags
re_tags <- re_tags %>%
  left_join(
    dendro_trees %>% select(tag, dendro.end.year),
    by = "tag"
  )

write.csv(re_tags,"C:/Users/kennedyia/OneDrive - Smithsonian Institution/Documents/GitHub/Dendrobands/maintenance/bandsToReplace_winter_26_27.csv" )
