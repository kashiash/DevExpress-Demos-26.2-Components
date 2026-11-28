using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_TableOfContents : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditTableOfContents);

            if(!IsPostBack) 
                RichEditTableOfContents.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\Navigation.docx"));
        }
    }
}
