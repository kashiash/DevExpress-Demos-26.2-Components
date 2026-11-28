<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.CalculatedFieldsDemo" Codebehind="CalculatedFields.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script>
        function onSelectedIndexChanged(s, e) {
            pivotGrid.PerformCallback();
        }
    </script>
    <div class="options">
        <div class="options-item">
                <dx:ASPxComboBox ID="salesPersonFormat" runat="server" Caption="Sales Person Format:" AutoPostBack="false" 
                    Width="200px" SelectedIndex="0" ValueType="System.String">
                    <ClientSideEvents SelectedIndexChanged="onSelectedIndexChanged" />
                    <Items>
                        <dx:ListEditItem Text="First Name + Last Name" Value="[FirstName] + ' ' + [LastName]" />
                        <dx:ListEditItem Text="Last Name + First Name" Value="[LastName]  + ' ' + [FirstName]" />
                        <dx:ListEditItem Text="Last Name" Value="[LastName]" />
                    </Items>
                </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="orderAmountRule" runat="server" AutoPostBack="false" Caption="Order Amount Rule"
                SelectedIndex="0">
                <ClientSideEvents SelectedIndexChanged="onSelectedIndexChanged" />
                <Items>
                    <dx:ListEditItem Value="[UnitPrice] * [Quantity] * (1.0 - [Discount])" Text="with Discount" />
                    <dx:ListEditItem Value="[UnitPrice] * [Quantity]" Text="without Discount" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" ClientInstanceName="pivotGrid" DataSourceID="SalesPersonsDataSource"
        OnCustomCellDisplayText="pivotGrid_CustomCellDisplayText" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter"
        OnCustomCallback="pivotGrid_CustomCallback" Width="100%" ClientIDMode="AutoID">
        <Fields>
            <dx:PivotGridField ID="fieldSalesPerson" Area="RowArea" AreaIndex="0" Caption="Sales Person" />
            <dx:PivotGridField ID="fieldOrderDate" Area="RowArea" AreaIndex="1" Caption="Quarter"
                ValueFormat-FormatString="Qtr {0}" ValueFormat-FormatType="Numeric" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateQuarter" />
                </DataBindingSerializable>
                </dx:PivotGridField>
            <dx:PivotGridField ID="fieldExtended_Price" Area="FilterArea" AreaIndex="0" Caption="Extended Price" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Extended_Price" />
                </DataBindingSerializable>
                </dx:PivotGridField>
            <dx:PivotGridField ID="fieldOrderAmount" Area="DataArea" CellFormat-FormatString="c" CellFormat-FormatType="Numeric" AreaIndex="0" Caption="Order Amount" />
            <dx:PivotGridField ID="fieldPercent" Area="DataArea" AreaIndex="1" Caption="Percent of OrderTotal" />
            <dx:PivotGridField ID="fieldBonusAmount" Area="DataArea" AreaIndex="2" Caption="Bonus Amount" />
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
