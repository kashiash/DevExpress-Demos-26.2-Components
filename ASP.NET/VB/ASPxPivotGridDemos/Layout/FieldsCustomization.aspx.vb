Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.XtraPivotGrid.Customization
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class FieldsCustomizationDemo
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ASPxPivotGrid1.OptionsCustomization.AllowDrag = allowDrag.Checked
            ASPxPivotGrid1.OptionsCustomization.AllowDragInCustomizationForm = allowDragCF.Checked
            ASPxPivotGrid1.OptionsCustomization.AllowSortInCustomizationForm = allowSortCF.Checked
            ASPxPivotGrid1.OptionsCustomization.AllowFilterInCustomizationForm = allowFilterCF.Checked
        End Sub

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 580, .RightBlockWidth = 600, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub

        Protected Sub FieldListStyle_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            If FieldListStyle.SelectedItem.Value.ToString() = "Simple" Then
                ASPxPivotGrid1.OptionsCustomization.CustomizationFormStyle = CustomizationFormStyle.Simple
                OptionsFormLayout.FindItemOrGroupByName("Layout").ClientVisible = False
            Else
                ASPxPivotGrid1.OptionsCustomization.CustomizationFormStyle = CustomizationFormStyle.Excel2007
                OptionsFormLayout.FindItemOrGroupByName("Layout").ClientVisible = True
            End If
        End Sub

        Protected Sub FieldListLayout_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            ASPxPivotGrid1.OptionsCustomization.CustomizationFormLayout = DirectCast(System.Enum.Parse(GetType(CustomizationFormLayout), FieldListLayout.SelectedItem.Value.ToString()), CustomizationFormLayout)
        End Sub
    End Class
End Namespace
