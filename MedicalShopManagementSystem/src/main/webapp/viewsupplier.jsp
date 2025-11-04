<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <title>Supplier Profile | MediStore</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <!-- AOS Animation -->
  <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

  <style>
    * {
      font-family: 'Poppins', sans-serif;
      scroll-behavior: smooth;
    }

    body {
      background: url('https://assets.contenthub.wolterskluwer.com/api/public/content/e6cb7cdca47a466ea505659b1ceb2bc6?v=fbad7082') center/cover no-repeat;
      background-attachment: fixed;
      color: #0d2558;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    /* Overlay */
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      background: rgba(13, 37, 88, 0.6);
      z-index: -1;
    }

    /* Navbar */
    .navbar {
      background: linear-gradient(90deg, #0d2558, #133e91);
      padding: 15px 0;
    }

    .navbar-brand {
      font-weight: 700;
      color: #fff !important;
      font-size: 1.6rem;
    }

    .nav-link {
      color: #fff !important;
      font-weight: 500;
      transition: 0.3s;
    }

    .nav-link:hover {
      color: #ffd700 !important;
      transform: scale(1.05);
    }

    /* Profile Card */
    .profile-section {
      flex: 1;
      padding: 80px 0;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .profile-card {
      background: rgba(255, 255, 255, 0.95);
      border-radius: 30px;
      padding: 40px;
      width: 100%;
      max-width: 550px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.35);
      text-align: center;
      backdrop-filter: blur(10px);
      animation: fadeIn 1.2s ease forwards;
    }

    @keyframes fadeIn {
      0% { opacity: 0; transform: scale(0.9); }
      100% { opacity: 1; transform: scale(1); }
    }

    .profile-card h2 {
      color: #0d2558;
      font-weight: 700;
      margin-bottom: 25px;
    }

    .profile-item {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background: rgba(230, 240, 255, 0.9);
      border-radius: 12px;
      padding: 12px 18px;
      margin-bottom: 12px;
      color: #2c3e50;
      font-size: 16px;
    }

    .profile-item span.label {
      font-weight: 600;
      color: #0d2558;
    }

    /* Buttons */
    .btn-container {
      margin-top: 25px;
    }

    .btn-blue {
      background-color: #0d2558;
      color: #fff;
      font-weight: 600;
      border-radius: 25px;
      padding: 10px 28px;
      border: none;
      transition: 0.3s;
      text-decoration: none;
      display: inline-block;
    }

    .btn-blue:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-3px);
    }

    .btn-green {
      background-color: #28a745;
      color: #fff;
      font-weight: 600;
      border-radius: 25px;
      padding: 10px 28px;
      border: none;
      transition: 0.3s;
      text-decoration: none;
      display: inline-block;
    }

    .btn-green:hover {
      background-color: #1e7e34;
      transform: translateY(-3px);
    }

    /* Footer */
    footer {
      background: linear-gradient(90deg, #133e91, #0d2558);
      color: #fff;
      text-align: center;
      padding: 20px 0;
      font-size: 15px;
    }
  </style>
</head>

<body>
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container">
      <a class="navbar-brand" href="supplier.jsp"><i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link" href="supplier.jsp">Home</a></li>
          <li class="nav-item"><a class="nav-link active" href="viewsupplier">View Profile</a></li>
          <li class="nav-item"><a class="nav-link" href="viewmedicines">View Medicines</a></li>
          <li class="nav-item"><a class="nav-link" href="addmedicine.jsp">Add Medicine</a></li>
          <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Profile Section -->
  <section class="profile-section" style="margin-top: 40px">
    <div class="profile-card" data-aos="fade-up">
      <c:if test="${not empty supplier}">
        <h2><i class="fa-solid fa-user me-2"></i>${supplier.name}</h2>

        <div class="profile-item"><span class="label">Supplier ID:</span> <span>${supplier.id}</span></div>
        <div class="profile-item"><span class="label">Company Name:</span> <span>${supplier.cname}</span></div>
        <div class="profile-item"><span class="label">Email:</span> <span>${supplier.email}</span></div>
        <div class="profile-item"><span class="label">Mobile:</span> <span>${supplier.mobile}</span></div>
        <div class="profile-item"><span class="label">Address:</span> <span>${supplier.address}</span></div>

        <div class="btn-container">
          <a href="supplier.jsp" class="btn-blue me-2"><i class="fa-solid fa-arrow-left me-1"></i> Back to Dashboard</a>
          <a href="editsupplier?id=${supplier.id}" class="btn-green"><i class="fa-solid fa-pen-to-square me-1"></i> Edit Profile</a>
        </div>
      </c:if>

      <c:if test="${empty supplier}">
        <p style="font-size:18px; font-weight:600; color:#555;">No supplier data found!</p>
        <div class="btn-container">
          <a href="supplier.jsp" class="btn-blue"><i class="fa-solid fa-arrow-left me-1"></i> Back to Dashboard</a>
        </div>
      </c:if>
    </div>
  </section>

  <!-- Footer -->
  <footer>
    &copy; 2025 MediStore | Designed with ❤️ for Smarter Healthcare
  </footer>

  <!-- JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
  <script>
    AOS.init({ duration: 1000, once: true });
  </script>
</body>
</html>
