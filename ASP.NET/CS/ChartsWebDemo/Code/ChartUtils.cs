using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Web;
using DevExpress.Web;
using DevExpress.XtraCharts;

namespace DevExpress.Web.Demos {
    public static class XMLUtils {
        public static DataTable LoadDataTableFromXml(string fileName, string tableName) {
            DataSet xmlDataSet = new DataSet();
            using(Stream xmlStream = File.OpenRead(HttpContext.Current.Server.MapPath("~/App_Data/" + fileName))) {
                xmlDataSet.ReadXml(xmlStream);
                xmlStream.Close();
            }
            return xmlDataSet.Tables[tableName];
        }
    }

    public static class CsvReader {
        public static List<FinancialPoint> ReadFinancialData(string fileName) {
            string longFileName = string.Empty;
            StreamReader reader;
            var dataSource = new List<FinancialPoint>();
            using(Stream stream = File.OpenRead(HttpContext.Current.Server.MapPath("~/App_Data/" + fileName))) {
                try {
                    reader = new StreamReader(stream);
                    while(!reader.EndOfStream) {
                        string line = reader.ReadLine();
                        var values = line.Split(',');
                        var point = new FinancialPoint();
                        point.DateTimeArgument = DateTime.ParseExact(values[0], "yyyy.MM.dd", null);
                        point.OpenValue = double.Parse(values[1], CultureInfo.InvariantCulture);
                        point.HighValue = double.Parse(values[2], CultureInfo.InvariantCulture);
                        point.LowValue = double.Parse(values[3], CultureInfo.InvariantCulture);
                        point.CloseValue = double.Parse(values[4], CultureInfo.InvariantCulture);
                        dataSource.Add(point);
                    }
                }
                catch {
                    throw new Exception("It's impossible to load " + fileName);
                }
            }
            return dataSource;
        }
    }

    public static class ComboBoxHelper {
        const string defaultMarker = "Default";
        const string percentMarker = "%";
        const int defaultDoughnutHole = 60;
        const int defaultNestedDoughnutHole = 40;
        static readonly MarkerKindItemCollection markerKinds = MarkerKindItemCollection.CreateCollection();

