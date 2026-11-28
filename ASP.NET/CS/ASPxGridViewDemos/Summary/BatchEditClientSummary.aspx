<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Summary_BatchEditClientSummary" Codebehind="BatchEditClientSummary.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function onBatchEditEndEditing(s, e) {
            var unitPriceColumn = s.GetColumnByField("UnitPrice");
            var quantityColumn = s.GetColumnByField("Quantity");
            var discountColumn = s.GetColumnByField("Discount");
            var unitPriceValue = s.batchEditApi.GetCellValue(e.visibleIndex, "UnitPrice");
            var quantityValue = s.batchEditApi.GetCellValue(e.visibleIndex, "Quantity");
            var discountValue = s.batchEditApi.GetCellValue(e.visibleIndex, "Discount");
            if (e.rowValues.hasOwnProperty(unitPriceColumn.index))
                unitPriceValue = e.rowValues[unitPriceColumn.index].value;
            if (e.rowValues.hasOwnProperty(quantityColumn.index))
                quantityValue = e.rowValues[quantityColumn.index].value;
            if (e.rowValues.hasOwnProperty(discountColumn.index))
                discountValue = e.rowValues[discountColumn.index].value;
            var newTotalColumnValue = unitPriceValue * quantityValue * (1 - discountValue);
            s.batchEditApi.SetCellValue(e.visibleIndex, "Total", newTotalColumnValue);
        }
    </script>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <%--start highlighted block--%>
    <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="DemoDataSource1" KeyFieldName="OrderID;ProductID" EnableRowsCache="false" ClientInstanceName="grid" Width="100%">
        <Columns>
            <dx:GridViewCommandColumn ShowDeleteButton="true" />
            <dx:GridViewDataColumn FieldName="OrderID" GroupIndex="0">
                <EditFormSettings Visible="False" />
            </dx:GridViewDataColumn>
            <dx:GridViewDataTextColumn FieldName="ProductName">
                <EditFormSettings Visible="False" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" Width="100">
                <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                </PropertiesSpinEdit>
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataSpinEditColumn FieldName="Quantity" Width="100">
                <PropertiesSpinEdit MinValue="0" MaxValue="60000" NumberType="Integer">
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                </PropertiesSpinEdit>
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataSpinEditColumn FieldName="Discount" Width="100">
                <PropertiesSpinEdit MinValue="0" MaxValue="1" DecimalPlaces="2" Increment="0.1" NumberType="Float" DisplayFormatString="p0">
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                </PropertiesSpinEdit>
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="[UnitPrice] * [Quantity] * (1 - [Discount])">
                <PropertiesTextEdit DisplayFormatString="c" />
                <Settings ShowEditorInBatchEditMode="false" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <Settings ShowFooter="true" />
        <SettingsBehavior AutoExpandAllGroups="true" />
        <SettingsEditing Mode="Batch" BatchEditSettings-HighlightSummaryItems="true" />
        <ClientSideEvents BatchEditEndEditing="onBatchEditEndEditing" />
        <TotalSummary>
            <dx:ASPxSummaryItem FieldName="ProductName" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Discount" SummaryType="Max" DisplayFormat="Max Discount = {0:p0}" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
        </TotalSummary>
        <GroupSummary>
            <dx:ASPxSummaryItem FieldName="ProductName" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Discount" SummaryType="Max" DisplayFormat="Max Discount = {0:p0}" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
        </GroupSummary>
    </dx:ASPxGridView>
    <%--end highlighted block--%>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="ProductID" DataSourceID="OrdersDataSource" IsSiteMode="True" />
    <ef:EntityDataSource runat="server" ID="OrdersDataSource"
        ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        EntitySetName="Order_Details_Extendeds"
        EnableDelete="True" EnableInsert="false" EnableUpdate="true" />
</asp:Content>
