<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.CustomerReports" Codebehind="CustomerReports.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script>
        function onSelectedIndexChanged(s, e) {
            pivotGrid.PerformCallback("UpdatePivotLayout");
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxRadioButtonList ID="tblDemoKind" runat="server" AutoPostBack="false" RepeatDirection="Horizontal" Border-BorderStyle="None">
                <ClientSideEvents SelectedIndexChanged="onSelectedIndexChanged" />
                <Items>
                    <dx:ListEditItem Value="0" Text="Customers" Selected="True" />
                    <dx:ListEditItem Value="1" Text="Top 2 Products" />
                    <dx:ListEditItem Value="2" Text="Top 10 Customers" />
                </Items>
            </dx:ASPxRadioButtonList>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" ClientInstanceName="pivotGrid" 
        OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" OnCustomCallback="pivotGrid_CustomCallback" Width="830px">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" ID="fieldCompanyName"
                Caption="Customer">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CompanyName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" ID="fieldYear" Caption="Year" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="1" ID="fieldQuarter"
                Caption="Quarter" ValueFormat-FormatType="Numeric" ValueFormat-FormatString="Qtr {0}" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateQuarter" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" ID="fieldProductAmount" CellFormat-FormatString="c" CellFormat-FormatType="Numeric"
                Caption="Product Amount"  >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField AreaIndex="0" ID="fieldProductName"
                Caption="Product Name" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
</asp:Content>
