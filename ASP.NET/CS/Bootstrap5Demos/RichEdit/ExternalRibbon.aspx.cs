using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_ExternalRibbon : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditExternalRibbon.CreateDefaultRibbonTabs(true);
            RibbonExternal.Tabs[0].Visible = false;

            if(!Page.IsPostBack) 
                RichEditExternalRibbon.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\Overview.rtf"));
        }
    }
}
