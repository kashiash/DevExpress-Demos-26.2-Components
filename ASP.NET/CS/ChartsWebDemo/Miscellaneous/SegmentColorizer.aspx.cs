using System;
using DevExpress.XtraCharts;
using DevExpress.Utils;
using DevExpress.XtraCharts.Web;
using System.Drawing;
using DevExpress.XtraCharts.Demos;
using System.Collections;

namespace DevExpress.Web.Demos {
    public partial class SegmentColorizer : ChartBasePage {
        SegmentColorizerBase[] colorizers = new SegmentColorizerBase[3];

        KeyColorColorizer PointColorizer { get { return (KeyColorColorizer)WebChartControl1.Series[0].View.Colorizer; } }

        protected override int OptionsRightBlockWidth { get { return 360; } }

        void InitColorizers() {
            RangeSegmentColorizer rangeSegmentColorizer = new RangeSegmentColorizer() {
                Palette = new Palette("TemperaturePalette", new PaletteEntry[] {
                                                                                new PaletteEntry(Color.DarkBlue),
                                                                                new PaletteEntry(Color.SteelBlue),
                                                                                new PaletteEntry(Color.LightBlue),
                                                                                new PaletteEntry(Color.Yellow),
                                                                                new PaletteEntry(Color.OrangeRed) })
            };
            rangeSegmentColorizer.RangeStops.AddRange(new double[] { -40, -35, -30, -25, -20, -15, -10, -5, 0, 5, 10, 15, 20, 25, 30 });
            colorizers[0] = rangeSegmentColorizer;
            colorizers[1] = new TrendSegmentColorizer() { RisingTrendColor = Color.Red, FallingTrendColor = Color.Blue };
            colorizers[2] = new PointBasedSegmentColorizer();
            UpdateKeyColorProvider();
        }
        void InitControls() {
            ComboBoxHelper.PrepareSegmentColorizerComboBox(cbColorizer);
            ComboBoxHelper.PrepareComboBox(cbView, ViewTypesItemsGenerator.CreateLineViewTypes(), ViewType.Line);
        }
        void UpdateSegmentColorizer() {
            SegmentColorizerBase currentColorizer = colorizers[cbColorizer.SelectedIndex];
            LineSeriesView view = (LineSeriesView)WebChartControl1.Series[0].View;
            view.SegmentColorizer = currentColorizer;
            bool isPointBasedColorizer = currentColorizer is PointBasedSegmentColorizer;
            PointColorizer.ShowInLegend = isPointBasedColorizer;
            view.MarkerVisibility = isPointBasedColorizer ? DefaultBoolean.True : DefaultBoolean.False;

        }
        void UpdateKeyColorProvider() {
            PointColorizer.KeyProvider = new MonthKeyProvider();
        }

        public override bool ShowPaletteComboBox() {
            return false;
        }
        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack)
                InitControls();
            InitColorizers();
            UpdateSegmentColorizer();
            WebChartControl1.DataSource = XMLUtils.LoadDataTableFromXml("CityWeather.xml", "CityWeather");
            WebChartControl1.DataBind();
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            if (e.Parameter == "Colorizer")
                UpdateSegmentColorizer();
            else if (e.Parameter == "View") {
                WebChartControl1.Series[0].ChangeView((ViewType)Enum.Parse(typeof(ViewType), cbView.SelectedItem.Text));
                UpdateKeyColorProvider();
            }
        }
    }

    public class MonthKeyProvider : IColorizerKeyProvider {
        object IColorizerKeyProvider.GetKey(object colorKey) {
            return string.Format("{0:MMMM}", colorKey);
        }
    }
}
