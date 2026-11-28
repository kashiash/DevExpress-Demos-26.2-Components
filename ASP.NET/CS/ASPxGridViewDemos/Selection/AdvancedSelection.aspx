<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Selection_AdvancedSelection" Codebehind="AdvancedSelection.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .titleContainer > span,
        .titleContainer > a
        {
            line-height: 145%;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function OnSelectAllRowsLinkClick() {
            grid.SelectRows();
        }
        function OnUnselectAllRowsLinkClick() {
            grid.UnselectRows();
        }
        function OnGridViewInit() {
            UpdateTitlePanel();
        }
        function OnGridViewSelectionChanged() {
            UpdateTitlePanel();
        }
        function OnGridViewEndCallback() {
            UpdateTitlePanel();
        }
        function UpdateTitlePanel() {
            var selectedFilteredRowCount = GetSelectedFilteredRowCount();
            var isAllPages = selectAllMode.GetText() == "AllPages";
            lnkSelectAllRows.SetVisible(!isAllPages && grid.cpVisibleRowCount > selectedFilteredRowCount);
            lnkClearSelection.SetVisible(!isAllPages && grid.GetSelectedRowCount() > 0);
            
            var text = "Total rows selected: <b>" + grid.GetSelectedRowCount() + "</b>. ";
            var hiddenSelectedRowCount = grid.GetSelectedRowCount() - GetSelectedFilteredRowCount();
            if(hiddenSelectedRowCount > 0)
                text += "Selected rows hidden by the applied filter: <b>" + hiddenSelectedRowCount + "</b>.";
            text += "<br />";
            info.SetText(text);
        }
        function GetSelectedFilteredRowCount() {
            return grid.cpFilteredRowCountWithoutPage + grid.GetSelectedKeysOnPage().length;
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="selectAllMode" ClientInstanceName="selectAllMode" Caption="Select all checkbox mode:" runat="server" AutoPostBack="true"
                OnSelectedIndexChanged="SelectAllMode_SelectedIndexChanged" >
                <RootStyle CssClass="OptionsBottomMargin" />
            </dx:ASPxComboBox> 
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="titleContainer BottomLargeMargin">        
                <dx:ASPxLabel ID="lblInfo" ClientInstanceName="info" runat="server" />
                <dx:ASPxHyperLink ID="lnkSelectAllRows" ClientInstanceName="lnkSelectAllRows" 
                    Text="Select all rows" runat="server" Cursor="pointer" ClientSideEvents-Click="OnSelectAllRowsLinkClick" />
                &nbsp;
                <dx:ASPxHyperLink ID="lnkClearSelection" ClientInstanceName="lnkClearSelection" 
                    Text="Clear selection" runat="server" Cursor="pointer" ClientVisible="false" ClientSideEvents-Click="OnUnselectAllRowsLinkClick" />
    </div>
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="CustomersDataSource"
        KeyFieldName="CustomerID" Width="100%" OnCustomJSProperties="GridView_CustomJSProperties" EnableRowsCache="false">
        <Settings ShowFilterRow="true" ShowFilterBar="Auto" />
        <SettingsBehavior AllowGroup="false" AllowDragDrop="false" />
        <ClientSideEvents Init="OnGridViewInit" SelectionChanged="OnGridViewSelectionChanged" EndCallback="OnGridViewEndCallback" />
        <Columns>
            <dx:GridViewCommandColumn ShowSelectCheckbox="True" ShowClearFilterButton="true" SelectAllCheckboxMode="Page" />
            <dx:GridViewDataColumn FieldName="ContactName" />
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Region" />
            <dx:GridViewDataColumn FieldName="Country" />
        </Columns>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
