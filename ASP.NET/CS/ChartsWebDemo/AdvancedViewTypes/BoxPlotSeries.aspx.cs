using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using DevExpress.Data.Utils;
using DevExpress.XtraCharts;
using DevExpress.XtraCharts.Web;

namespace DevExpress.Web.Demos {
    public partial class BoxPlotSeries : ChartBasePage {
        const int InitialExperimentCount = 5;
        const int RandomValuesPerExperiment = 300;
        const double SecondPointSeriesArgumentOffset = 2d;
        const double StripWidth = 0.5;

        Series BoxPlotSeries1 {
            get { return WebChartControl1.Series[0]; }
        }
        Series BoxPlotSeries2 {
            get { return WebChartControl1.Series[1]; }
        }
        Series PointSeries1 {
            get { return WebChartControl1.Series[2]; }
        }
        Series PointSeries2 {
            get { return WebChartControl1.Series[3]; }
        }
        StripCollection Strips {
            get { return ((XYDiagram)WebChartControl1.Diagram).AxisX.Strips; }
        }
        CustomAxisLabel CustomLabel {
            get { return ((XYDiagram)WebChartControl1.Diagram).AxisX.CustomLabels[0]; }
        }
        List<BoxPlotPoint> ExperimentResults1 {
            get { return (List<BoxPlotPoint>)Page.Session["ExperimentResults1"]; }
            set { Page.Session["ExperimentResults1"] = value; }
        }
        List<BoxPlotPoint> ExperimentResults2 {
            get { return (List<BoxPlotPoint>)Page.Session["ExperimentResults2"]; }
            set { Page.Session["ExperimentResults2"] = value; }
        }
        List<PointData> CurrentExperimentRandomValues1 {
            get { return (List<PointData>)Page.Session["CurrentExperimentRandomValues1"]; }
            set { Page.Session["CurrentExperimentRandomValues1"] = value; }
        }
        List<PointData> CurrentExperimentRandomValues2 {
            get { return (List<PointData>)Page.Session["CurrentExperimentRandomValues2"]; }
            set { Page.Session["CurrentExperimentRandomValues2"] = value; }
        }
        NonCryptographicRandom Random {
            get { return NonCryptographicRandom.Default; }
        }
        int ExperimentNumber {
            get { return (int)Page.Session["ExperimentNumber"]; }
            set { Page.Session["ExperimentNumber"] = value; }
        }