        static string[] AppendPercentMarker(string[] items) {
            return AppendPercentMarker(items, 0);
        }
        static string[] AppendPercentMarker(string[] items, int startIndex) {
            string[] result = new string[items.Length];
            for(int i = 0; i < startIndex; i++)
                result[i] = items[i];
            for(int i = startIndex; i < items.Length; i++)
                result[i] = items[i] + percentMarker;
            return result;
        }
        static string DeletePercentMarker(string item) {
            return item.TrimEnd(new char[] { percentMarker[0] });
        }
        public static void PrepareComboBox(ASPxComboBox comboBox, ICollection items, object defaultItem) {
            comboBox.Items.AddRange(items);
            comboBox.SelectedIndex = defaultItem != null ? comboBox.Items.IndexOfValue(defaultItem.ToString()) : 0;
        }
        public static void PrepareComboBox(ASPxComboBox comboBox, string[] items) {
            PrepareComboBox(comboBox, items, null);
        }
        public static void PrepareComboBox(ASPxComboBox comboBox, string[] items, object defaultItem) {
            comboBox.Items.AddRange(items);
            comboBox.SelectedIndex = defaultItem != null ? comboBox.Items.IndexOfText(defaultItem.ToString()) : 0;
        }
        public static void PrepareComboBox(ASPxComboBox comboBox, double[] items, double defaultItem) {
            comboBox.Items.AddRange(items);
            comboBox.SelectedIndex = comboBox.Items.IndexOfText(defaultItem.ToString());
        }
        public static void PrepareComboBox(ASPxComboBox comboBox, Enum defaultValue) {
            PrepareComboBox(comboBox, Enum.GetNames(defaultValue.GetType()), defaultValue);
        }
        public static void PrepareComboBox(ASPxComboBox comboBox, IDictionary dictionary) {
            PrepareComboBox(comboBox, dictionary, 0);
        }
        public static void PrepareComboBox(ASPxComboBox comboBox, IDictionary dictionary, int selectedIndex) {
            foreach(DictionaryEntry entry in dictionary)
                comboBox.Items.Add((string)entry.Key, entry.Value);
            comboBox.SelectedIndex = selectedIndex;
        }
        public static void PrepareLabelAngleComboBox(ASPxComboBox comboBox, int defaultAngle) {
            string[] items = new string[] { "0", "45", "90", "135", "180", "225", "270", "315" };
            PrepareComboBox(comboBox, items, defaultAngle);
        }
        public static void PrepareTransparencyComboBox(ASPxComboBox comboBox, int defaultTransparency) {
            string[] items = new string[] { "0", "45", "90", "135", "180", "225", "255" };
            PrepareComboBox(comboBox, items, defaultTransparency);
        }
        public static void PrepareZoomPercentComboBox(ASPxComboBox comboBox, int defaultZoomPercent) {
            string[] items = new string[] { "50", "75", "100", "120", "140", "170", "200", "250", "300" };
            PrepareComboBox(comboBox, items, defaultZoomPercent);
        }
        public static void PreparePerspectiveAngleComboBox(ASPxComboBox comboBox) {
            string[] items = new string[] { defaultMarker, "0", "30", "45", "60", "90", "120", "135", "150" };
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareBar3DModelComboBox(ASPxComboBox comboBox) {
            string[] items = new string[] { "Box", "Cylinder", "Cone", "Pyramid" };
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareNestedDoughnutHolePercentComboBox(ASPxComboBox comboBox) {
            string defaultHoleString = defaultMarker + " (" + defaultNestedDoughnutHole.ToString() + "%)";
            string[] items = AppendPercentMarker(new string[] { defaultHoleString, "30", "35", "45", "50", "55", "60", "65" }, 1);
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareNestedDoughnutSeriesArgumentComboBox(ASPxComboBox comboBox) {
            string[] items = new string[] { "Age", "Gender" };
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareInnerIndentComboBox(ASPxComboBox comboBox) {
            const int itemsCount = 11;
            const int defaultInnerIndent = 5;
            List<double> items = new List<double>();
            for(int itemIndex = 0; itemIndex < itemsCount; itemIndex++) {
                items.Add(itemIndex);
            }
            PrepareComboBox(comboBox, items.ToArray(), defaultInnerIndent);
        }
        public static void PrepareRegressionLineColorComboBox(ASPxComboBox comboBox) {
            comboBox.Items.Add("Default");
            Color[] colors = new Color[] { Color.Black, Color.Red, Color.Green, Color.Blue, Color.Yellow };
            foreach(Color color in colors)
                comboBox.Items.Add(color.Name);
            comboBox.SelectedIndex = 0;
        }
        public static void PrepareDashStyleCombobox(ASPxComboBox comboBox, DashStyle defaultDashStyle) {
            foreach(DashStyle dashStyle in Enum.GetValues(defaultDashStyle.GetType()))
                if(!dashStyle.Equals(DashStyle.Empty))
                    comboBox.Items.Add(dashStyle.ToString());
            comboBox.SelectedIndex = comboBox.Items.IndexOfText(defaultDashStyle.ToString());
        }
        public static void PrepareLogarithmicBaseComboBox(ASPxComboBox comboBox, double defaultLogarithmicBase) {
            string[] items = new string[] { "2", "5", "10", "20", "50", "100" };
            PrepareComboBox(comboBox, items, defaultLogarithmicBase);
        }
        public static void PrepareFunctionTypeComboBox(ASPxComboBox comboBox) {
            const string lemniscate = "Lemniscate";
            string[] items = new string[] { "Circles", "Cardioid", lemniscate };
            PrepareComboBox(comboBox, items, lemniscate);
        }
        public static void PrepareFunctionTypeScatterLineComboBox(ASPxComboBox comboBox) {
            const string archimedeanSpiral = "Archimedean Spiral";
            string[] items = new string[] { archimedeanSpiral, "Cardioid", "Cartesian Folium", };
            PrepareComboBox(comboBox, items, archimedeanSpiral);
        }
        public static void PrepareChartTypeComboBox(ASPxComboBox comboBox) {
            const string line = "Line";
            string[] items = new string[] { line, "Bar" };
            PrepareComboBox(comboBox, items, line);
        }
        public static void PrepareSeriesAxisXComboBox(ASPxComboBox comboBox) {
            const string primaryAxis = "Primary Axis X";
            string[] items = new string[] { primaryAxis, "Secondary Axis X" };
            PrepareComboBox(comboBox, items, primaryAxis);
        }
        public static void PrepareSeriesAxisYComboBox(ASPxComboBox comboBox) {
            const string secondaryAxisY = "Secondary Axis Y";
            string[] items = new string[] { "Primary Axis Y", secondaryAxisY };
            PrepareComboBox(comboBox, items, secondaryAxisY);
        }
        public static void PreparePieViewTypeComboBox(ASPxComboBox comboBox) {
            string[] items = new string[] { "Pie", "Pie 3D", "Doughnut", "Doughnut 3D" };
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareMarkerKindComboBox(ASPxComboBox comboBox, MarkerKind defaultKind, int defaultStarPointCount) {
            PrepareComboBox(comboBox, markerKinds.GetNames(), markerKinds.FindName(defaultKind, defaultStarPointCount));
        }
        public static void PrepareMarkerSizeComboBox(ASPxComboBox comboBox, int defaultSize) {
            PrepareComboBox(comboBox, MarkerKindItemCollection.GetSizeArray(), defaultSize);
        }
        public static void PrepareLegendPercentComboBox(ASPxComboBox comboBox, double defaultPercent) {
            string[] items = AppendPercentMarker(new string[] { "25", "50", "75", "100" });
            PrepareComboBox(comboBox, items, defaultPercent.ToString() + percentMarker);
        }
        public static void PrepareLineTensionComboBox(ASPxComboBox comboBox, int defaultLineTension) {
            string[] items = AppendPercentMarker(new string[] { "0", "10", "20", "30", "40", "50", "60", "70", "80", "90", "100" });
            PrepareComboBox(comboBox, items, defaultLineTension.ToString() + percentMarker);
        }
        public static void PreparePieLabelsComboBox(ASPxComboBox comboBox) {
            string[] items = new string[] { "Inside", "Outside", "TwoColumns", "Radial" };
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareDoughnutHolePercentComboBox(ASPxComboBox comboBox) {
            string defaultHoleString = defaultMarker + " (" + defaultDoughnutHole.ToString() + "%)";
            string[] items = AppendPercentMarker(new string[] { defaultHoleString, "0", "15", "30", "50", "75", "90", "100" }, 1);
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareExplodedPointsComboBox(ASPxComboBox comboBox, SeriesPointCollection points, bool supportCustom) {
            string[] items = PieExplodingHelper.GetNames(points, supportCustom);
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareSummaryFunctionsComboBox(ASPxComboBox comboBox) {
            string[] items = new string[] { "SUM", "MIN", "MAX", "AVERAGE", "COUNT", "STDDEV (Custom)" };
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareFunctionTypeScatterRadarLineComboBox(ASPxComboBox comboBox) {
            const string archimedeanSpiral = "Archimedean Spiral";
            string[] items = new string[] { archimedeanSpiral, "Polar Rose", "Polar Folium", };
            PrepareComboBox(comboBox, items, archimedeanSpiral);
        }
        public static void PrepareResolveOverlappingModeComboBox(ASPxComboBox comboBox, ResolveOverlappingMode defaultMode) {
            PrepareComboBox(comboBox, defaultMode);
        }
        public static Enum GetSelectedItem(ASPxComboBox comboBox, Type enumType) {
            if(!enumType.IsEnum)
                throw new ArgumentException();
            try {
                return (System.Enum)Enum.Parse(enumType, comboBox.SelectedItem.Text);
            }
            catch {
            }
            return (System.Enum)Enum.Parse(enumType, (string)comboBox.SelectedItem.Value);
        }
        public static ResolveOverlappingMode GetSelectedResolveOverlappingMode(ASPxComboBox comboBox) {
            return (ResolveOverlappingMode)GetSelectedItem(comboBox, typeof(ResolveOverlappingMode));
        }
        public static int GetSelectedPerspectiveAngle(ASPxComboBox comboBox) {
            return comboBox.SelectedItem.Text == defaultMarker ? 50 : Int32.Parse(comboBox.SelectedItem.Text);
        }
        public static MarkerKindItem GetSelectedMarkerKindItem(ASPxComboBox comboBox) {
            return markerKinds.Find(comboBox.SelectedItem.Text);
        }
        public static double GetSelectedLegendPercent(ASPxComboBox comboBox) {
            return double.Parse(DeletePercentMarker(comboBox.SelectedItem.Text));
        }
        public static int GetSelectedLineTension(ASPxComboBox comboBox) {
            return Convert.ToInt32(DeletePercentMarker(comboBox.SelectedItem.Text));
        }
        public static int GetSelectedDoughnutHolePercent(ASPxComboBox comboBox) {
            string selectedText = comboBox.SelectedItem.Text;
            return
                selectedText.StartsWith(defaultMarker) ?
                defaultDoughnutHole :
                Convert.ToInt32(DeletePercentMarker(selectedText));
        }
        public static int GetSelectedNestedDoughnutHolePercent(ASPxComboBox comboBox) {
            string selectedText = comboBox.SelectedItem.Text;
            return
                selectedText.StartsWith(defaultMarker) ?
                defaultNestedDoughnutHole :
                Convert.ToInt32(DeletePercentMarker(selectedText));
        }
        public static int GetSelectedInnerIndent(ASPxComboBox comboBox) {
            return Convert.ToInt32(comboBox.SelectedItem.Text);
        }
        public static void ApplySelectedExplodingMode(ASPxComboBox comboBox, PieSeriesViewBase view) {
            PieExplodingHelper.ApplyMode(view, comboBox.SelectedItem.Text);
        }
        public static Color GetSelectedRegressionLineColor(ASPxComboBox comboBox) {
            return comboBox.SelectedItem.Text == "Default" ? Color.Empty : Color.FromName(comboBox.SelectedItem.Text);
        }
        public static void PrepareSegmentColorizerComboBox(ASPxComboBox comboBox) {
            string[] items = new string[] { "Range Colorizer", "Trend Colorizer", "Point Based" };
            PrepareComboBox(comboBox, items);
        }
        public static void PrepareDivisionModeComboBox(ASPxComboBox comboBox, IntervalDivisionMode defaultDivisionMode) {
            foreach(IntervalDivisionMode dashStyle in Enum.GetValues(defaultDivisionMode.GetType()))
                comboBox.Items.Add(dashStyle.ToString());
            comboBox.SelectedIndex = comboBox.Items.IndexOfText(defaultDivisionMode.ToString());
        }
    }

    public static class DataHelper {
        static DateTime StringToDateTime(string str) {
            return DateTime.Parse(str, CultureInfo.InvariantCulture);
        }
        public static void AddPoint(Series series, string argument, double value) {
            DateTime argumentDT = StringToDateTime(argument);
            series.Points.Add(new SeriesPoint(argumentDT, new double[] { value }));
        }
        public static void AddPoint(Series series, string argument, double value1, double value2) {
            DateTime argumentDT = StringToDateTime(argument);
            series.Points.Add(new SeriesPoint(argumentDT, new double[] { value1, value2 }));
        }
    }

    public static class PieExplodingHelper {
        public const string None = "None";
        public const string All = "All";
        public const string MinValue = "Min Value";
        public const string MaxValue = "Max Value";
        public const string Custom = "Custom";
        public static void ApplyMode(PieSeriesViewBase view, string mode) {
            switch(mode) {
                case Custom:
                    view.ExplodeMode = PieExplodeMode.UsePoints;
                    break;
                case None:
                    view.ExplodeMode = PieExplodeMode.None;
                    break;
                case All:
                    view.ExplodeMode = PieExplodeMode.All;
                    break;
                case MinValue:
                    view.ExplodeMode = PieExplodeMode.MinValue;
                    break;
                case MaxValue:
                    view.ExplodeMode = PieExplodeMode.MaxValue;
                    break;
                default:
                    view.ExplodedPointsFilters.Clear();
                    view.ExplodedPointsFilters.Add(new SeriesPointFilter(SeriesPointKey.Argument, DataFilterCondition.Equal, mode));
                    view.ExplodeMode = PieExplodeMode.UseFilters;
                    break;
            }
        }
        public static string[] GetNames(SeriesPointCollection points, bool supportCustom) {
            int itemsCount = points.Count + 4;
            if(supportCustom)
                itemsCount++;
            string[] items = new string[itemsCount];
            items[0] = None;
            items[1] = All;
            items[2] = MinValue;
            items[3] = MaxValue;
            for(int i = 0; i < points.Count; i++)
                items[i + 4] = points[i].Argument;
            if(supportCustom)
                items[points.Count + 4] = Custom;
            return items;
        }
    }

    public static class PolarFunctionCalculator {
        static double GetLineFactor(int index) {
            switch(index) {
                case 0:
                    return 1;
                case 1:
                    return 0.5;
                case 2:
                    return 2;
                default:
                    return 2;
            }
        }
        static double ToRadian(double angle) {
            return angle * Math.PI / 180.0;
        }
        static double Function(double m, double angle) {
            double cos = Math.Cos(m * ToRadian(90.0 + angle));
            return Math.Pow(Math.Abs(cos), m);
        }
        public static SeriesPoint[] GenerateFunctionPoints(int index, int pointCount, int seriesViewValuesCount = 1) {
            double m = GetLineFactor(index);
            int step = 360 / pointCount;
            SeriesPoint[] points = new SeriesPoint[pointCount];
            for(int i = 0; i < pointCount; i++)
                points[i] = GenerateSeriesPoint(m, i * step, seriesViewValuesCount);
            return points;
        }
        static SeriesPoint GenerateSeriesPoint(double m, double value, int seriesViewValuesCount) {
            double[] values = new double[seriesViewValuesCount];
            for(int i = 0; i < seriesViewValuesCount; i++) {
                double factor = (i == 0) ? m : 0;
                values[i] = Function(factor, value);
            }
            return new SeriesPoint(value, values);
        }
        static SeriesPoint[] GenerateScatterFunctionPoints(ScatterFunctionCalculatorBase calculator, int functionIndex) {
            return calculator.GenerateScatterFunctionPoints(functionIndex);
        }
        public static SeriesPoint[] GenerateDegreeScatterFunctionPoints(int functionIndex) {
            return GenerateScatterFunctionPoints(new DegreesScatterFunctionCalculator(), functionIndex);

        }
        public static SeriesPoint[] GenerateRadianScatterFunctionPoints(int functionIndex) {
            return GenerateScatterFunctionPoints(new RadianScatterFunctionCalculator(), functionIndex);
        }
    }

    public abstract class ScatterFunctionCalculatorBase {
        const int archimedeanSpiralIndex = 0;
        const int polarRoseIndex = 1;
        const int polarFoliumIndex = 2;
        const int spiralIntervalsCount = 72;
        const int roseIntervalsCount = 288;
        const int foliumSegmentIntervalsCount = 30;

        const double roseParameter = 7.0 / 4.0;
        const double foliumDistanceLimit = 3.0;

        protected abstract double NormalizeAngle(double angle);
        protected abstract double ToRadian(double angle);
        protected abstract double FromDegrees(double angle);

        List<SeriesPoint> FilterPointsByRange(List<SeriesPoint> points, double min, double max) {
            List<SeriesPoint> resultPoints = new List<SeriesPoint>();
            foreach(SeriesPoint point in points) {
                double pointValue = point.Values[0];
                if(pointValue <= max && pointValue >= min)
                    resultPoints.Add(point);
            }
            return resultPoints;
        }
        void CreatePolarFunctionPoints(double minAngleDegree, double maxAngleDegree, int intervalsCount, Func<double, double> function, List<SeriesPoint> points) {
            double minAngle = FromDegrees(minAngleDegree);
            double maxAngle = FromDegrees(maxAngleDegree);
            double angleStep = (maxAngle - minAngle) / (double)intervalsCount;
            for(int pointIndex = 0; pointIndex <= intervalsCount; pointIndex++) {
                double angle = minAngle + pointIndex * angleStep;
                double angleRadians = ToRadian(angle);
                double distance = function(angleRadians);
                double normalAngle = NormalizeAngle(angle);
                points.Add(new SeriesPoint(normalAngle, distance));
            }
        }
        double ArchimedeanSpiralFunction(double angleRadians) {
            return angleRadians;
        }
        double PolarRoseFunction(double angleRadians) {
            return Math.Max(0.0, Math.Sin(roseParameter * angleRadians));
        }
        double PolarFoliumFunction(double angleRadians) {
            double sin = Math.Sin(angleRadians);
            double cos = Math.Cos(angleRadians);
            return (3.0 * sin * cos) / (Math.Pow(sin, 3.0) + Math.Pow(cos, 3.0));
        }

        public SeriesPoint[] GenerateScatterFunctionPoints(int index) {
            List<SeriesPoint> points = new List<SeriesPoint>();
            switch(index) {
                case archimedeanSpiralIndex:
                    CreatePolarFunctionPoints(0.0, 720.0, spiralIntervalsCount, ArchimedeanSpiralFunction, points);
                    break;
                case polarRoseIndex:
                    CreatePolarFunctionPoints(0.0, 1440.0, roseIntervalsCount, PolarRoseFunction, points);
                    break;
                case polarFoliumIndex:
                    CreatePolarFunctionPoints(120.0, 180.0, foliumSegmentIntervalsCount, PolarFoliumFunction, points);
                    CreatePolarFunctionPoints(0.0, 90.0, foliumSegmentIntervalsCount, PolarFoliumFunction, points);
                    CreatePolarFunctionPoints(270.0, 330.0, foliumSegmentIntervalsCount, PolarFoliumFunction, points);
                    points = FilterPointsByRange(points, 0.0, foliumDistanceLimit);
                    break;
            }
            return points.ToArray();
        }
    }

    public class RadianScatterFunctionCalculator : ScatterFunctionCalculatorBase {
        protected override double NormalizeAngle(double angle) {
            return angle % (Math.PI * 2.0);
        }
        protected override double ToRadian(double angle) {
            return angle;
        }
        protected override double FromDegrees(double angle) {
            return angle * Math.PI / 180.0;
        }
    }

    public class DegreesScatterFunctionCalculator : ScatterFunctionCalculatorBase {
        protected override double NormalizeAngle(double angle) {
            return angle % 360;
        }
        protected override double ToRadian(double angle) {
            return angle * Math.PI / 180.0;
        }
        protected override double FromDegrees(double angle) {
            return angle;
        }
    }


    public class BubbleDataItem {
        DateTime year;
        double budget;
        double grosses;
        string title;

        public DateTime Year { get { return year; } }
        public double Budget { get { return budget; } }
        public double Grosses { get { return grosses; } }
        public string Title { get { return title; } }

        public BubbleDataItem(DateTime year, double budget, double grosses, string title) {
            this.year = year;
            this.budget = budget;
            this.grosses = grosses;
            this.title = title;
        }
    }

    public static class BubbleData {
        public static List<BubbleDataItem> GetData() {
            return new List<BubbleDataItem>() {
                    new BubbleDataItem(new DateTime(2007, 1, 1), 300, 0.963, "Pirates of the Caribbean: At World's End"),
                    new BubbleDataItem(new DateTime(2008, 1, 1), 185, 1.004, "The Dark Knight"),
                    new BubbleDataItem(new DateTime(2009, 1, 1), 237, 2.788, "Avatar"),
                    new BubbleDataItem(new DateTime(2010, 1, 1), 200, 1.067, "Toy Story 3"),
                    new BubbleDataItem(new DateTime(2011, 1, 1), 250, 1.341, "Harry Potter and the Deathly Hallows Part 2"),
                    new BubbleDataItem(new DateTime(2012, 1, 1), 220, 1.519, "Marvel's The Avengers"),
                    new BubbleDataItem(new DateTime(2013, 1, 1), 150, 1.276, "Frozen"),
                    new BubbleDataItem(new DateTime(2014, 1, 1), 210, 1.104, "Transformers: Age of Extinction"),
                    new BubbleDataItem(new DateTime(2015, 1, 1), 245, 2.068, "Star Wars: The Force Awakens"),
                    new BubbleDataItem(new DateTime(2016, 1, 1), 250, 1.153, "Captain America: Civil War"),
                };
        }
    }

    public class GDPofG7 {
        public static IList GetData() {
            DataTable data = XMLUtils.LoadDataTableFromXml("GDPofG7.xml", "GDP");
            return data.AsEnumerable()
                .Where(row => row.Field<int>("Year") >= 2010)
                .Select(row => new {
                    Country = row.Field<string>("Country"),
                    Year = row.Field<int>("Year"),
                    Product = row.Field<double>("Product")
                }).ToList();
        }
    }

    public class DevAVDataItem {
        public static DevAVDataItem CreateByYearRegionSales(int year, string region, decimal sales) {
            DevAVDataItem item = new DevAVDataItem();
            item.Year = year;
            item.Region = region;
            item.Sales = sales;
            return item;
        }
        public static DevAVDataItem CreateByProductCategoryRegionSales(string productCategory, string region, decimal sales) {
            DevAVDataItem item = new DevAVDataItem();
            item.ProductCategory = productCategory;
            item.Region = region;
            item.Sales = sales;
            return item;
        }
        public static DevAVDataItem CreateByDateCompanySales(DateTime date, string company, decimal sales, decimal charges, decimal penalties) {
            DevAVDataItem item = new DevAVDataItem();
            item.Company = company;
            item.SaleDate = date;
            item.Sales = sales;
            item.Year = date.Year;
            item.Charges = charges;
            item.Penalties = penalties;
            return item;
        }
        public static DevAVDataItem CreateByDateRegionSales(DateTime date, string region, decimal sales) {
            DevAVDataItem item = new DevAVDataItem();
            item.Region = region;
            item.SaleDate = date;
            item.Sales = sales;
            return item;
        }
        public static DevAVDataItem CreateByDateCompanyCost(DateTime date, string company, decimal cost) {
            DevAVDataItem item = new DevAVDataItem();
            item.Company = company;
            item.SaleDate = date;
            item.Cost = cost;
            return item;
        }
        public static DevAVDataItem CreateByNameProductCategoryRegionSales(DateTime date, string productName, string productCategory, string region, decimal sales) {
            DevAVDataItem item = new DevAVDataItem();
            item.SaleDate = date;
            item.ProductName = productName;
            item.ProductCategory = productCategory;
            item.Region = region;
            item.Sales = sales;
            return item;
        }

        public int Year { get; private set; }
        public string Region { get; private set; }
        public decimal Sales { get; private set; }
        public decimal Cost { get; private set; }
        public string ProductCategory { get; private set; }
        public string ProductName { get; private set; }
        public string Company { get; private set; }
        public DateTime SaleDate { get; private set; }
        public decimal Charges { get; private set; }
        public decimal Penalties { get; private set; }

        DevAVDataItem() { }
    }

    public class DevAV {
        readonly static string[] regions = new string[] { "DevAV North", "DevAV South", "DevAV West", "DevAV East", "DevAV Central" };
        static Dictionary<string, List<string>> categorizedProducts;

        public static Dictionary<string, List<string>> CategorizedProducts {
            get {
                if(categorizedProducts == null) {
                    categorizedProducts = new Dictionary<string, List<string>>();
                    categorizedProducts["Cameras"] = new List<string>() { "Camera", "Camcorder", "Binoculars", "Flash", "Tripod" };
                    categorizedProducts["Cell Phones"] = new List<string>() { "Smartphone", "Mobile Phone", "Smart Watch", "Sim Card" };
                    categorizedProducts["Computers"] = new List<string>() { "Desktop", "Laptop", "Tablet", "Printer" };
                    categorizedProducts["TV, Audio"] = new List<string>() { "Television", "Home Audio", "Headphone", "DVD Player" };
                    categorizedProducts["Vehicle Electronics"] = new List<string>() { "GPS Unit", "Radar", "Car Alarm", "Car Accessories" };
                    categorizedProducts["Multipurpose Batteries"] = new List<string>() { "Battery", "Charger", "Converter", "Tester", "AC/DC Adapter" };
                }
                return categorizedProducts;
            }
        }


        public static List<DevAVDataItem> GetSales() {
            List<DevAVDataItem> list = new List<DevAVDataItem>(15);
            int prevYear = DateTime.Now.Year - 1;

            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "Asia", 4.2372M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "Australia", 1.7871M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "Europe", 3.0884M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "North America", 3.4855M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "South America", 1.6027M));

            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "Asia", 4.7685M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "Australia", 1.9576M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "Europe", 3.3579M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "North America", 3.7477M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "South America", 1.8237M));

            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "Asia", 5.2890M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "Australia", 2.2727M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "Europe", 3.7257M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "North America", 4.1825M));
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "South America", 2.1172M));

            return list;
        }
        public static List<DevAVDataItem> GetSalesMixByRegion() {
            List<DevAVDataItem> list = new List<DevAVDataItem>(20);

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "Asia", 853M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "Australia", 321M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "Europe", 655M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "North America", 1325M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "South America", 653M));

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "Asia", 172M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "Australia", 255M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "Europe", 981M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "North America", 963M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "South America", 123M));

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "Asia", 1011M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "Australia", 359M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "Europe", 721M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "North America", 565M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "South America", 532M));

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "Asia", 998M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "Australia", 222M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "Europe", 865M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "North America", 787M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "South America", 332M));

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "Asia", 1356M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "Australia", 232M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "Europe", 1323M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "North America", 1125M));
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "South America", 865M));

            return list;
        }
        public static List<DevAVDataItem> GetBranchesSales() {
            int lastYear = DateTime.Now.Year - 1;

            List<DevAVDataItem> list = new List<DevAVDataItem>(46);

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 10, 12, 31), "DevAV North", 1.010M, 0.430M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 10, 12, 31), "DevAV Central", 3.032M, 0.412M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 10, 12, 31), "DevAV South", 1.31M, 0.312M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 9, 12, 31), "DevAV North", 1.512M, 0.351M, 0.0012M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 9, 12, 31), "DevAV Central", 3.050M, 0.411M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 9, 12, 31), "DevAV South", 1.34M, 0.333M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 8, 12, 31), "DevAV North", 1.723M, 0.431M, 0.0027M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 8, 12, 31), "DevAV West", 0.005M, 0.215M, 0.00021M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 8, 12, 31), "DevAV Central", 3.054M, 0.315M, 0.001M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 8, 12, 31), "DevAV South", 1.30M, 0.410M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 7, 12, 31), "DevAV West", 0.31M, 0.412M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 7, 12, 31), "DevAV North", 2.001M, 0.321M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 7, 12, 31), "DevAV Central", 2.975M, 0.327M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 7, 12, 31), "DevAV South", 1.283M, 0.412M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 6, 12, 31), "DevAV West", 0.41M, 0.323M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 6, 12, 31), "DevAV North", 2.612M, 0.411M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 6, 12, 31), "DevAV Central", 2.066M, 0.442M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 6, 12, 31), "DevAV South", 0.88M, 0.398M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 5, 12, 31), "DevAV West", 0.95M, 0398M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 5, 12, 31), "DevAV North", 2.666M, 0.389M, 0.012M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 5, 12, 31), "DevAV Central", 2.078M, 0.421M, 0.124M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 5, 12, 31), "DevAV South", 1.09M, 0.401M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 4, 12, 31), "DevAV West", 1.53M, 0.435M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 4, 12, 31), "DevAV North", 3.665M, 0.444M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 4, 12, 31), "DevAV Central", 3.888M, 0.381M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 4, 12, 31), "DevAV South", 1.01M, 0.412M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 3, 12, 31), "DevAV East", 0.003M, 0.332M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 3, 12, 31), "DevAV West", 1.75M, 0.412M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 3, 12, 31), "DevAV North", 3.555M, 0.229M, 0.0012M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 3, 12, 31), "DevAV Central", 3.008M, 0.431M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 3, 12, 31), "DevAV South", 1.11M, 0.223M, 0.0012M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 2, 12, 31), "DevAV East", 0.32M, 0.450M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 2, 12, 31), "DevAV West", 1.31M, 0.413M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 2, 12, 31), "DevAV North", 3.485M, 0.426M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 2, 12, 31), "DevAV Central", 3.088M, 0.385M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 2, 12, 31), "DevAV South", 1.12M, 0.338M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 1, 12, 31), "DevAV East", 0.51M, 0.325M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 1, 12, 31), "DevAV West", 1.31M, 0.421M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 1, 12, 31), "DevAV North", 3.747M, 0.324M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 1, 12, 31), "DevAV Central", 3.357M, 0.441M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear - 1, 12, 31), "DevAV South", 1.12M, 0.524M, 0M));

            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear, 12, 31), "DevAV East", 1.71M, 0.998M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear, 12, 31), "DevAV West", 1.22M, 0.324M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear, 12, 31), "DevAV North", 4.182M, 0.325M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear, 12, 31), "DevAV Central", 3.725M, 0.341M, 0M));
            list.Add(DevAVDataItem.CreateByDateCompanySales(new DateTime(lastYear, 12, 31), "DevAV South", 1.111M, 0.439M, 0M));

            return list;
        }
        public static List<DevAVDataItem> GetSalesByLast10Years() {
            List<DevAVDataItem> list = new List<DevAVDataItem>(33);
            int lastYear = DateTime.Now.Year - 1;

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 10, 12, 31), "North America", 3.010M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 10, 12, 31), "Europe", 3.032M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 10, 12, 31), "Australia", 1.31M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 9, 12, 31), "North America", 3.212M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 9, 12, 31), "Europe", 3.050M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 9, 12, 31), "Australia", 1.64M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 8, 12, 31), "North America", 3.223M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 8, 12, 31), "Europe", 3.054M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 8, 12, 31), "Australia", 1.70M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 7, 12, 31), "North America", 3.001M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 7, 12, 31), "Europe", 2.775M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 7, 12, 31), "Australia", 1.083M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 6, 12, 31), "North America", 2.612M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 6, 12, 31), "Europe", 2.066M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 6, 12, 31), "Australia", 0.88M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 5, 12, 31), "North America", 2.666M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 5, 12, 31), "Europe", 2.078M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 5, 12, 31), "Australia", 1.09M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 4, 12, 31), "North America", 3.665M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 4, 12, 31), "Europe", 3.888M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 4, 12, 31), "Australia", 2.01M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 3, 12, 31), "North America", 3.555M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 3, 12, 31), "Europe", 3.008M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 3, 12, 31), "Australia", 1.85M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 2, 12, 31), "North America", 3.485M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 2, 12, 31), "Europe", 3.088M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 2, 12, 31), "Australia", 1.78M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 1, 12, 31), "North America", 3.747M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 1, 12, 31), "Europe", 3.357M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear - 1, 12, 31), "Australia", 1.957M));

            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear, 12, 31), "North America", 4.182M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear, 12, 31), "Europe", 3.725M));
            list.Add(DevAVDataItem.CreateByDateRegionSales(new DateTime(lastYear, 12, 31), "Australia", 2.272M));

            return list;
        }
        public static List<DevAVDataItem> GetOutsideVendorCosts() {
            List<DevAVDataItem> list = new List<DevAVDataItem>(12);
            int lastYear = DateTime.Now.Year - 1;

            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 6, 1, 1), "DevAV North", 362.5M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 5, 1, 1), "DevAV North", 348.4M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 4, 1, 1), "DevAV North", 279.0M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 3, 1, 1), "DevAV North", 230.9M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 2, 1, 1), "DevAV North", 203.5M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 1, 1, 1), "DevAV North", 197.1M));

            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 6, 1, 1), "DevAV South", 277.0M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 5, 1, 1), "DevAV South", 328.5M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 4, 1, 1), "DevAV South", 297.0M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 3, 1, 1), "DevAV South", 255.3M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 2, 1, 1), "DevAV South", 173.5M));
            list.Add(DevAVDataItem.CreateByDateCompanyCost(new DateTime(lastYear - 1, 1, 1), "DevAV South", 131.8M));

            return list;
        }

        static List<DevAVDataItem> totalSales;
        public static List<DevAVDataItem> GetTotalSales() {
            if(totalSales == null) {
                var rnd = DevExpress.Data.Utils.NonCryptographicRandom.Default;
                DateTime now = DateTime.Now;
                DateTime endDate = new DateTime(now.Year, now.Month, 1);
                List<DevAVDataItem> items = new List<DevAVDataItem>();
                foreach(string region in regions) {
                    double companyFactor = rnd.NextDouble() * 0.6 + 1;
                    foreach(string productCategory in CategorizedProducts.Keys) {
                        double categoryFactor = rnd.NextDouble() * 0.6 + 1;
                        foreach(string productName in CategorizedProducts[productCategory]) {
                            int maxSales = rnd.Next(60, 140);
                            for(int i = 0; i < 1000; i++) {
                                if(i % 100 == 0)
                                    maxSales = Math.Max(40, rnd.Next(maxSales - 20, maxSales + 20));
                                DateTime date = endDate.AddDays(-i - 1);
                                decimal sales = Convert.ToDecimal(rnd.Next(20, maxSales) * companyFactor * categoryFactor);
                                items.Add(DevAVDataItem.CreateByNameProductCategoryRegionSales(date, productName, productCategory, region, sales));
                            }
                        }
                    }
                }
                totalSales = items;
            }
            return totalSales;
        }
    }

    public class AgeStructure {
        static DataTable ageStructureTable;
        static DataTable AgeStructureTable {
            get {
                if(ageStructureTable == null)
                    ageStructureTable = LoadPopulationAgeStructure();
                return ageStructureTable;
            }
        }

        static DataTable LoadPopulationAgeStructure() {  // data for end of 2016
            return XMLUtils.LoadDataTableFromXml("Population.xml", "Population");
        }
        public static IList GetDataByAgeAndGender() {
            return AgeStructureTable.AsEnumerable()
                .Select(row => new {
                    GenderAge = new GenderAgeInfo(row.Field<string>("Gender"), row.Field<string>("Age")),
                    Country = row.Field<string>("Country"),
                    Population = row.Field<long>("Population")
                }).ToList();
        }
        public static IList GetDataByMaleAge() {
            return AgeStructureTable.AsEnumerable()
                .Where(row => row.Field<string>("Gender") == "Male")
                .Select(row => new {
                    Age = row.Field<string>("Age"),
                    Country = row.Field<string>("Country"),
                    Population = row.Field<long>("Population")
                }).ToList();
        }
        public static IList GetDataByFemaleAge() {
            return AgeStructureTable.AsEnumerable()
                .Where(row => row.Field<string>("Gender") == "Female")
                .Select(row => new {
                    Age = row.Field<string>("Age"),
                    Country = row.Field<string>("Country"),
                    Population = row.Field<long>("Population")
                }).ToList();
        }
        public static IList GetGenderAgeItemsWithPopulation() {
            return AgeStructureTable.AsEnumerable()
                .Select(row => new {
                    GenderAge = new GenderAgeInfo(row.Field<string>("Gender"), row.Field<string>("Age")),
                    Country = row.Field<string>("Country"),
                    Population = row.Field<long>("Population"),
                    PopulationString = row.Field<long>("Population").ToString("0,,.00")
                }).ToList();
        }
        public static IList GetPopulationAgeStructure() {
            return AgeStructureTable.AsEnumerable()
                .Select(row => new AgePopulation(row.Field<string>("Country"), row.Field<string>("Age"), row.Field<string>("Gender"), row.Field<long>("Population"))).ToList();
        }
    }
    public struct GenderAgeInfo {
        string gender;
        string age;

        public string Gender { get { return gender; } }
        public string Age { get { return age; } }

        public GenderAgeInfo(string gender, string age) {
            this.gender = gender;
            this.age = age;
        }
        public override string ToString() {
            return gender + ": " + age;
        }
    }
    public class AgePopulation {
        string name;
        string age;
        string gender;
        double population;

        public string Name { get { return name; } }
        public string Age { get { return age; } }
        public string Gender { get { return gender; } }
        public string GenderAgeKey { get { return gender.ToString() + ": " + age; } }
        public string CountryAgeKey { get { return name + ": " + age; } }
        public string CountryGenderKey { get { return name + ": " + gender.ToString(); } }
        public double Population { get { return population; } }

        public AgePopulation(string name, string age, string gender, double population) {
            this.name = name;
            this.age = age;
            this.gender = gender;
            this.population = population;
        }
    }

    public class MarketPrices {
        public static DataTable GetGoogleStockPrices() {
            return XMLUtils.LoadDataTableFromXml("GoogleStock.xml", "StockPrice");
        }
        public static DataTable GetAppleStockPrices() {
            return XMLUtils.LoadDataTableFromXml("AppleStock.xml", "StockPrice");
        }
        public static IList GetPartialAppleStockPrices() {
            return GetAppleStockPrices().AsEnumerable()
                .Where(row => row.Field<DateTime>("Date") >= new DateTime(2016, 09, 1))
                .Select(row => new {
                    Date = row.Field<DateTime>("Date"),
                    Low = row.Field<double>("Low"),
                    High = row.Field<double>("High"),
                    Open = row.Field<double>("Open"),
                    Close = row.Field<double>("Close")
                }).ToList();
        }
    }

    public class SourceOfEnergy {
        public static DataTable GetEuropeBrentPrices() {
            DataTable table = new DataTable("Europe Brent");
            table.Columns.AddRange(new DataColumn[] { new DataColumn("Date", typeof(DateTime)), new DataColumn("Min", typeof(float)), new DataColumn("Max", typeof(float)) });
            table.Rows.Add(new DateTime(2015, 01, 1), 45.13, 55.38);
            table.Rows.Add(new DateTime(2015, 02, 1), 51.74, 61.89);
            table.Rows.Add(new DateTime(2015, 03, 1), 52.00, 61.18);
            table.Rows.Add(new DateTime(2015, 04, 1), 55.73, 63.97);
            table.Rows.Add(new DateTime(2015, 05, 1), 60.12, 66.33);
            table.Rows.Add(new DateTime(2015, 06, 1), 59.03, 64.68);
            table.Rows.Add(new DateTime(2015, 07, 1), 53.29, 61.73);
            table.Rows.Add(new DateTime(2015, 08, 1), 41.59, 49.49);
            table.Rows.Add(new DateTime(2015, 09, 1), 45.87, 50.41);
            table.Rows.Add(new DateTime(2015, 10, 1), 45.54, 52.13);
            table.Rows.Add(new DateTime(2015, 11, 1), 40.28, 48.00);
            table.Rows.Add(new DateTime(2015, 12, 1), 35.26, 42.97);
            return table;
        }
        public static DataTable GetOkWtiPrices() {
            DataTable table = new DataTable("OK WTI");
            table.Columns.AddRange(new DataColumn[] { new DataColumn("Date", typeof(DateTime)), new DataColumn("Min", typeof(float)), new DataColumn("Max", typeof(float)) });
            table.Rows.Add(new DateTime(2015, 01, 1), 44.08, 52.72);
            table.Rows.Add(new DateTime(2015, 02, 1), 47.65, 49.84);
            table.Rows.Add(new DateTime(2015, 03, 1), 43.39, 51.53);
            table.Rows.Add(new DateTime(2015, 04, 1), 49.13, 59.62);
            table.Rows.Add(new DateTime(2015, 05, 1), 57.29, 60.93);
            table.Rows.Add(new DateTime(2015, 06, 1), 58.00, 61.36);
            table.Rows.Add(new DateTime(2015, 07, 1), 47.11, 56.94);
            table.Rows.Add(new DateTime(2015, 08, 1), 38.22, 49.20);
            table.Rows.Add(new DateTime(2015, 09, 1), 44.07, 47.12);
            table.Rows.Add(new DateTime(2015, 10, 1), 43.19, 49.67);
            table.Rows.Add(new DateTime(2015, 11, 1), 39.27, 47.88);
            table.Rows.Add(new DateTime(2015, 12, 1), 34.55, 41.08);
            return table;
        }
        public static DataTable GetGasolinePrices() {
            DataTable table = new DataTable("Gasoline");
            table.Columns.AddRange(new DataColumn[] { new DataColumn("Date", typeof(DateTime)), new DataColumn("Price", typeof(float)) });
            table.Rows.Add(new DateTime(2015, 01, 1), 2.208);
            table.Rows.Add(new DateTime(2015, 02, 1), 2.301);
            table.Rows.Add(new DateTime(2015, 03, 1), 2.546);
            table.Rows.Add(new DateTime(2015, 04, 1), 2.555);
            table.Rows.Add(new DateTime(2015, 05, 1), 2.802);
            table.Rows.Add(new DateTime(2015, 06, 1), 2.885);
            table.Rows.Add(new DateTime(2015, 07, 1), 2.880);
            table.Rows.Add(new DateTime(2015, 08, 1), 2.726);
            table.Rows.Add(new DateTime(2015, 09, 1), 2.462);
            table.Rows.Add(new DateTime(2015, 10, 1), 2.387);
            table.Rows.Add(new DateTime(2015, 11, 1), 2.260);
            table.Rows.Add(new DateTime(2015, 12, 1), 2.144);
            return table;
        }
        public static DataTable GetFuelPrices() {
            DataTable table = new DataTable();
            int lastYear = DateTime.Now.Year - 1;
            table.Columns.AddRange(new DataColumn[] { new DataColumn("Date", typeof(DateTime)), new DataColumn("Price", typeof(decimal)) });
            table.Rows.Add(new DateTime(lastYear, 1, 1, 0, 0, 0), 1.05M);
            table.Rows.Add(new DateTime(lastYear, 3, 3, 0, 0, 0), 1.07M);
            table.Rows.Add(new DateTime(lastYear, 3, 20, 0, 0, 0), 1.12M);
            table.Rows.Add(new DateTime(lastYear, 4, 15, 0, 0, 0), 1.15M);
            table.Rows.Add(new DateTime(lastYear, 5, 12, 0, 0, 0), 1.30M);
            table.Rows.Add(new DateTime(lastYear, 7, 15, 0, 0, 0), 1.25M);
            table.Rows.Add(new DateTime(lastYear, 7, 20, 0, 0, 0), 1.21M);
            table.Rows.Add(new DateTime(lastYear, 9, 15, 0, 0, 0), 1.20M);
            table.Rows.Add(new DateTime(lastYear, 10, 10, 0, 0, 0), 1.18M);
            table.Rows.Add(new DateTime(lastYear, 12, 30, 0, 0, 0), 1.12M);
            return table;
        }
        public static DataTable GetCoalProduction() {
            DataTable table = new DataTable();
            table.Columns.AddRange(new DataColumn[] { new DataColumn("Date", typeof(DateTime)), new DataColumn("South Africa", typeof(decimal)), new DataColumn("Poland", typeof(decimal)), new DataColumn("Russia", typeof(decimal)) });
            table.Rows.Add(new DateTime(2015, 12, 31, 0, 0, 0), 252.099, 135.523, 373.300);
            table.Rows.Add(new DateTime(2014, 12, 31, 0, 0, 0), 261.523, 137.148, 357.396);
            table.Rows.Add(new DateTime(2013, 12, 31, 0, 0, 0), 256.562, 142.906, 355.231);
            table.Rows.Add(new DateTime(2012, 12, 31, 0, 0, 0), 258.575, 144.093, 358.300);
            table.Rows.Add(new DateTime(2011, 12, 31, 0, 0, 0), 252.756, 139.289, 337.400);
            table.Rows.Add(new DateTime(2010, 12, 31, 0, 0, 0), 254.521, 133.238, 322.920);
            table.Rows.Add(new DateTime(2009, 12, 31, 0, 0, 0), 247.820, 135.172, 302.382);
            table.Rows.Add(new DateTime(2008, 12, 31, 0, 0, 0), 252.213, 144.013, 330.182);
            table.Rows.Add(new DateTime(2007, 12, 31, 0, 0, 0), 247.666, 145.850, 315.570);
            table.Rows.Add(new DateTime(2006, 12, 31, 0, 0, 0), 244.774, 156.065, 311.370);
            table.Rows.Add(new DateTime(2005, 12, 31, 0, 0, 0), 244.985, 159.540, 299.970);
            table.Rows.Add(new DateTime(2004, 12, 31, 0, 0, 0), 242.821, 161.284, 284.398);
            table.Rows.Add(new DateTime(2003, 12, 31, 0, 0, 0), 238.751, 163.790, 278.746);
            table.Rows.Add(new DateTime(2002, 12, 31, 0, 0, 0), 220.212, 161.920, 258.912);
            table.Rows.Add(new DateTime(2001, 12, 31, 0, 0, 0), 223.560, 163.540, 274.001);
            table.Rows.Add(new DateTime(2000, 12, 31, 0, 0, 0), 224.199, 162.820, 262.081);
            table.Rows.Add(new DateTime(1999, 12, 31, 0, 0, 0), 223.514, 172.730, 255.050);
            table.Rows.Add(new DateTime(1998, 12, 31, 0, 0, 0), 222.976, 178.550, 235.383);
            table.Rows.Add(new DateTime(1997, 12, 31, 0, 0, 0), 220.072, 200.930, 250.617);
            table.Rows.Add(new DateTime(1996, 12, 31, 0, 0, 0), 206.362, 201.720, 262.052);
            table.Rows.Add(new DateTime(1995, 12, 31, 0, 0, 0), 206.210, 200.720, 269.574);
            table.Rows.Add(new DateTime(1994, 12, 31, 0, 0, 0), 195.805, 200.700, 278.304);
            table.Rows.Add(new DateTime(1993, 12, 31, 0, 0, 0), 188.214, 198.580, 311.862);
            table.Rows.Add(new DateTime(1992, 12, 31, 0, 0, 0), 184.045, 198.380, 349.004);
            table.Rows.Add(new DateTime(1991, 12, 31, 0, 0, 0), 178.390, 209.790, 362.235);
            table.Rows.Add(new DateTime(1990, 12, 31, 0, 0, 0), 174.780, 215.320, 405.194);
            return table;
        }
    }

    public class FinancialPoint {
        string argument;
        DateTime dateTimeArgument;
        double highValue;
        double lowValue;
        double openValue;
        double closeValue;

        public string Argument { get { return argument; } set { argument = value; } }
        public DateTime DateTimeArgument { get { return dateTimeArgument; } set { dateTimeArgument = value; } }
        public double HighValue { get { return highValue; } set { highValue = value; } }
        public double LowValue { get { return lowValue; } set { lowValue = value; } }
        public double OpenValue { get { return openValue; } set { openValue = value; } }
        public double CloseValue { get { return closeValue; } set { closeValue = value; } }
    }

    public class FinancialData {
        public static List<FinancialPoint> GetUSDJPYData() {
            return CsvReader.ReadFinancialData("USDJPYDaily.csv");
        }
        public static List<FinancialPoint> GetAUDUSDData() {
            return CsvReader.ReadFinancialData("AUDUSDDaily.csv");
        }
    }

    public class PowerConsumption {
        public static DataTable GetData() {
            DataTable table = new DataTable();
            table.Columns.AddRange(new DataColumn[] { new DataColumn("Branch", typeof(string)), new DataColumn("Time", typeof(DateTime)), new DataColumn("Power", typeof(double)) });

            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 7, 0, 0), 429);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 8, 0, 0), 432);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 9, 0, 0), 301);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 10, 0, 0), 307);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 11, 0, 0), 310);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 12, 0, 0), 380);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 13, 0, 0), 384);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 14, 0, 0), 398);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 15, 0, 0), 379);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 16, 0, 0), 220);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 17, 0, 0), 321);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 18, 0, 0), 341);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 19, 0, 0), 368);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 20, 0, 0), 557);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 21, 0, 0), 523);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 22, 0, 0), 501);
            table.Rows.Add("Branch \"Center\"", new DateTime(1, 1, 1, 23, 0, 0), 443);

            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 7, 0, 0), 260);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 8, 0, 0), 287);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 9, 0, 0), 285);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 10, 0, 0), 281);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 11, 0, 0), 294);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 12, 0, 0), 303);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 13, 0, 0), 325);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 14, 0, 0), 336);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 15, 0, 0), 325);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 16, 0, 0), 186);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 17, 0, 0), 420);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 18, 0, 0), 455);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 19, 0, 0), 481);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 20, 0, 0), 487);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 21, 0, 0), 490);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 22, 0, 0), 467);
            table.Rows.Add("Branch \"East\"", new DateTime(1, 1, 1, 23, 0, 0), 409);

            return table;
        }
    }

    public class WebSitePerformanceIndicatorItem {
        public DateTime ReportDate { get; set; }
        public int TrafficTime { get; set; } //s
        public int ResponseTime { get; set; } //ms
        public double AveragePageLoadTime { get; set; } //s
        public int MemoryUsage { get; set; } //MB
        public int CPUUsage { get; set; } //percent
        public int ClientErrors { get; set; }
        public int ServerErrors { get; set; }
        public int NewVisitors { get; set; }
        public int ReturnVisitors { get; set; }
    }

    public class WebSitePerformanceIndicator {
        static List<WebSitePerformanceIndicatorItem> data;
        public static List<WebSitePerformanceIndicatorItem> Data {
            get {
                if(data == null)
                    data = GetData();
                return data;
            }
        }
        static List<WebSitePerformanceIndicatorItem> GetData() {
            List<WebSitePerformanceIndicatorItem> data = new List<WebSitePerformanceIndicatorItem>();
            DateTime lastDate = DateTime.Now.AddDays(-1);
            var random = DevExpress.Data.Utils.NonCryptographicRandom.Default;
            for(int i = 0; i < 30; i++) {
                int newVisitors = random.Next(18, 77);
                data.Add(new WebSitePerformanceIndicatorItem() {
                    ReportDate = lastDate.AddDays(-i),
                    TrafficTime = random.Next(3, 12),
                    ResponseTime = random.Next(40, 110),
                    AveragePageLoadTime = random.NextDouble() * 3 + 0.5,
                    MemoryUsage = random.Next(500, 2000),
                    CPUUsage = random.Next(10, 77),
                    ClientErrors = random.Next(2, 45),
                    ServerErrors = random.Next(2, 7),
                    NewVisitors = newVisitors,
                    ReturnVisitors = random.Next(10, newVisitors)
                });
            }
            return data;
        }
    }

    public static class PointGenerator {
        public static Point[] CalcRandomPoints(DevExpress.Data.Utils.NonCryptographicRandom random, int count, int xMin, int xMax, int yMin, int yMax) {
            if(count > Math.Abs(xMax - xMin) * Math.Abs(yMax - yMin))
                throw new ArgumentException("Parameter \"count\" very large. Can't calculate unique random points.");
            Point[] points = new Point[count];
            for(int i = 0; i < points.Length; i++) {
                bool repeat;
                do {
                    repeat = false;
                    points[i].X = random.Next(xMin, xMax);
                    points[i].Y = random.Next(yMin, yMax);
                    for(int k = 0; k < i; k++)
                        if(points[k] == points[i]) {
                            repeat = true;
                            break;
                        }
                } while(repeat);
            }
            return points;
        }
        public static Point[] GenerateCluster(DevExpress.Data.Utils.NonCryptographicRandom random, int xPlus, int xMinus, int yPlus, int yMinus, int count) {
            Point[] seriesPoints = new Point[count];
            int deltaX = xMinus - xPlus;
            int deltaY = yMinus - yPlus;
            int centerX = xMinus / 2 + xPlus / 2;
            int centerY = yMinus / 2 + yPlus / 2;
            for(int i = 0; i < count; i++) {
                int half = i / 2 + 1;
                double ratio = Math.Max(2.1, (double)count / half);
                int xOffset = (int)(deltaX / ratio);
                int yOffset = (int)(deltaY / ratio);
                int delta = xMinus - xOffset - centerX;
                int rx, ry;
                do {
                    rx = random.Next(xPlus + xOffset, xMinus - xOffset);
                    ry = random.Next(yPlus + yOffset, yMinus - yOffset);
                }
                while(delta * delta < Math.Pow((centerX - rx), 2) + Math.Pow((centerY - ry), 2));
                seriesPoints[i] = new Point(rx, ry);
            }
            return seriesPoints;
        }
    }

    public static class WeatherInWashington {
        static List<WeatherPoint> data;

        public static List<WeatherPoint> Data {
            get {
                if(data == null)
                    InitCollection();
                return data;
            }
        }
        static void InitCollection() {
            data = new List<WeatherPoint>();
            int lastYear = DateTime.Now.Year - 1;
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 10), DayTemperature = 23, NightTemperature = 22, Pressure = 732 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 11), DayTemperature = 28, NightTemperature = 22, Wind = 5, Pressure = 729 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 12), DayTemperature = 27, NightTemperature = 22, Wind = 5, Pressure = 734 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 13), DayTemperature = 29, Wind = 6, Pressure = 734 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 14), DayTemperature = 28, NightTemperature = 25, Wind = 3, Pressure = 735 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 15) });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 16), DayTemperature = 29, NightTemperature = 27, Wind = 6, Pressure = 731 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 17), DayTemperature = 22, NightTemperature = 21, Wind = 5, Pressure = 731 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 18), DayTemperature = 26, NightTemperature = 19, Wind = 5, Pressure = 734 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 19), DayTemperature = 27, NightTemperature = 26, Wind = 4, Pressure = 733 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 20), DayTemperature = 27, NightTemperature = 26, Wind = 3, Pressure = 731 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 21), DayTemperature = 26, Wind = 7, Pressure = 731 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 22), DayTemperature = 23, NightTemperature = 23, Wind = 2, Pressure = 735 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 23), DayTemperature = 25, Pressure = 735 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 24), DayTemperature = 26, NightTemperature = 26, Pressure = 732 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 25), DayTemperature = 37, NightTemperature = 27, Wind = 4, Pressure = 729 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 26), DayTemperature = 30, NightTemperature = 27, Wind = 5, Pressure = 731 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 27), DayTemperature = 30, NightTemperature = 28, Wind = 4, Pressure = 731 });
            data.Add(new WeatherPoint() { ReportDate = new DateTime(lastYear, 7, 28), DayTemperature = 28, NightTemperature = 28, Wind = 4, Pressure = 731 });
        }

        public class WeatherPoint {
            public DateTime ReportDate { get; set; }
            public double? NightTemperature { get; set; }
            public double? DayTemperature { get; set; }
            public double? Wind { get; set; }
            public double? Pressure { get; set; }

        }
    }
}
