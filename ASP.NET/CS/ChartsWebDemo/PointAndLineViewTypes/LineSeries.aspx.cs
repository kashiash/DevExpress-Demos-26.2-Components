using System;
using DevExpress.Utils;
using DevExpress.XtraCharts;

namespace DevExpress.Web.Demos {
    public partial class LineSeries : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 320; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                Series series = WebChartControl1.Series[0];
                PointSeriesView view = (PointSeriesView)series.View;

                cbShowLabels.Checked = series.LabelsVisibility == DefaultBoolean.True;
                ComboBoxHelper.PrepareMarkerKindComboBox(cbMarkerKind, view.PointMarkerOptions.Kind, view.PointMarkerOptions.StarPointCount);
                ComboBoxHelper.PrepareMarkerSizeComboBox(cbMarkerSize, view.PointMarkerOptions.Size);
            }
        }
        void PerformMarkerKindAction() {
            MarkerKindItem item = ComboBoxHelper.GetSelectedMarkerKindItem(cbMarkerKind);
            int pointCount = 0;
            StarMarkerKindItem starItem = item as StarMarkerKindItem;
            if(starItem != null)
                pointCount = starItem.PointCount;
            foreach(Series series in WebChartControl1.Series) {
                PointSeriesView view = (PointSeriesView)series.View;
                view.PointMarkerOptions.Kind = item.MarkerKind;
                if(pointCount != 0)
                    view.PointMarkerOptions.StarPointCount = pointCount;
            }
        }
        void PerformMarkerSizeAction() {
            int size = Convert.ToInt32(cbMarkerSize.SelectedItem.Text);
            foreach(Series series in WebChartControl1.Series)
                ((PointSeriesView)series.View).PointMarkerOptions.Size = size;
        }
        void PerformShowLabelsAction() {
            foreach (Series series in WebChartControl1.Series)
                series.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
            WebChartControl1.CrosshairEnabled = cbShowLabels.Checked ? DevExpress.Utils.DefaultBoolean.False : DevExpress.Utils.DefaultBoolean.True;
        }
        protected void WebChartControl1_CustomCallback(object sender, DevExpress.XtraCharts.Web.CustomCallbackEventArgs e) {
            if (e.Parameter == "MarkerKind")
                PerformMarkerKindAction();
            else if (e.Parameter == "MarkerSize")
                PerformMarkerSizeAction();
            else if (e.Parameter == "ShowLabels")
                PerformShowLabelsAction();
        }
    }
}
