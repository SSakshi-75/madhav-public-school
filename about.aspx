<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>
<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">About &#8211; Madhav Public School</asp:Content>
<asp:Content ID="ContentHead" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">
    <section class="mps-page-banner" style="background-image: url('images/slider-3-1024x683.jpeg');">
        <div class="container">
            <h1 class="mps-animate" data-anim="fadeInUp">About Us</h1>
        </div>
    </section>

    <section class="py-3">
        <div class="container">
            <div class="mps-red-cta-box mps-animate" data-anim="fadeInUp">
                <h4>For admissions, connect with us <a href="tel:+917617013903">+91-7617013903</a>, <a href="tel:+919956055328">+91-9956055328</a></h4>
            </div>

            <div class="mps-inner-content mps-animate" data-anim="fadeInUp">
                <h3 class="mb-3" style="font-weight: 700;">The Madhav Public School</h3>
                <p>
                    Madhav Public School is a reputed educational institution known for its commitment to academic excellence and holistic development. Located in a serene environment, the school offers modern facilities and a well-rounded curriculum that includes academics, sports, and extracurricular activities. The experienced and dedicated faculty focus on nurturing students&#8217; intellectual, emotional, and social growth.
                </p>
                <p class="mb-0">
                    With an emphasis on values and discipline, Madhav Public School aims to foster responsible and compassionate individuals prepared for future challenges. The school&#8217;s infrastructure includes spacious classrooms, science and computer labs, a library, and sports facilities, providing a conducive learning environment.
                </p>
            </div>
        </div>
    </section>

    <!-- Stats Counter Banner -->
    <section class="mps-stats-section" style="background-image: url('images/WhatsApp-Image-2025-01-22-at-13.36.42_0b63a1c7.jpg');">
        <div class="container">
            <div class="row g-4 justify-content-center">
                <div class="col-lg-3 col-sm-6">
                    <div class="mps-stat-card mps-animate" data-anim="zoomIn">
                        <div class="mps-stat-top mps-counter" data-target="10" data-suffix="+">10+</div>
                        <div class="mps-stat-bottom"><p class="mps-stat-label">Awards</p></div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <div class="mps-stat-card mps-animate" data-anim="zoomIn">
                        <div class="mps-stat-top mps-counter" data-target="500" data-suffix="+">500+</div>
                        <div class="mps-stat-bottom"><p class="mps-stat-label">Happy Parents</p></div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <div class="mps-stat-card mps-animate" data-anim="zoomIn">
                        <div class="mps-stat-top mps-counter" data-target="40" data-suffix="+">40+</div>
                        <div class="mps-stat-bottom"><p class="mps-stat-label">Verified Teachers</p></div>
                    </div>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <div class="mps-stat-card mps-animate" data-anim="zoomIn">
                        <div class="mps-stat-top mps-counter" data-target="7" data-suffix="k+">7k+</div>
                        <div class="mps-stat-bottom"><p class="mps-stat-label">Students</p></div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

<asp:Content ID="ContentScripts" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
