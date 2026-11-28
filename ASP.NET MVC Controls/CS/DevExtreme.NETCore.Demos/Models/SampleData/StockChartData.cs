using System;
using System.Collections.Generic;

namespace DevExtreme.NETCore.Demos.Models.SampleData {
    public partial class SampleData {
        static List<object> GenerateStockData(DateTime startDate, int days) {
            long seed = 12345;

            double NextRandom() {
                seed = seed * 16807 % 2147483647;
                return (seed - 1) / 2147483646.0;
            }

            double RandomOffset(double amplitude) => (NextRandom() - 0.5) * amplitude;

            var data = new List<object>();
            var current = startDate;
            double price = 25;

            while (data.Count < days) {
                if (current.DayOfWeek != DayOfWeek.Sunday && current.DayOfWeek != DayOfWeek.Saturday) {
                    var open = price + RandomOffset(1.5);
                    var close = open + RandomOffset(1.5);
                    var high = Math.Max(open, close) + NextRandom() * 0.8;
                    var low = Math.Min(open, close) - NextRandom() * 0.8;

                    data.Add(new {
                        Date = current,
                        O = Math.Round(open, 2),
                        H = Math.Round(high, 2),
                        L = Math.Round(low, 2),
                        C = Math.Round(close, 2),
                    });

                    price = close;
                }
                current = current.AddDays(1);
            }

            return data;
        }

        public static readonly IEnumerable<object> StockChartData = GenerateStockData(new DateTime(1994, 4, 1), 65);
    }
}
