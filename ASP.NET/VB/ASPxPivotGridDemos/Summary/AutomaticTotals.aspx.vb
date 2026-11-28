Imports System
Imports System.Web.UI
Imports DevExpress.Data.PivotGrid
Imports DevExpress.Web
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos
Imports System.Collections.Generic
Imports System.Linq

Namespace DevExpress.Web.Demos
    Partial Public Class SingleTotalsDemo
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If (Not IsPostBack) AndAlso (Not IsCallback) Then
                pivotGrid.CollapseAll()
                SetSummaryDropDownList()
                SetOptionsViewCheckBoxes()
                SetDataFieldsProperties()
            Else
                SetOptionsViewProperties()
            End If
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 440, .RightBlockWidth = 440, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Private Sub SetOptionsViewCheckBoxes()
            cbShowColumnGrandTotals.Checked = pivotGrid.OptionsView.ShowColumnGrandTotals
            cbShowColumnTotals.Checked = pivotGrid.OptionsView.ShowColumnTotals
            cbShowRowGrandTotals.Checked = pivotGrid.OptionsView.ShowRowGrandTotals
            cbShowRowTotals.Checked = pivotGrid.OptionsView.ShowRowTotals
            cbShowGrandTotalsForSingleValues.Checked = pivotGrid.OptionsView.ShowGrandTotalsForSingleValues
            cbShowTotalsForSingleValues.Checked = pivotGrid.OptionsView.ShowTotalsForSingleValues
        End Sub
        Private Sub SetSummaryDropDownList()
            Dim types As New List(Of PivotSummaryType)(CType(System.Enum.GetValues(GetType(PivotSummaryType)), PivotSummaryType()))
            types.Remove(PivotSummaryType.Custom)
            For Each type As PivotSummaryType In types
                ddlSummaryType.Items.Add(New ListEditItem(type.ToString()))
            Next type
        End Sub
        Private Sub SetOptionsViewProperties()
            pivotGrid.OptionsView.ShowColumnGrandTotals = cbShowColumnGrandTotals.Checked
            pivotGrid.OptionsView.ShowColumnTotals = cbShowColumnTotals.Checked
            pivotGrid.OptionsView.ShowRowGrandTotals = cbShowRowGrandTotals.Checked
            pivotGrid.OptionsView.ShowRowTotals = cbShowRowTotals.Checked
            pivotGrid.OptionsView.ShowGrandTotalsForSingleValues = cbShowGrandTotalsForSingleValues.Checked
            pivotGrid.OptionsView.ShowTotalsForSingleValues = cbShowTotalsForSingleValues.Checked
        End Sub
        Private Sub SetDataFieldsProperties()
            For Each field As PivotGridField In pivotGrid.Fields
                If field.Area = DevExpress.XtraPivotGrid.PivotArea.DataArea Then
                    field.HeaderStyle.Font.Bold = False
                    field.HeaderStyle.HoverStyle.Font.Bold = False
                    field.Caption = String.Format("{0} ({1})", CType(field.DataBinding, DataSourceColumnBinding).ColumnName, field.SummaryType.ToString())
                End If
            Next field
            If SelectedDataField IsNot Nothing Then
                SelectedDataField.HeaderStyle.Font.Bold = True
                SelectedDataField.HeaderStyle.HoverStyle.Font.Bold = True
                Dim index As Integer = ddlSummaryType.Items.Where(Function(s) s.Text = SelectedDataField.SummaryType.ToString()).Single().Index
                If Not SelectedDataField.SummaryType.Equals(CType(ddlSummaryType.SelectedIndex, PivotSummaryType)) Then
                    ddlSummaryType.SelectedIndex = index
                End If
            End If
        End Sub
        Private ReadOnly Property SelectedDataField() As PivotGridField
            Get
                Return pivotGrid.Fields("field" & ddlField.SelectedItem.Text.Replace(" ", String.Empty))
            End Get
        End Property
        Protected Sub ddlField_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            SetDataFieldsProperties()
        End Sub
        Protected Sub ddlSummaryType_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            If SelectedDataField IsNot Nothing Then
                SelectedDataField.SummaryType = DirectCast(System.Enum.Parse(GetType(PivotSummaryType), ddlSummaryType.SelectedItem.Value.ToString()), PivotSummaryType)
            End If
            SetDataFieldsProperties()
        End Sub
    End Class

End Namespace
