<%@ Page Title="Dashboard | Admin Panel" Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server"></asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <asp:Panel ID="pnlDbErr" runat="server" Visible="false" CssClass="alert alert-danger small">
        <asp:Literal ID="litDbErr" runat="server" />
    </asp:Panel>

    <!-- Stat Cards -->
    <div class="row g-3 g-md-4 mb-4">
        <div class="col-xl-3 col-6">
            <div class="stat-card d-flex align-items-center justify-content-between">
                <div>
                    <div class="text-muted small fw-bold text-uppercase">Total Enquiries</div>
                    <h2 class="mb-0 mt-1 text-dark"><asp:Literal ID="litTotal" runat="server" Text="0" /></h2>
                </div>
                <span class="stat-icon"><i class="fas fa-envelope"></i></span>
            </div>
        </div>
        <div class="col-xl-3 col-6">
            <div class="stat-card d-flex align-items-center justify-content-between">
                <div>
                    <div class="text-muted small fw-bold text-uppercase">New / Pending</div>
                    <h2 class="mb-0 mt-1 text-danger"><asp:Literal ID="litNew" runat="server" Text="0" /></h2>
                </div>
                <span class="stat-icon"><i class="fas fa-bell"></i></span>
            </div>
        </div>
        <div class="col-xl-3 col-6">
            <div class="stat-card d-flex align-items-center justify-content-between" style="border-top-color: #0099cc;">
                <div>
                    <div class="text-muted small fw-bold text-uppercase">Contacted</div>
                    <h2 class="mb-0 mt-1 text-dark"><asp:Literal ID="litContacted" runat="server" Text="0" /></h2>
                </div>
                <span class="stat-icon" style="background: #e0f4fc; color: #0099cc;"><i class="fas fa-phone-alt"></i></span>
            </div>
        </div>
        <div class="col-xl-3 col-6">
            <div class="stat-card d-flex align-items-center justify-content-between" style="border-top-color: #16a34a;">
                <div>
                    <div class="text-muted small fw-bold text-uppercase">Resolved</div>
                    <h2 class="mb-0 mt-1 text-success"><asp:Literal ID="litResolved" runat="server" Text="0" /></h2>
                </div>
                <span class="stat-icon" style="background: #dcfce7; color: #16a34a;"><i class="fas fa-check-circle"></i></span>
            </div>
        </div>
    </div>

    <!-- Recent Enquiries -->
    <div class="card border-0 shadow-sm rounded-3 overflow-hidden">
        <div class="card-header bg-white py-3 d-flex flex-wrap align-items-center justify-content-between gap-2">
            <h5 class="mb-0 text-dark"><i class="fas fa-clock text-danger me-2"></i>Recent Enquiries</h5>
            <a href="enquiries.aspx" class="btn btn-sm btn-gb rounded-pill px-3">View All Enquiries <i class="fas fa-arrow-right ms-1"></i></a>
        </div>
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0 admin-table">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Status</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptRecent" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("EnquiryId") %></td>
                                <td class="fw-bold"><%# Server.HtmlEncode(Convert.ToString(Eval("FullName"))) %></td>
                                <td><a href='<%# "mailto:" + Server.HtmlEncode(Convert.ToString(Eval("Email"))) %>' class="text-decoration-none"><%# Server.HtmlEncode(Convert.ToString(Eval("Email"))) %></a></td>
                                <td><a href='<%# "tel:" + Server.HtmlEncode(Convert.ToString(Eval("Phone"))) %>' class="text-decoration-none"><%# Server.HtmlEncode(Convert.ToString(Eval("Phone"))) %></a></td>
                                <td><span class='badge rounded-pill <%# GetBadgeClass(Eval("Status")) %>'><%# Server.HtmlEncode(Convert.ToString(Eval("Status"))) %></span></td>
                                <td class="small text-muted"><%# Eval("CreatedAt", "{0:dd MMM yyyy, hh:mm tt}") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                        <tr><td colspan="6" class="text-center text-muted py-4">No enquiries yet.</td></tr>
                    </asp:PlaceHolder>
                </tbody>
            </table>
        </div>
    </div>

</asp:Content>
