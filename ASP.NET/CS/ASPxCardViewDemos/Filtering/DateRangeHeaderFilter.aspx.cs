using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class FilteringAndSorting_DateRangeHeaderFilter : Page {
        static string[] WideThemes = new string[] { "Metropolis", "MetropolisBlue", "Moderno", "Mulberry", "SoftOrange" };

        protected GridHeaderFilterMode HeaderFilterMode { get { return (GridHeaderFilterMode)cmbHeaderFilterMode.Value; } }

        protected void Page_Load(object sender, EventArgs e) {
            CardView.Columns["VisitDate"].SettingsHeaderFilter.Mode = HeaderFilterMode;
            CardView.SettingsPopup.HeaderFilter.Width = GetHeaderFilterPopupWidth();
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            cmbHeaderFilterMode.Theme = DemoHelper.Instance.Theme;
        }
        int GetHeaderFilterPopupWidth() {
            return object.Equals(HeaderFilterMode, GridHeaderFilterMode.DateRangeCalendar) && WideThemes.Contains(Utils.CurrentTheme) ? 360 : 300;
        }
    }
}
