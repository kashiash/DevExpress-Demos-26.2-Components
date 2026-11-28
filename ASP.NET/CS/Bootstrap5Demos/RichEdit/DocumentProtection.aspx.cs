using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_DocumentProtection : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditProtection);

            if(!IsPostBack) 
                RichEditProtection.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\DocumentProtection.docx"));
        }
    }
}
