Imports DevExpress.Web.Bootstrap
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GridView_ColumnTypes
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            AddHandler GridViewProgressBarColumn.CellEditorInitialize, AddressOf GridViewProgressBarColumn_CellEditorInitialize

            GridViewDataColumn.StartEdit(1)
            GridViewBinaryImageColumn.StartEdit(1)
            GridViewTagBoxColumn.StartEdit(2)
            GridViewTextColumn.StartEdit(1)
            GridViewButtonEditColumn.StartEdit(1)
            GridViewCheckColumn.StartEdit(1)
            GridViewComboBoxColumn.StartEdit(1)
            GridViewDateEditColumn.StartEdit(1)
            GridViewDropDownEditColumn.StartEdit(1)
            GridViewHyperLinkColumn.StartEdit(1)
            GridViewMemoColumn.StartEdit(1)
            GridViewProgressBarColumn.StartEdit(0)
            GridViewSpinEditColumn.StartEdit(1)
            GridViewTimeEditColumn.StartEdit(0)
        End Sub

        Protected Sub GridViewProgressBarColumn_CellEditorInitialize(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridViewEditorEventArgs)
            If e.Column.FieldName = "Complete" Then
                CType(e.Editor, BootstrapSpinEdit).NumberType = DevExpress.Web.SpinEditNumberType.Float
                CType(e.Editor, BootstrapSpinEdit).Increment = 0.01D
                CType(e.Editor, BootstrapSpinEdit).Value = Convert.ToDecimal(Math.Round(CDbl(e.Value), 2))
            End If
        End Sub
    End Class
End Namespace
