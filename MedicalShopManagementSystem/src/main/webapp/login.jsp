<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>MediStore | Login</title>

  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

  <style>
    * { font-family: 'Poppins', sans-serif; scroll-behavior: smooth; }

    /* Background like index.jsp */
    body {
      background: url("https://cdn.pixabay.com/photo/2017/10/04/09/56/laboratory-2815641_640.jpg") no-repeat center center fixed;
      background-size: cover;
      position: relative;
      min-height: 100vh;
    }

    /* Overlay for clarity */
    body::before {
      content: "";
      position: absolute;
      inset: 0;
      background: rgba(13, 37, 88, 0.65);
      z-index: 0;
    }

    .content-wrapper {
      position: relative;
      z-index: 2;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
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

    /* Page Title */
    .page-header {
      text-align: center;
      color: #fff;
      font-weight: 700;
      margin-top: 120px;
      font-size: 2rem;
      animation: fadeInDown 1.2s ease;
    }

    @keyframes fadeInDown {
      0% { opacity: 0; transform: translateY(-40px); }
      100% { opacity: 1; transform: translateY(0); }
    }

    
     /* Toggle Buttons */
    .toggle-buttons {
      text-align: center;
      margin-bottom: 30px;
    }
    .toggle-buttons button {
      border: none;
      padding: 12px 25px;
      border-radius: 30px;
      background-color: #0d2558;
      color: #fff;
      font-weight: 600;
      margin: 0 10px;
      transition: 0.3s;
    }
    .toggle-buttons button.active {
      background-color: #ffd700;
      color: #0d2558;
    }
    .toggle-buttons button:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-2px);
    }
    
    
    /* Form Card */
    .form-card {
      background: #ffffff;
      border-radius: 20px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
      padding: 40px 30px;
      max-width: 420px;
      margin: auto;
      display: none;
      transition: 0.3s;
      animation: fadeIn 0.8s ease;
    }

    .form-card.active { display: block; }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .form-card h3 {
      text-align: center;
      color: #0d2558;
      margin-bottom: 25px;
      font-weight: 600;
    }

    .form-control {
      border-radius: 8px;
      border: 1px solid #ccc;
      padding: 10px 12px;
      transition: 0.3s;
    }

    .form-control:focus {
      border-color: #133e91;
      box-shadow: 0 0 6px rgba(19, 62, 145, 0.3);
    }

    button[type="submit"] {
      width: 100%;
      margin-top: 15px;
      background-color: #0d2558;
      color: white;
      border: none;
      padding: 12px;
      border-radius: 30px;
      font-size: 16px;
      font-weight: 600;
      transition: 0.3s ease;
    }
    button[type="submit"]:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-2px);
    }
    

    /* Footer */
    footer {
      background: linear-gradient(90deg, #133e91, #0d2558);
      color: #fff;
      text-align: center;
      padding: 20px 0;
      font-size: 15px;
      margin-top: 80px;
      
    }
  </style>
</head>

<body>
  <div class="content-wrapper">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
      <div class="container">
        <a class="navbar-brand" href="index.jsp"><i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
          <ul class="navbar-nav">
            <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
            <li class="nav-item"><a class="nav-link active" href="login.jsp">Login</a></li>
            <li class="nav-item"><a class="nav-link" href="register.jsp">Register</a></li>
            <li class="nav-item"><a class="nav-link" href="aboutus.jsp">About Us</a></li>
            <li class="nav-item"><a class="nav-link" href="contactus.jsp">Contact</a></li>
          </ul>
        </div>
      </div>
    </nav>

    <!-- Page Header -->
    <h2 class="page-header" style="margin-top: 120px">Login to Your Account</h2>

    <!-- Toggle Buttons -->
    <div class="toggle-buttons" style="margin-top:20px">
      <button id="adminBtn" class="active">Admin</button>
      <button id="supplierBtn">Supplier</button>
      <button id="customerBtn">Customer</button>
    </div>

    <!-- Login Forms -->
    <div class="container" style="margin-top: 20px">
      <!-- Admin -->
      <div id="adminForm" class="form-card active">
        <h3><i class="fa-solid fa-user-shield me-2"></i>Admin Login</h3>
        <form action="adminlogin">
          <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
          <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
          <button type="submit">Login</button>
        </form>
      </div>

      <!-- Supplier -->
      <div id="supplierForm" class="form-card">
        <h3><i class="fa-solid fa-truck-medical me-2"></i>Supplier Login</h3>
        <form action="supplierlogin">
          <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
          <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
          <button type="submit">Login</button>
        </form>
      </div>

      <!-- Customer -->
      <div id="customerForm" class="form-card">
        <h3><i class="fa-solid fa-user me-2"></i>Customer Login</h3>
        <form action="customerlogin">
          <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
          <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
          <button type="submit">Login</button>
        </form>
      </div>
    </div>

    <!-- Footer -->
    <footer>
      &copy; 2025 MediStore | Designed with ❤️ for Smarter Healthcare
    </footer>
  </div>

  <!-- Scripts -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    const adminBtn = document.getElementById("adminBtn");
    const supplierBtn = document.getElementById("supplierBtn");
    const customerBtn = document.getElementById("customerBtn");
    const adminForm = document.getElementById("adminForm");
    const supplierForm = document.getElementById("supplierForm");
    const customerForm = document.getElementById("customerForm");

    const showForm = (btn, form) => {
      [adminBtn, supplierBtn, customerBtn].forEach(b => b.classList.remove("active"));
      [adminForm, supplierForm, customerForm].forEach(f => f.classList.remove("active"));
      btn.classList.add("active");
      form.classList.add("active");
    };

    adminBtn.onclick = () => showForm(adminBtn, adminForm);
    supplierBtn.onclick = () => showForm(supplierBtn, supplierForm);
    customerBtn.onclick = () => showForm(customerBtn, customerForm);
  </script>
</body>
</html>
