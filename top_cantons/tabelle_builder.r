
create_table <- function(lang_col, vorlage_col) {
  
  all_tabs <- lapply(1:6, function(i) {
    
    data_i <- cant %>% 
      filter(issue_number == i)
    
    tab_i <- data_i %>%
      select({{ lang_col }}, 
             cantonJaStimmenInProzent, 
             cantonNoStimmenInProzent, 
             everything()) %>%
      slice_max(order_by = cantonJaStimmenInProzent, n = 3) %>%
      mutate(cantonNoStimmenInProzent = NA_real_) %>%
      bind_rows(
        data_i %>%
          slice_max(order_by = cantonNoStimmenInProzent, n = 3) %>%
          mutate(cantonJaStimmenInProzent = NA_real_)
      ) %>%
      add_row(
        !!as.name(lang_col) := data_i[[vorlage_col]][1], 
        .before = 1
      )
    
    tab_i
  })
  
  bind_rows(all_tabs)
}




replace_na_with_space <- function(df) {
  df %>%
    mutate(across(everything(), ~ ifelse(is.na(.), " ", .)))
}

# Créer tableau
tabelle_fr <- create_table("Kanton_f", "Vorlage_f") %>%
  replace_na_with_space()

tabelle_de <- create_table("Kanton_d", "Vorlage_d") %>%
  replace_na_with_space()

tabelle_it <- create_table("Kanton_i", "Vorlage_i") %>%
  replace_na_with_space()






####

tabelle_fr <- tabelle_fr %>%
  select(Kanton_f,Wappen,cantonJaStimmenInProzent,cantonNoStimmenInProzent) %>%
  rename(Canton = Kanton_f,
         " " = Wappen,
         Oui = cantonJaStimmenInProzent,
         Non = cantonNoStimmenInProzent)

tabelle_de <- tabelle_de %>%
  select(Kanton_d,Wappen,cantonJaStimmenInProzent,cantonNoStimmenInProzent) %>%
  rename(Kanton = Kanton_d,
         " " = Wappen,
         Ja = cantonJaStimmenInProzent,
         Nein = cantonNoStimmenInProzent)

tabelle_it <- tabelle_it %>%
  select(Kanton_i,Wappen,cantonJaStimmenInProzent,cantonNoStimmenInProzent) %>%
  rename(Cantone = Kanton_i,
         " " = Wappen,
         Si = cantonJaStimmenInProzent,
         No = cantonNoStimmenInProzent)
