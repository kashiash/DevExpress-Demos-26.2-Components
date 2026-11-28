Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class CloudControl_Appearance
        Inherits Page

        Private ReadOnly Property UserControlName() As String
            Get
                Dim name As String = Request.QueryString("Name")
                Return If(name Is Nothing, String.Empty, name)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(560)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 280, .RightBlockWidth = 300, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            DataBind()
            Dim itemName As String = "Appearances/" & UserControlName & ".ascx"
            Dim selectedItem As MenuItem = OptionsMenu.Items.FindByName(itemName)
            If selectedItem Is Nothing Then
                selectedItem = OptionsMenu.Items(0)
            End If
            AppearancesPlaceHolder.Controls.Add(LoadControl(selectedItem.Name))
        End Sub
    End Class
End Namespace
