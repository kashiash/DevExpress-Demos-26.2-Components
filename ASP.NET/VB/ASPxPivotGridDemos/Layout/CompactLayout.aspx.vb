Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.XtraPivotGrid
Imports DevExpress.Utils
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Appearance_CompactLayout
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = 1300
            DemoHelper.Instance.ControlAreaMinWidth = 1100
            If (Not IsPostBack) AndAlso (Not IsCallback) Then
                ASPxPivotGrid1.CollapseAll()
                ASPxPivotGrid1.ExpandValue(False, New Object() { "UK" })
                ASPxPivotGrid1.ExpandValue(False, New Object() { "UK", "Condiments" })
                ASPxPivotGrid1.ExpandValue(False, New Object() { "UK", "Condiments", "Chef Anton's Cajun Seasoning" })
                ASPxPivotGrid1.ExpandValue(False, New Object() { "UK", "Condiments", "Chef Anton's Cajun Seasoning", "Robert King" })
                ASPxPivotGrid1.ExpandValue(False, New Object() { "UK", "Condiments", "Chef Anton's Cajun Seasoning", "Robert King", 1994 })
                ASPxPivotGrid1.ExpandValue(False, New Object() { "UK", "Condiments", "Chef Anton's Cajun Seasoning", "Robert King", 1996 })
                ASPxPivotGrid1.ExpandValue(False, New Object() { "UK", "Condiments", "Genen Shouyu" })
                ASPxPivotGrid1.ExpandValue(False, New Object() { "UK", "Condiments", "Genen Shouyu", "Michael Suyama" })
            End If
            If LayoutMode.SelectedIndex = 0 Then
                SetCompactLayout()
            Else
                SetFullLayout()
            End If

            LayoutMode.Theme = DemoHelper.Instance.Theme
        End Sub

        Private Sub SetCompactLayout()
            ASPxPivotGrid1.Width = Unit.Pixel(650)
            ASPxPivotGrid1.OptionsPager.Visible = False
            ASPxPivotGrid1.OptionsView.ShowColumnHeaders = False
            ASPxPivotGrid1.OptionsView.ShowRowHeaders = False
            ASPxPivotGrid1.OptionsView.ShowDataHeaders = False
            ASPxPivotGrid1.OptionsView.ShowFilterHeaders = False
            ASPxPivotGrid1.OptionsView.HorizontalScrollBarMode = DevExpress.Web.ScrollBarMode.Auto
            ASPxPivotGrid1.OptionsView.VerticalScrollBarMode = DevExpress.Web.ScrollBarMode.Auto
            ASPxPivotGrid1.OptionsView.RowTotalsLocation = PivotRowTotalsLocation.Tree
            ASPxPivotGrid1.Styles.FieldValueStyle.Wrap = DefaultBoolean.False
            ASPxPivotCustomizationControl1.Width = Unit.Pixel(350)
            ASPxPivotCustomizationControl1.ASPxPivotGridID = "ASPxPivotGrid1"
            ASPxPivotCustomizationControl1.Visible = True
        End Sub

        Private Sub SetFullLayout()
            ASPxPivotGrid1.Width = Unit.Percentage(100)
            ASPxPivotGrid1.OptionsPager.Visible = True
            ASPxPivotGrid1.OptionsPager.RowsPerPage = 15
            ASPxPivotGrid1.OptionsView.HorizontalScrollBarMode = DevExpress.Web.ScrollBarMode.Auto
            ASPxPivotGrid1.OptionsView.VerticalScrollBarMode = DevExpress.Web.ScrollBarMode.Hidden
            ASPxPivotGrid1.OptionsView.ShowColumnHeaders = True
            ASPxPivotGrid1.OptionsView.ShowRowHeaders = True
            ASPxPivotGrid1.OptionsView.ShowDataHeaders = True
            ASPxPivotGrid1.OptionsView.ShowFilterHeaders = True
            ASPxPivotGrid1.Styles.FieldValueStyle.Wrap = DefaultBoolean.Default
            ASPxPivotGrid1.OptionsView.RowTotalsLocation = PivotRowTotalsLocation.Far
            ASPxPivotCustomizationControl1.ASPxPivotGridID = "NoControl"
            ASPxPivotCustomizationControl1.Visible = False
        End Sub
    End Class
End Namespace