        void ColorizeSeries() {
            PaletteEntry[] paletteEntries = WebChartControl1.GetPaletteEntries(2);
            PointSeries1.View.Color = Color.FromArgb(100, paletteEntries[0].Color);
            PointSeries2.View.Color = Color.FromArgb(100, paletteEntries[1].Color);
        }
        void GenerateInitialResults() {
            for (int i = InitialExperimentCount - 1; i > 0; i--) {
                List<double> randomValues1 = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment);
                List<double> randomValues2 = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment);
                ExperimentNumber++;
                BoxPlotPoint point1 = new BoxPlotPoint(ExperimentNumber, randomValues1);
                BoxPlotPoint point2 = new BoxPlotPoint(ExperimentNumber, randomValues2);
                ExperimentResults1.Add(point1);
                ExperimentResults2.Add(point2);
            }
            List<double> lastRandomValues1 = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment);
            List<double> lastRandomValues2 = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment);
            for (int i = 0; i < RandomValuesPerExperiment; i++) {
                CurrentExperimentRandomValues1.Add(new PointData(lastRandomValues1[i], Random));
                CurrentExperimentRandomValues2.Add(new PointData(lastRandomValues2[i], Random, SecondPointSeriesArgumentOffset));
            }
            ExperimentNumber++;
            ExperimentResults1.Add(new BoxPlotPoint(ExperimentNumber, lastRandomValues1));
            ExperimentResults2.Add(new BoxPlotPoint(ExperimentNumber, lastRandomValues2));
        }
        void AddNewDataSet() {
            ExperimentResults1.RemoveAt(0);
            ExperimentResults2.RemoveAt(0);
            List<double> randomValues1 = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment);
            List<double> randomValues2 = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment);
            CurrentExperimentRandomValues1.Clear();
            CurrentExperimentRandomValues2.Clear();
            for (int i = 0; i < RandomValuesPerExperiment; i++) {
                CurrentExperimentRandomValues1.Add(new PointData(randomValues1[i], Random));
                CurrentExperimentRandomValues2.Add(new PointData(randomValues2[i], Random, SecondPointSeriesArgumentOffset));
            }
            ExperimentNumber++;
            ExperimentResults1.Add(new BoxPlotPoint(ExperimentNumber, randomValues1));
            ExperimentResults2.Add(new BoxPlotPoint(ExperimentNumber, randomValues2));
        }
        void BindToData() {
            PointSeries1.BindToData(CurrentExperimentRandomValues1, "Argument", "Value");
            PointSeries2.BindToData(CurrentExperimentRandomValues2, "Argument", "Value");
            BoxPlotSeries1.BindToData(ExperimentResults1, "ExperimentNumber", "Min", "Quartile1", "Median", "Quartile3", "Max", "Mean", "Outliers");
            BoxPlotSeries2.BindToData(ExperimentResults2, "ExperimentNumber", "Min", "Quartile1", "Median", "Quartile3", "Max", "Mean", "Outliers");
        }
        void UpdateStripAndCustomLabel() {
            Strips.Clear();
            Strip strip = new Strip();
            strip.ShowInLegend = false;
            strip.MaxLimit.AxisValue = ExperimentNumber + StripWidth;
            strip.MinLimit.AxisValue = ExperimentNumber - StripWidth;
            Strips.Add(strip);
            CustomLabel.AxisValue = ExperimentNumber;
        }

        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack && !IsCallback) {
                ExperimentNumber = 0;
                CurrentExperimentRandomValues1 = new List<PointData>(RandomValuesPerExperiment);
                CurrentExperimentRandomValues2 = new List<PointData>(RandomValuesPerExperiment);
                ExperimentResults1 = new List<BoxPlotPoint>(InitialExperimentCount);
                ExperimentResults2 = new List<BoxPlotPoint>(InitialExperimentCount);
                GenerateInitialResults();
                ColorizeSeries();
                WebChartControl1.CrosshairOptions.GroupHeaderPattern = "Experiment {A}";
                BoxPlotSeries1.CrosshairLabelPattern = "Minimum: {BP_Min: 0.}\nQuartile 1: {BP_Q1: 0.}\nMedian: {BP_MDN: 0.}\nAverage: {BP_AVG: 0.}\nQuartile 3: {BP_Q3: 0.}\nMaximum: {BP_MAX: 0.}";
                BoxPlotSeries2.CrosshairLabelPattern = BoxPlotSeries1.CrosshairLabelPattern;
                UpdateStripAndCustomLabel();
            }
            BindToData();
        }
        protected void WebChartControl1_CustomCallback(object sender, CustomCallbackEventArgs e) {
            if (e.Parameter == "AddNewDataSet") {
                AddNewDataSet();
                UpdateStripAndCustomLabel();
            }
        }
        public override void OnPaletteChanged() {
            ColorizeSeries();
        }
    }


    public class PointData {
        public double Argument { get; private set; }
        public double Value { get; private set; }

        public PointData(double val, NonCryptographicRandom rnd, double argumentOffset = 0) {
            Argument = rnd.NextDouble() + argumentOffset;
            Value = val;
        }
    }


    public class BoxPlotPoint {
        public int ExperimentNumber { get; private set; }
        public double Min { get; private set; }
        public double Quartile1 { get; private set; }
        public double Median { get; private set; }
        public double Quartile3 { get; private set; }
        public double Max { get; private set; }
        public double Mean { get; private set; }
        public List<double> Outliers { get; private set; }

        public BoxPlotPoint(int number, List<double> randomSequence) {
            ExperimentNumber = number;
            Tuple<double, double, double> quartiles = CalculateQuartiles(randomSequence);
            Quartile1 = quartiles.Item1;
            Quartile3 = quartiles.Item3;
            Median = quartiles.Item2;
            Tuple<double, double, double> averageAndMinMax = CalculateAverageAndMinMax(randomSequence);
            Mean = averageAndMinMax.Item1;
            Min = Math.Max(averageAndMinMax.Item2, Quartile1 - 1.5 * (Quartile3 - Quartile1));
            Max = Math.Min(averageAndMinMax.Item3, Quartile3 + 1.5 * (Quartile3 - Quartile1));
            Outliers = randomSequence.Where(d => d > Max || d < Min).ToList();
        }

        Tuple<double, double, double> CalculateAverageAndMinMax(List<double> randomSequence) {
            double average = 0;
            double min = double.MaxValue;
            double max = double.MinValue;
            foreach (double d in randomSequence) {
                average += d;
                if (d > max)
                    max = d;
                if (d < min)
                    min = d;
            }
            average = average / randomSequence.Count;
            return new Tuple<double, double, double>(average, min, max);
        }
        Tuple<double, double, double> CalculateQuartiles(List<double> randomSequence) {
            randomSequence.Sort();
            int middleIndex = (int)(randomSequence.Count / 2); //for correct vb conversion
            double quartile1 = 0;
            double quartile2;
            double quartile3 = 0;
            if (randomSequence.Count % 2 == 0) {
                quartile2 = (randomSequence[middleIndex - 1] + randomSequence[middleIndex]) / 2;
                int middleIndexOfHalf = middleIndex / 2;
                if (middleIndex % 2 == 0) {
                    quartile1 = (randomSequence[middleIndexOfHalf - 1] + randomSequence[middleIndexOfHalf]) / 2;
                    quartile3 = (randomSequence[middleIndex + middleIndexOfHalf - 1] + randomSequence[middleIndex + middleIndexOfHalf]) / 2;
                }
                else {
                    quartile1 = randomSequence[middleIndexOfHalf];
                    quartile3 = randomSequence[middleIndexOfHalf + middleIndex];
                }
            }
            else if (randomSequence.Count == 1) {
                quartile1 = randomSequence[0];
                quartile2 = randomSequence[0];
                quartile3 = randomSequence[0];
            }
            else {
                quartile2 = randomSequence[middleIndex];
                if ((randomSequence.Count - 1) % 4 == 0) {
                    int quarterIndex = (int)((randomSequence.Count - 1) / 4); //for correct vb conversion
                    quartile1 = (randomSequence[quarterIndex - 1] * .25) + (randomSequence[quarterIndex] * .75);
                    quartile3 = (randomSequence[3 * quarterIndex] * .75) + (randomSequence[3 * quarterIndex + 1] * .25);
                }
                else if ((randomSequence.Count - 3) % 4 == 0) {
                    int quarterIndex = (int)((randomSequence.Count - 3) / 4); //for correct vb conversion;
                    quartile1 = (randomSequence[quarterIndex] * .75) + (randomSequence[quarterIndex + 1] * .25);
                    quartile3 = (randomSequence[3 * quarterIndex + 1] * .25) + (randomSequence[3 * quarterIndex + 2] * .75);
                }
            }
            return new Tuple<double, double, double>(quartile1, quartile2, quartile3);
        }
    }

    static class RandomSequenceGenerator {
        public static List<double> GenerateRandomSequence(NonCryptographicRandom random, int length) {
            double selector = random.NextDouble();
            if (selector < 0.33)
                return GenerateExponentialDistribution(random, length);
            if (selector < 0.66)
                return GenerateSpecialDistribution(random, length);
            else
                return GenerateNormalDistribution(random, length);
        }

        static List<double> GenerateNormalDistribution(NonCryptographicRandom random, int length) {
            List<double> list = new List<double>(length);
            //Box-Muller transform
            double mean = random.Next(450, 550);
            double stdDev = random.Next(50, 70);
            for (int i = 0; i < length; i++) {
                double u1 = 1.0 - random.NextDouble();
                double u2 = 1.0 - random.NextDouble();
                double randStdNormal = Math.Sqrt(-2.0 * Math.Log(u1)) * Math.Sin(2.0 * Math.PI * u2);
                list.Add(mean + stdDev * randStdNormal);
            }
            return list;
        }
        static List<double> GenerateExponentialDistribution(NonCryptographicRandom random, int length) {
            List<double> list = new List<double>(length);
            double minVal = random.Next(250, 300);
            double maxVal = minVal + 300;
            int generatedCount = 0;
            double lambda = random.NextDouble() * 2;
            while (generatedCount < length) {
                double u = random.NextDouble();
                double t = -Math.Log(u) / lambda;
                double increment = (maxVal - minVal) / 6.0;
                double result = minVal + (t * increment);
                if (result < maxVal) {
                    list.Add(result);
                    generatedCount++;
                }
            }
            return list;
        }
        static List<double> GenerateSpecialDistribution(NonCryptographicRandom random, int length) {
            List<double> list = new List<double>(length);
            int min = random.Next(100, 250);
            int step = random.Next(30, 70);
            for (int i = 0; i < (int)(length * 0.05); i++)
                list.Add(random.Next(min, min + step));
            for (int i = 0; i < (int)(length * 0.025); i++)
                list.Add(random.Next(min + step + 1, min + 2 * step));
            for (int i = 0; i < (int)(length * 0.075); i++)
                list.Add(random.Next(min + 2 * step + 1, min + 3 * step));
            for (int i = 0; i < (int)(length * 0.10); i++)
                list.Add(random.Next(min + 3 * step + 1, min + 4 * step));
            for (int i = 0; i < (int)(length * 0.20); i++)
                list.Add(random.Next(min + 4 * step + 1, min + 5 * step));
            for (int i = 0; i < (int)(length * 0.30); i++)
                list.Add(random.Next(min + 5 * step + 1, min + 6 * step));
            for (int i = 0; i < (int)(length * 0.20); i++)
                list.Add(random.Next(min + 6 * step + 1, min + 7 * step));
            for (int i = 0; i < (int)(length * 0.05) + 1; i++)
                list.Add(random.Next(min + 7 * step + 1, min + 8 * step));
            return list;
        }
    }

}
