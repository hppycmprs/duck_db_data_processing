from gliner import GLiNER
from pathlib import Path
from presidio_anonymizer import AnonymizerEngine
from presidio_anonymizer.entities import RecognizerResult

anonymizer = AnonymizerEngine()

model = GLiNER.from_pretrained("knowledgator/gliner-x-small")

mail_sv = Path("data/3_mail_sv.txt").read_text(encoding="utf-8")

labels = [
    "person",
    "gatuadress",
    "postnummer",
    "stad",
    "personnummer",
    "telefonnummer",
    "e-postadress",
    "kortnummer",
    "kortets utgångsdatum",
    "företag",
    "ärendenummer"
]

analysis_results = model.predict_entities(
    mail_sv,
    labels,
    threshold=0.5
)

conv_res_gli_to_pres = [] # creating empty list in which to store the converted results

for result in analysis_results:
    entity = RecognizerResult(entity_type=result["label"], start=result["start"], end=result["end"], score=result["score"]) # creating an instance of RecognizerResult where we convert results from GLiNER to Presidio
    conv_res_gli_to_pres.append(entity)

anonymizer_results = anonymizer.anonymize(text=mail_sv, analyzer_results=conv_res_gli_to_pres)

print(anonymizer_results.text)

#Path("masked_data/masked_mail_sv_gliner.txt").write_text(anonymizer_results.text, encoding="utf-8")