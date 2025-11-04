<%@page import="com.model.Medicine"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    Medicine medicine = (Medicine) request.getAttribute("medicine");
    String msg = (String) request.getAttribute("msg");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Update Medicine | MediStore</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Font Awesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
<!-- AOS Animation -->
<link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">

<style>
  * {
    font-family: 'Poppins', sans-serif;
    scroll-behavior: smooth;
  }

  body {
    background: url('https://applebypharmacy.com/wp-content/uploads/2021/09/Pharmacist_Behind_Counter-1024x683.jpg') center/cover no-repeat;
    background-attachment: fixed;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    color: #0d2558;
  }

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

  /* Update Section */
  .update-section {
    flex: 1;
    padding: 100px 0;
    display: flex;
    justify-content: center;
    align-items: center;
  }

  .update-card {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 25px;
    padding: 40px;
    width: 100%;
    max-width: 550px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
    backdrop-filter: blur(10px);
    animation: fadeIn 1.2s ease forwards;
  }

  @keyframes fadeIn {
    0% { opacity: 0; transform: scale(0.9); }
    100% { opacity: 1; transform: scale(1); }
  }

  h2 {
    text-align: center;
    font-weight: 700;
    margin-bottom: 25px;
    color: #0d2558;
  }

  label {
    font-weight: 600;
    color: #0d2558;
    margin-top: 12px;
  }

  input, select, textarea {
    border-radius: 10px;
    border: 1px solid #ccc;
    padding: 10px;
    font-size: 15px;
    width: 100%;
    transition: 0.3s;
  }

  input:focus, select:focus, textarea:focus {
    border-color: #133e91;
    box-shadow: 0 0 5px rgba(19, 62, 145, 0.4);
    outline: none;
  }

  textarea {
    resize: none;
  }

  button {
    margin-top: 25px;
    width: 100%;
    padding: 12px;
    background-color: #0d2558;
    color: #fff;
    border: none;
    border-radius: 25px;
    font-weight: 600;
    transition: 0.3s;
  }

  button:hover {
    background-color: #ffd700;
    color: #0d2558;
    transform: translateY(-2px);
  }

  .status-msg {
    text-align: center;
    font-weight: 600;
    border-radius: 8px;
    padding: 12px;
    margin-bottom: 15px;
  }

  .success {
    background-color: #d4edda;
    color: #155724;
    border: 1px solid #c3e6cb;
  }

  .fail {
    background-color: #f8d7da;
    color: #721c24;
    border: 1px solid #f5c6cb;
  }

  .back-btn {
    display: inline-block;
    background-color: #17a2b8;
    color: #fff;
    text-decoration: none;
    padding: 10px 25px;
    border-radius: 25px;
    transition: 0.3s;
    font-weight: 600;
    margin-top: 15px;
  }

  .back-btn:hover {
    background-color: #138496;
    transform: translateY(-3px);
  }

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
      <a class="navbar-brand" href="supplier.jsp">
        <i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore
      </a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link" href="supplier.jsp">Home</a></li>
          <li class="nav-item"><a class="nav-link" href="viewsupplier">View Profile</a></li>
          <li class="nav-item"><a class="nav-link active" href="viewmedicines">View Medicines</a></li>
          <li class="nav-item"><a class="nav-link" href="addmedicine.jsp">Add Medicine</a></li>
          <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Update Medicine Section -->
  <section class="update-section">
    <div class="update-card" data-aos="fade-up">
      <h2><i class="fa-solid fa-pen-to-square me-2"></i>Update Medicine</h2>

      <% if (msg != null) { %>
        <div class="status-msg <%= msg.toLowerCase().contains("success") ? "success" : "fail" %>">
          <%= msg %>
        </div>
      <% } %>

      <form action="savemedicineupdate">
        <label for="id">Medicine ID</label>
        <input type="text" id="id" name="id"
               value="<%= (medicine != null) ? medicine.getId() : "" %>"
               readonly>

        <label for="name">Medicine Name</label>
        <input type="text" id="name" name="name"
               value="<%= (medicine != null) ? medicine.getName() : "" %>" required>

        <label for="category">Category</label>
        <select id="category" name="category" required>
          <option value="">-- Select Category --</option>
          <option <%= (medicine != null && "Tablet".equals(medicine.getCategory())) ? "selected" : "" %>>Tablet</option>
          <option <%= (medicine != null && "Syrup".equals(medicine.getCategory())) ? "selected" : "" %>>Syrup</option>
          <option <%= (medicine != null && "Injection".equals(medicine.getCategory())) ? "selected" : "" %>>Injection</option>
          <option <%= (medicine != null && "Capsule".equals(medicine.getCategory())) ? "selected" : "" %>>Capsule</option>
          <option <%= (medicine != null && "Ointment".equals(medicine.getCategory())) ? "selected" : "" %>>Ointment</option>
        </select>

        <label for="quantity">Quantity</label>
        <input type="number" id="quantity" name="quantity"
               value="<%= (medicine != null) ? medicine.getQuantity() : "" %>" required>

        <label for="mfg">Manufacturing Date</label>
        <input type="date" id="mfg" name="mfg"
               value="<%= (medicine != null) ? medicine.getMfg() : "" %>" required>

        <label for="exp">Expiry Date</label>
        <input type="date" id="exp" name="exp"
               value="<%= (medicine != null) ? medicine.getExp() : "" %>" required>

        <label for="price">Price per Unit</label>
        <input type="number" id="price" name="price" step="0.01"
               value="<%= (medicine != null) ? medicine.getPrice() : "" %>" required>

        <label for="desc">Description</label>
        <textarea id="desc" name="desc" rows="3"><%= (medicine != null) ? medicine.getDesc() : "" %></textarea>

        <button type="submit"><i class="fa-solid fa-rotate me-2"></i>Update Medicine</button>
      </form>

      <center>
        <a href="viewmedicines" class="back-btn mt-3">
          <i class="fa-solid fa-arrow-left me-1"></i> Back to Medicines
        </a>
      </center>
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
