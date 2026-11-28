using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.ASPxTreeList;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Filtering_HeaderFilter : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridHeaderFilterMode headerFilterMode = hFModeCheckBox.Checked ? GridHeaderFilterMode.CheckedList : GridHeaderFilterMode.List;
            foreach(TreeListDataColumn column in TreeList.Columns)
                column.SettingsHeaderFilter.Mode = headerFilterMode;
            hFModeCheckBox.Theme = DemoHelper.Instance.Theme;
        }
        protected void TreeList_HeaderFilterFillItems(object sender, ASPxTreeListHeaderFilterEventArgs e) {
            if(e.Column.FieldName == "Budget")
                PrepareBudgetFilterItems(e);
        }
        protected virtual void PrepareBudgetFilterItems(ASPxTreeListHeaderFilterEventArgs e) {
            decimal max = 0;
            decimal value;
            for(int i = 0; i < e.Values.Count; i++) {
                if(!decimal.TryParse(e.Values[i].Value, out value))
                    continue;
                if(value > max)
                    max = value;
            }
            e.Values.Clear();
            if(e.Column.SettingsHeaderFilter.Mode == GridHeaderFilterMode.List)
                e.AddShowAll();
            int step = 200000;
            int start = 0;
            int end = 0;
            for(int i = 0; i < max / step; i++) {
                start = step * i;
                end = start + step - 1;
                e.AddValue(string.Format("from {0:C} to {1:C}", start, end), "", string.Format("[Budget] >= {0} and [Budget] <= {1}", start, end));
            }
        }
    }
}
