@echo off
echo Aktivasi virtual environment...
call venv\Scripts\activate

echo Install/Update dependencies...
pip install -r requirements.txt

echo Menjalankan FastAPI server...
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

pause