with open("data/2_mail_en.txt") as f:
    mail2 = f.read()

print(mail2)

from presidio_analyzer import AnalyzerEngine
from presidio_anonymizer import AnonymizerEngine

analyzer = AnalyzerEngine()
anonymizer = AnonymizerEngine()

analyzer_results = analyzer.analyze(text=mail2, language="en", allow_list=["March 14th"], allow_list_match="exact")
print(analyzer_results)

anonymizer_results = anonymizer.anonymize(text=mail2, analyzer_results=analyzer_results)
print(anonymizer_results)

print(anonymizer_results.text)

fully_masked_mail2 = anonymizer_results.text.replace("742 Evergreen Terrace", "<LOCATION>").replace("IL 62704", "<LOCATION>").replace("Visa", "<CARD_BRAND>").replace("4242", "<CREDIT_CARD_ENDING>")
print(fully_masked_mail2)

#with open("masked_data/masked_mail_en_pres.txt", "w", encoding="utf-8") as f_write:
#    f_write.write(fully_masked_mail2)