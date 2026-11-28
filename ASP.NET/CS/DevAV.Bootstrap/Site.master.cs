using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml;
using DevExpress.Web;
using DevExpress.Web.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class SiteMaster : System.Web.UI.MasterPage {
        Dictionary<string, string> ReportNames = new Dictionary<string, string>();

        protected BasePage BasePage { get { return Page as BasePage; } }
        protected FilterBag FilterBag { get { return BasePage.FilterBag; } }

        protected void Page_Init(object sender, EventArgs e) {
            SetupPage();
        }

        protected void Page_Load(object sender, EventArgs e) {
            SearchBox.Visible = BasePage.HasSearchPanel;
            LoadFilterNavBarItems();
            FillThemesMenu();
        }

        public void SetupPage() {
            BasePage.Title = BasePage.PageName + " - DevAV Bootstrap Demo | ASP.NET Controls by DevExpress";
            ReadOnlyPopup.Visible = DemoUtils.IsSiteMode;
        }

        protected void MainCallbackPanel_Callback(object sender, CallbackEventArgsBase e) {
            var args = DemoUtils.DeserializeCallbackArgs(e.Parameter);
            if(args.Count == 0)
                return;
            if(args[0] == "SaveEditForm")
                BasePage.SaveEditFormChanges(args[2]);
            if(args[0] == "DeleteEntry")
                BasePage.DeleteEntry(args[1]);
            if(args[0] == "FilterChanged") {
                FilterBag.FilterControlExpression = args[1];
                MainCallbackPanel.JSProperties["cpSelectedFilterNavBarItemName"] = FilterBag.GetActiveFilterName();
                BasePage.OnFilterChanged();
            }
        }

        protected void FillThemesMenu() {
            var currentTheme = DemoUtils.CurrentTheme;
            var themesItem = MainMenu.Items.FindByName("Themes");
            foreach(var theme in ThemesModel.Current.Themes) {
                var item = themesItem.Items.Add(theme.Title, theme.Name);
                item.GroupName = "Themes";
                if(theme.Name == currentTheme)
                    item.Checked = true;
            }
        }

        protected void LoadFilterNavBarItems() {
            var filterItems = FilterBag.GetFilterItems();
            var group = FilterNavBar.Groups.FindByName("Favorites");
            group.Items.Clear();
            foreach(var key in filterItems.Keys) {
                var fi = filterItems[key];
                var item = group.Items.Add(fi.Name, key);
                if(FilterBag.GetIsActiveFilter(fi.Expression))
                    item.Selected = true;
            }
            FilterNavBar.JSProperties["cpFilterExpressions"] = filterItems.ToDictionary(p => p.Key, p => p.Value.Expression);
        }

        protected void EditMessagePopup_CustomJSProperties(object sender, CustomJSPropertiesEventArgs e) {
            e.Properties["cpEmployeeEditMessageTemplate"] = EmployeeEditMessageTemplate;
            e.Properties["cpEditMessageTemplate"] = EditMessageTemplate;
        }

        protected string EmployeeEditMessageTemplate { get { return "This sample web application does not allow you to <<Operation>> records into the database."; } }
        protected string EditMessageTemplate { get { return EmployeeEditMessageTemplate + " To see how DevExpress ASP.NET Controls can help you build amazing data entry forms, navigate to the Employees Module."; } }

        protected void HiddenField_Init(object sender, EventArgs e) {
            DemoUtils.RegisterStateHiddenField(HiddenField);
        }

        protected void ToolbarMenu_ItemDataBound(object source, MenuItemEventArgs e) {
            var item = e.Item;
            IHierarchyData itemHierarchyData = (IHierarchyData)item.DataItem;
            var element = (XmlElement)itemHierarchyData.Item;

            var attr = element.Attributes["BeginGroup"];
            if(attr != null)
                e.Item.BeginGroup = attr.Value == "True";
            attr = element.Attributes["Checked"];
            if(attr != null)
                e.Item.Checked = attr.Value == "True";
            attr = element.Attributes["DropDownMode"];
            if(attr != null)
                e.Item.DropDownMode = attr.Value == "True";
            attr = element.Attributes["UrlDisabled"];
            if(attr != null)
                e.Item.Image.UrlDisabled = attr.Value;
            attr = element.Attributes["ReportName"];
            if(attr != null)
                ReportNames[e.Item.Name] = attr.Value;
            attr = element.Attributes["TextCssClass"];
            if(attr != null)
                ((BootstrapToolbarItemBase)e.Item).TextCssClass = attr.Value;
            BasePage.PrepareToolbarItem(e.Item); //TODO rename 
        }
        protected void ToolbarMenu_CustomJSProperties(object sender, CustomJSPropertiesEventArgs e) {
            e.Properties["cpReportNames"] = ReportNames;
        }
        protected void ToolbarMenuDataSource_Init(object sender, EventArgs e) {
            ToolbarMenuDataSource.XPath = string.Format("Pages/{0}/Item", BasePage.PageName);
        }
    }
}
