using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_ExportToPDF : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditExportToPDF);

            if(!IsPostBack) 
                RichEditExportToPDF.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\pdfExample.docx"));
        }
    }
}
