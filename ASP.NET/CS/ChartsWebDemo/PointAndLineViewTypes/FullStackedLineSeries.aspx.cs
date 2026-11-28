using System;
using DevExpress.Utils;
using DevExpress.XtraCharts;

namespace DevExpress.Web.Demos {
    public partial class FullStackedLineSeries : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 340; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                SeriesBase series = WebChartControl1.SeriesTemplate;
                PointSeriesView view = (PointSeriesView)series.View;

                cbShowLabels.Checked = series.LabelsVisibility == DefaultBoolean.True;
                if (series != null && series.Label != null && !string.IsNullOrEmpty(series.Label.TextPattern))
                    cbValueAsPercent.Checked = series.Label.TextPattern.Contains("VP");
                ComboBoxHelper.PrepareMarkerKindComboBox(cbMarkerKind, view.PointMarkerOptions.Kind, view.PointMarkerOptions.StarPointCount);
                ComboBoxHelper.PrepareMarkerSizeComboBox(cbMarkerSize, view.PointMarkerOptions.Size);
            }
            cbValueAsPercent.ClientEnabled = cbShowLabels.Checked;
        }
        protected void WebChartControl1_CustomCallback(object sender, DevExpress.XtraCharts.Web.CustomCallbackEventArgs e) {
            if (e.Parameter == "MarkerKind")
                PerformMarkerKindAction();
            else if (e.Parameter == "MarkerSize")
                PerformMarkerSizeAction();
            else if (e.Parameter == "ShowLabels")
                PerformShowLabelsAction();
            else if (e.Parameter == "ValueAsPercent")
                PerformValueAsPercentAction();
        }
        void PerformMarkerKindAction() {
            MarkerKindItem item = ComboBoxHelper.GetSelectedMarkerKindItem(cbMarkerKind);
            int pointCount = 0;
            StarMarkerKindItem starItem = item as StarMarkerKindItem;
            if (starItem != null)
                pointCount = starItem.PointCount;

            PointSeriesView view = (PointSeriesView)WebChartControl1.SeriesTemplate.View;
            view.PointMarkerOptions.Kind = item.MarkerKind;
            if (pointCount != 0)
                view.PointMarkerOptions.StarPointCount = pointCount;
        }
        void PerformMarkerSizeAction() {
            int size = Convert.ToInt32(cbMarkerSize.SelectedItem.Text);
            ((PointSeriesView)WebChartControl1.SeriesTemplate.View).PointMarkerOptions.Size = size;
        }
        void PerformShowLabelsAction() {
            WebChartControl1.SeriesTemplate.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
            WebChartControl1.CrosshairEnabled = cbShowLabels.Checked ? DevExpress.Utils.DefaultBoolean.False : DevExpress.Utils.DefaultBoolean.True;
        }
        void PerformValueAsPercentAction() {
            string labeltextPattern = cbValueAsPercent.Checked ? "{VP:P0}" : "{V:F1}";
            WebChartControl1.SeriesTemplate.Label.TextPattern = labeltextPattern;
        }
    }
}
