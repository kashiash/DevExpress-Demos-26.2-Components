Imports DevExpress.Web.ASPxGantt
Imports DevExpress.Web.Demos
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Gantt_StripLines
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            Dim startStripLine As New StripLine(GanttDataProvider.Tasks.FirstOrDefault().StartDate, "Start")
            Dim testingTask As Task = GanttDataProvider.Tasks.Find(Function(t) t.Subject = "Testing")
            Dim testingInterval As New StripLine(testingTask.StartDate, testingTask.EndDate, "Testing")
            Gantt.SettingsStripLine.StripLines.Add(startStripLine)
            Gantt.SettingsStripLine.StripLines.Add(testingInterval)
        End Sub
    End Class
End Namespace
