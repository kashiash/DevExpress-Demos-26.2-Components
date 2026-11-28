<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.MasterDetail_MasterDetail" Codebehind="MasterDetail.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkSingleExpanded" runat="server" Text="Keep a single expanded row at a time"
                AutoPostBack="true" OnCheckedChanged="chkSingleExpanded_CheckedChanged" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" />
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Country" />
        </Columns>
        <Templates>
            <DetailRow>
                Contact Phone: 
                <dx:ASPxLabel runat="server" Text='<%# Eval("Phone") %>' Font-Bold="true" />
                , Fax: 
                <dx:ASPxLabel runat="server" Text='<%# Eval("Fax") %>' Font-Bold="true" />
                <br />
                <br />
                <dx:ASPxGridView ID="detailGrid" runat="server" DataSourceID="InvoicesDataSource" KeyFieldName="OrderID;ProductID"
                    Width="100%" EnablePagingGestures="False" OnBeforePerformDataSelect="detailGrid_DataSelect" OnCustomUnboundColumnData="detailGrid_CustomUnboundColumnData">
                    <Columns>
                        <dx:GridViewDataColumn FieldName="OrderID" Caption="Order Id" VisibleIndex="1" />
                        <dx:GridViewDataColumn FieldName="OrderDate" VisibleIndex="2" />
                        <dx:GridViewDataColumn FieldName="ShipName" VisibleIndex="2" />
                        <dx:GridViewDataColumn FieldName="Quantity" VisibleIndex="5" Name="Quantity" />
                        <dx:GridViewDataTextColumn FieldName="UnitPrice" VisibleIndex="4">
                            <PropertiesTextEdit DisplayFormatString="c" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Total" VisibleIndex="6" UnboundType="Decimal">
                            <PropertiesTextEdit DisplayFormatString="c" />
                        </dx:GridViewDataTextColumn>
                    </Columns>
                    <Settings ShowFooter="True" />
                    <SettingsPager EnableAdaptivity="true" />
                    <Styles Header-Wrap="True"/>
                    <TotalSummary>
                        <dx:ASPxSummaryItem FieldName="CompanyName" SummaryType="Count" />
                        <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
                        <dx:ASPxSummaryItem FieldName="Quantity" SummaryType="Sum" />
                    </TotalSummary>                    
                </dx:ASPxGridView>
            </DetailRow>
        </Templates>
        <SettingsDetail ShowDetailRow="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
    <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Invoices" Where="it.CustomerID = @CustomerID">
        <WhereParameters>
            <asp:SessionParameter Name="CustomerID" SessionField="CustomerID" Type="String" />
        </WhereParameters>
    </ef:EntityDataSource>
</asp:Content>
