<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.GroupingSorting_IntervalGrouping" Codebehind="IntervalGrouping.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbGroupInterval" runat="server" SelectedIndex="0" ValueType="System.String" Caption="Date group interval">
                <RootStyle CssClass="OptionsBottomMargin" />
                <Items>
                    <dx:ListEditItem Text="By Year" Value="DateYear" />
                    <dx:ListEditItem Text="By Months" Value="DateMonth" />
                    <dx:ListEditItem Text="By Date" Value="Date" />
                </Items>
                <ClientSideEvents SelectedIndexChanged="function(s, e) { grid.PerformCallback(s.GetSelectedItem().value) }" />
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="SalesPersonsDataSource"
        KeyFieldName="OrderID" OnCustomUnboundColumnData="grid_CustomUnboundColumnData"
        Width="100%" AutoGenerateColumns="False" OnCustomCallback="grid_CustomCallback">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ProductName" />
            <dx:GridViewDataTextColumn FieldName="CategoryName" />
            <dx:GridViewDataTextColumn FieldName="Country" />
            <dx:GridViewDataDateColumn FieldName="OrderDate" GroupIndex="0">
                <Settings GroupInterval="DateYear" />
            </dx:GridViewDataDateColumn>
            <dx:GridViewDataTextColumn FieldName="UnitPrice">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="Quantity" />
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <TotalSummary>
            <dx:ASPxSummaryItem FieldName="Country" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
        </TotalSummary>
        <Settings ShowGroupPanel="True" ShowFooter="True" />
        <GroupSummary>
            <dx:ASPxSummaryItem FieldName="Country" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Quantity" SummaryType="Sum" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
        </GroupSummary>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons"/>
</asp:Content>
