<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.GridEditing_CascadingComboBoxesBatch" Codebehind="CascadingComboBoxesBatch.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <%--start highlighted block--%>
    <script>
        var currentRowIndex = -1;
        var currentColumnIndex = -1;
        var lastEditedCountry = -1;
        function onBatchEditStartEditing(s, e) {
            currentRowIndex = e.visibleIndex;
            currentColumnIndex = e.focusedColumn.index;
            var currentCountry = s.batchEditApi.GetCellValue(currentRowIndex, "CountryId");
            if (currentCountry != lastEditedCountry && e.focusedColumn.fieldName == "CityId") {
                lastEditedCountry = currentCountry;
                e.cancel = true;
                cmbCity.PerformCallback(lastEditedCountry);
            }
        }
        function onSelectedCountryChanged(s, e) {
            lastEditedCountry = s.GetValue();
            grid.batchEditApi.SetCellValue(currentRowIndex, "CityId", null);
            cmbCity.PerformCallback(s.GetValue());
        }
        function onCityEndCallback(s, e) {
            lp.Hide();
            grid.batchEditApi.StartEdit(currentRowIndex, currentColumnIndex);
        }
        function onGridEndCallback(s, e) {
            lastEditedCountry = -1;
        }
        function onFocusedCellChanging(s, e) {
            e.cancel = cmbCity.InCallback();
        }
        function onBeginCallback(s, e) {
            window.setTimeout(function () {
                if (cmbCity.InCallback()) lp.ShowInElement(grid.batchEditApi.GetCellTextContainer(currentRowIndex, "CityId"));
            }, 300);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxLoadingPanel runat="server" ID="loadingPanel" ClientInstanceName="lp" Modal="true" />
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="ObjectDataSourceCustomers"
        KeyFieldName="CustomerId" Width="100%" AutoGenerateColumns="false" OnCellEditorInitialize="grid_CellEditorInitialize">
        <ClientSideEvents BatchEditStartEditing="onBatchEditStartEditing" EndCallback="onGridEndCallback" FocusedCellChanging="onFocusedCellChanging" />
        <Settings ShowGroupPanel="true" />
        <SettingsEditing Mode="Batch" />
        <Columns>
            <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowDeleteButton="true" ShowCancelButton="true" Width="150"></dx:GridViewCommandColumn>
            <dx:GridViewDataColumn FieldName="CustomerName" />
            <dx:GridViewDataComboBoxColumn FieldName="CountryId" Caption="Country">
                <PropertiesComboBox TextField="CountryName" ValueField="CountryId" ValueType="System.Int32" EnableSynchronization="false" DataSecurityMode="Strict"
                    IncrementalFilteringMode="StartsWith" DataSourceID="CountriesDataSource">
                    <ClientSideEvents SelectedIndexChanged="onSelectedCountryChanged" />
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="CityId" Caption="City">
                <PropertiesComboBox EnableSynchronization="false" IncrementalFilteringMode="StartsWith" ClientInstanceName="cmbCity"
                    DataSourceID="CitiesDataSource" ValueField="CityId" TextField="CityName" ValueType="System.Int32" DataSecurityMode="Strict">
                    <ClientSideEvents EndCallback="onCityEndCallback" BeginCallback="onBeginCallback" />
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
        </Columns>
    </dx:ASPxGridView>
    <asp:ObjectDataSource runat="server" ID="ObjectDataSourceCustomers" DataObjectTypeName="DevExpress.Web.Demos.Mvc.EditableWorldCustomer"
        InsertMethod="InsertCustomer"
        SelectMethod="GetEditableCustomers"
        TypeName="DevExpress.Web.Demos.Mvc.WorldCitiesDataProvider"
        UpdateMethod="UpdateCustomer"></asp:ObjectDataSource>
    <ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContext" EntitySetName="Countries" OrderBy="it.CountryName" />
    <ef:EntityDataSource ID="CitiesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContext" EntitySetName="Cities" OrderBy="it.CityName" />
</asp:Content>
