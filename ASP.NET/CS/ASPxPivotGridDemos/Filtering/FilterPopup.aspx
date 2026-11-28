<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FilterPopup" Codebehind="FilterPopup.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script>
        function onPivotGridInit(){
            showFilterPopup('Product');
        }
        function getHeader(name) {
            var areas = ['FilterArea', 'DataArea', 'RowArea', 'ColumnArea'];
            for(var i = 0; i < areas.length; i++) {
                var areaTable = pivotGrid.GetHeadersTable(areas[i]);
                if(areaTable == null)
                    continue;
                var areaHeaders = ASPx.GetNodes(areaTable , function(e) {
                    return ASPx.ElementContainsCssClass(e, 'dxpgHeader') && e.tagName.toUpperCase() == 'TABLE' && e.textContent.trim() == name;
                });
                if(areaHeaders.length != 0)
                    return areaHeaders[0];
            }
        }
        function getHeaderFilterButton(header) {
            return ASPx.GetNodes(header, function(e) {
                return ASPx.ElementContainsCssClass(e, 'FilterButton');
            })[0];
        }
        function click(control) {
            var event = document.createEvent('MouseEvents');
            event.initEvent('mouseup', false, true);
            control.dispatchEvent(event);
        }
        function showFilterPopup(name) {
            click(getHeaderFilterButton(getHeader(name)));
        }
    </script>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowOnlyAvailableItems" runat="server"
                Text="Show Only Available Items" Checked="true" AutoPostBack="true"
                OnCheckedChanged="cbShowOnlyAvailableItems_CheckedChanged" />
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbShowListBoxSearchUI" runat="server" Text="Show Search UI" Checked="true"
                AutoPostBack="true" OnCheckedChanged="cbShowListBoxSearchUI_CheckedChanged" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxPivotGrid runat="server" ID="ASPxPivotGrid1" OptionsFilter-ShowOnlyAvailableItems="True"
        DataSourceID="SalesPersonsDataSource" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter"
        ClientInstanceName="pivotGrid" Width="100%">
        <Fields>
            <dx:PivotGridField ID="fieldOrderAmount" Area="DataArea" AreaIndex="0" Caption="Order Amount" >
                <DataBindingSerializable>
                    <dx:ExpressionDataBinding Expression="ToDecimal([UnitPrice] * [Quantity])" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldQuantity" Area="DataArea" AreaIndex="1">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Quantity" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldCategory" Area="FilterArea" AreaIndex="0" Caption="Category" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="fieldProduct" Area="RowArea" AreaIndex="0" Caption="Product" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <ClientSideEvents Init="onPivotGridInit" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
