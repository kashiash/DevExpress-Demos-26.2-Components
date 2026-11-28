<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.UndoRedo" Codebehind="UndoRedo.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script type="text/javascript">
        function UpdateButtonStates() {
            btnUndo.SetEnabled(!!pivot.cpIsUndoEnabled);
            btnRedo.SetEnabled(!!pivot.cpIsRedoEnabled);
        }
        function onUndoClick(s, e) {
            if(pivot.InCallback()) 
                return; 
            pivot.PerformCallback('UNDO');
        }
        function onRedoClick() {
            if(pivot.InCallback()) 
                return;
            pivot.PerformCallback('REDO');
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxButton runat="server" ID="ButtonUndo" AutoPostBack="False" ClientEnabled="False"
                ClientInstanceName="btnUndo" Text="Undo" >
                <ClientSideEvents Click="onUndoClick" />
            </dx:ASPxButton>
        </div>
        <div class="options-item">
            <dx:ASPxButton runat="server" ID="ButtonRedo" AutoPostBack="False" ClientEnabled="False"
                ClientInstanceName="btnRedo" Text="Redo" >
                <ClientSideEvents Click="onRedoClick" />
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid runat="server" ID="ASPxPivotGrid1" ClientInstanceName="pivot" DataSourceID="ProductReportsDataSource"
        OnGridLayout="ASPxPivotGrid1_GridLayout" OnCustomCallback="ASPxPivotGrid1_CustomCallback"
        OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter" Width="100%">
        <Fields>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Shipped Year" ID="fieldYear" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="1" Caption="Shipped Quarter" ID="fieldQuarter" >
                <ValueFormat FormatString="Qtr {0}" FormatType="Numeric" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateQuarter" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="FilterArea" AreaIndex="0" Caption="Shipped Month" ID="fieldMonth" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ShippedDate" GroupInterval="DateMonth" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Product Sales"
                ID="Sales" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="AvgSale" Area="DataArea" AreaIndex="1" Caption="Average Sale" SummaryType="Average" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField ID="MinSale" Area="DataArea" AreaIndex="2" Caption="Min Sale" SummaryType="Min" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductSales" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category Name"
                ID="fieldCategoryName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CategoryName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Product Name"
                ID="fieldProductName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
        <OptionsLayout ResetOptions="OptionsPager" />
        <ClientSideEvents EndCallback="function(s, e) { UpdateButtonStates(); }" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="ProductReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" CommandText="SELECT s.CategoryName, s.ProductName, s.ProductSales, i.ShippedDate FROM Sales_By_Categories as s
        INNER JOIN Invoices as i ON s.ProductName = i.ProductName WHERE i.ShippedDate IS NOT NULL" />
</asp:Content>
