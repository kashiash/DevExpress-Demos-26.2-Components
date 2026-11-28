using DevExpress.Web.Bootstrap;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GridView_ColumnTypes : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewProgressBarColumn.CellEditorInitialize += GridViewProgressBarColumn_CellEditorInitialize;

            GridViewDataColumn.StartEdit(1);
            GridViewBinaryImageColumn.StartEdit(1);
            GridViewTagBoxColumn.StartEdit(2);
            GridViewTextColumn.StartEdit(1);
            GridViewButtonEditColumn.StartEdit(1);
            GridViewCheckColumn.StartEdit(1);
            GridViewComboBoxColumn.StartEdit(1);
            GridViewDateEditColumn.StartEdit(1);
            GridViewDropDownEditColumn.StartEdit(1);
            GridViewHyperLinkColumn.StartEdit(1);
            GridViewMemoColumn.StartEdit(1);
            GridViewProgressBarColumn.StartEdit(0);
            GridViewSpinEditColumn.StartEdit(1);
            GridViewTimeEditColumn.StartEdit(0);
        }

        protected void GridViewProgressBarColumn_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e) {
            if(e.Column.FieldName == "Complete") {
                ((BootstrapSpinEdit)e.Editor).NumberType = DevExpress.Web.SpinEditNumberType.Float;
                ((BootstrapSpinEdit)e.Editor).Increment = 0.01M;
                ((BootstrapSpinEdit)e.Editor).Value = Convert.ToDecimal(Math.Round((double)e.Value, 2));
            }
        }
    }
}
