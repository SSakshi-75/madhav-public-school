<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>
<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">Contact &#8211; Madhav Public School</asp:Content>
<asp:Content ID="ContentHead" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Top Banner -->
    <section class="mps-page-banner" style="background-image: url('images/slider-7.jpeg');">
        <div class="container">
            <h1 class="mps-animate" data-anim="fadeInUp">Contact Us</h1>
        </div>
    </section>

    <!-- Full-Width Red Admission CTA Strip -->
    <section class="mps-blue-strip" style="background-color: #b83333;">
        <div class="container">
            <h4>For admissions, connect with us <a href="tel:+917617013903">+91-7617013903</a>, <a href="tel:+919956055328">+91-9956055328</a></h4>
        </div>
    </section>

    <!-- Enquiry Card + Contact / Support Details -->
    <section class="py-5 bg-white">
        <div class="container py-3" style="max-width: 1050px;">
            <div class="row g-5 align-items-start">
                <div class="col-lg-6 mps-animate" data-anim="fadeInLeft">
                    <div class="bg-white p-4 p-md-5 rounded shadow-sm border" style="min-height: 290px;">
                        <h3 class="text-uppercase mb-3" style="font-family: 'Montserrat', sans-serif; font-weight: 800; font-size: 24px; color: #2f3c4c;">Get A Quick Enquiry</h3>
                        <p class="mb-0" style="font-size: 14.5px; line-height: 1.75; color: #566476;">
                            Join us at Madhav Public School, where learning is a transformative journey towards excellence and success.
                        </p>
                    </div>
                </div>

                <div class="col-lg-6 mps-animate" data-anim="fadeInRight">
                    <h3 class="text-uppercase mb-3" style="font-family: 'Montserrat', sans-serif; font-weight: 800; font-size: 24px; color: #2f3c4c;">Contact / Support</h3>

                    <div class="pb-3 mb-3 border-bottom">
                        <h6 class="fw-bold mb-1" style="color: #2f3c4c; font-size: 15px;">Address</h6>
                        <p class="mb-0 small text-muted">Benuatikar, Dawarpar, Uttar Pradesh 273016</p>
                    </div>

                    <div class="pb-3 mb-3 border-bottom">
                        <h6 class="fw-bold mb-1" style="color: #2f3c4c; font-size: 15px;">Phone</h6>
                        <p class="mb-0 small text-muted">
                            <a href="tel:+917617013903" class="text-muted text-decoration-none">+91-7617013903</a>,
                            <a href="tel:+919956055328" class="text-muted text-decoration-none">+91-9956055328</a>
                        </p>
                    </div>

                    <div>
                        <h6 class="fw-bold mb-1" style="color: #2f3c4c; font-size: 15px;">Email</h6>
                        <p class="mb-3 small text-muted">
                            <a href="mailto:mpsdawarpar@gmail.com" class="text-muted text-decoration-none">mpsdawarpar@gmail.com</a>
                        </p>
                        <div class="d-flex gap-2">
                            <a href="https://www.facebook.com/madhavpublicschools" target="_blank" rel="noopener noreferrer" class="d-inline-flex align-items-center justify-content-center rounded-circle bg-dark text-white text-decoration-none" style="width: 30px; height: 30px; font-size: 13px;" aria-label="Facebook"><i class="fa-brands fa-facebook-f"></i></a>
                            <a href="https://www.instagram.com/madhavpublicschool/" target="_blank" rel="noopener noreferrer" class="d-inline-flex align-items-center justify-content-center rounded-circle bg-dark text-white text-decoration-none" style="width: 30px; height: 30px; font-size: 13px;" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
                            <a href="https://www.youtube.com/@madhavpublicschool2182/" target="_blank" rel="noopener noreferrer" class="d-inline-flex align-items-center justify-content-center rounded-circle bg-dark text-white text-decoration-none" style="width: 30px; height: 30px; font-size: 13px;" aria-label="YouTube"><i class="fa-brands fa-youtube"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Full-Width Google Map -->
    <section class="p-0 m-0">
        <iframe loading="lazy"
                src="https://maps.google.com/maps?q=Madhav%20Public%20School%20Benuatikar%20Dawarpar%20Gorakhpur&amp;t=m&amp;z=12&amp;output=embed&amp;iwloc=near"
                title="Madhav Public School Location"
                style="width: 100%; height: 420px; border: 0; display: block;"
                allowfullscreen></iframe>
    </section>
</asp:Content>

<asp:Content ID="ContentScripts" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
