using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Data.Filtering;
using DevExpress.Web.ASPxPivotGrid;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Templates_FieldValueTemplates : Page {

        static Templates_FieldValueTemplates() {
            CriteriaOperator.RegisterCustomFunction(new GetChineseMonthFunction());
            CriteriaOperator.RegisterCustomFunction(new GetMoonPhaseFunction());
        }

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(80);
            fieldShippedDate.ValueTemplate = new YearValueTemplate();
            SetUpFieldExpression();
            ASPxComboBox1.Theme = DemoHelper.Instance.Theme;
        }

        protected void ASPxPivotGrid1_CustomCallback(object sender, PivotGridCustomCallbackEventArgs e) {
            ASPxPivotGrid1.Filter.Clear();
            SetUpFieldExpression();
        }

        void SetUpFieldExpression() {
            if(ASPxComboBox1.SelectedItem.Text == "Moon Phase") {
                fieldShippedDate.DataBinding = new ExpressionDataBinding("GetMoonPhase([ShippedDate])");
                fieldShippedDate.Caption = "Moon Phase";
            }
            else {
                fieldShippedDate.DataBinding = new ExpressionDataBinding("GetChineseMonth([ShippedDate])");
                fieldShippedDate.Caption = "Chinese Calendar";
            }
        }

        protected void ASPxPivotGrid1_FieldValueDisplayText(object sender, PivotFieldDisplayTextEventArgs e) {
            if(ReferenceEquals(e.Field, fieldShippedDate)) {
                if(e.IsPopulatingFilterDropdown && ASPxComboBox1.SelectedItem.Text == "Moon Phase")
                    e.DisplayText = e.Value == null ? string.Empty : GetMoonPhaseFunction.MoonPhaseName(Convert.ToInt32(e.Value));
                if(e.IsPopulatingFilterDropdown && ASPxComboBox1.SelectedItem.Text == "Chinese Calendar")
                    e.DisplayText = e.Value == null ? string.Empty : GetChineseMonthFunction.ChineseMonthName(Convert.ToInt32(e.Value));
            }
        }
    }

    class YearValueTemplate : ITemplate {
        public void InstantiateIn(Control container) {
            PivotGridFieldValueTemplateContainer fieldValue = (PivotGridFieldValueTemplateContainer)container;
            if((string)fieldValue.Field.Caption == "Moon Phase") {
                Image moonPhase = new Image();
                moonPhase.Width = Unit.Pixel(50);
                moonPhase.Height = Unit.Pixel(50);
                moonPhase.ImageUrl = GetMoonPhaseImageName(GetMoonPhaseFunction.MoonPhaseName((int)fieldValue.Value));
                moonPhase.AlternateText = "Moon phase";
                container.Controls.Add(moonPhase);
                return;
            }
            else {
                container.Controls.Add(new LiteralControl(GetChineseMonthFunction.ChineseMonthName((int)fieldValue.Value)));
                return;
            }
        }
        string GetMoonPhaseImageName(string phase) {
#pragma warning disable DX0025 // uses predefined values to build path
            return string.Format("~/Content/MoonPhase/{0}.gif", phase.Replace(" ", ""));
#pragma warning restore DX0025
        }
    }

    public class GetChineseMonthFunction : ICustomFunctionOperator {
        public static string ChineseMonthName(int month) {
#pragma warning disable DX0017 //Using non-latin letters for a demo purpose
            switch(month) {
                case 0: return "立春";
                case 1: return "雨水";
                case 2:
                    return String.Format("{0}{1}", '\u5553', '\u87C4');//"啓蟄";
                case 3: return "春分";
                case 4: return "清明";
                case 5: return "穀雨";
                case 6: return "立夏";
                case 7: return "小滿";
                case 8: return "芒種";
                case 9: return "夏至";
                case 10: return "小暑";
                case 11: return "大暑";
                case 12: return "立秋";
                case 13: return "處暑";
                case 14: return "白露";
                case 15: return "秋分";
                case 16: return "寒露";
                case 17: return "霜降";
                case 18: return "立冬";
                case 19: return "小雪";
                case 20: return "大雪";
                case 21: return "冬至";
                case 22: return "小寒";
                case 23: return "大寒";
#pragma warning restore DX0017
            }
            throw new Exception("Invalid date");
        }

        public int ChineseMonth(DateTime date) {
            if(date.Month == 2 && date.Day >= 4 && date.Day < 19) return 0;
            if((date.Month == 2 && date.Day >= 19) || (date.Month == 3 && date.Day < 5)) return 1;
            if(date.Month == 3 && date.Day >= 5 && date.Day < 21) return 2;
            if((date.Month == 3 && date.Day >= 21) || (date.Month == 4 && date.Day < 5)) return 3;
            if(date.Month == 4 && date.Day >= 5 && date.Day < 20) return 4;
            if((date.Month == 4 && date.Day >= 20) || (date.Month == 5 && date.Day < 6)) return 5;
            if(date.Month == 5 && date.Day >= 6 && date.Day < 21) return 6;
            if((date.Month == 5 && date.Day >= 21) || (date.Month == 6 && date.Day < 6)) return 7;
            if(date.Month == 6 && date.Day >= 6 && date.Day < 21) return 8;
            if((date.Month == 6 && date.Day >= 21) || (date.Month == 7 && date.Day < 7)) return 9;
            if(date.Month == 7 && date.Day >= 7 && date.Day < 23) return 10;
            if((date.Month == 7 && date.Day >= 23) || (date.Month == 8 && date.Day < 7)) return 11;
            if(date.Month == 8 && date.Day >= 7 && date.Day < 23) return 12;
            if((date.Month == 8 && date.Day >= 23) || (date.Month == 9 && date.Day < 8)) return 13;
            if(date.Month == 9 && date.Day >= 8 && date.Day < 23) return 14;
            if((date.Month == 9 && date.Day >= 23) || (date.Month == 10 && date.Day < 8)) return 15;
            if(date.Month == 10 && date.Day >= 8 && date.Day < 23) return 16;
            if((date.Month == 10 && date.Day >= 23) || (date.Month == 11 && date.Day < 7)) return 17;
            if(date.Month == 11 && date.Day >= 7 && date.Day < 22) return 18;
            if((date.Month == 11 && date.Day >= 22) || (date.Month == 12 && date.Day < 7)) return 19;
            if(date.Month == 12 && date.Day >= 7 && date.Day < 22) return 20;
            if((date.Month == 12 && date.Day >= 22) || (date.Month == 1 && date.Day < 6)) return 21;
            if(date.Month == 1 && date.Day >= 6 && date.Day < 20) return 22;
            if((date.Month == 1 && date.Day >= 20) || (date.Month == 2 && date.Day < 4)) return 23;
            throw new Exception("Invalid date");
        }

        string ICustomFunctionOperator.Name { get { return "GetChineseMonth"; } }

        object ICustomFunctionOperator.Evaluate(params object[] operands) {
            DateTime date = (DateTime)operands[0];
            return ChineseMonth(date);
        }

        Type ICustomFunctionOperator.ResultType(params Type[] operands) {
            return typeof(int);
        }
    }

    public class GetMoonPhaseFunction : ICustomFunctionOperator {
        public static string MoonPhaseName(int phase) {
            switch(phase) {
                case 0: return "New Moon";
                case 1: return "Waxing Crescent";
                case 2: return "First Quarter";
                case 3: return "Waxing Gibbous";
                case 4: return "Full Moon";
                case 5: return "Waning Gibbous";
                case 6: return "Last Quarter";
                case 7: return "Waning Crescent";
            }
            throw new ArgumentException("Invalid moon phase", "phase");
        }

        static double GetFracPart(double value) {
            return value - Math.Truncate(value);
        }

        string ICustomFunctionOperator.Name { get { return "GetMoonPhase"; } }

        object ICustomFunctionOperator.Evaluate(params object[] operands) {
            DateTime date = (DateTime)operands[0];
            return CalculateMoonPhase(date.Year, date.Month, date.Day);
        }

        Type ICustomFunctionOperator.ResultType(params Type[] operands) {
            return typeof(int);
        }

        int CalculateMoonPhase(int year, int month, int day) {
            double moonCycle = 29.53;
            double daysInMonth = 30.6;
            double daysInYear = 365.25;
            int phasesCount = 8;

            if(month < 3) {
                year--;
                month += 12;
            }
            month++;
            double totalDaysElapsed = daysInYear * year + daysInMonth * month + day - 694039.09;
            double phase = totalDaysElapsed / moonCycle;
            int result = (int)Math.Round(GetFracPart(phase) * phasesCount);
            return result == phasesCount ? 0 : result;
        }
    }
}
