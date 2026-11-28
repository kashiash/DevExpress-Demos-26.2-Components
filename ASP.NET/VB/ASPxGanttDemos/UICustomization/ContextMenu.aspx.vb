Imports DevExpress.Web.Demos
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Gantt_ContextMenu
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ShowDefaultItemsCheckbox.Theme = DemoHelper.Instance.Theme
            PreventContextMenuCheckbox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
