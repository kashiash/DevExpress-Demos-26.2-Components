using System;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;
using System.Drawing;

namespace DevExpress.Web.Demos {
    public partial class EmptyPoints : ChartBasePage {
        protected override int OptionsRightBlockWidth { get { return 350; } }

        protected void Page_Load(object sender, EventArgs e) {
            WebChartControl1.DataSource = WeatherInWashington.Data;
            WebChartControl1.DataBind();
            if (!IsPostBack) {
                WebChartControl1.PaletteName = Palettes.BlueGreen.Name;
                UpdateViewTypes(GetViewTypes());
            }
        }
        ViewType[] GetViewTypes(string index = "") {
            switch(index) {
                case "1":
                    return new ViewType[] { ViewType.Line, ViewType.Bar, ViewType.RangeBar };
                case "2":
                    return new ViewType[] { ViewType.Spline, ViewType.StepArea, ViewType.RangeArea };
                default:
                    return new ViewType[] { ViewType.Point, ViewType.StepLine, ViewType.Area };
            }
        }
        void UpdateEmptyPointOptions() {
            bool styleEnabled = cbCustomStyle.Checked;
            Palette palette = WebChartControl1.PaletteRepository[WebChartControl1.PaletteName];
            for(int i = 0; i < WebChartControl1.Series.Count; i++) {
                PaletteEntry paletteEntry = palette[i];
                Series series = WebChartControl1.Series[i];
                XYDiagramSeriesViewBase view = (XYDiagramSeriesViewBase)series.View;
                EmptyPointOptions emptyPointOptions = view.EmptyPointOptions;
                emptyPointOptions.ProcessPoints = ProcessEmptyPointsMode.Interpolate;
                if(styleEnabled) {
                    emptyPointOptions.Color = Color.FromArgb(100, paletteEntry.Color);
                    if(emptyPointOptions is LineEmptyPointOptions) {
                        LineEmptyPointOptions lineOptions = (LineEmptyPointOptions)emptyPointOptions;
                        lineOptions.LineStyle.DashStyle = DashStyle.Dash;
                        lineOptions.LineStyle.Thickness = ((LineSeriesView)view).LineStyle.Thickness;
                    }
                    else if(emptyPointOptions is AreaEmptyPointOptions) {
                        AreaEmptyPointOptions areaOptions = (AreaEmptyPointOptions)emptyPointOptions;
                        areaOptions.Border.Color = paletteEntry.Color;
                    }
                }
                else
                    emptyPointOptions.Color = Color.Empty;
            }
        }
        void UpdateViewTypes(ViewType[] viewTypes) {
            if(viewTypes == null || viewTypes.Length != WebChartControl1.Series.Count)
                return;
            for(int i = 0; i < WebChartControl1.Series.Count; i++) {
                Series series = WebChartControl1.Series[i];
                ViewType viewType = viewTypes[i];
                series.ChangeView(viewType);
                if(i == WebChartControl1.Series.Count - 1) {
                    if(viewType.Equals(ViewType.RangeArea) || viewType.Equals(ViewType.RangeBar)) {
                        series.ValueDataMembers.Clear();
                        series.ValueDataMembers.AddRange("DayTemperature", "NightTemperature");
                        series.CrosshairLabelPattern = "{S}: Day {V1}°C, Night {V2}°C";
                    }
                    else
                        series.CrosshairLabelPattern = "{S}: {V}°C";
                }
            }
            UpdateEmptyPointOptions();
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            if(e.Parameter == "ViewTypes")
                UpdateViewTypes(GetViewTypes(rbViewTypes.SelectedItem.Value.ToString()));
            else if(e.Parameter == "CustomStyle")
                UpdateEmptyPointOptions();
        }
        public override bool ShowPaletteComboBox() {
            return false;
        }
    }
}
