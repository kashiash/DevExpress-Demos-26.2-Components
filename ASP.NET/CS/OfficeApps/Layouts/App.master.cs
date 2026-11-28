using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class Layout_App : System.Web.UI.MasterPage {
        protected void Page_Load(object sender, EventArgs e) {
            RootTitle.Text = Utils.DemoTitle;
        }

        public ASPxButtonEdit GetMobileSearchBox() {
            return MobileSearchBox;
        }

        public ASPxButtonEdit GetSearchBox() {
            return SearchBox;
        }

        public ASPxPanel GetLeftPanel() {
            return AppLeftPanel;
        }

        public ASPxPanel GetRightPanel() {
            return AppRightPanel;
        }

        public ASPxPanel GetBottomPanel() {
            return AppBottomPanel;
        }

        public LoadingContainer GetLoadingContainer() {
            return LoadingContainer;
        }
    }
}
