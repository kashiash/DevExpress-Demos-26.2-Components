Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxComboBox_IncrementalFiltering
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(350)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(800)
        End Sub
    End Class
End Namespace
