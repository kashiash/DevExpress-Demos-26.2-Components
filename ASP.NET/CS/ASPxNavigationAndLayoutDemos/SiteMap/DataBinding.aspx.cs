using System;
using System.Web.UI;
using DevExpress.Web;
using System.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class SiteMap_DataBinding : Page {
        string CurrentSiteMapProvider {
            get { return SiteMapProviderComboBox.SelectedItem.Value.ToString(); }
        }

        string CurrentStartingNodeUrl {
            get { return StartingNodeUrlComboBox.SelectedItem.Value.ToString(); }
        }

        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack || SiteMapDataSource.SiteMapProvider != CurrentSiteMapProvider) {
                SiteMapDataSource.SiteMapProvider = CurrentSiteMapProvider;
                StartingNodeUrlComboBox.Items.Clear();
                StartingNodeUrlComboBox.Items.Add(new ListEditItem(" ", ""));
                StartingNodeUrlComboBox.SelectedIndex = 0;
                foreach(SiteMapNode node in SiteMapDataSource.Provider.RootNode.ChildNodes)
                    StartingNodeUrlComboBox.Items.Add(new ListEditItem(node.Title, node.Url));
            }
            SiteMapDataSource.StartingNodeUrl = CurrentStartingNodeUrl;
            SiteMapDataSource.ShowStartingNode = ShowStartingNodeCheckBox.Checked;
            ShowStartingNodeCheckBox.Theme = DemoHelper.Instance.Theme;
            StartingNodeUrlComboBox.Theme = DemoHelper.Instance.Theme;
            SiteMapProviderComboBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
