using System;
using System.Web.UI;

public partial class NewsAdmission3 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        var master = this.Master as MasterPage;
        if (master != null)
        {
            master.BodyClass = "wp-singular news-template-default single single-news postid-2890 wp-embed-responsive wp-theme-astra wp-child-theme-mpsgkp ehf-header ehf-footer ehf-template-astra ehf-stylesheet-mpsgkp ast-desktop ast-separate-container ast-two-container ast-right-sidebar astra-4.13.12 ast-blog-single-style-1 ast-custom-post-type ast-single-post ast-inherit-site-logo-transparent ast-hfb-header ast-normal-title-enabled elementor-default elementor-kit-97";
        }
    }
}