<%@ Page Title="Enquiries | Admin Panel" Language="C#" MasterPageFile="~/admin/AdminMaster.master" AutoEventWireup="true" CodeFile="enquiries.aspx.cs" Inherits="AdminEnquiries" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server"></asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-success py-2 small">
        <asp:Literal ID="litAlert" runat="server" />
    </asp:Panel>

    <!-- Enquiries Table -->
    <div class="card border-0 shadow-sm rounded-3 overflow-hidden">
        <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
            <h5 class="mb-0 text-dark"><i class="fas fa-envelope-open-text text-danger me-2"></i>All Contact Enquiries</h5>
            <span class="badge bg-light text-dark border"><asp:Literal ID="litCount" runat="server" Text="0" /> Records</span>
        </div>
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0 admin-table">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Message</th>
                        <th>Status</th>
                        <th>Date</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptEnquiries" runat="server" OnItemCommand="rptEnquiries_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("EnquiryId") %></td>
                                <td class="fw-bold text-nowrap"><%# Server.HtmlEncode(Convert.ToString(Eval("FullName"))) %></td>
                                <td class="text-nowrap">
                                    <a href='<%# "mailto:" + Server.HtmlEncode(Convert.ToString(Eval("Email"))) %>' class="text-decoration-none">
                                        <%# Server.HtmlEncode(Convert.ToString(Eval("Email"))) %>
                                    </a>
                                </td>
                                <td class="text-nowrap">
                                    <a href='<%# "tel:" + Server.HtmlEncode(Convert.ToString(Eval("Phone"))) %>' class="text-decoration-none fw-bold">
                                        <%# Server.HtmlEncode(Convert.ToString(Eval("Phone"))) %>
                                    </a>
                                </td>
                                <td style="max-width: 260px;" class="small text-muted"><%# Server.HtmlEncode(Convert.ToString(Eval("Message"))) %></td>
                                <td><span class='badge rounded-pill <%# GetBadgeClass(Eval("Status")) %>'><%# Server.HtmlEncode(Convert.ToString(Eval("Status"))) %></span></td>
                                <td class="small text-muted text-nowrap"><%# Eval("CreatedAt", "{0:dd MMM yyyy, hh:mm tt}") %></td>
                                <td class="text-end text-nowrap">
                                    <a class="btn btn-sm btn-outline-success me-1" title="WhatsApp" target="_blank" href='<%# "https://wa.me/91" + CleanDigits(Eval("Phone")) %>'>
                                        <i class="fab fa-whatsapp"></i>
                                    </a>
                                    <asp:LinkButton ID="lnkContacted" runat="server" CommandName="SetContacted" CommandArgument='<%# Eval("EnquiryId") %>'
                                        CssClass="btn btn-sm btn-outline-warning me-1" title="Mark Contacted">
                                        <i class="fas fa-phone-alt"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="lnkResolved" runat="server" CommandName="SetResolved" CommandArgument='<%# Eval("EnquiryId") %>'
                                        CssClass="btn btn-sm btn-outline-primary me-1" title="Mark Resolved">
                                        <i class="fas fa-check"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteRow" CommandArgument='<%# Eval("EnquiryId") %>'
                                        CssClass="btn btn-sm btn-outline-danger" title="Delete"
                                        OnClientClick="return confirm('Delete this enquiry permanently?');">
                                        <i class="fas fa-trash-alt"></i>
                                    </asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
                        <tr><td colspan="8" class="text-center text-muted py-4">No enquiries found.</td></tr>
                    </asp:PlaceHolder>
                </tbody>
            </table>
        </div>
    </div>

</asp:Content>
