import json
import google.generativeai as genai
from django.conf import settings

# Configure Gemini
genai.configure(api_key=settings.GOOGLE_API_KEY)


def generate_mcq(topic, difficulty="Easy", question_type="MCQ", count=1):

    model = genai.GenerativeModel("gemini-2.5-flash")

    prompt = f"""
You are an experienced clinical psychologist.

Generate {count} OCD (Obsessive Compulsive Disorder) screening {question_type} question(s).

Topic:
{topic}

Difficulty:
{difficulty}

Return ONLY valid JSON.

If count is 1 return:

{{
    "question":"",
    "option1":"Never",
    "option2":"Rarely",
    "option3":"Often",
    "option4":"Always",
    "answer":""
}}

Rules:

1. Questions should assess OCD symptoms.
2. Professional language.
3. Maximum 25 words.
4. Options must ALWAYS be:

Never
Rarely
Often
Always

5. answer should be empty.
6. Return only JSON.
"""

    try:

        response = model.generate_content(prompt)

        text = response.text.strip()

        text = text.replace("```json", "")
        text = text.replace("```", "")
        text = text.strip()

        data = json.loads(text)

        return data

    except Exception as e:

        return {
            "error": str(e)
        }