<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_FilterRow" Codebehind="FilterRow.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="filterRowModeCombo" runat="server" AutoPostBack="true" SelectedIndex="1" Width="120px" Caption="FilterRowMode:">
                <Items>
                    <dx:ListEditItem Value="Auto" />
                    <dx:ListEditItem Value="OnClick" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="chkFilterRowMenu" AutoPostBack="true" Text="ShowFilterRowMenu" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxGridView ID="Grid" ClientInstanceName="Grid" runat="server" AutoGenerateColumns="false"
        DataSourceID="ProductsDataSource" KeyFieldName="ProductID" Width="100%" OnLoad="Grid_Load">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ProductName" />
            <dx:GridViewDataComboBoxColumn Caption="Category Name" FieldName="CategoryID" Width="130">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueField="CategoryID" IncrementalFilteringMode="StartsWith"
                    TextField="CategoryName" ValueType="System.Int32" DropDownStyle="DropDownList" >
                    <ClearButton DisplayMode="OnHover" />
                </PropertiesComboBox>
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" />
            <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" Width="130">
                <PropertiesSpinEdit DisplayFormatString="c" DecimalPlaces="2" />
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataTextColumn FieldName="ReorderLevel" />
            <dx:GridViewDataCheckColumn FieldName="Discontinued" Width="110">
                <PropertiesCheckEdit DisplayTextChecked="Yes" DisplayTextUnchecked="No" />
            </dx:GridViewDataCheckColumn>
            <dx:GridViewCommandColumn ShowClearFilterButton="true" ShowApplyFilterButton="true" VisibleIndex="6" />
        </Columns>
        <Settings ShowFilterRow="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>
