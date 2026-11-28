using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class TrendIndicators : ChartBasePage {
        public override bool ShowPaletteComboBox() {
            return false;
        }
        public override WebChartControl FindWebChartControl() {
            return WebChartControl1;
        }
    }
}
