<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.OLAP_Drilldown" AspCompat="true" Codebehind="Drilldown.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function ShowDrillDown() {
            var mainElement = pivotGrid.GetMainElement();
            DrillDownWindow.ShowAtPos(ASPxClientUtils.GetAbsoluteX(mainElement), ASPxClientUtils.GetAbsoluteY(mainElement));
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
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <input runat="server" id="ColumnIndex" type="hidden" enableviewstate="true" />
    <input runat="server" id="RowIndex" type="hidden" enableviewstate="true" />
    <input runat="server" id="IsPopupShowing" type="hidden" enableviewstate="true" />
    <input runat="server" id="IsPopupShown" type="hidden" enableviewstate="true" />
    <dx:ASPxPivotGrid ID="pivotGrid" runat="server" CustomizationFieldsLeft="600" CustomizationFieldsTop="400"
        ClientInstanceName="pivotGrid" CssClass="dxpgControl" Width="100%" OnQueryException="pivotGrid_QueryException"
        OLAPConnectionString="<%$ ConnectionStrings:NorthwindCubeFileConnection %>" >
        <Styles>
            <CellStyle Cursor="pointer" />
        </Styles>
        <Fields>
            <dx:PivotGridField Area="RowArea" AreaIndex="0" Caption="Category Name" ID="fieldCategoryName">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Categories].[Category Name].[Category Name]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="FilterArea" AreaIndex="0" Caption="City" ID="fieldCity">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Customers].[City].[City]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="FilterArea" AreaIndex="0" Caption="Country" ID="fieldCountry">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Customers].[Country].[Country]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="RowArea" AreaIndex="1" Caption="Products" ID="fieldProducts">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Products].[Products].[Products]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="0" Caption="Quantity" ID="fieldQuantity">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Measures].[Quantity]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
            <dx:PivotGridField Area="DataArea" AreaIndex="1" Caption="Discount" ID="fieldDiscount">
                <DataBindingSerializable>
                    <dx:DataSourceColumnBinding ColumnName="[Measures].[Discount]" />
                </DataBindingSerializable>
            </dx:PivotGridField>
        </Fields>
        <OptionsView HorizontalScrollBarMode="Auto" />
    </dx:ASPxPivotGrid>
    <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" Modal="true" Height="1px"
        AllowDragging="True" ClientInstanceName="DrillDownWindow" Left="200" Top="200"
        CloseAction="CloseButton" Width="153px" HeaderText="Drill Down Window" >
    </dx:ASPxPopupControl>
    <dx:ASPxPopupControl ID="ASPxPopupControl2" runat="server" Modal="true" 
        ClientInstanceName="ASPxPopupControl2" PopupHorizontalAlign="Center" PopupVerticalAlign="Middle"
        CloseAction="CloseButton"  HeaderText="Error">
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div id="errorText"></div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
</asp:Content>
