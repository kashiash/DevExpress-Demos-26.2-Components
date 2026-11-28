Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_ClearButton
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(240)

            If Not Page.IsPostBack Then
                ComboBox.DataBind()
                ComboBox.SelectedItem = ComboBox.Items.FindByText("C#")
            End If
        End Sub
    End Class
End Namespace
