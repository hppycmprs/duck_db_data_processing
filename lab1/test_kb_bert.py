from transformers import pipeline
import pandas as pd
import duckdb
import polars
from pathlib import Path
import regex as re

ner = pipeline(
    "ner",
    model="sprakbanken-se/KB-bert-swedish_PI-detection-detailed", # previously tested model 
    aggregation_strategy="simple"
)

mail3 = Path("data/3_mail_sv.txt").read_text(encoding="utf-8")

analyse_results = ner(mail3)

for result in analyse_results:
    print(result)







# Started trying to combine results from KB-Bert with regex until we found GLiNER

# mail3_regex_results = re.finditer(r"(?<!\d)(\d{2})?\d{6}[-+]?\d{4}(?!\d)", mail3)

#pers_no =[]

#for result in mail3_regex_results:
#    pers_no_dict = {
#        "entity_group": "PER.NO",
#        "score": None,
#        "word": result.group(),
#        "start": result.start(),
#        "end": result.end()
#        }
#    pers_no.append(pers_no_dict)

# We had an idea to save all PII in a database or dataframe, but decided to ditch that idea

#df_pandas = pd.DataFrame(analyse_results)
#print(df_pandas)

