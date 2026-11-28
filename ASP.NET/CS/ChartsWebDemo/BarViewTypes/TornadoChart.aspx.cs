using System;
using System.Collections.Generic;
using System.Drawing;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class TornadoChart : ChartBasePage {
        public class TwoKeyColorizer : SeriesColorizerBase {
            readonly char separator;
            readonly Dictionary<string, int> firstKeys;
            readonly Dictionary<string, int> secondaryKeys;
            readonly WebChartControl chart;

            public TwoKeyColorizer(WebChartControl chart, char separator, Dictionary<string, int> firstKeys, Dictionary<string, int> secondaryKeys) {
                this.chart = chart;
                this.separator = separator;
                this.firstKeys = firstKeys;
                this.secondaryKeys = secondaryKeys;
            }
            public override Color GetSeriesColor(object seriesKey, Palette palette) {
                string name = seriesKey.ToString();
                string[] keys = name.Split(separator);
                if (keys.Length == 2) {
                    keys[1] = keys[1].TrimStart();
                    int index1, index2;
                    if (firstKeys.TryGetValue(keys[0], out index1) && secondaryKeys.TryGetValue(keys[1], out index2)) {
                        PaletteEntry[] entries = chart.GetPaletteEntries(palette.Count * secondaryKeys.Count);
                        return entries[index1 + index2 * palette.Count].Color;
                    }
                }
                return Color.Empty;
            }
            protected override ChartElement CreateObjectForClone() {
                return new TwoKeyColorizer(chart, separator, firstKeys, secondaryKeys);
            }
        }
        protected override int OptionsRightBlockWidth { get { return 330; } }

        protected void Page_Load(object sender, EventArgs e) {
            WebChartControl1.DataSource = AgeStructure.GetGenderAgeItemsWithPopulation();
            WebChartControl1.SeriesTemplate.SeriesColorizer = ConstructGenderColorizer();
            WebChartControl1.DataBind();
            if (!IsPostBack) {
                chbShowLabel.Checked = WebChartControl1.SeriesTemplate.LabelsVisibility == DefaultBoolean.True;
                XYDiagram xyDiagram = WebChartControl1.Diagram as XYDiagram;
                if (xyDiagram != null)
                    chbShowTotalLabel.Checked = xyDiagram.DefaultPane.StackedBarTotalLabel.Visible;
            }
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            switch (e.Parameter) {
                case "ShowLabels":
                    WebChartControl1.SeriesTemplate.LabelsVisibility = chbShowLabel.Checked ? DefaultBoolean.True : DefaultBoolean.False;
                    WebChartControl1.SeriesTemplate.ToolTipEnabled = chbShowLabel.Checked ? DefaultBoolean.False : DefaultBoolean.True;
                    WebChartControl1.CrosshairEnabled = chbShowLabel.Checked ? DefaultBoolean.False : DefaultBoolean.True;
                    break;
                case "ShowTotalLabels":
                    XYDiagram xyDiagram = WebChartControl1.Diagram as XYDiagram;
                    if (xyDiagram != null)
                        xyDiagram.DefaultPane.StackedBarTotalLabel.Visible = chbShowTotalLabel.Checked;
                    break;
            }
        }
        SeriesColorizerBase ConstructGenderColorizer() {
            Dictionary<string, int> firstKeys = new Dictionary<string, int> {
                    {"Male", 0 },
                    {"Female", 1 }
                };
            Dictionary<string, int> secondaryKeys = new Dictionary<string, int> {
                    {"0-14 years", 0 },
                    {"15-64 years", 1 },
                    {"65 years and older", 2 }
                };
            return new TwoKeyColorizer(WebChartControl1, ':', firstKeys, secondaryKeys);
        }
        protected void WebChartControl1_CustomDrawAxisLabel(object sender, CustomDrawAxisLabelEventArgs e) {
            double axisValue;
            if (Double.TryParse(e.Item.AxisValue.ToString(), out axisValue) && axisValue < 0)
                e.Item.Text = (-axisValue).ToString("0,,");
        }
        protected void WebChartControl1_CustomDrawSeriesPoint(object sender, CustomDrawSeriesPointEventArgs e) {
            double number;
            if (Double.TryParse(e.LabelText, out number) && number < 0)
                e.LabelText = (-number).ToString();
        }
        protected void WebChartControl1_CustomizeStackedBarTotalLabel(object sender, CustomizeStackedBarTotalLabelEventArgs e) {
            double number;
            if (Double.TryParse(e.Text, out number) && number < 0)
                e.Text = (-number).ToString() + " M";
            if (number >= 0)
                e.Text += " M";
        }
        protected void WebChartControl1_BoundDataChanged(object sender, EventArgs e) {
            foreach (Series series in WebChartControl1.Series) {
                if (((GenderAgeInfo)series.Tag).Gender == "Male") {
                    series.Legend = WebChartControl1.Legends[0];
                }
            }
        }
        public override void OnPaletteChanged() {
            base.OnPaletteChanged();
            WebChartControl1.RefreshData();
        }
    }
}
