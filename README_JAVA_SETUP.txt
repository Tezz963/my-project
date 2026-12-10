CROPCARE360 - JAVA BACKEND + LOGIN / REGISTER
================================================

REQUIREMENTS
- Windows 10/11
- Java JDK 17 or newer
- Internet connection for the first run (Maven and Java dependencies / AI model download)

START
1. Extract the complete ZIP to a normal folder (not inside the ZIP preview).
2. Double-click start.bat.
3. Wait until Spring Boot reports that it has started on port 8080.
4. Open http://127.0.0.1:8080 in Chrome or Edge.
5. Create an account using your name, email and a password of at least 8 characters.
6. The site will open after registration. On later visits, sign in with the same email and password.

LOGIN / REGISTER
- Accounts are stored in a local H2 database file named cropgenius-users in this project folder.
- Passwords are hashed with BCrypt; plain-text passwords are not stored.
- The login session is held in an HTTP-only browser session cookie.
- Keep the black Command Prompt window open while using the website.
- Use Sign out in the website header to end your session.

PORTABILITY
When copying this project to another computer, copy the complete project folder. Java is required on that computer. The first run on that computer downloads Maven and required dependencies. The local account database is stored in cropgenius-users.mv.db; copy it too if you want to retain accounts on the other computer. Otherwise, register a new account there.

NOTES
- This is a local prototype configured to listen on 127.0.0.1 only. It is not configured for public internet deployment.
- Do not reuse an important password for this demo.
- Crop disease assessment requires the AI model download on first use and an internet connection if the model is not already cached.
