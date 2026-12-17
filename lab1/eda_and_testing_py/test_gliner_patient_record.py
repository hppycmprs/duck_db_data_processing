from gliner import GLiNER
from pathlib import Path
from presidio_anonymizer import AnonymizerEngine
from presidio_anonymizer.entities import RecognizerResult # imported in order to convert results from GLiNER to Presidio

anonymizer = AnonymizerEngine()

model = GLiNER.from_pretrained("knowledgator/gliner-x-large") # had to use the slightly larger model here in order for it to interpret the different labels properly

pat_rec = Path("data/1_patient_record.txt").read_text(encoding="utf-8")

labels = [
    "patient name",
    "date of birth",
    "social security number",
    "medical record number",
    "phone number",
    "address",
    "visit date",
    "physician name",
    "insurance company",
    "insurance number",
    "hospital name"
]

analysis_results = model.predict_entities(
    pat_rec,
    labels,
    threshold=0.4, # had to lower the score threshold in order for the model to include Mr.Hargrove, Dr.Chen and the insurance number
)

conv_res_gli_to_pres = [] # creating empty list in which to store the converted results

for result in analysis_results:
    entity = RecognizerResult(entity_type=result["label"], start=result["start"], end=result["end"], score=result["score"]) # Converts GLiNER dictionaries into Presidio RecognizerResult objects.
    conv_res_gli_to_pres.append(entity)

anonymizer_results = anonymizer.anonymize(text=pat_rec, analyzer_results=conv_res_gli_to_pres)

print(anonymizer_results.text)

#Path("masked_data/masked_pat_rec_gliner.txt").write_text(anonymizer_results.text, encoding="utf-8")