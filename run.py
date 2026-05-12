"""
Main Flask Application Entry Point
"""

from app import create_app

app = create_app()

if __name__ == '__main__':
    print("=" * 60)
    print("TECHNOVA UNIVERSITY - Student Management System")
    print("Flask Backend Server")
    print("=" * 60)
    print("\nStarting server...")
    print("API Endpoints:")
    print("  - POST   /api/auth/login")
    print("  - POST   /api/auth/signup")
    print("  - GET    /api/students/")
    print("  - POST   /api/students/")
    print("  - GET    /api/students/<nim>")
    print("  - PUT    /api/students/<nim>")
    print("  - DELETE /api/students/<nim>")
    print("  - GET    /api/students/search?q=<query>")
    print("  - GET    /api/students/statistics")
    print("  - GET    /api/algorithms/search?nim=<nim>")
    print("  - POST   /api/algorithms/sort")
    print("  - GET    /api/algorithms/complexity")
    print("\n" + "=" * 60 + "\n")
    
    app.run(host='0.0.0.0', port=5000, debug=True)
