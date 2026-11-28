using System;
using System.Drawing;
using DevExpress.Web.Demos;
using DevExpress.Utils;
using DevExpress.XtraCharts;

namespace DevExpress.Web.Demos {
    public partial class PointSeries : ChartBasePage {
        static SeriesPoint[] CalcRandomSeriesPoints(DevExpress.Data.Utils.NonCryptographicRandom random, int count, int xMin, int xMax, int yMin, int yMax) {
            Point[] points = PointGenerator.CalcRandomPoints(random, count, xMin, xMax, yMin, yMax);
            SeriesPoint[] seriesPoints = new SeriesPoint[points.Length];
            for (int i = 0; i < points.Length; i++)
                seriesPoints[i] = new SeriesPoint(points[i].X.ToString(), new double[] { points[i].Y });
            return seriesPoints;
        }

        protected override int OptionsRightBlockWidth { get { return 330; } }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                InitSeries();
                Series series = WebChartControl1.Series[0];
                PointSeriesLabel label = (PointSeriesLabel)series.Label;
                PointSeriesView view = (PointSeriesView)series.View;

                cbShowLabels.Checked = series.LabelsVisibility == DefaultBoolean.True;
                ComboBoxHelper.PrepareLabelAngleComboBox(cbLabelAngle, label.Angle);
                ComboBoxHelper.PrepareMarkerKindComboBox(cbMarkerKind, view.PointMarkerOptions.Kind, view.PointMarkerOptions.StarPointCount);
                ComboBoxHelper.PrepareMarkerSizeComboBox(cbMarkerSize, view.PointMarkerOptions.Size);
            }
            cbLabelAngle.ClientEnabled = cbShowLabels.Checked;
            cbLabelPosition.ClientEnabled = cbShowLabels.Checked;
        }
        protected override RecalculateColumnCountMode GetOptionsColumnCountMode(DevExpress.Web.ASPxFormLayout optionsLayout) {
            return RecalculateColumnCountMode.ChildGroups;
        }
        void InitSeries() {
            var random = DevExpress.Data.Utils.NonCryptographicRandom.Default;
            WebChartControl1.Series[0].Points.Clear();
            WebChartControl1.Series[0].Points.AddRange(CalcRandomSeriesPoints(random, 20, 1, 8, 5, 12));
            WebChartControl1.Series[1].Points.Clear();
            WebChartControl1.Series[1].Points.AddRange(CalcRandomSeriesPoints(random, 20, 9, 16, 1, 8));
            WebChartControl1.Series[2].Points.Clear();
            WebChartControl1.Series[2].Points.AddRange(CalcRandomSeriesPoints(random, 20, 6, 13, 14, 21));
        }
        void PerformLabelAngleAction() {
            int labelAngle = Convert.ToInt32(cbLabelAngle.SelectedItem.Text);
            foreach(Series series in WebChartControl1.Series)
                ((PointSeriesLabel)series.Label).Angle = labelAngle;
        }
        void PerformLabelPositionAction() {
            PointLabelPosition labelPosition = (PointLabelPosition)cbLabelPosition.SelectedIndex;
            foreach (Series series in WebChartControl1.Series)
                ((PointSeriesLabel)series.Label).Position = labelPosition;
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
        void PeformCreatePointsAction() {
            InitSeries();
        }
        void PerformShowLabelsAction() {
            foreach (Series series in WebChartControl1.Series)
                series.LabelsVisibility = cbShowLabels.Checked ? DefaultBoolean.True : DefaultBoolean.False;
            WebChartControl1.CrosshairEnabled = cbShowLabels.Checked ? DevExpress.Utils.DefaultBoolean.False : DevExpress.Utils.DefaultBoolean.True;
        }
        protected void WebChartControl1_CustomCallback(object sender, DevExpress.XtraCharts.Web.CustomCallbackEventArgs e) {
            if (e.Parameter == "LabelAngle")
                PerformLabelAngleAction();
            if (e.Parameter == "LabelPosition")
                PerformLabelPositionAction();
            else if (e.Parameter == "MarkerKind")
                PerformMarkerKindAction();
            else if (e.Parameter == "MarkerSize")
                PerformMarkerSizeAction();
            else if (e.Parameter == "CreatePoints")
                PeformCreatePointsAction();
            else if (e.Parameter == "ShowLabels")
                PerformShowLabelsAction();
        }
    }
}
