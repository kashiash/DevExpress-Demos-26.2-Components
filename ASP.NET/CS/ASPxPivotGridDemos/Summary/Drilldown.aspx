<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_Click" Codebehind="Drilldown.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function ShowDrillDown() {
            var mainElement = PivotGrid.GetMainElement();
            DrillDownWindow.ShowAtPos(ASPxClientUtils.GetAbsoluteX(mainElement), ASPxClientUtils.GetAbsoluteY(mainElement));
        }
        function onGridEndCallback(s, e) {
            if(s.cpShowDrillDownWindow)
                GridView.SetVisible(true);
        }
    </script>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxLabel ID="ASPxLabel1" Text="Click on the Cell to Get the Drill Down Result." runat="server" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentHolder" runat="Server">
    <input runat="server" id="ColumnIndex" type="hidden" enableviewstate="true" />
    <input runat="server" id="RowIndex" type="hidden" enableviewstate="true" />
    <dx:ASPxPivotGrid ID="ASPxPivotGrid1" runat="server" ClientInstanceName="PivotGrid"
        DataSourceID="CustomerReportsDataSource" OptionsData-DataProcessingEngine="Optimized" OptionsFilter-FilterPanelMode="Filter"
        Width="100%">
        <Styles>
            <CellStyle Cursor="pointer" />
        </Styles>
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Customer" ID="fieldCompanyName" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="CompanyName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="ColumnArea" AreaIndex="0" Caption="Year" ID="fieldYear" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="OrderDate" GroupInterval="DateYear" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Product Amount" ID="fieldProductAmount" >
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductAmount" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Products" ID="fieldProductName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="ProductName" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView ShowFilterHeaders="False" HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <dx:ASPxPopupControl ID="ASPxPopupControl1" Modal="true" runat="server" Height="1px"
        AllowDragging="True" ClientInstanceName="DrillDownWindow" Left="200" Top="200"
        CloseAction="CloseButton" Width="153px" HeaderText="Drill Down Window">
        <ContentCollection>
            <dx:PopupControlContentControl ID="PopupControlContentControl1" runat="server">
                <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" ClientInstanceName="GridView"
                    OnCustomCallback="ASPxGridView1_CustomCallback">
                    <ClientSideEvents EndCallback="onGridEndCallback" />
                    <Columns>
                        <dx:GridViewDataTextColumn Caption="Product Name" FieldName="ProductName" VisibleIndex="0" />
                        <dx:GridViewDataTextColumn Caption="Company Name" FieldName="CompanyName" VisibleIndex="1" />
                        <dx:GridViewDataDateColumn Caption="Order Date" FieldName="OrderDate" VisibleIndex="2" />
                        <dx:GridViewDataTextColumn Caption="Product Amount" FieldName="ProductAmount" VisibleIndex="3">
                            <PropertiesTextEdit DisplayFormatString="{0:C}" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn Caption="Year" FieldName="fieldYear" VisibleIndex="4" />
                    </Columns>
                    <SettingsLoadingPanel Mode="ShowOnStatusBar" />
                    <Styles>
                        <Header ImageSpacing="5px" SortingImageSpacing="5px" />
                    </Styles>
                </dx:ASPxGridView>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <ef:EntityDataSource runat="server" ID="CustomerReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="CustomerReports" />
</asp:Content>
