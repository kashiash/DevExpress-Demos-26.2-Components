using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_HeadersAndFooters : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditHeadersAndFooters);

            if(!IsPostBack) 
                RichEditHeadersAndFooters.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\HeadersFooters.docx"));
        }
    }
}
