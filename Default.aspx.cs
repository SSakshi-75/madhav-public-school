using System;
using System.Configuration;
using System.Data.SqlClient;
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
            lblEnquiryStatus.Text = "<i class=\"fas fa-exclamation-circle me-2\"></i>Please enter your <strong>Name</strong> and <strong>Phone number</strong>.";
            lblEnquiryStatus.CssClass = "d-block alert alert-danger border-0 border-start border-4 border-danger shadow-sm mt-3 mb-0 py-2 px-3 small";
            lblEnquiryStatus.Visible = true;
            ScrollToStatus();
            return;
        }

        try
        {
            string connStr = ConfigurationManager.ConnectionStrings["LocalDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(
                "INSERT INTO Contact (FullName, Email, Phone, Message, Status) VALUES (@FullName, @Email, @Phone, @Message, 'New')", con))
            {
                cmd.Parameters.AddWithValue("@FullName", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());
                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblEnquiryStatus.Text = "<div class=\"d-flex align-items-start gap-2\"><i class=\"fas fa-check-circle text-success mt-1\"></i><div><strong>Thank you! Enquiry Submitted Successfully.</strong><div class=\"text-muted\" style=\"font-size:12.5px;\">Our admissions office at Madhav Public School will contact you shortly.</div></div></div>";
            lblEnquiryStatus.CssClass = "d-block alert alert-success border-0 border-start border-4 border-success shadow-sm mt-3 mb-0 py-2 px-3 small";
            lblEnquiryStatus.Visible = true;

            txtName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtMessage.Text = "";
        }
        catch (Exception)
        {
            lblEnquiryStatus.Text = "<i class=\"fas fa-exclamation-triangle me-2\"></i>Sorry, something went wrong while submitting your enquiry. Please try again.";
            lblEnquiryStatus.CssClass = "d-block alert alert-danger border-0 border-start border-4 border-danger shadow-sm mt-3 mb-0 py-2 px-3 small";
            lblEnquiryStatus.Visible = true;
        }

        ScrollToStatus();
    }

    private void ScrollToStatus()
    {
        string script = "var el = document.getElementById('" + lblEnquiryStatus.ClientID + "'); if(el){ el.scrollIntoView({ behavior: 'auto', block: 'center' }); setTimeout(function(){ el.style.transition = 'opacity 0.3s ease'; el.style.opacity = '0'; setTimeout(function(){ el.style.display = 'none'; }, 300); }, 2000); }";
        ClientScript.RegisterStartupScript(this.GetType(), "ScrollEnquiryStatus", script, true);
    }
}
