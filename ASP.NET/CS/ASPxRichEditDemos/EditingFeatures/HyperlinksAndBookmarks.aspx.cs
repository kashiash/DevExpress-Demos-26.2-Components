using System;
using System.IO;
using DevExpress.Web.Demos;
using DevExpress.XtraRichEdit;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class EditingFeatures_HyperlinksAndBookmarks : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Hyperlinks.rtf"));

            DemoRichEdit.Settings.Bookmarks.Visibility = chShowBookmarks.Checked ? RichEditBookmarkVisibility.Visible : RichEditBookmarkVisibility.Hidden;
            DemoRichEdit.Settings.Bookmarks.Color = ColorEdit.Color;
            ColorEdit.Theme = DemoHelper.Instance.Theme;
            chShowBookmarks.Theme = DemoHelper.Instance.Theme;
        }
        protected void DemoRichEdit_PreRender(object sender, EventArgs e) {
            DemoRichEdit.Focus();
        }
        protected void Page_Init(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(DemoRichEdit);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

        }
    }
}
