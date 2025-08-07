# Project A-B

## Installation Steps

1. **Clone the Repository:**
    ```sh
    git clone https://gitlab.trendz.vn/swinburne-talent-matching/project-a-b.git
    cd project-a-b
    ```

2. **Install Ollama:**
    - **Download and Install Ollama:**
      Visit the Ollama website to download and install Ollama for your operating system.
    - **Add Ollama to System Path:**
      Ensure that the Ollama executable is added to your system's PATH environment variable.
    - **Pull Mistral Model:**
      ```sh
      ollama pull mistral
      ```

3. **Install AI Integration Dependencies:**
    ```sh
    cd AI_integration
    python -m venv venv
    source venv/bin/activate  # On Windows use `venv\Scripts\activate`
    pip install -r requirements.txt
    ```

4. **Install Server Dependencies:**
    ```sh
    cd ../server
    npm install
    ```

5. **Install Frontend Dependencies:**
    ```sh
    cd ../
    npm install
    ```

## Running the Project

1. **Start the AI Integration Service:**
    ```sh
    cd AI_integration
    source venv/bin/activate  # On Windows use `venv\Scripts\activate`
    uvicorn main:app --reload --port 5001
    ```

2. **Start the Server:**
    ```sh
    cd ../server
    npm start
    ```

3. **Start the Frontend:**
    ```sh
    cd ../
    npm run dev
    ```