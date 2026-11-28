Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Appearance_DataHeadersDisplayMode
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            pivotGrid.OptionsView.DataHeadersDisplayMode = CType(ddlDataHeadersStyle.SelectedIndex, DevExpress.Web.ASPxPivotGrid.PivotDataHeadersDisplayMode)
            pivotGrid.OptionsView.DataHeadersPopupMinCount = Convert.ToInt32(seDataHeadersLimit.Value)
            seDataHeadersLimit.Theme = DemoHelper.Instance.Theme
            ddlDataHeadersStyle.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
