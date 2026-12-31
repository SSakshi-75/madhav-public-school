<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Mission.aspx.cs" Inherits="Mission" %>
<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">Mission &#8211; Madhav Public School</asp:Content>
<asp:Content ID="ContentHead" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Top Banner -->
    <section class="mps-page-banner" style="background-image: url('images/slider-7.jpeg');">
        <div class="container">
            <h1 class="mps-animate" data-anim="fadeInUp">Vision &amp; Mission</h1>
        </div>
    </section>

    <!-- Full-Width Red Admission CTA Strip -->
    <section class="mps-blue-strip" style="background-color: #b83333;">
        <div class="container">
            <h4>For admissions, connect with us <a href="tel:+917617013903">+91-7617013903</a>, <a href="tel:+919956055328">+91-9956055328</a></h4>
        </div>
    </section>

    <!-- Vision Section (White Background) -->
    <section class="py-5 bg-white">
        <div class="container py-3" style="max-width: 1050px;">
            <div class="row align-items-center g-5">
                <div class="col-lg-6 mps-animate" data-anim="fadeInLeft">
                    <h3 class="mb-3 text-uppercase" style="font-weight: 800; color: #2f3c4c;">Vision</h3>
                    <p class="mb-0" style="font-size: 15px; line-height: 1.85; color: #566476;">
                        The vision of Madhav Public School is to become a leading educational institution recognized for academic excellence and innovative teaching methods. We aspire to create a nurturing and inclusive environment where every student can reach their full potential. Our goal is to cultivate lifelong learners equipped with critical thinking skills and a passion for knowledge. We are committed to developing responsible, ethical, and compassionate individuals who contribute positively to society. Ultimately, we aim to foster a community of learners who are prepared to meet the challenges of the future with confidence and integrity.
                    </p>
                </div>
                <div class="col-lg-6 text-center mps-animate" data-anim="fadeInRight">
                    <img src="images/slider-3-1024x683.jpeg" alt="Vision - Madhav Public School" class="img-fluid shadow" style="border-radius: 12px; width: 100%; object-fit: cover;" />
                </div>
            </div>
        </div>
    </section>

    <!-- Mission Section (Light Grey Background) -->
    <section class="py-5" style="background-color: #f5f6f8;">
        <div class="container py-3" style="max-width: 1050px;">
            <div class="row align-items-center g-5">
                <div class="col-lg-6 text-center mps-animate" data-anim="fadeInLeft">
                    <img src="images/024212d8-aabc-431c-aceb-8ff06cddeb24-768x1024.jpeg" alt="Mission - Madhav Public School" class="img-fluid shadow" style="border-radius: 12px; max-height: 520px; width: 100%; object-fit: cover;" />
                </div>
                <div class="col-lg-6 mps-animate" data-anim="fadeInRight">
                    <h3 class="mb-3 text-uppercase" style="font-weight: 800; color: #2f3c4c;">Mission</h3>
                    <p class="mb-0" style="font-size: 15px; line-height: 1.85; color: #566476;">
                        Madhav Public School aims to provide high-quality education that fosters academic excellence and critical thinking. We are dedicated to the holistic development of students, focusing on their physical, emotional, and social well-being. Our mission is to instill strong moral values and a sense of responsibility, preparing students to be ethical and responsible citizens. We embrace innovative teaching methods and technologies to enhance the learning experience and encourage creativity. Additionally, we encourage community engagement and active participation in community service to promote social responsibility and empathy among students.
                    </p>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

<asp:Content ID="ContentScripts" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
