using System;
using System.Web.UI;

public partial class About : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        var master = this.Master as MasterPage;
        if (master != null)
        {
            master.BodyClass = "wp-singular page-template-default page page-id-452 wp-embed-responsive wp-theme-astra wp-child-theme-mpsgkp ehf-header ehf-footer ehf-template-astra ehf-stylesheet-mpsgkp ast-desktop ast-page-builder-template ast-no-sidebar astra-4.13.12 ast-single-post ast-inherit-site-logo-transparent ast-theme-transparent-header ast-hfb-header elementor-default elementor-kit-97 elementor-page elementor-page-452";
        }
    }
}