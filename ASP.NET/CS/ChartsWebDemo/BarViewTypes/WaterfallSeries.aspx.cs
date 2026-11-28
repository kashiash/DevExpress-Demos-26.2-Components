using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Data.Filtering;
using DevExpress.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class WaterfallSeries : ChartBasePage {
        void SetupSeries(BinaryOperatorType binaryOperatorType, DefaultBoolean legendVisibility, Color risingColor, Color fallingColor) {
            WebChartControl1.SeriesTemplate.FilterCriteria = new BinaryOperator("Factor", "Imbalance", binaryOperatorType);
            WaterfallSeriesView view = (WaterfallSeriesView)WebChartControl1.SeriesTemplate.View;
            view.RisingBarColor = risingColor;
            view.FallingBarColor = fallingColor;
            WebChartControl1.Legend.Visibility = legendVisibility;
        }
        protected void Page_Load(object sender, EventArgs e) {
            string paletteName = "Palette";
            Palette palette = new Palette(paletteName, new PaletteEntry[] {
                new PaletteEntry(Color.FromArgb(64, 68, 108)),
                new PaletteEntry(Color.FromArgb(218, 88, 89)),
                new PaletteEntry(Color.FromArgb(196, 220, 255)),
                new PaletteEntry(Color.FromArgb(84, 131, 213)),
                new PaletteEntry(Color.FromArgb(146, 206, 181))
            });
            WebChartControl1.PaletteRepository.Add(paletteName, palette);
            WebChartControl1.PaletteName = paletteName;
            SeriesKeyColorColorizer seriesColorizer = new SeriesKeyColorColorizer();
            seriesColorizer.Keys.AddRange(new string[] { "Fuel/Industry Emissions", "Land-Use Emissions", "Atmospheric Growth", "Ocean Sink", "Land Sink" });
            WebChartControl1.SeriesTemplate.SeriesColorizer = seriesColorizer;

            SetupSeries(BinaryOperatorType.Equal, DefaultBoolean.False, Color.FromArgb(218, 88, 89), Color.FromArgb(146, 206, 181));
            WebChartControl1.DataSource = XMLUtils.LoadDataTableFromXml("Carbon.xml", "CarbonContribution");
            WebChartControl1.DataBind();
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            if (rgDataAggregation.SelectedIndex == 0)
                SetupSeries(BinaryOperatorType.Equal, DefaultBoolean.False, Color.FromArgb(218, 88, 89), Color.FromArgb(146, 206, 181));
            else
                SetupSeries(BinaryOperatorType.NotEqual, DefaultBoolean.True, Color.Empty, Color.Empty);
        }
    }
}
