Imports DevExpress.Web.Bootstrap
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class CardView_ColumnTypes
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            AddHandler CardViewProgressBarColumn.CellEditorInitialize, AddressOf GridViewProgressBarColumn_CellEditorInitialize

            CardViewDataColumn.StartEdit(1)
            CardViewBinaryImageColumn.StartEdit(1)
            CardViewTagBoxColumn.StartEdit(1)
            CardViewTextColumn.StartEdit(1)
            CardViewButtonEditColumn.StartEdit(1)
            CardViewCheckColumn.StartEdit(1)
            CardViewComboBoxColumn.StartEdit(1)
            CardViewDateEditColumn.StartEdit(1)
            CardViewDropDownEditColumn.StartEdit(1)
            CardViewHyperLinkColumn.StartEdit(1)
            CardViewMemoColumn.StartEdit(1)
            CardViewProgressBarColumn.StartEdit(0)
            CardViewSpinEditColumn.StartEdit(1)
            CardViewTimeEditColumn.StartEdit(0)
        End Sub

        Protected Sub GridViewProgressBarColumn_CellEditorInitialize(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxCardViewEditorEventArgs)
            If e.Column.FieldName = "Complete" Then
                CType(e.Editor, BootstrapSpinEdit).NumberType = DevExpress.Web.SpinEditNumberType.Float
                CType(e.Editor, BootstrapSpinEdit).Increment = 0.01D
                CType(e.Editor, BootstrapSpinEdit).Value = Convert.ToDecimal(Math.Round(CDbl(e.Value), 2))
            End If
        End Sub
    End Class
End Namespace
