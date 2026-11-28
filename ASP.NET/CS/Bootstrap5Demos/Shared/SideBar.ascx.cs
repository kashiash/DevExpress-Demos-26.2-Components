using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Shared_SideBar : System.Web.UI.UserControl {
        protected void Page_Load(object sender, EventArgs e) {
            FillNavigationTreeView();
            if(DemoUtils.CurrentResolution != Resolution.FullScreen)
                navTreeView.NavigateUrlFormatString = "{0}?resolution=" + DemoUtils.CurrentResolution.ToString();
        }

        protected void FillNavigationTreeView() {
            navTreeView.Nodes.Add("Getting Started", "GettingStarted", "icon icon-gettingstarted", "~/GettingStarted.aspx");
            foreach(var demoGroup in BootstrapDemosModel.Instance.DemoGroups) {
                var demoGroupNode = navTreeView.Nodes.Add(demoGroup.Title, "", demoGroup.IconCssClass, "");
                demoGroupNode.Badge.Text =  GetDemoBadgeText(demoGroup);

                demoGroupNode.Nodes.Add("Overview", demoGroup.Key, "", ResolveUrl(BootstrapUtils.GenerateDemoPageUrl(demoGroup)));

                foreach(var demo in demoGroup.Demos) {
                    var demoNode = demoGroupNode.Nodes.Add(demo.Title, demo.Key, "",
                        ResolveUrl(BootstrapUtils.GenerateDemoPageUrl(demo)));
                    demoNode.Badge.Text = GetDemoBadgeText(demo);
                }

            }
            navTreeView.CollapseAll();
            navTreeView.SelectedNode = navTreeView.Nodes.FindAllRecursive(n => ResolveUrl(n.NavigateUrl).Equals(Request.Url.LocalPath, StringComparison.InvariantCultureIgnoreCase)).FirstOrDefault();
            if(navTreeView.SelectedNode != null && navTreeView.SelectedNode.Parent != null) {
                navTreeView.SelectedNode.Parent.CssClass = "active-parent";
                navTreeView.SelectedNode.Parent.Expanded = true;
            }
        }
        protected string GetDemoBadgeText(BootstrapDemoPageModelBase demo) {
            if(demo.HasPreviewStatus())
                return "Preview";
            if(demo.HasNewStatus())
                return "New";
            if(demo.HasUpdatedStatus())
                return "Upd";
            return string.Empty;
        }
    }
}
