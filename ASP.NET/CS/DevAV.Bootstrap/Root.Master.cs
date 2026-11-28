using System;
using System.Web.UI;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Root : System.Web.UI.MasterPage {
        protected void Page_Init(object sender, EventArgs e) {
            var pageNameScript = string.Format("<script type='text/javascript'>DevAVPageName = '{0}';</script>", PageName);
            Page.Header.Controls.AddAt(0, new LiteralControl(pageNameScript));
        }

        protected void Page_Load(object sender, EventArgs e) {
            themeLink.Attributes["href"] = string.Format("Content/themes/{0}/bootstrap.min.css", DemoUtils.CurrentTheme.ToLower());
            body.Attributes["class"] = string.Format("theme-{0}", DemoUtils.CurrentTheme.ToLower());
        }

        protected string PageName { 
            get {
                var page = Page as BasePage;
                return page != null ? page.PageName : string.Empty;
            }
        }
    }
}
