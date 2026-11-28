Imports DevExpress.Web.ASPxGantt
Imports DevExpress.Web.Demos
Imports System.Linq
Imports System.Collections.Generic
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Gantt_WorkTimeSchedule
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ViewTypeCombo.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub Gantt_CustomJSProperties(ByVal sender As Object, ByVal e As GanttCustomJSPropertiesEventArgs)
            e.Properties.Add("cpDailyRuleInfo", GetDailyRulesDescription())
            e.Properties.Add("cpWeeklyRuleInfo", GetWeeklyRulesDescription())
            e.Properties.Add("cpYearlyRuleInfo", GetYearlyRulesDescription())
        End Sub

        Private Function GetDailyRulesDescription() As String
            Dim result As String = ""
            Dim separator As String = ""

            Dim dailyRules As List(Of DailyRule) = Gantt.WorkTimeRules.OfType(Of DailyRule)().ToList()
            For Each rule As DailyRule In dailyRules
                For Each range As WorkTimeRange In rule.WorkTimeRanges
                    If Not String.IsNullOrEmpty(result) Then
                        separator = " AND "
                    End If
                    result &= String.Format("{0}from {1} till {2}", separator, range.Start.ToString("hh\:mm"), range.End.ToString("hh\:mm"))
                Next range
            Next rule
            Return result
        End Function

        Private Function GetWeeklyRulesDescription() As String
            Dim result As String = ""

            Dim separator As String = ""

            Dim weeklyRules As List(Of WeeklyRule) = Gantt.WorkTimeRules.OfType(Of WeeklyRule)().ToList()

            For Each rule As WeeklyRule In weeklyRules
                If Not String.IsNullOrEmpty(result) Then
                    separator = " AND "
                End If
                result &= String.Format("{0}{1}", separator, rule.Recurrence.DayOfWeek)
            Next rule
            Return result

        End Function

        Private Function GetYearlyRulesDescription() As String
            Dim result As String = ""
            Dim separator As String = ""
            Dim yearlyRules As List(Of YearlyRule) = Gantt.WorkTimeRules.OfType(Of YearlyRule)().ToList()
            For Each rule As YearlyRule In yearlyRules
                If Not String.IsNullOrEmpty(result) Then
                    separator = " AND "
                End If
                result &= String.Format("{0}{1} {2}", separator, rule.Recurrence.Month, rule.Recurrence.Day)
            Next rule
            Return result
        End Function
    End Class
End Namespace
