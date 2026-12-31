<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">Madhav Public School &#8211; Play, Explore, Learn</asp:Content>
<asp:Content ID="ContentHead" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 1. Hero Slider (9 Slides + Vertical Dots + Branch Badge + Apply Now) -->
    <section class="mps-hero-slider">
        <div class="mps-hero-slide active"><img src="images/topper-slide-1.jpg" alt="Madhav Public School Topper Slide" /></div>
        <div class="mps-hero-slide"><img src="images/WhatsApp-Image-2026-04-10-at-21.01.47-1-1-scaled.jpeg" alt="Madhav Public School Campus" /></div>
        <div class="mps-hero-slide"><img src="images/slider-11.jpeg" alt="Madhav Public School Classroom" /></div>
        <div class="mps-hero-slide"><img src="images/slider-2.jpeg" alt="Madhav Public School Students" /></div>
        <div class="mps-hero-slide"><img src="images/slider-3.jpeg" alt="Madhav Public School Activities" /></div>
        <div class="mps-hero-slide"><img src="images/slider-4.jpeg" alt="Madhav Public School Learning" /></div>
        <div class="mps-hero-slide"><img src="images/slider-5.jpeg" alt="Madhav Public School Events" /></div>
        <div class="mps-hero-slide"><img src="images/slider-6.jpeg" alt="Madhav Public School Cultural" /></div>
        <div class="mps-hero-slide"><img src="images/slider-7.jpeg" alt="Madhav Public School Sports" /></div>

        <div class="mps-hero-overlay">
            <div class="mps-branch-badge">New Branch Open</div>
            <div class="mps-hero-subtitle">
                Admission open for 2027-28 session<br />
                Senduli Benduli, Kajakpur Road, Gorakhpur
            </div>
            <a href="Admission.aspx" class="mps-btn-red">Click Here <i class="fa-solid fa-chevron-right"></i></a>
        </div>

        <div class="mps-hero-apply-wrap">
            <a href="Admission.aspx" class="mps-btn-red">APPLY NOW <i class="fa-solid fa-chevron-right"></i></a>
        </div>

        <div class="mps-hero-dots" aria-label="Slider Navigation">
            <button type="button" class="mps-hero-dot active" aria-label="Slide 1"></button>
            <button type="button" class="mps-hero-dot" aria-label="Slide 2"></button>
            <button type="button" class="mps-hero-dot" aria-label="Slide 3"></button>
            <button type="button" class="mps-hero-dot" aria-label="Slide 4"></button>
            <button type="button" class="mps-hero-dot" aria-label="Slide 5"></button>
            <button type="button" class="mps-hero-dot" aria-label="Slide 6"></button>
            <button type="button" class="mps-hero-dot" aria-label="Slide 7"></button>
            <button type="button" class="mps-hero-dot" aria-label="Slide 8"></button>
            <button type="button" class="mps-hero-dot" aria-label="Slide 9"></button>
        </div>
    </section>

    <!-- 2. Slogan Quote Section -->
    <section class="mps-slogan-section">
        <div class="container">
            <div class="mps-slogan-box mps-animate" data-anim="slideInUp">
                <div class="mps-quote-mark">&ldquo;</div>
                <h3 class="mps-slogan-title">
                    With the slogan <br />
                    <span>&#8220;Service before Self&#8221;</span> <br />
                    Madhav Public School<br />
                    has spent the last 15 years providing educational services to the community.
                </h3>
                <div class="mps-slogan-sub">Madhav Public School</div>
            </div>
        </div>
    </section>

    <!-- 3. Our Toppers Section -->
    <section class="mps-toppers-section">
        <div class="container">
            <h2 class="mps-section-heading mps-animate" data-anim="fadeInUp">Our Toppers</h2>
            <img src="images/WhatsApp-Image-2026-04-16-at-11.43.34.jpg" alt="Madhav Public School Toppers" class="mps-topper-poster mps-animate" data-anim="zoomIn" />

            <div class="row g-4 justify-content-center">
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="mps-topper-card mps-animate" data-anim="fadeInUp">
                        <img src="images/WhatsApp-Image-2026-04-16-at-11.33.58.jpeg" alt="Krishna Gupta" />
                        <h5>Krishna Gupta</h5>
                        <p>Class X<br />Percentage : 98%</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="mps-topper-card mps-animate" data-anim="fadeInUp">
                        <img src="images/c0c46af1-e05b-44e0-87a8-a761d843a68b.jpeg" alt="Ramapati tripathi" />
                        <h5>Ramapati tripathi</h5>
                        <p>Class X<br />Percentage : 94%</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="mps-topper-card mps-animate" data-anim="fadeInUp">
                        <img src="images/WhatsApp-Image-2026-04-16-at-11.33.59.jpeg" alt="Shagun Pandey" />
                        <h5>Shagun Pandey</h5>
                        <p>Class X<br />Percentage : 90%</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="mps-topper-card mps-animate" data-anim="fadeInUp">
                        <img src="images/WhatsApp-Image-2026-04-16-at-11.33.59-1.jpeg" alt="Aditi Yadav" />
                        <h5>Aditi Yadav</h5>
                        <p>Class X<br />Percentage : 92%</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="mps-topper-card mps-animate" data-anim="fadeInUp">
                        <img src="images/WhatsApp-Image-2026-04-16-at-11.33.59-2.jpeg" alt="Sagun Singh" />
                        <h5>Sagun Singh</h5>
                        <p>Class XII<br />Percentage : 97%</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="mps-topper-card mps-animate" data-anim="fadeInUp">
                        <img src="images/WhatsApp-Image-2026-04-16-at-11.33.59-3.jpeg" alt="Gaurav Verma" />
                        <h5>Gaurav Verma</h5>
                        <p>Class XII<br />Percentage : 89%</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 4. About Madhav Public School (Dark Section) -->
    <section class="mps-about-dark">
        <div class="container">
            <h2 class="mps-animate" data-anim="fadeInUp">About Madhav Public School</h2>
            <p class="mps-animate" data-anim="fadeInUp">
                Our institution is dedicated to offering a comprehensive learning journey that commences from early childhood development and continues through the K-12 curriculum. Madhav Public School is dedicated to delivering top-notch education to a diverse student body while maintaining high standards of excellence.
            </p>
            <p class="mps-animate" data-anim="fadeInUp">
                Madhav Public School emphasizes intellectual, emotional, social, and physical development, integrating innovative teaching methods, values-based learning, and extracurricular activities to create a well-rounded learning environment for lifelong success.
            </p>
            <a href="https://www.youtube.com/watch?v=PuB25Wc64JU" target="_blank" rel="noopener noreferrer" class="mps-watch-link">WATCH VIDEO</a>
        </div>
    </section>

    <!-- 5. Why Choose Madhav Public School -->
    <section class="mps-why-section">
        <div class="container mps-why-header">
            <div class="row align-items-center g-4">
                <div class="col-lg-6">
                    <h2 class="mps-why-title mps-animate" data-anim="fadeInLeft">Why Choose Madhav Public School</h2>
                </div>
                <div class="col-lg-6">
                    <p class="mb-0 mps-animate" data-anim="fadeInRight">
                        Choose Madhav Public School for its unwavering commitment to academic excellence and holistic development.
                    </p>
                </div>
            </div>
        </div>

        <div class="mps-why-carousel-wrap">
            <div class="container">
                <!-- Page 1 -->
                <div class="row g-4 mps-why-page">
                    <div class="col-md-4">
                        <div class="mps-why-card">
                            <img src="images/WhatsApp-Image-2025-03-28-at-21.40.18-1-768x711.jpeg" alt="Experienced &amp; Dedicated Faculty" />
                            <div class="mps-why-card-body">
                                <h5>Experienced &amp; Dedicated Faculty</h5>
                                <p>Our highly qualified teachers provide personalized guidance, fostering curiosity, critical thinking, and a lifelong love for learning.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="mps-why-card">
                            <img src="images/WhatsApp-Image-2024-06-27-at-10.41.26-AM-768x576.jpeg" alt="Academics" />
                            <div class="mps-why-card-body">
                                <h5>Academics</h5>
                                <p>We follow a comprehensive CBSE curriculum focused on conceptual clarity, innovation, and academic excellence across all streams.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="mps-why-card">
                            <img src="images/WhatsApp-Image-2025-01-22-at-13.36.45_0ddd6b5a-768x432.jpg" alt="Holistic Development" />
                            <div class="mps-why-card-body">
                                <h5>Holistic Development</h5>
                                <p>Equal emphasis on sports, arts, cultural programs, and co-curricular activities to nurture well-rounded confident individuals.</p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Page 2 -->
                <div class="row g-4 mps-why-page" style="display: none;">
                    <div class="col-md-4">
                        <div class="mps-why-card">
                            <img src="images/parental-involvement-768x512.jpg" alt="Parental Involvement" />
                            <div class="mps-why-card-body">
                                <h5>Parental Involvement</h5>
                                <p>Regular parent-teacher interactions and transparent communication to build a strong partnership in your child&#8217;s growth.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="mps-why-card">
                            <img src="images/slider-3-768x512.jpeg" alt="Innovative Learning Methods" />
                            <div class="mps-why-card-body">
                                <h5>Innovative Learning Methods</h5>
                                <p>Smart classrooms, well-equipped science &amp; computer labs, and activity-based learning to spark creativity and inquiry.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="mps-why-card">
                            <img src="images/5ab7ebf1-258c-4935-97db-bd507dbe996d-768x576.jpeg" alt="Strong Focus on Moral &amp; Ethical Values" />
                            <div class="mps-why-card-body">
                                <h5>Strong Focus on Moral &amp; Ethical Values</h5>
                                <p>Instilling discipline, empathy, respect, and integrity under our guiding motto &#8220;Service before Self&#8221;.</p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Page 3 -->
                <div class="row g-4 mps-why-page justify-content-center" style="display: none;">
                    <div class="col-md-4">
                        <div class="mps-why-card">
                            <img src="images/WhatsApp-Image-2025-03-28-at-21.40.21-1-1024x576.jpeg" alt="Individual Attention &amp; Mentorship" />
                            <div class="mps-why-card-body">
                                <h5>Individual Attention &amp; Mentorship</h5>
                                <p>Supportive student-teacher ratios ensure every learner receives personal mentorship to reach their fullest potential.</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="mps-dots">
                    <button type="button" class="mps-dot-btn mps-why-dot active" aria-label="Page 1"></button>
                    <button type="button" class="mps-dot-btn mps-why-dot" aria-label="Page 2"></button>
                    <button type="button" class="mps-dot-btn mps-why-dot" aria-label="Page 3"></button>
                </div>
            </div>
        </div>
    </section>

    <!-- 6. Blue Admission CTA Strip -->
    <section class="mps-blue-strip">
        <div class="container">
            <h4>For admissions, connect with us <a href="tel:+917617013903">+91-7617013903</a>, <a href="tel:+919956055328">+91-9956055328</a></h4>
        </div>
    </section>

    <!-- 7. "Where Learning Meets Leadership" Section -->
    <section class="mps-leadership-section">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6 mps-animate" data-anim="fadeInLeft">
                    <div class="mps-eyebrow">A Place Where Smiles and Learning Grow</div>
                    <h2 class="mps-leadership-title">&#8220;Where Learning Meets Leadership&#8221;</h2>
                    <p class="mb-4">
                        At Madhav Public School, we foster a nurturing environment where every child can thrive academically and emotionally. Our dedicated educators and vibrant community ensure a joyful and enriching learning experience for all students.
                    </p>
                    <div class="d-flex flex-wrap align-items-center gap-4 mb-4">
                        <a href="Contact.aspx" class="mps-btn-red">Enroll your kid</a>
                        <div>
                            <div class="mps-rating-stars">
                                <i class="fa-solid fa-star"></i>
                                <i class="fa-solid fa-star"></i>
                                <i class="fa-solid fa-star"></i>
                                <i class="fa-solid fa-star"></i>
                                <i class="fa-solid fa-star"></i>
                            </div>
                            <small class="text-muted">4.9 rating out of 5</small>
                        </div>
                    </div>
                    <div class="d-flex align-items-center gap-2 fw-bold text-dark">
                        <i class="fa-solid fa-phone-volume text-danger fs-5"></i>
                        <a href="tel:+917617013903" class="text-dark text-decoration-none">+91-7617013903</a>
                    </div>
                </div>

                <div class="col-lg-6 mps-animate" data-anim="fadeInRight">
                    <img src="images/WhatsApp-Image-2025-01-22-at-13.36.43_81a67c94-1024x683.jpg" alt="Madhav Public School Science Lab" class="mps-leadership-img" />
                </div>
            </div>
        </div>
    </section>

    <!-- 8. Stats Counter Banner -->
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

    <!-- 9. Life @ School (Gallery & Videos Tabs) -->
    <section class="mps-life-section">
        <div class="container">
            <h2 class="mps-section-heading mps-animate" data-anim="fadeInUp">Life @ School</h2>
            <div class="d-flex justify-content-center gap-3 mb-4">
                <button type="button" class="mps-tab-btn active" data-tab="lifeGallery">Gallery</button>
                <button type="button" class="mps-tab-btn" data-tab="lifeVideos">Videos</button>
            </div>

            <div id="lifeGallery" class="mps-tab-panel">
                <div class="row g-3">
                    <div class="col-lg-4 col-md-6"><div class="mps-gallery-item"><img src="images/8fbb7d65-713c-4c2c-99f6-a97d64c009cd.jpeg" alt="Campus Life 1" /></div></div>
                    <div class="col-lg-4 col-md-6"><div class="mps-gallery-item"><img src="images/47b16e1c-4fd6-4216-9348-502639b4cdc2.jpeg" alt="Campus Life 2" /></div></div>
                    <div class="col-lg-4 col-md-6"><div class="mps-gallery-item"><img src="images/a777700e-beba-4661-87aa-db3623482e18-scaled.jpeg" alt="Campus Life 3" /></div></div>
                    <div class="col-lg-4 col-md-6"><div class="mps-gallery-item"><img src="images/ee397dbe-76a8-4805-9c33-5ef2e9c42562.jpeg" alt="Campus Life 4" /></div></div>
                    <div class="col-lg-4 col-md-6"><div class="mps-gallery-item"><img src="images/905a2713-5fe3-4cc3-956a-c7c1ecbedb20-scaled.jpeg" alt="Campus Life 5" /></div></div>
                    <div class="col-lg-4 col-md-6"><div class="mps-gallery-item"><img src="images/14a966f0-4fbd-4d11-858d-ff1d6c29ac62.jpeg" alt="Campus Life 6" /></div></div>
                </div>
            </div>

            <div id="lifeVideos" class="mps-tab-panel" style="display: none;">
                <div class="row g-4 justify-content-center">
                    <div class="col-md-6">
                        <div class="mps-video-card">
                            <iframe src="https://www.youtube.com/embed/PuB25Wc64JU" title="Madhav Public School Video" allowfullscreen loading="lazy"></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 10. Get A Quick Enquiry + Updates & News -->
    <section class="mps-enquiry-section">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-6 mps-animate" data-anim="fadeInLeft">
                    <div class="mps-enquiry-card">
                        <h3>Get A Quick Enquiry</h3>
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Name" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Email" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Phone</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Phone" />
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Message</label>
                            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Message" />
                        </div>
                        <asp:Button ID="btnEnquirySubmit" runat="server" Text="Send" CssClass="btn btn-secondary w-100 py-2 rounded-pill fw-semibold" OnClick="btnEnquirySubmit_Click" />
                        <asp:Label ID="lblEnquiryStatus" runat="server" CssClass="d-block mt-3 small fw-semibold text-success" Visible="false" />
                    </div>
                </div>

                <div class="col-lg-6 mps-animate" data-anim="fadeInRight">
                    <h3 class="mps-section-heading text-start mb-4" style="font-size: 26px;">Updates &amp; News</h3>

                    <a href="NewsAdmission1.aspx" class="mps-news-card">
                        <img src="images/slider-3-300x200.jpeg" alt="Admission open for session 2027-28" />
                        <div>
                            <h6>Admission open for session 2027-&#8217;28</h6>
                            <div class="mps-news-meta">
                                <i class="fa-regular fa-calendar me-1"></i> Mar 19, 2025 &nbsp;
                                <i class="fa-regular fa-clock me-1"></i> 12:30 pm
                            </div>
                        </div>
                    </a>

                    <a href="NewsAdmission2.aspx" class="mps-news-card">
                        <img src="images/slider-3-300x200.jpeg" alt="Admission open for session 2027-28" />
                        <div>
                            <h6>Admission open for session 2027-&#8217;28</h6>
                            <div class="mps-news-meta">
                                <i class="fa-regular fa-calendar me-1"></i> Mar 19, 2025 &nbsp;
                                <i class="fa-regular fa-clock me-1"></i> 12:25 pm
                            </div>
                        </div>
                    </a>

                    <a href="NewsAdmission3.aspx" class="mps-news-card">
                        <img src="images/slider-3-300x200.jpeg" alt="Admission open for session 2027-28" />
                        <div>
                            <h6>Admission open for session 2027-&#8217;28</h6>
                            <div class="mps-news-meta">
                                <i class="fa-regular fa-calendar me-1"></i> Mar 19, 2025 &nbsp;
                                <i class="fa-regular fa-clock me-1"></i> 9:05 am
                            </div>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- 11. Our Testimonials + 6 YouTube Video Testimonials -->
    <section class="mps-testimonials-section">
        <div class="container">
            <h2 class="mps-section-heading mps-animate" data-anim="fadeInUp">Our Testimonials</h2>

            <div class="mb-5">
                <div class="mps-test-slide mps-testimonial-quote">
                    &#8220;Madhav Public School has provided my child with an incredible foundation in both academics and moral values. The teachers are caring and dedicated.&#8221;
                    <div class="mps-testimonial-author">&#8212; Parent, Class VIII</div>
                </div>
                <div class="mps-test-slide mps-testimonial-quote" style="display: none;">
                    &#8220;The focus on holistic development, discipline, and co-curricular activities makes Madhav Public School the best choice in Gorakhpur.&#8221;
                    <div class="mps-testimonial-author">&#8212; Parent, Class X</div>
                </div>
                <div class="mps-test-slide mps-testimonial-quote" style="display: none;">
                    &#8220;Regular communication with teachers and supportive mentorship has helped my daughter excel with confidence.&#8221;
                    <div class="mps-testimonial-author">&#8212; Parent, Class XII</div>
                </div>

                <div class="mps-dots">
                    <button type="button" class="mps-dot-btn mps-test-dot active" aria-label="Testimonial 1"></button>
                    <button type="button" class="mps-dot-btn mps-test-dot" aria-label="Testimonial 2"></button>
                    <button type="button" class="mps-dot-btn mps-test-dot" aria-label="Testimonial 3"></button>
                </div>
            </div>

            <div class="row g-4">
                <div class="col-lg-4 col-md-6"><div class="mps-video-card"><iframe src="https://www.youtube.com/embed/TazwKCXsGHg" title="Student Testimonial 1" allowfullscreen loading="lazy"></iframe></div></div>
                <div class="col-lg-4 col-md-6"><div class="mps-video-card"><iframe src="https://www.youtube.com/embed/rcUBzeyTf64" title="Student Testimonial 2" allowfullscreen loading="lazy"></iframe></div></div>
                <div class="col-lg-4 col-md-6"><div class="mps-video-card"><iframe src="https://www.youtube.com/embed/xhRCHqSgJx4" title="Student Testimonial 3" allowfullscreen loading="lazy"></iframe></div></div>
                <div class="col-lg-4 col-md-6"><div class="mps-video-card"><iframe src="https://www.youtube.com/embed/lMt9JekrbOE" title="Parent Testimonial 1" allowfullscreen loading="lazy"></iframe></div></div>
                <div class="col-lg-4 col-md-6"><div class="mps-video-card"><iframe src="https://www.youtube.com/embed/nCxB8Nb3bMk" title="Parent Testimonial 2" allowfullscreen loading="lazy"></iframe></div></div>
                <div class="col-lg-4 col-md-6"><div class="mps-video-card"><iframe src="https://www.youtube.com/embed/6v1dbgBZ5Mw" title="Parent Testimonial 3" allowfullscreen loading="lazy"></iframe></div></div>
            </div>
        </div>
    </section>

    <!-- 12. Affiliated to CBSE Banner -->
    <section class="mps-cbse-banner" style="background-image: url('images/WhatsApp-Image-2024-06-27-at-10.45.31-AM-1024x768.jpeg');">
        <div class="container">
            <h2 class="mps-animate" data-anim="fadeInUp">
                Affiliated to CBSE (10+2) New Delhi<br />
                Affiliation No.: 2131450
            </h2>
            <a href="Contact.aspx" class="mps-btn-red">Enroll your kid</a>
        </div>
    </section>

    <!-- Automatic Admission Popup Modal -->
    <div id="mpsAdmissionModal" class="mps-modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="mpsModalTitle">
        <div class="mps-modal-box">
            <button type="button" id="mpsModalClose" class="mps-modal-close" aria-label="Close">&times;</button>
            <img src="images/slider-3-1024x683.jpeg" alt="Admission open for session 2027-28" />
            <h3 id="mpsModalTitle" class="mps-modal-title">Admission open for session 2027&#8217;-28&#8217;</h3>
            <a href="Admission.aspx" class="mps-btn-red">Register Now</a>
        </div>
    </div>
</asp:Content>

<asp:Content ID="ContentScripts" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
