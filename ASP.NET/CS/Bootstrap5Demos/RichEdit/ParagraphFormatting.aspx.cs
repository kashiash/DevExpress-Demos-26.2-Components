using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_ParagraphFormatting : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditParagraphFormatting);

            if(!IsPostBack) {
                RichEditParagraphFormatting.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\ParagraphFormatting.rtf"));
            }
        }
    }
}
