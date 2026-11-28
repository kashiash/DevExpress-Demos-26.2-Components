Imports DevExpress.Web.ASPxGantt
Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_Columns
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            Gantt.SettingsStripLine.StripLines.Clear()
            Gantt.SettingsStripLine.StripLines.Add(New StripLine() With {.Start = Date.Now})
        End Sub
    End Class
End Namespace
