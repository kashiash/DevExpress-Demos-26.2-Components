using System;
using DevExpress.XtraCharts;
using DevExpress.Utils;
using DevExpress.XtraCharts.Web;
using System.Drawing;
using System.Collections.Generic;

namespace DevExpress.Web.Demos {
    public partial class Histogram : ChartBasePage {
        public static SeriesPoint[] ConvertToSeriesPoints(Point[] points, bool toEmptyPoints) {
            SeriesPoint[] seriesPoints = new SeriesPoint[points.Length];
            for (int i = 0; i < points.Length; i++) {
                if (toEmptyPoints)
                    seriesPoints[i] = new SeriesPoint(points[i].X);
                else
                    seriesPoints[i] = new SeriesPoint(points[i].X, new double[] { points[i].Y });
            }
            return seriesPoints;
        }

        readonly DevExpress.Data.Utils.NonCryptographicRandom random = DevExpress.Data.Utils.NonCryptographicRandom.Default;

        protected override int OptionsRightBlockWidth { get { return 360; } }

        void InitControls() {
            ComboBoxHelper.PrepareDivisionModeComboBox(cbDivisionMode, IntervalDivisionMode.Width);
            spnWidth.Value = 5;
            spnCount.Value = 80;
            spnCount.ClientEnabled = false;
            spnSeriesCount.Value = 3;
            ComboBoxHelper.PrepareComboBox(cbView, new List<ViewType> { ViewType.RangeBar, ViewType.SplineArea }, ViewType.RangeBar);
        }
        void GenerateData() {
            List<Point[]> points = new List<Point[]>();
            points.Add(PointGenerator.GenerateCluster(DevExpress.Data.Utils.NonCryptographicRandom.Default, random.Next(20, 70), random.Next(120, 180), random.Next(0, 10), random.Next(70, 120), 800));
            points.Add(PointGenerator.GenerateCluster(DevExpress.Data.Utils.NonCryptographicRandom.Default, random.Next(0, 10), random.Next(70, 120), random.Next(40, 80), random.Next(160, 200), 800));
            points.Add(PointGenerator.GenerateCluster(DevExpress.Data.Utils.NonCryptographicRandom.Default, random.Next(60, 100), random.Next(160, 200), random.Next(40, 80), random.Next(160, 200), 800));
            for (int i = 0; i < points.Count; i++) {
                WebChartControl1.Series[i * 2].Points.Clear();
                WebChartControl1.Series[i * 2].Points.AddRange(ConvertToSeriesPoints(points[i], false));
                WebChartControl1.Series[i * 2 + 1].Points.Clear();
                WebChartControl1.Series[i * 2 + 1].Points.AddRange(ConvertToSeriesPoints(points[i], true));
            }
            WebChartControl1.DataBind();
        }
        void UpdateDivisionMode() {
            IntervalDivisionMode mode = (IntervalDivisionMode)Enum.Parse(typeof(IntervalDivisionMode), cbDivisionMode.SelectedItem.Text);
            ((XYDiagram)WebChartControl1.Diagram).SecondaryAxesX[0].NumericScaleOptions.IntervalOptions.DivisionMode = mode;
        }
        void UpdateIntervalWidth() {
            double width = Convert.ToDouble(spnWidth.Value);
            ((XYDiagram)WebChartControl1.Diagram).SecondaryAxesX[0].NumericScaleOptions.IntervalOptions.Width = width;
        }
        void UpdateIntervalsCount() {
            int count = Convert.ToInt32(spnCount.Value);
            ((XYDiagram)WebChartControl1.Diagram).SecondaryAxesX[0].NumericScaleOptions.IntervalOptions.Count = count;
        }
        void UpdateViewType() {
            ViewType newViewType = (ViewType)Enum.Parse(typeof(ViewType), cbView.SelectedItem.Text);
            for (int i = 1; i < WebChartControl1.Series.Count; i += 2) {
                Series series = WebChartControl1.Series[i];
                series.ChangeView(newViewType);
                BarSeriesView rangeSeriesView = series.View as BarSeriesView;
                if (rangeSeriesView != null) {
                    rangeSeriesView.BarWidth = 1;
                    series.CrosshairLabelPattern = "{A}: {V2}";
                    rangeSeriesView.FillStyle.FillMode = FillMode.Solid;
                }
                else if (series.View is SplineAreaSeriesView) {
                    series.CrosshairLabelPattern = "{A}: {V}";
                    ((SplineAreaSeriesView)series.View).FillStyle.FillMode = FillMode.Solid;
                    ((SplineAreaSeriesView)series.View).MarkerVisibility = DefaultBoolean.False; 
                }
            }
        }
        void ChangeSeriesCount() {
            int count = Convert.ToInt32(spnSeriesCount.Value);
            for (int i = 0; i < WebChartControl1.Series.Count; i++)
                WebChartControl1.Series[i].Visible = count * 2 > i;
        }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack) {
                InitControls();
                GenerateData();
            }
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            if (e.Parameter == "DivisionMode")
                UpdateDivisionMode();
            else if (e.Parameter == "Width")
                UpdateIntervalWidth();
            else if (e.Parameter == "Count")
                UpdateIntervalsCount();
            else if (e.Parameter == "View")
                UpdateViewType();
            else if (e.Parameter == "SeriesCount")
                ChangeSeriesCount();
            else if (e.Parameter == "GeneratePoints")
                GenerateData();
        }
        protected void WebChartControl1_CustomDrawSeries(object sender, CustomDrawSeriesEventArgs e) {
            PaletteEntry[] paletteEntries = WebChartControl1.GetPaletteEntries(WebChartControl1.Series.Count / 2);
            e.SeriesDrawOptions.Color = Color.FromArgb(100, paletteEntries[WebChartControl1.Series.IndexOf(e.Series) / 2].Color);
        }
    }
}
