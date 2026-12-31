<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Cbse.aspx.cs" Inherits="Cbse" %>
<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">CBSE &#8211; Madhav Public School</asp:Content>
<asp:Content ID="ContentHead" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .cbse-portal-wrap {
            background: radial-gradient(circle at top center, #e6f7fa 0%, #c6ecf2 100%);
            padding: 60px 15px 80px;
            text-align: center;
            min-height: 75vh;
        }
        .cbse-emblem {
            width: 110px;
            height: 110px;
            border-radius: 50%;
            border: 3px solid #007791;
            display: inline-flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: #007791;
            background: rgba(255, 255, 255, 0.55);
            margin-bottom: 18px;
            font-weight: 700;
        }
        .cbse-hindi-title {
            color: #00829b;
            font-size: 22px;
            font-weight: 700;
            line-height: 1.5;
            margin-bottom: 6px;
        }
        .cbse-eng-title {
            color: #007791;
            font-family: 'Montserrat', 'Poppins', sans-serif;
            font-size: 20px;
            font-weight: 800;
            letter-spacing: 0.4px;
            margin-bottom: 4px;
        }
        .cbse-eng-sub {
            color: #007791;
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 36px;
        }
        .cbse-card-btn {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #273746 0%, #1b8ec7 100%);
            color: #ffffff !important;
            text-decoration: none;
            border-radius: 8px;
            padding: 26px 18px;
            min-height: 108px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.16);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .cbse-card-btn:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 26px rgba(0, 0, 0, 0.22);
        }
        .cbse-card-btn .hi {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 4px;
        }
        .cbse-card-btn .en {
            font-family: 'Poppins', sans-serif;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.4px;
            text-transform: uppercase;
        }
    </style>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">
    <section class="cbse-portal-wrap">
        <div class="container" style="max-width: 960px;">
            <div class="cbse-emblem">
                <i class="fa-solid fa-book-open fs-2 mb-1"></i>
                <span style="font-size: 11px;">CBSE INDIA</span>
            </div>

            <div class="cbse-hindi-title">
                &#2325;&#2375;&#2306;&#2342;&#2381;&#2352;&#2368;&#2351; &#2350;&#2366;&#2343;&#2381;&#2351;&#2350;&#2367;&#2325; &#2358;&#2367;&#2325;&#2381;&#2359;&#2366; &#2348;&#2379;&#2352;&#2381;&#2337;<br />
                &#2358;&#2367;&#2325;&#2381;&#2359;&#2366; &#2325;&#2375; &#2325;&#2381;&#2359;&#2375;&#2340;&#2381;&#2352; &#2350;&#2375;&#2306; &#2360;&#2350;&#2366;&#2344;&#2340;&#2366; &#2324;&#2352; &#2313;&#2340;&#2381;&#2325;&#2371;&#2359;&#2381;&#2335;&#2340;&#2366; &#2325;&#2375; &#2354;&#2367;&#2319; &#2346;&#2381;&#2352;&#2340;&#2367;&#2348;&#2342;&#2381;&#2343;
            </div>
            <div class="cbse-eng-title">CENTRAL BOARD OF SECONDARY EDUCATION</div>
            <div class="cbse-eng-sub">Committed to Equity and Excellence in Education</div>

            <div class="row g-3 justify-content-center mb-3">
                <div class="col-lg-3 col-sm-6">
                    <a href="https://www.cbse.gov.in/cbsenew/cbse.html" target="_blank" rel="noopener noreferrer" class="cbse-card-btn">
                        <span class="hi">&#2350;&#2369;&#2326;&#2381;&#2351; &#2357;&#2375;&#2348;&#2360;&#2366;&#2311;&#2335;</span>
                        <span class="en">Main Website</span>
                    </a>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <a href="https://parikshasangam.cbse.gov.in/" target="_blank" rel="noopener noreferrer" class="cbse-card-btn">
                        <span class="hi">&#2346;&#2352;&#2368;&#2325;&#2381;&#2359;&#2366; &#2360;&#2306;&#2327;&#2350;</span>
                        <span class="en">Pariksha Sangam</span>
                    </a>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <a href="https://results.cbse.nic.in/" target="_blank" rel="noopener noreferrer" class="cbse-card-btn">
                        <span class="hi">&#2346;&#2352;&#2367;&#2339;&#2366;&#2350;</span>
                        <span class="en">Results</span>
                    </a>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <a href="https://saras.cbse.gov.in/SARAS" target="_blank" rel="noopener noreferrer" class="cbse-card-btn">
                        <span class="hi">&#2360;&#2352;&#2360;</span>
                        <span class="en">SARAS</span>
                    </a>
                </div>
            </div>

            <div class="row g-3 justify-content-center">
                <div class="col-lg-3 col-sm-6">
                    <a href="https://cbseacademic.nic.in/" target="_blank" rel="noopener noreferrer" class="cbse-card-btn">
                        <span class="hi">&#2358;&#2376;&#2325;&#2381;&#2359;&#2339;&#2367;&#2325; &#2357;&#2375;&#2348;&#2360;&#2366;&#2311;&#2335;</span>
                        <span class="en">Academic Website</span>
                    </a>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <a href="https://cbseacademic.nic.in/skill-education.html" target="_blank" rel="noopener noreferrer" class="cbse-card-btn">
                        <span class="hi">&#2325;&#2379;&#2358;&#2354; &#2358;&#2367;&#2325;&#2381;&#2359;&#2366; &#2357;&#2375;&#2348;&#2360;&#2366;&#2311;&#2335;</span>
                        <span class="en">Skill Education Website</span>
                    </a>
                </div>
                <div class="col-lg-3 col-sm-6">
                    <a href="https://cbseit.in/cbse/2022/ET/frmListing" target="_blank" rel="noopener noreferrer" class="cbse-card-btn">
                        <span class="hi">&#2346;&#2381;&#2352;&#2358;&#2367;&#2325;&#2381;&#2359;&#2339; &#2340;&#2381;&#2352;&#2367;&#2357;&#2375;&#2339;&#2368;</span>
                        <span class="en">(Prashikshan Triveni)</span>
                    </a>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

<asp:Content ID="ContentScripts" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
