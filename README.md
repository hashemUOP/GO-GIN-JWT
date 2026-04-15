correct credentials: username: admin password: 1234

1. POST /login — Validates user credentials and returns a JWT token in the response body upon successful authentication (e.g., for admin users if credentials are valid).

2. In Flutter, the JWT token received from the /login response is stored locally on the device (Flutter branch) for future authenticated requests.
   
3. GET /api/profile — Authenticates the request using a Bearer JWT token provided in the Authorization header and returns the user’s profile data, including the assigned role (e.g., admin, user, etc.).

when user logsout token gets deleted
