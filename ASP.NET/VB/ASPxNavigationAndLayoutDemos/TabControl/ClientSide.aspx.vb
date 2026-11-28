Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports DevExpress.CodeParser
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class TabControl_ClientSide
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class

End Namespace
