# Client Setup & Execution Guide
## Road Safety Intelligence System (RSIS)

This guide walks you through running the **Road Safety Intelligence System (RSIS)** on any Windows, macOS, or Linux computer.

---

### Option 1: One-Click Quick Launch (Windows - Recommended)
1. Extract the zip file to any folder on your laptop (e.g., `C:\Projects\road-safety-intelligence` or Desktop).
2. Ensure **Python 3.10, 3.11, or 3.12** is installed (check *"Add Python to PATH"* when installing Python).
3. Double-click **`run_app.bat`**.
   * It will automatically create a local virtual environment `.venv`.
   * It will install all dependencies from `requirements.txt`.
   * It will launch the Flask application and open your browser to **http://127.0.0.1:5000**.

---

### Option 2: Running with Google Antigravity (Pair Programming / AI Assistant)
1. Install and launch **Google Antigravity**.
2. Open this folder in Antigravity (`File -> Open Folder` -> select `road-safety-intelligence`).
3. In the Antigravity prompt, type:
   > *"Run the project"* or *"Start the web server"*
4. Antigravity will automatically detect `requirements.txt` and `app.py`, start the local server, and provide the live link (`http://127.0.0.1:5000`).

---

### Option 3: Manual Terminal Command (Windows / macOS / Linux)

#### 1. Open Terminal / PowerShell in this directory:
```bash
cd road-safety-intelligence
```

#### 2. Create and Activate Virtual Environment:
* **Windows (PowerShell):**
  ```powershell
  python -m venv .venv
  .\.venv\Scripts\Activate.ps1
  ```
* **macOS / Linux:**
  ```bash
  python3 -m venv .venv
  source .venv/bin/activate
  ```

#### 3. Install Dependencies:
```bash
pip install -r requirements.txt
```

#### 4. Run the Application:
```bash
python app.py
```

#### 5. Open in Web Browser:
Navigate to:
👉 **http://127.0.0.1:5000**

---

### Key Application Modules
1. **Welcome & Overview (`/`)**: System architecture, live KPIs, emergency action protocols.
2. **India Road Accident Risk Analysis (`/india-analysis`)**: 6-parameter what-if risk simulator with 84.83% ML accuracy.
3. **Bengaluru Hotspot Prediction (`/bengaluru-hotspots`)**: 207,617 CAS IoT vehicle alerts mapped across 50 BBMP wards.
4. **Karnataka Severity Analysis (`/karnataka-analysis`)**: Geospatial GIS mapping across 31 districts with 80.71% ML accuracy.

---

### Automated Verification
To run all 22 automated tests and verify system integrity:
```bash
python -m unittest discover -s tests -v
```
All 22 unit tests should return `OK`.
