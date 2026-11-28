using System;
using DevExpress.Web;
using System.Web.UI;
using System.Linq;
using DevExpress.Web.ASPxTreeList;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Filtering_DateRangeHeaderFilter : Page {
        static string[] WideThemes = new string[] { "iOS", "Material", "Metropolis", "MetropolisBlue", "Moderno", "Mulberry", "SoftOrange" };

        protected GridHeaderFilterMode HeaderFilterMode { get { return (GridHeaderFilterMode)cmbHeaderFilterMode.Value; } }
        bool IsWideHeaderFilterPopupContent { get { return object.Equals(HeaderFilterMode, GridHeaderFilterMode.DateRangeCalendar) && WideThemes.Contains(Utils.CurrentTheme); } }

        protected void Page_Load(object sender, EventArgs r) {
            ((TreeListDataColumn)treeList.Columns["Date"]).SettingsHeaderFilter.Mode = HeaderFilterMode;
            treeList.SettingsPopup.HeaderFilter.Width = IsWideHeaderFilterPopupContent ? 360 : 300;
            treeList.SettingsPopup.HeaderFilter.Height = IsWideHeaderFilterPopupContent ? 510 : 320;
            cmbHeaderFilterMode.Theme = DemoHelper.Instance.Theme;
        }
        protected void NewsGroupsDataSource_Init(object sender, EventArgs e) {
            NewsGroupDataProvider.RequireActualizeDates = true;
        }
    }
}
