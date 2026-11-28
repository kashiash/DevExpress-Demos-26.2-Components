using System;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Layout_Root : System.Web.UI.MasterPage {

        protected void Page_Init(object sender, EventArgs e) {
            RootStyles.Href = Utils.GetResourceWithVersionSuffix("~/Content/Styles/styles.css");
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(Page is PageBase && !(Page as PageBase).UseResourceManager)
                return;

            ASPxStyleSheetManager styleSheetManager = new ASPxStyleSheetManager();
            styleSheetManager.Items.Add(new ResourceStyleSheet() { Suite = Suite.CardView });
            styleSheetManager.Items.Add(new ResourceStyleSheet() { Suite = Suite.Editors });
            styleSheetManager.Items.Add(new ResourceStyleSheet() { Suite = Suite.Grid });
            styleSheetManager.Items.Add(new ResourceStyleSheet() { Suite = Suite.HtmlEditor });
            styleSheetManager.Items.Add(new ResourceStyleSheet() { Suite = Suite.NavigationAndLayout });
            styleSheetManager.Items.Add(new ResourceStyleSheet() { Suite = Suite.Scheduling });
            styleSheetManagerPlaceHolder.Controls.Add(styleSheetManager);

            ASPxScriptManager scriptManager = new ASPxScriptManager();
            scriptManager.Items.Add(new ResourceScript() { Suite = Suite.CardView });
            scriptManager.Items.Add(new ResourceScript() { Suite = Suite.Editors });
            scriptManager.Items.Add(new ResourceScript() { Suite = Suite.Grid });
            scriptManager.Items.Add(new ResourceScript() { Suite = Suite.HtmlEditor });
            scriptManager.Items.Add(new ResourceScript() { Suite = Suite.NavigationAndLayout });
            scriptManager.Items.Add(new ResourceScript() { Suite = Suite.Scheduling });
            styleSheetManagerPlaceHolder.Controls.Add(scriptManager);
        }
    }
}
