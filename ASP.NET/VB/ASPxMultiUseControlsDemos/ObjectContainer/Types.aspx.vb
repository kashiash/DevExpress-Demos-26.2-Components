Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ObjectContainer_Types
        Inherits Page

        Private ReadOnly Property UserControlName() As String
            Get
                Dim name As String = Request.QueryString("Name")
                Return If(name Is Nothing, String.Empty, name)
            End Get
        End Property
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(460)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 280, .RightBlockWidth = 300, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            DataBind()
            Dim itemName As String = "ObjectTypes/" & UserControlName & ".ascx"
            Dim selectedItem = mSelector.Items.FindByName(itemName)
            If selectedItem Is Nothing Then
                selectedItem = mSelector.Items(0)
            End If
            phAppearances.Controls.Add(LoadControl(selectedItem.Name))
        End Sub
    End Class
End Namespace
