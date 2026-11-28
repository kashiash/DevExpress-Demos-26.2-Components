using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class PagingAndScrolling_FixedRows : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1048);
            chbEnableFixedRows.Theme = DemoHelper.Instance.Theme;
            chbEnableVerticalScrolling.Theme = DemoHelper.Instance.Theme;

            VerticalGrid.Settings.VerticalScrollBarMode = chbEnableVerticalScrolling.Checked ? ScrollBarMode.Visible : ScrollBarMode.Hidden;
            VerticalGrid.Settings.RecordWidth = Utils.IsLargeTheme ? 200 : 185;

            string[] rowsToFix = { "PhotoUrl", "Brand", "Model" };
            foreach(var row in rowsToFix)
                VerticalGrid.Rows[row].Fixed = chbEnableFixedRows.Checked;

            var headphones = DevExpress.Web.Demos.HeadphonesDataProvider.SelectHeadphones().Take(4);
            VerticalGrid.DataSource = headphones;
            VerticalGrid.DataBind();
        }
    }
}
