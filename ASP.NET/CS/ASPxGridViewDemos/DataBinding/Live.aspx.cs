using System;
using System.Web;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class DataBinding_Live : Page {

        protected string GetIconImageUrl(GridViewDataItemTemplateContainer container) {
            Quote quote = (Quote)grid.GetRow(container.VisibleIndex);
#pragma warning disable DX0025 // not a path (no path traversal)
            return String.Format("Images/{0}{1}Theme.svg", quote.Change >= 0 ? "Up" : "Down", ASPxWebControl.GlobalTheme != "Office365Dark"? "Light" : "Dark");
#pragma warning restore DX0025
        }

        protected string GetPercentageText(GridViewDataItemTemplateContainer container) {
            Quote quote = (Quote)grid.GetRow(container.VisibleIndex);
            return HttpUtility.HtmlEncode(quote.Change.ToString("P"));
        }

    }
}
