using System;
using System.IO;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;
using DevExpress.Web.ASPxRichEdit;
using DevExpress.Web;
using DevExpress.Web.ASPxRichEdit.Localization;
using DevExpress.XtraRichEdit.Localization;

namespace DevExpress.Web.Demos {
    public partial class RichEditDemoSpellChecking : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"SpellChecking.docx"));
        }
        protected void DemoRichEdit_PreRender(object sender, EventArgs e) {
            DemoRichEdit.Focus();
        }
        protected void Page_Init(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(DemoRichEdit);

            CreateRibbonReviewTab(DemoRichEdit);
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
        }

        private void CreateRibbonReviewTab(ASPxRichEdit.ASPxRichEdit demoRichEdit) {
            RERReviewTab reviewTab = new RERReviewTab();
            RibbonGroup proofingGroup = new RibbonGroup();
            proofingGroup.Text = ASPxRichEditLocalizer.GetString(ASPxRichEditStringId.GroupDocumentProofing);

            RibbonButtonItem spellingButtonItem = new RibbonButtonItem();
            spellingButtonItem.Name = "showSpellingDialog";
            spellingButtonItem.LargeImage.Url = "../Content/SpellCheck.svg";
            spellingButtonItem.Size = RibbonItemSize.Large;
            spellingButtonItem.Text = XtraRichEditLocalizer.GetString(XtraRichEditStringId.MenuCmd_CheckSpelling);

            proofingGroup.Items.Add(spellingButtonItem);
            reviewTab.Groups.Add(proofingGroup);
            demoRichEdit.RibbonTabs.Add(reviewTab);
        }
    }
}
