Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class TitleIndex_Filtering
        Inherits Page

        Private ReadOnly Property CurrentFilterBoxHorizontalPosition() As FilterBoxPosition
            Get
                Return DirectCast(System.Enum.Parse(GetType(FilterBoxPosition), ddlHorizontalPosition.SelectedItem.Value.ToString()), FilterBoxPosition)
            End Get
        End Property
        Private ReadOnly Property CurrentFilterBoxVerticalPosition() As FilterBoxVerticalPosition
            Get
                Return DirectCast(System.Enum.Parse(GetType(FilterBoxVerticalPosition), ddlVerticalPosition.SelectedItem.Value.ToString()), FilterBoxVerticalPosition)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            If Not IsPostBack Then
                Return
            End If
            titleIndex.SoftFiltering = cbSoftFiltering.Checked
            titleIndex.FilterBox.HorizontalPosition = CurrentFilterBoxHorizontalPosition
            titleIndex.FilterBox.VerticalPosition = CurrentFilterBoxVerticalPosition
        End Sub

        Protected Sub btnApply_Click(ByVal sender As Object, ByVal e As EventArgs)
            titleIndex.FilterBox.Delay = CInt((seDelay.Number))
        End Sub
    End Class
End Namespace
