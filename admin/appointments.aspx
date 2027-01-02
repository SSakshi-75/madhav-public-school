<%@ Page Title="Appointments | Admin Panel" Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeFile="appointments.aspx.cs" Inherits="AdminAppointments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server"></asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 small">
        <asp:Literal ID="litAlert" runat="server" />
    </asp:Panel>

    <!-- Filter Bar -->
    <div class="card border-0 shadow-sm rounded-3 mb-4">
        <div class="card-body">
            <div class="row g-2 align-items-end">
                <div class="col-md-5 col-sm-6">
                    <label class="form-label small fw-bold text-secondary mb-1">Search Patient / Phone / Department</label>
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search appointments..." />
                </div>
                <div class="col-md-3 col-sm-6">
                    <label class="form-label small fw-bold text-secondary mb-1">Status Filter</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                        <asp:ListItem Value="">All Status</asp:ListItem>
                        <asp:ListItem Value="New">New</asp:ListItem>
                        <asp:ListItem Value="Confirmed">Confirmed</asp:ListItem>
                        <asp:ListItem Value="Completed">Completed</asp:ListItem>
                        <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-4 d-flex gap-2">
                    <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-gb px-4" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-outline-secondary px-3" OnClick="btnReset_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </div>

    <!-- Appointments Table -->
    <div class="card border-0 shadow-sm rounded-3 overflow-hidden">
        <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
            <h5 class="mb-0 text-dark"><i class="fas fa-calendar-check text-danger me-2"></i>All Appointment Requests</h5>
            <span class="badge bg-light text-dark border"><asp:Literal ID="litCount" runat="server" Text="0" /> Records</span>
        </div>
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0 admin-table">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Patient Name</th>
                        <th>Phone</th>
                        <th>Department</th>
                        <th>Preferred Date</th>
                        <th>Status</th>
                        <th>Requested On</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptAppointments" runat="server" OnItemCommand="rptAppointments_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("AppointmentId") %></td>
                                <td class="fw-bold text-nowrap"><%# Server.HtmlEncode(Convert.ToString(Eval("PatientName"))) %></td>
                                <td class="text-nowrap">
                                    <a href='<%# "tel:" + Server.HtmlEncode(Convert.ToString(Eval("Phone"))) %>' class="text-decoration-none fw-bold">
                                        <%# Server.HtmlEncode(Convert.ToString(Eval("Phone"))) %>
                                    </a>
                                </td>
                                <td><%# Server.HtmlEncode(Convert.ToString(Eval("Department"))) %></td>
                                <td class="text-nowrap"><%# FormatPrefDate(Eval("PreferredDate")) %></td>
                                <td><span class='badge rounded-pill <%# GetBadgeClass(Eval("Status")) %>'><%# Server.HtmlEncode(Convert.ToString(Eval("Status"))) %></span></td>
                                <td class="small text-muted text-nowrap"><%# Eval("CreatedAt", "{0:dd MMM yyyy, hh:mm tt}") %></td>
                                <td class="text-end text-nowrap">
                                    <a class="btn btn-sm btn-outline-success me-1" title="WhatsApp" target="_blank" href='<%# "https://wa.me/91" + CleanDigits(Eval("Phone")) %>'>
                                        <i class="fab fa-whatsapp"></i>
                                    </a>
                                    <asp:LinkButton ID="lnkConfirm" runat="server" CommandName="SetConfirmed" CommandArgument='<%# Eval("AppointmentId") %>'
                                        CssClass="btn btn-sm btn-outline-warning me-1" title="Confirm">
                                        <i class="fas fa-check-circle"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="lnkComplete" runat="server" CommandName="SetCompleted" CommandArgument='<%# Eval("AppointmentId") %>'
                                        CssClass="btn btn-sm btn-outline-primary me-1" title="Mark Completed">
                                        <i class="fas fa-check-double"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="lnkCancel" runat="server" CommandName="SetCancelled" CommandArgument='<%# Eval("AppointmentId") %>'
                                        CssClass="btn btn-sm btn-outline-secondary me-1" title="Cancel">
                                        <i class="fas fa-ban"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteRow" CommandArgument='<%# Eval("AppointmentId") %>'
                                        CssClass="btn btn-sm btn-outline-danger" title="Delete"
                                        OnClientClick="return confirm('Delete this appointment permanently?');">
                                        <i class="fas fa-trash-alt"></i>
                                    </asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                        <tr><td colspan="8" class="text-center text-muted py-4">No appointment requests found.</td></tr>
                    </asp:PlaceHolder>
                </tbody>
            </table>
        </div>
    </div>

</asp:Content>
