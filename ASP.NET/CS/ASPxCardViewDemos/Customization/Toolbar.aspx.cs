using System;
using System.IO;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Data;
using DevExpress.Utils;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Customization_Toolbar : Page {
        const string ViewKey = "473BF1D7-F1C1-49F5-80E9-B9CA40EF4D09";
        protected bool IsCardView {
            get {
                if(Session[ViewKey] == null)
                    Session[ViewKey] = true;
                return (bool)Session[ViewKey];
            }
            set { Session[ViewKey] = value; }
        }

        protected void Page_Load(object sender, EventArgs e) {
            if(IsCardView)
                SetCardView();
            else
                SetListView();

            if(!ShopList.IsCallback)
                SetShopListSorting();
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1100);
        }

        protected void ShopList_CustomCallback(object sender, ASPxCardViewCustomCallbackEventArgs e) {
            SetShopListSorting(e.Parameters);
        }
        void SetShopListSorting(string sortingParameter = null) {
            ShopList.ClearSort();
            switch(sortingParameter) {
                case "Discount":
                    ShopList.SortBy(ShopList.Columns["Discount"], ColumnSortOrder.Descending);
                    break;
                case "AscPrice":
                    ShopList.SortBy(ShopList.Columns["Price"], ColumnSortOrder.Ascending);
                    break;
                case "DescPrice":
                    ShopList.SortBy(ShopList.Columns["Price"], ColumnSortOrder.Descending);
                    break;
                case "Recomended":
                default:
                    ShopList.SortBy(ShopList.Columns["MaxFrequency"], ColumnSortOrder.Descending);
                    ShopList.SortBy(ShopList.Columns["MinFrequency"], ColumnSortOrder.Ascending);
                    ShopList.SortBy(ShopList.Columns["Discount"], ColumnSortOrder.Descending);
                    break;
            }
        }

        protected void ShopList_ToolbarItemClick(object source, DevExpress.Web.ASPxGridToolbarItemClickEventArgs e) {
            switch(e.Item.Name) {
                case "ListView":
                    SetListView();
                    IsCardView = false;
                    e.Handled = true;
                    break;
                case "CardView":
                    SetCardView();
                    IsCardView = true;
                    e.Handled = true;
                    break;
                default:
                    break;
            }
        }

        void SetListView() {
            SetToolbarViewItemsChecked(true);
            ShopList.SettingsPager.SettingsTableLayout.ColumnCount = 1;
            ShopList.CardLayoutProperties.ColCount = 3;
            FindLayoutGroup("Specifications").Visible = true;
            FindLayoutGroup("Common").ShowCaption = DefaultBoolean.True;
            FindLayoutGroup("Common").GroupBoxDecoration = GroupBoxDecoration.HeadingLine;
        }
        void SetCardView() {
            SetToolbarViewItemsChecked(false);
            ShopList.SettingsPager.SettingsTableLayout.ColumnCount = 3;
            ShopList.CardLayoutProperties.ColCount = 1;
            FindLayoutGroup("Specifications").Visible = false;
            FindLayoutGroup("Common").ShowCaption = DefaultBoolean.False;
            FindLayoutGroup("Common").GroupBoxDecoration = GroupBoxDecoration.None;
        }
        CardViewLayoutGroup FindLayoutGroup(string name) {
            return (CardViewLayoutGroup)ShopList.CardLayoutProperties.FindItemOrGroupByName(name);
        }
        void SetToolbarViewItemsChecked(bool isListView) {
            GetMenuItemByName("ListView").Checked = isListView;
            GetMenuItemByName("CardView").Checked = !isListView;
        }
        DevExpress.Web.MenuItem GetMenuItemByName(string name) {
            return ((CardViewToolbar)ShopList.Toolbars[0]).Items.Find(i => i.Name == name);
        }
    }
}
