using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_CharacterFormatting : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditCharacterFormatting);

            if(!IsPostBack) {
                RichEditCharacterFormatting.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\CharacterFormatting.rtf"));
            }
        }
    }
}
