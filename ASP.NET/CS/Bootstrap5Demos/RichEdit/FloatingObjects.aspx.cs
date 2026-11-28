using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_FloatingObjects : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditFloatingObjects);

            if(!IsPostBack) {
                RichEditFloatingObjects.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\FloatingObjects.docx"));
            }
        }
    }
}
