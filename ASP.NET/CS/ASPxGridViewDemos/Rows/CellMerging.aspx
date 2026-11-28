<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Rows_CellMerging" Codebehind="CellMerging.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="CustomersDataSource"
        KeyFieldName="CustomerID" Width="100%" OnHtmlDataCellPrepared="Grid_HtmlDataCellPrepared">
        <Columns>
            <dx:GridViewDataColumn FieldName="Country" SortOrder="Ascending" SortIndex="0" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="ContactName" />
            <dx:GridViewDataColumn FieldName="ContactTitle" Caption="Position" SortOrder="Ascending" SortIndex="1">
                <DataItemTemplate>
                    <dx:ASPxImage ID="PositionIcon" runat="server" EmptyImage-IconID="businessobjects_boorder_16x16">
                        <CaptionSettings ShowColon="false" Position="Right" />
                    </dx:ASPxImage>
                </DataItemTemplate>
            </dx:GridViewDataColumn>
        </Columns>
        <SettingsBehavior AllowCellMerge="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
