1. req POST /login => generates a jwt to admin if credentials are correct
2. in flutter the jwt from /login response are stored locally (branch flutter)
3. GET /api/profile — Authenticates the request using a Bearer JWT token provided in the Authorization header and returns the user’s profile data, including the assigned role (e.g., admin, user, etc.).
