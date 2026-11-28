<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.Filtering_FilterBuilderCustomFunctions" Codebehind="FilterBuilderCustomFunctions.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" EnableRowsCache="false" Width="100%"
        OnFilterControlOperationVisibility="grid_FilterControlOperationVisibility" 
        OnDataBinding="grid_DataBinding">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ProductName" />
            <dx:GridViewDataTextColumn FieldName="Country" />
            <dx:GridViewDataDateColumn FieldName="OrderDate" />
            <dx:GridViewDataSpinEditColumn FieldName="Quantity" />
            <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" Caption="Price">
                <PropertiesSpinEdit DisplayFormatString="N2" />
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataSpinEditColumn FieldName="Discount">
                <PropertiesSpinEdit DisplayFormatString="P0" />
            </dx:GridViewDataSpinEditColumn>
        </Columns>
        <Settings ShowFilterBar="Visible" />
        <SettingsFilterControl ViewMode="VisualAndText" AllowHierarchicalColumns="false" ShowAllDataSourceColumns="false" MaxHierarchyDepth="1" />
        <SettingsPager PageSize="8" />
        <SettingsPopup>
            <FilterControl>
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
            </FilterControl>
        </SettingsPopup>
    </dx:ASPxGridView>
</asp:Content>
