using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_DocumentRestrictions : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditRestrictions);

            if(!IsPostBack) 
                RichEditRestrictions.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\AlbertEinstein.docx"));
        }
    }
}
