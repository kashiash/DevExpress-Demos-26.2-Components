Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class TotalsLocationDemo
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            pivotGrid.OptionsView.SetBothTotalsLocation(CType(ddlTotalsLocation.SelectedIndex, DevExpress.XtraPivotGrid.PivotTotalsLocation))
            ddlTotalsLocation.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
