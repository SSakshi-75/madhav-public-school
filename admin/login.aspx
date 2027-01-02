<%@ Page Language="C#" AutoEventWireup="true" CodeFile="login.aspx.cs" Inherits="AdminLogin" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Login | Madhav Public School</title>
    <link href="../images/cropped-WhatsApp_Image_2024-06-26_at_12.31.22_PM-removebg-preview-1-32x32.png" rel="icon" sizes="32x32" />
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700&family=Poppins:wght@500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.1/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        :root {
            --mps-red: #cf2424;
            --mps-red-dark: #b31b1b;
            --mps-blue: #0099cc;
            --mps-gold: #f59e0b;
            --mps-navy: #2f3c4c;
        }
        body {
            font-family: 'Lato', sans-serif;
            min-height: 100vh;
            background: radial-gradient(circle at 15% 20%, rgba(0, 153, 204, 0.28) 0%, transparent 45%),
                        radial-gradient(circle at 85% 80%, rgba(207, 36, 36, 0.28) 0%, transparent 48%),
                        linear-gradient(135deg, #1a2433 0%, #2f3c4c 55%, #19222e 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .login-card {
            width: 100%;
            max-width: 440px;
            background: #ffffff;
            border-radius: 18px;
            border-top: 5px solid var(--mps-red);
            box-shadow: 0 24px 60px rgba(0, 0, 0, 0.42);
            padding: 36px 32px;
            position: relative;
            overflow: hidden;
        }
        .login-card::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--mps-blue) 0%, var(--mps-gold) 50%, var(--mps-red) 100%);
        }
        .school-logo-wrap {
            width: 92px;
            height: 92px;
            margin: 0 auto 12px;
            border-radius: 50%;
            padding: 4px;
            background: linear-gradient(135deg, var(--mps-red), var(--mps-gold), var(--mps-blue));
            box-shadow: 0 6px 18px rgba(47, 60, 76, 0.18);
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .school-logo-wrap img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            background: #fff;
            border-radius: 50%;
            padding: 4px;
        }
        .school-title {
            font-family: 'Poppins', sans-serif;
            font-weight: 700;
            color: var(--mps-red);
            font-size: 1.35rem;
            letter-spacing: 0.2px;
        }
        .school-motto {
            display: inline-block;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1.1px;
            color: var(--mps-blue);
            margin-top: 2px;
        }
        .input-group-text {
            background-color: #f8fafc;
            border-color: #dce3ea;
            color: var(--mps-red);
        }
        .form-control {
            border-color: #dce3ea;
            padding: 0.62rem 0.85rem;
        }
        .form-control:focus {
            border-color: var(--mps-blue);
            box-shadow: 0 0 0 0.2rem rgba(0, 153, 204, 0.16);
        }
        .btn-login {
            background: linear-gradient(135deg, var(--mps-red) 0%, var(--mps-red-dark) 100%);
            border: none;
            color: #fff;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            height: 48px;
            border-radius: 50px;
            box-shadow: 0 8px 20px rgba(207, 36, 36, 0.28);
            transition: transform 0.15s ease, box-shadow 0.2s ease, background 0.2s ease;
        }
        .btn-login:hover {
            background: linear-gradient(135deg, var(--mps-red-dark) 0%, #8f1414 100%);
            color: #fff;
            transform: translateY(-1px);
            box-shadow: 0 10px 24px rgba(207, 36, 36, 0.36);
        }
        .back-link {
            color: var(--mps-navy);
            font-weight: 600;
            transition: color 0.15s ease;
        }
        .back-link:hover {
            color: var(--mps-blue);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="login-card">
        <div class="text-center mb-4">
            <div class="school-logo-wrap">
                <img src="../images/madhav-public-school-logo.png" alt="Madhav Public School" />
            </div>
            <h4 class="mb-0 school-title">Madhav Public School</h4>
            <div class="school-motto">Knowledge Is Wealth</div>
            <div class="small text-muted mt-1">Admin Portal Sign In</div>
        </div>

        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert alert-danger py-2 small">
            <asp:Literal ID="litError" runat="server" />
        </asp:Panel>

        <div class="mb-3">
            <label class="form-label small fw-bold text-secondary">Username</label>
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-user"></i></span>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username" required="required" />
            </div>
        </div>

        <div class="mb-4">
            <label class="form-label small fw-bold text-secondary">Password</label>
            <div class="input-group">
                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password" required="required" />
                <button type="button" class="btn btn-outline-secondary" id="togglePwdBtn" onclick="toggleAdminPwd()" aria-label="Show or hide password">
                    <i class="fas fa-eye" id="togglePwdIcon"></i>
                </button>
            </div>
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Sign In to Dashboard" CssClass="btn btn-login w-100" OnClick="btnLogin_Click" />

        <div class="text-center mt-4">
            <a href="../index.aspx" class="small back-link text-decoration-none">
                <i class="fas fa-arrow-left me-1"></i>Back to School Website
            </a>
        </div>
    </form>
    <script>
        function toggleAdminPwd() {
            var pwd = document.getElementById('<%= txtPassword.ClientID %>');
            var icon = document.getElementById('togglePwdIcon');
            if (!pwd) return;
            if (pwd.type === 'password') {
                pwd.type = 'text';
                icon.className = 'fas fa-eye-slash';
            } else {
                pwd.type = 'password';
                icon.className = 'fas fa-eye';
            }
        }
    </script>
</body>
</html>
