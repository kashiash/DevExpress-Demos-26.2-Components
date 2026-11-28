using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_Sections : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditSections);

            if(!IsPostBack) 
                RichEditSections.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\Sections.rtf"));
        }
    }
}
