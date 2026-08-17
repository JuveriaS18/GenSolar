<%@ Page Language="C#" AutoEventWireup="true" CodeFile="contact.aspx.cs" Inherits="contact" %>

<!DOCTYPE html>

<html >
<head runat="server">
      <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GenSolar</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <style>
        .field{
              width: 100%;
              padding: 10px 20px;
              border-radius: 10px;
              margin:10px 0px;
              border:1px solid ;
              border-color:antiquewhite;
        }

        #Button1{
            background-color:rgb(89, 181, 47);
            color:white;
            padding:15px;
            font-weight:700;
            border:none;
            border-radius:20px;
            margin-bottom:5%;
            margin-left:40%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <!-- hello section -->
    <section style ="background-color: #105666;">
        <!--div class="container"-->
           <div class="hello" >
                <div class="row" style="margin-left: 30px; margin-right: 30px;">
                    <div class="col-lg-6">
                        <i class="fa-solid fa-location-dot"></i><span>RK Complex, Bharuch , Gujarat</span>
                        <i class="fa-solid fa-clock"></i><span>Mon - Sat 9:00 AM - 7:00 PM</span>
                    </div>
                    <div class="icons col-lg-6" style="text-align: right;">
                        <i class="fa-solid fa-phone"></i><span>+91 9834567890</span>
                        <a href="https://www.facebook.com"><i class="fa-brands fa-facebook-f"></i><span>|</span></a>
                        <a href="https://x.com/"><i class="fa-brands fa-twitter"></i><span>|</span></a>
                        <a href="https://www.instagram.com/?hl=en"><i class="fa-brands fa-instagram"></i><span>|</span></a>
                        <a href="https://www.linkedin.com/"><i class="fa-brands fa-linkedin"></i></a>
                    </div>
                </div>
            </div>
        <!--/div-->
    </section>

    <!--Navbar section-->

    <header>
        <div class="row">
            <div class="col-lg-12">
                <nav class="navbar navbar-expand-lg bg-body-tertiary">
                    <div class="container-fluid">
                        <a class="navbar-brand d-flex align-items-center" href="#about">
                        <img src="images/logo.png" alt="GenSolar Logo" height="45">
                        <span class="ms-2 fw-bold">GenSolar</span>
                        </a>
                          <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                        <span class="navbar-toggler-icon"></span>
                        </button>
                    <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                        <a class="nav-link" aria-current="page" href="index.html">Home</a>
                        </li>
                        <li class="nav-item">
                        <a class="nav-link" href="about.html">About</a>
                        </li>
                        <li class="nav-item">
                        <a class="nav-link" href="service.html">Service</a>
                        </li>
                        <li class="nav-item">
                        <a class="nav-link" href="projects.html">Projects</a>
                        </li>
                        <li class="nav-item">
                        <a class="nav-link" href="pricing.html">Pricing</a>
                        </li>
                        <li class="nav-item">
                        <a class="nav-link active" href="#contact">Contact</a>
                        </li>
                        <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            More
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="team.html">Team</a></li>
                            <li><a class="dropdown-item" href="career.aspx">Career</a></li>
                            <li><a class="dropdown-item" href="review.html">Testimonials</a></li>
                            <li><a class="dropdown-item" href="history.html">History</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="awards.html">Awards</a></li>
                        </ul>
                        </li>
                        
                    </ul>
                    </div>
                    <div class ="btn1" >
                    <a  href="#contact-form">BOOK NOW <i class="fa-solid fa-arrow-right"></i></a>
                    </div>
                </div>
            </nav>
            </div>
        </div>
    </header>

    <!--Hero section-->
    <section class="wow animate__animated animate__animate__bounceInDown" data-wow-duration="0.5s" data-wow-delay="0.2" data-wow-offset="100">
        <div class="containerX">
            <div class="hero">
                <div class="hero-img">
                    <img src="https://www.tatapowersolar.com/wp-content/uploads/2018/03/12101338/Large-Projects-Mobile.jpg" alt="About Image" class="img-fluid">
                </div>
                <div class="hero-text">
                    <h1>CONTACT US</h1>
                    <h4>Get in touch with us today!</h4>
                </div>
            </div>
        </div>
    </section>

    <!--contact-->
    <section class="wow animate__animated animate__fadeInUp" data-wow-duration="0.5s" data-wow-delay="0.2s" data-wow-offset="100" style="margin-top: 2%;">
        <div class="containerX">
            <div class="contact">
                <div class="row">
                    <div class="col-lg-6">
                        <div class="contact-img" >
                            <img src="https://indiansolarsolution.com/wp-content/uploads/2024/12/Untitled-11247.png" alt="Contact-Image" class="img-fluid" style="border: 2px solid black; box-shadow: 2px rgba(133, 131, 131, 0.959); border-radius: 20px;">
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="contact-info">
                            <h4 style="color:rgb(89, 181, 47);">Free Quote</h4>
                            <h2 style="font-weight: 600;">Get A Free Consultation!!</h2>
                            <p>Get in touch with us today and let's discuss how we can help you harness the power of solar energy!</p>
                            <div class="contact-btn mt-2">
                                <div class="row">
                                    <div class="col-lg-6"><a href="pricing.html" class="btn4 wow animate__animated animate__fadeInUp" data-wow-duration="0.5s" data-wow-delay="0.6s" data-wow-offset="100">Pricing Plans</a></div>
                                    <div class="col-lg-6"><a href="#contact-form" class="btn4 wow animate__animated animate__fadeInUp" data-wow-duration="0.5s" data-wow-delay="0.6s" data-wow-offset="100">Contact Now</a></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!--contact-form-->
    <section id="contact-form" style="background-color: rgb(246,247,248); margin-top: 20px; margin-bottom: 20px;" class="wow animate__animated animate__fadeInUp" data-wow-duration="0.5s" data-wow-delay="0.2s" data-wow-offset="100">
        <div class="container">
            <div class="contact-form">
                <!--<div class="form">-->
                    <div class="row">
                        <div class="col-lg-6 w-80">
                            <div class="top">
                                <h4 style="color:rgb(89, 181, 47); text-align: center;font-weight: 700;">Contact Us</h4>
                                <h2 style="text-align: center;font-weight: 700;">Get In Touch With Us Today!!</h2>
                            </div>
                            <p>Have questions or ready to switch to solar?Get in touch with GenSolar today. Our team is here to guide you with the best solutions tailored to your energy needs.</p>
                            <div class="">
                                
                                  <%--  <input type="text" id="name" class="name" placeholder="Enter Your Name">
                                    <input type="number" id="number" class="number" placeholder="Enter Contact Number"><br><br>
                                    <input type="text" id="email" class="email" placeholder="Enter Your Email"><br><br>
                                    <input type="text" id="subject" class="subject" placeholder="Enter Subject"><br><br>
                                    <input type="textbox" id="message" class="message" placeholder="Message"><br><br>
                                    <button id="btn6">Send Message</button>--%>
                                <asp:TextBox ID="TextBox1" class="field" runat="server" placeholder="Name" required></asp:TextBox>
                                 <asp:TextBox ID="TextBox2" class="field" runat="server" placeholder="Email Id" required></asp:TextBox>
                                 <asp:TextBox ID="TextBox3" class="field" runat="server" placeholder="Phone No" required></asp:TextBox>

                                 <asp:TextBox ID="TextBox4" class="field" runat="server" placeholder="Subject" required></asp:TextBox>
                                 <asp:TextBox ID="TextBox5" class="field" runat="server" placeholder="Write Message" TextMode="MultiLine"></asp:TextBox>
                                <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="btnsubmit_Click" />
                             
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="map" style="display:flex;">
                                <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d14446.258965491814!2d72.99999786606952!3d21.71550463161225!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3be02097f723c4ab%3A0xee29c534991a5b01!2sIDEAS%20PLUS%20TECHNOLOGY%20SOLUTIONS%20PVT.%20LTD.!5e0!3m2!1sen!2sin!4v1776403192982!5m2!1sen!2sin" width="600" height="600" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                            </div>
                        </div>
                    </div>
                <!--</div>-->
            </div>
        </div>
    </section>

    <!--dark mode toggle-->
   <div class="mode">
   <a onclick="toggleMode()" class="btn btn-dark">🌙 </a>
   </div>

   <!--Chatbot-->
    <div class="chat-btn" onclick="toggleChat()">
        <i class="fa-solid fa-comment-dots"></i>
    </div>

    <div class="chat-box" id="chatBox">

        <div class="chat-header">
            GenSolar Bot
        </div>

        <div class="chat-body" id="chatBody">
            <p><strong>Solara:</strong> Hello! I'm Solara, your virtual assistant. How can I help you?</p>
        </div>

        
        <div class="chat-footer">
            <input type="text" id="userInput" placeholder="Type a message...">
            <button onclick="sendMessage()"> <i class="fa-solid fa-circle-chevron-right"></i> </button>
        </div>

    </div>
   <!--Footer section-->

   <footer style="background-color:#105666;">
        
            <div class="footer">
                <div class="row mt-5">
                    <div class="col-lg-3">
                        <div class="address">
                        <h4 style="padding-bottom: 10px;padding-left: 30px; color: rgb(246, 240, 240); font-weight: 700;">Address</h4>
                        <ul type="none">
                            <li><i class="fa-solid fa-location-dot"></i><span>RK Complex, Bharuch , Gujarat</span></li>
                            <li><i class="fa-solid fa-phone"></i><span>+91 9834567890</span></li>
                            <li><i class="fa-solid fa-envelope"></i><span>genSolar@gmail.com</span></li>
                        </ul>
                        <div class="ficons flex">
                            <div class="ibg"><a href="www.facebook.com"><i class="fa-brands fa-facebook-f"></i></a></div>                       
                            <div class="ibg"><a href="www.X.com"><i class="fa-brands fa-twitter"></i></a></div>
                            <div class="ibg"><a href="www.instagram.com"><i class="fa-brands fa-instagram"></i></a></div>
                            <div class="ibg"><a href="https://www.linkedin.com/"><i class="fa-brands fa-linkedin"></i></a></div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-3">
                    <div class="quicklink">
                        <h4 style="padding-bottom: 10px;padding-left: 30px; color: rgb(246, 240, 240); font-weight: 700;">Quick Links</h4>
                        <ul type="none">
                            <li><i class="fa-solid fa-angles-right"></i><a href="about.html">About Us</a></li>
                            <li><i class="fa-solid fa-angles-right"></i><a href="contact.html">Contact Us</a></li>
                            <li><i class="fa-solid fa-angles-right"></i><a href="service.html">Our Services</a></li>
                            <li><i class="fa-solid fa-angles-right"></i><a href="term.html">Terms & Conditions</a></li>
                            <li><i class="fa-solid fa-angles-right"></i><a href="support.html">Support</a></li>
                        </ul>
                    </div>
                </div>

                <div class="col-lg-3">
                    <div class="project-gallery">
                        <h4 style="padding-bottom: 10px;padding-left: 30px; color: rgb(246, 240, 240); font-weight: 700;">Project Gallery</h4>
                        <div class="row">
                            <div class="col-lg-4 flex">
                                <div class="img1">
                                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQEvtrUMsaA5PBOlj_iEJ2kgbrySxwXOBd9g&s"  class="img-fluid" alt="solar-panel" ">
                                </div>
                            </div>
                            <div class="col-lg-4 flex">
                                <div class="img1">
                                    <img src="https://bluebirdsolar.com/cdn/shop/articles/solar-systm-instllation-cost_b6186e7d-5879-4dcb-a5de-e7e7dbc818fa.jpg?v=1769162888" class="img-fluid" alt="solar-panel">
                                </div>
                            </div>
                            <div class="col-lg-4 flex">
                                <div class="img1">
                                    <img src="https://dn5z2jafg7hv0.cloudfront.net/blog/wp-content/uploads/2022/09/14160426/industrial-solar-panels.jpg" class="img-fluid" alt="solar-panel" height="100px">
                                </div>
                            </div>
                            <div class="col-lg-4 flex">
                                <div class="img1">
                                    <img src="https://5.imimg.com/data5/SELLER/Default/2024/9/448073905/GL/RG/IV/143145378/shopping-mall-solar-panels-services.jpg" class="img-fluid" alt="solar-panel">
                                </div>
                            </div>
                            <div class="col-lg-4 flex">
                                <div class="img1">
                                    <img src="https://sc0.blr1.cdn.digitaloceanspaces.com/article/152488-xlpmzfrlql-1608903203.jpg" class="img-fluid" alt="solar-panel">
                                </div>
                            </div>
                            <div class="col-lg-4 flex">
                                <div class="img1">
                                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8za1DIXr55F-GBM-zfUCK3HEiJkwpF46ZKA&s" class="img-fluid" alt="solar-panel">
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-3">
                    <div class="news">
                        <h4 style="padding-bottom: 10px;padding-left: 30px; color: rgb(246, 240, 240); font-weight: 700;">Newsletter</h4>
                        <p style="font-size: 16px;color:rgb(193, 187, 187); text-align: left;justify-content: center;">Subscribe to our newsletter to get the latest updates on solar solutions, energy tips, and exclusive offers.</p>
                        <div class="signup">
                            <form>
                                <input type="email" placeholder="Enter Email"><button value="Sign-Up">Sign-Up</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <hr style="color: rgb(193, 187, 187); margin-top: 30px; margin-bottom: 20px;">
        
   </footer>
        </div>
    </form>
     <script src="https://cdnjs.cloudflare.com/ajax/libs/wow/1.1.2/wow.min.js"></script>
    <script>
       new WOW().init();
    </script>

   <script src="script.js"></script>

</body>
</html>
