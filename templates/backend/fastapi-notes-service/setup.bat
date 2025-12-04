@echo off
echo Membuat virtual environment...
python -m venv venv

echo Aktivasi virtual environment...
call venv\Scripts\activate

echo Upgrade pip...
python -m pip install --upgrade pip

echo Install dependencies...
pip install -r requirements.txt

echo Setup selesai!
echo Jalankan 'run.bat' untuk start server
pause