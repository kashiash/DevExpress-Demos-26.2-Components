<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Filtering" Codebehind="Filtering.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <script>
        function onShowClick(s, e) {
            pivotGrid.ShowFilterEditor();
        }
        function onClearClick(s, e) {
            pivotGrid.ClearFilter();
        }
        function onEnableChanged(s, e) {
            pivotGrid.ChangeFilterEnabled();
        }
    </script>
    <div class="options">
        <div class="options-item">
            <dx:ASPxButton ID="ShowFilter" runat="server" AutoPostBack="false" Text="Show Filter Editor">
                <ClientSideEvents Click="onShowClick" />
            </dx:ASPxButton>
        </div>
        <div class="options-item">
            <dx:ASPxButton ID="ClearFilter" runat="server" AutoPostBack="false" Text="Clear Filter">
                <ClientSideEvents Click="onClearClick" />
            </dx:ASPxButton>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="EnableFilter" runat="server" AutoPostBack="false" Checked="true" Text="Enable Filter">
                <ClientSideEvents CheckedChanged="onEnableChanged" />
            </dx:ASPxCheckBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" DataSourceID="CustomerReportsDataSource" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter"
        Width="100%" ClientInstanceName="pivotGrid">
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" ID="fieldCompanyName" Caption="Customer">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CompanyName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" ID="fieldYear" Caption="Year">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="1" ID="fieldQuarter" Caption="Quarter" >
                <ValueFormat FormatString="Qtr {0}" FormatType="Numeric" />
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateQuarter" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" ID="fieldProductAmount" Caption="Product Amount">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="FilterArea" AreaIndex="0" ID="fieldProductName" Caption="Product Name">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
        <Filter CriteriaString="[fieldQuarter] = 2" />
    </dx:ASPxPivotGrid>
    <ef:EntityDataSource runat="server" ID="CustomerReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="CustomerReports" />
</asp:Content>
