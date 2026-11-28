using System;
using System.Collections;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Demos;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class RenderFormatDemo : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 390; } }

        void InitControls() {
            ComboBoxHelper.PrepareComboBox(cbSeriesView, (ICollection)ViewTypesItemsGenerator.CreateViewTypes(), ViewType.Area);
            ComboBoxHelper.PrepareComboBox(cbRenderFormat, Enum.GetNames(typeof(RenderFormat)), RenderFormat.Svg.ToString());
            UpdateChart((ViewType)Enum.Parse(typeof(ViewType), cbSeriesView.SelectedItem.Text));
        }
        void UpdateChart(ViewType selectedViewType) {
            Series[] generatedSeries = SeriesGenerator.GenerateSeries(selectedViewType);
            WebChartControl1.Series.Clear();
            if (generatedSeries != null)
                WebChartControl1.Series.AddRange(generatedSeries);
        }
        void PerformShowLabelsAction() {
            foreach (Series series in WebChartControl1.Series) {
                series.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
                series.Label.TextPattern = "{V:F}";
            }
            WebChartControl1.CrosshairEnabled = cbShowLabels.Checked ? DefaultBoolean.False : DefaultBoolean.True;
        }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack)
                InitControls();
            UpdateChart((ViewType)Enum.Parse(typeof(ViewType), cbSeriesView.SelectedItem.Text));
            WebChartControl1.RenderFormat = (RenderFormat)Enum.Parse(typeof(RenderFormat), cbRenderFormat.SelectedItem.Text);
            PerformShowLabelsAction();
        }
        public override WebChartControl FindWebChartControl() {
            return WebChartControl1;
        }
    }
}
