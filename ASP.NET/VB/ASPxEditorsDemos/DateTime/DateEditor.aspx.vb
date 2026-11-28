Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class DateTime_DateEditor
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            dateEdit.TimeSectionProperties.Visible = chkShowTimeSection.Checked
            dateEdit.UseMaskBehavior = chkMaskBehavior.Checked
            dateEdit.EditFormatString = GetFormatString(cbDateEditFormatString.Value)
            dateEdit.DisplayFormatString = GetFormatString(cbDateDisplayFormatString.Value)
        End Sub
        Protected Function GetFormatString(ByVal value As Object) As String
            Return If(value Is Nothing, String.Empty, value.ToString())
        End Function
    End Class
End Namespace
