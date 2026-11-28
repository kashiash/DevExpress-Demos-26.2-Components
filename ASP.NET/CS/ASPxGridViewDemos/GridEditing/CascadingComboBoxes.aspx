<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.GridEditing_CascadingComboBoxes" Codebehind="CascadingComboBoxes.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <%--start highlighted block--%>
    <script type="text/javascript">
        var isResetRequired = false;
        function onSelectedCountryChanged(s, e) {
            isResetRequired = true;
            grid.GetEditor("CityId").PerformCallback(s.GetValue());
        }
        function onCityEndCallback(s, e) {
            if (isResetRequired) {
                isResetRequired = false;
                s.SetSelectedIndex(0);
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="ObjectDataSourceCustomers" OnRowValidating="grid_RowValidating"
        KeyFieldName="CustomerId" Width="100%" AutoGenerateColumns="false" OnCellEditorInitialize="grid_CellEditorInitialize">
        <Settings ShowGroupPanel="true" />
        <SettingsEditing Mode="Inline" />
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="true" ShowNewButtonInHeader="true" />
            <dx:GridViewDataColumn FieldName="CustomerName" />
            <dx:GridViewDataComboBoxColumn FieldName="CountryId" Caption="Country">
                <PropertiesComboBox TextField="CountryName" ValueField="CountryId" ValueType="System.Int32" EnableSynchronization="false" DataSecurityMode="Strict"
                    IncrementalFilteringMode="StartsWith" DataSourceID="CountriesDataSource">
                    <ClientSideEvents SelectedIndexChanged="onSelectedCountryChanged" />
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataComboBoxColumn FieldName="CityId" Caption="City">
                <PropertiesComboBox EnableSynchronization="false" IncrementalFilteringMode="StartsWith"
                    DataSourceID="CitiesDataSource" ValueField="CityId" TextField="CityName" ValueType="System.Int32" DataSecurityMode="Strict">
                    <ClientSideEvents EndCallback="onCityEndCallback" />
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
