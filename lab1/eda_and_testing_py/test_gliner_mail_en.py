from gliner import GLiNER
from pathlib import Path
from presidio_anonymizer import AnonymizerEngine
from presidio_anonymizer.entities import RecognizerResult

anonymizer = AnonymizerEngine()

model = GLiNER.from_pretrained("knowledgator/gliner-x-small") # the smaller model was sufficient here to interpret all labels correctly

mail_en = Path("data/2_mail_en.txt").read_text(encoding="utf-8")

labels = [ # intentionally excluded order date as a label, since that piece of information could be useful for customer support, imaginatively speaking
    "person",
    "email",
    "phone number",
    "address",
    "payment card brand",
    "credit card suffix",
    "credit card number",
    "credit card expiration date"
]

analysis_results = model.predict_entities(
    mail_en,
    labels,
    threshold=0.49 # lowered score threshold from 0.5 to 0.49 in order to include credit card suffix in results, which had a score of approx 0.499
)

conv_res_gli_to_pres = [] # creating empty list in which to store the converted results

for result in analysis_results:
    entity = RecognizerResult(entity_type=result["label"], start=result["start"], end=result["end"], score=result["score"]) # creating an instance of RecognizerResult where we convert results from GLiNER to Presidio
    conv_res_gli_to_pres.append(entity)

anonymizer_results = anonymizer.anonymize(text=mail_en, analyzer_results=conv_res_gli_to_pres)

print(anonymizer_results.text)

#Path("masked_data/masked_mail_en_gliner.txt").write_text(anonymizer_results.text, encoding="utf-8")