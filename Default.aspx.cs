using System;
using System.Web.UI;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnEnquirySubmit_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtName.Text) || string.IsNullOrWhiteSpace(txtPhone.Text))
        {
            lblEnquiryStatus.Text = "Please enter your Name and Phone number.";
            lblEnquiryStatus.CssClass = "d-block mt-3 small fw-semibold text-danger";
            lblEnquiryStatus.Visible = true;
            return;
        }

        lblEnquiryStatus.Text = "Thank you! Your enquiry has been received. Our admissions office will contact you shortly.";
        lblEnquiryStatus.CssClass = "d-block mt-3 small fw-semibold text-success";
        lblEnquiryStatus.Visible = true;

        txtName.Text = "";
        txtEmail.Text = "";
        txtPhone.Text = "";
        txtMessage.Text = "";
    }
}
