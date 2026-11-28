using System;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Navigation_Overview : System.Web.UI.Page {
        const string XPathBase = "/News/Item";
#pragma warning disable DX0025 // uses constants to build path
        const string XPathWithPosition = XPathBase + "[position() >= {0} and position() <= {1}]";
#pragma warning restore DX0025

        protected void Page_Load(object sender, EventArgs e) {
            DataBindRepeater();
            OverviewPager.ItemCount = NewsDataSource.GetXmlDocument().SelectNodes(XPathBase).Count;
        }

        protected void Pager1_PageIndexChanged(object sender, EventArgs e) {
            DataBindRepeater();
        }
        protected void DataBindRepeater() {
            NewsDataSource.XPath = string.Format(XPathWithPosition, OverviewPager.PageIndex * 2 + 1, OverviewPager.PageIndex * 2 + 2);
            NewsDataSource.DataBind();
        }
    }
}
