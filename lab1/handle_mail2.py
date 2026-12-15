with open("data/2_mail_en.txt") as f:
    mail2 = f.read()

from presidio_analyzer import AnalyzerEngine
from presidio_anonymizer import AnonymizerEngine

analyzer = AnalyzerEngine()
anonymizer = AnonymizerEngine()

analyzer_results = analyzer.analyze(text=mail2, language="en", allow_list=["March 14th"], allow_list_match="exact")

anonymizer_results = anonymizer.anonymize(text=mail2, analyzer_results=analyzer_results)

fully_masked_mail2 = anonymizer_results.text.replace("742 Evergreen Terrace", "<LOCATION>").replace("IL 62704", "<LOCATION>").replace("Visa", "<CARD_BRAND>").replace("4242", "<CREDIT_CARD_ENDING>")

with open("masked_data/masked_mail2.txt", "w", encoding="utf-8") as f_write:
    f_write.write(fully_masked_mail2)