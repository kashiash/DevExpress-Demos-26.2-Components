<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Summary_GroupFooter" Codebehind="GroupFooter.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="ddlGroupFooter" AutoPostBack="true" OnSelectedIndexChanged="ddlGroupFooter_SelectedIndexChanged" Caption="Group footer mode">
                <RootStyle CssClass="OptionsBottomMargin" />
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="SalesPersonsDataSource"
        KeyFieldName="OrderID" OnCustomUnboundColumnData="grid_CustomUnboundColumnData"
        Width="100%" AutoGenerateColumns="false">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ProductName" />
            <dx:GridViewDataTextColumn FieldName="CategoryName" />
            <dx:GridViewDataTextColumn FieldName="Country" />
            <dx:GridViewDataDateColumn FieldName="OrderDate" GroupIndex="0" />
            <dx:GridViewDataTextColumn FieldName="UnitPrice">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Quantity" />
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <Settings ShowGroupPanel="true" ShowFooter="true" ShowGroupFooter="VisibleIfExpanded" />
        <TotalSummary>
            <dx:ASPxSummaryItem FieldName="Country" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
        </TotalSummary>
        <GroupSummary>
            <dx:ASPxSummaryItem FieldName="Country" ShowInGroupFooterColumn="Country" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Quantity" ShowInGroupFooterColumn="Quantity" SummaryType="Sum" />
            <dx:ASPxSummaryItem FieldName="Total" ShowInGroupFooterColumn="Total" SummaryType="Sum" />
        </GroupSummary>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" />
</asp:Content>
