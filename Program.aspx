<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Program.aspx.cs" Inherits="Program" %>
<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">Program &#8211; Madhav Public School</asp:Content>
<asp:Content ID="ContentHead" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .prog-accent { color: #e8834b; }
        .prog-eyebrow {
            font-family: 'Poppins', sans-serif;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #566476;
            margin-bottom: 6px;
        }
        .prog-heading {
            font-family: 'Montserrat', 'Poppins', sans-serif;
            font-weight: 800;
            text-transform: uppercase;
            color: #e8834b;
            line-height: 1.25;
        }
        .prog-why-card {
            background: #ffffff;
            border-radius: 10px;
            padding: 18px 22px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: flex-start;
            gap: 16px;
            margin-bottom: 14px;
        }
        .prog-icon-circle {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: #e8834b;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            font-size: 15px;
        }
        .prog-split-img {
            width: 100%;
            height: 100%;
            min-height: 540px;
            object-fit: cover;
            display: block;
        }
        .prog-tuition-card {
            background: #ffffff;
            border: 1px solid #b9e4f3;
            border-radius: 12px;
            padding: 28px 24px;
            text-align: left;
            height: 100%;
        }
        .prog-tuition-footer {
            border-top: 1px solid #e6eef2;
            margin-top: 22px;
            padding-top: 14px;
            display: flex;
            justify-content: space-between;
            font-size: 12.5px;
            font-weight: 700;
            color: #2f3c4c;
        }
    </style>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 1. Our Program + Video -->
    <section class="py-5" style="background: linear-gradient(180deg, #ffffff 0%, #f4fbfd 100%);">
        <div class="container py-3" style="max-width: 900px;">
            <div class="prog-eyebrow">Our Program</div>
            <h2 class="prog-heading mb-4" style="font-size: 32px;">Designed to Help Children<br />Realize Their Potential</h2>

            <div class="mps-video-card shadow position-relative" id="progVideoBox" style="border-radius: 14px; cursor: pointer;" onclick="this.innerHTML='<iframe src=&quot;https://www.youtube.com/embed/XHOmBV4js_E?autoplay=1&quot; title=&quot;Madhav Public School Program&quot; allowfullscreen></iframe>';">
                <img src="images/day-care-home-video-image-thumbnail.jpg" alt="Madhav Public School Program Video" style="width: 100%; height: 100%; object-fit: cover; display: block;" />
                <div style="position: absolute; inset: 0; display: flex; align-items: center; justify-content: center; background: rgba(0,0,0,0.18);">
                    <span style="width: 72px; height: 72px; border-radius: 50%; background: rgba(255,255,255,0.92); color: #e8834b; display: flex; align-items: center; justify-content: center; font-size: 26px; box-shadow: 0 6px 20px rgba(0,0,0,0.28);">
                        <i class="fa-solid fa-play" style="margin-left: 4px;"></i>
                    </span>
                </div>
            </div>
        </div>
    </section>

    <!-- 2. Why Us + 3 Feature Cards -->
    <section class="py-5" style="background-color: #f4fbfd;">
        <div class="container py-3" style="max-width: 960px;">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6 mps-animate" data-anim="fadeInLeft">
                    <div class="prog-eyebrow">Why Us</div>
                    <h2 class="prog-heading mb-3" style="font-size: 28px;">The Best Early Learning Experience</h2>
                    <p class="small text-muted mb-3" style="line-height: 1.75;">
                        Fermentum nunc tortor, mauris lorem dignissim augue et vestibulum aliquet est ultrices mauris adipiscing.
                    </p>
                    <p class="small text-muted mb-0" style="line-height: 1.75;">
                        Eu vestibulum praesent pretium platea fusce amet lobortis ut malesuada neque scelerisque pulvinar quisque turpis ut etiam sit volutpat a scelerisque quis.
                    </p>
                </div>
                <div class="col-lg-6 mps-animate" data-anim="fadeInRight">
                    <div class="prog-why-card">
                        <div class="prog-icon-circle"><i class="fa-solid fa-hand-holding-heart"></i></div>
                        <div>
                            <h6 class="fw-bold mb-1" style="font-size: 15px;">Holistic approach</h6>
                            <p class="small text-muted mb-0">Senectus fringilla vitae et lacus sollicitudin mi vel consectetur congue facilisis amet, maecenas egestas imperdiet.</p>
                        </div>
                    </div>
                    <div class="prog-why-card">
                        <div class="prog-icon-circle"><i class="fa-solid fa-chalkboard-user"></i></div>
                        <div>
                            <h6 class="fw-bold mb-1" style="font-size: 15px;">Passionate teachers</h6>
                            <p class="small text-muted mb-0">Senectus fringilla vitae et lacus sollicitudin mi vel consectetur congue facilisis amet, maecenas egestas imperdiet.</p>
                        </div>
                    </div>
                    <div class="prog-why-card mb-0">
                        <div class="prog-icon-circle"><i class="fa-solid fa-shield-halved"></i></div>
                        <div>
                            <h6 class="fw-bold mb-1" style="font-size: 15px;">Supervision to keep children</h6>
                            <p class="small text-muted mb-0">Senectus fringilla vitae et lacus sollicitudin mi vel consectetur congue facilisis amet, maecenas egestas imperdiet.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 3. Alternating Program Split Rows: Infant, Toddler, Preschool -->
    <section class="bg-white">
        <div class="container-fluid px-0">
            <!-- 01 INFANT -->
            <div class="row g-0 align-items-center">
                <div class="col-lg-6 p-5 d-flex justify-content-center">
                    <div style="max-width: 440px;">
                        <div class="prog-eyebrow">01</div>
                        <h3 class="prog-heading mb-3" style="font-size: 26px;">Infant</h3>
                        <p class="small text-muted text-uppercase mb-3" style="line-height: 1.85;">
                            Pulvinar ultrices porta mattis quis lobortis est facilisis purus nunc, sed semper enim dictum sed donec condimentum sodales sed non vel malesuada morbi arcu justo.
                        </p>
                        <ul class="list-unstyled small text-muted mb-4" style="line-height: 1.9;">
                            <li><i class="fa-solid fa-check text-info me-2"></i>Felis mauris quisque scelerisque ac</li>
                            <li><i class="fa-solid fa-check text-info me-2"></i>Sodales vel vitae tincidunt mauris arcu</li>
                            <li><i class="fa-solid fa-check text-info me-2"></i>Porta sit placerat pharetra</li>
                        </ul>
                        <a href="Contact.aspx" class="mps-btn-red">Enroll your kid</a>
                    </div>
                </div>
                <div class="col-lg-6">
                    <img src="images/day-care-program-image-fixed-background-3.jpg" alt="Infant Program" class="prog-split-img" />
                </div>
            </div>

            <!-- 02 TODDLER -->
            <div class="row g-0 align-items-center flex-lg-row-reverse">
                <div class="col-lg-6 p-5 d-flex justify-content-center">
                    <div style="max-width: 440px;">
                        <div class="prog-eyebrow">02</div>
                        <h3 class="prog-heading mb-3" style="font-size: 26px;">Toddler</h3>
                        <p class="small text-muted text-uppercase mb-3" style="line-height: 1.85;">
                            Pulvinar ultrices porta mattis quis lobortis est facilisis purus nunc, sed semper enim dictum sed donec condimentum sodales sed non vel malesuada morbi arcu justo.
                        </p>
                        <ul class="list-unstyled small text-muted mb-4" style="line-height: 1.9;">
                            <li><i class="fa-solid fa-check text-info me-2"></i>Felis mauris quisque scelerisque ac</li>
                            <li><i class="fa-solid fa-check text-info me-2"></i>Sodales vel vitae tincidunt mauris arcu</li>
                            <li><i class="fa-solid fa-check text-info me-2"></i>Porta sit placerat pharetra</li>
                        </ul>
                        <a href="Contact.aspx" class="mps-btn-red">Enroll your kid</a>
                    </div>
                </div>
                <div class="col-lg-6">
                    <img src="images/day-care-program-image-fixed-background-2.jpg" alt="Toddler Program" class="prog-split-img" />
                </div>
            </div>

            <!-- 03 PRESCHOOL -->
            <div class="row g-0 align-items-center">
                <div class="col-lg-6 p-5 d-flex justify-content-center">
                    <div style="max-width: 440px;">
                        <div class="prog-eyebrow">03</div>
                        <h3 class="prog-heading mb-3" style="font-size: 26px;">Preschool</h3>
                        <p class="small text-muted text-uppercase mb-3" style="line-height: 1.85;">
                            Pulvinar ultrices porta mattis quis lobortis est facilisis purus nunc, sed semper enim dictum sed donec condimentum sodales sed non vel malesuada morbi arcu justo.
                        </p>
                        <ul class="list-unstyled small text-muted mb-4" style="line-height: 1.9;">
                            <li><i class="fa-solid fa-check text-info me-2"></i>Felis mauris quisque scelerisque ac</li>
                            <li><i class="fa-solid fa-check text-info me-2"></i>Sodales vel vitae tincidunt mauris arcu</li>
                            <li><i class="fa-solid fa-check text-info me-2"></i>Porta sit placerat pharetra</li>
                        </ul>
                        <a href="Contact.aspx" class="mps-btn-red">Enroll your kid</a>
                    </div>
                </div>
                <div class="col-lg-6">
                    <img src="images/day-care-program-image-fixed-background-1.jpg" alt="Preschool Program" class="prog-split-img" />
                </div>
            </div>
        </div>
    </section>

    <!-- 4. Gallery Grid -->
    <section class="py-5 bg-white">
        <div class="container py-3" style="max-width: 960px;">
            <div class="row g-3">
                <div class="col-md-6"><div class="mps-gallery-item"><img src="images/day-care-home-gallery-image-6.jpg" alt="Gallery 1" /></div></div>
                <div class="col-md-3 col-6"><div class="mps-gallery-item"><img src="images/day-care-home-gallery-image-5.jpg" alt="Gallery 2" /></div></div>
                <div class="col-md-3 col-6"><div class="mps-gallery-item"><img src="images/day-care-home-gallery-image-4.jpg" alt="Gallery 3" /></div></div>
                <div class="col-md-3 col-6"><div class="mps-gallery-item"><img src="images/day-care-home-gallery-image-2.jpg" alt="Gallery 4" /></div></div>
                <div class="col-md-3 col-6"><div class="mps-gallery-item"><img src="images/day-care-home-gallery-image-1.jpg" alt="Gallery 5" /></div></div>
                <div class="col-md-6"><div class="mps-gallery-item"><img src="images/day-care-home-gallery-image-3.jpg" alt="Gallery 6" /></div></div>
            </div>
        </div>
    </section>

    <!-- 5. Schedule and Tuition (Rupees ₹) -->
    <section class="py-5" style="background-color: #f4fbfd;">
        <div class="container py-3 text-center" style="max-width: 960px;">
            <div class="prog-eyebrow">Day Care Membership Offer</div>
            <h2 class="prog-heading mb-4" style="font-size: 28px;">Schedule and Tuition</h2>

            <div class="row g-4 mb-4">
                <div class="col-md-4">
                    <div class="prog-tuition-card">
                        <div class="prog-eyebrow">01</div>
                        <h5 class="prog-heading mb-3" style="font-size: 20px;">Half Days</h5>
                        <p class="small text-muted mb-0" style="line-height: 1.75;">
                            Eu vestibulum praesent pretium platea fusce amet lobortis ut malesuada neque scelerisque pulvinar quisque turpis ut etiam sit volutpat.
                        </p>
                        <div class="prog-tuition-footer">
                            <span><i class="fa-regular fa-clock me-1"></i> 8:00 - 12:00</span>
                            <span>&#8377; 1,800/mo</span>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="prog-tuition-card">
                        <div class="prog-eyebrow">02</div>
                        <h5 class="prog-heading mb-3" style="font-size: 20px;">Full Days</h5>
                        <p class="small text-muted mb-0" style="line-height: 1.75;">
                            Eu vestibulum praesent pretium platea fusce amet lobortis ut malesuada neque scelerisque pulvinar quisque turpis ut etiam sit volutpat.
                        </p>
                        <div class="prog-tuition-footer">
                            <span><i class="fa-regular fa-clock me-1"></i> 8:00 - 3:00</span>
                            <span>&#8377; 2,300/mo</span>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="prog-tuition-card">
                        <div class="prog-eyebrow">03</div>
                        <h5 class="prog-heading mb-3" style="font-size: 20px;">Extended Day</h5>
                        <p class="small text-muted mb-0" style="line-height: 1.75;">
                            Eu vestibulum praesent pretium platea fusce amet lobortis ut malesuada neque scelerisque pulvinar quisque turpis ut etiam sit volutpat.
                        </p>
                        <div class="prog-tuition-footer">
                            <span><i class="fa-regular fa-clock me-1"></i> 8:00 - 5:00</span>
                            <span>&#8377; 2,600/mo</span>
                        </div>
                    </div>
                </div>
            </div>

            <p class="small text-uppercase fw-semibold text-muted mb-3">We welcome kids into our 2-4/5 program based on their birth year.</p>
            <a href="Contact.aspx" class="mps-btn-red">Enroll your kid</a>
        </div>
    </section>
</asp:Content>

<asp:Content ID="ContentScripts" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
