using DevExpress.Web.Bootstrap;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class CardView_ColumnTypes : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            CardViewProgressBarColumn.CellEditorInitialize += GridViewProgressBarColumn_CellEditorInitialize;

            CardViewDataColumn.StartEdit(1);
            CardViewBinaryImageColumn.StartEdit(1);
            CardViewTagBoxColumn.StartEdit(1);
            CardViewTextColumn.StartEdit(1);
            CardViewButtonEditColumn.StartEdit(1);
            CardViewCheckColumn.StartEdit(1);
            CardViewComboBoxColumn.StartEdit(1);
            CardViewDateEditColumn.StartEdit(1);
            CardViewDropDownEditColumn.StartEdit(1);
            CardViewHyperLinkColumn.StartEdit(1);
            CardViewMemoColumn.StartEdit(1);
            CardViewProgressBarColumn.StartEdit(0);
            CardViewSpinEditColumn.StartEdit(1);
            CardViewTimeEditColumn.StartEdit(0);
        }

        protected void GridViewProgressBarColumn_CellEditorInitialize(object sender, DevExpress.Web.ASPxCardViewEditorEventArgs e) {
            if(e.Column.FieldName == "Complete") {
                ((BootstrapSpinEdit)e.Editor).NumberType = DevExpress.Web.SpinEditNumberType.Float;
                ((BootstrapSpinEdit)e.Editor).Increment = 0.01M;
                ((BootstrapSpinEdit)e.Editor).Value = Convert.ToDecimal(Math.Round((double)e.Value, 2));
            }
        }
    }
}
