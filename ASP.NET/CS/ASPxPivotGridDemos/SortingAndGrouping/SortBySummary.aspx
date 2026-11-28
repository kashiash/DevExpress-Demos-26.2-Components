<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.SortBySummaryDemo" Codebehind="SortBySummary.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script>
        function onSelectedIndexChanged(s, e) {
            pivotGrid.PerformCallback();
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="ddlSortByField" runat="server" AutoPostBack="false" Width="140" 
                SelectedIndex="0" Caption="Sort the &quot;Sales Person&quot; Field by">
                <ClientSideEvents SelectedIndexChanged="onSelectedIndexChanged" />
                <RootStyle CssClass="OptionsBottomMargin"></RootStyle>
                <Items>
                    <dx:ListEditItem Text="Order Amount" Value="0" />
                    <dx:ListEditItem Text="Quantity" Value="1" />
                    <dx:ListEditItem Text="Discount (Avg)" Value="2" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" ClientInstanceName="pivotGrid" DataSourceID="SalesPersonsDataSource" 
        OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%" OnCustomCallback="pivotGrid_CustomCallback">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Order Month" ID="fieldOrderDate">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateMonth" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Sales Person"
                ID="fieldSalesPerson" SortOrder="Descending">
                <HeaderStyle Font-Bold="True" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Sales_Person" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField AreaIndex="0" Caption="Year" ID="fieldOrderDate2">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Order Amount" ID="fieldExtended_Price" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Extended_Price" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="1" Caption="Quantity" ID="fieldQuantity" >
                <CellFormat FormatString="#.##" FormatType="Numeric" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Quantity" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="2" Caption="Discount (Avg)" SummaryType="Average" ID="fieldDiscount" >
                <CellFormat FormatString="p" FormatType="Numeric" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="Discount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
