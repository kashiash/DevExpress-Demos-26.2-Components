<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_Summary" Codebehind="Summary.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="TotalSummary">
        <dx:BootstrapGridView ID="GridViewTotalSummary" runat="server" DataSourceID="CompaniesOrdersDataSource" KeyFieldName="OrderID">
            <Settings ShowFooter="True" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Quantity" />
                <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="CompanyName" SummaryType="Count" />
                <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
            </TotalSummary>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="GroupSummary">
        <dx:BootstrapGridView ID="GridViewGroupSummary" runat="server" DataSourceID="CompaniesOrdersDataSource" KeyFieldName="OrderID">
            <Settings ShowGroupPanel="True" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="Country" GroupIndex="0" />
                <dx:BootstrapGridViewDataColumn FieldName="City" GroupIndex="1" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="Region" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Quantity" />
                <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <GroupSummary>
                <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
                <dx:ASPxSummaryItem FieldName="CompanyName" SummaryType="Count" />
            </GroupSummary>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomSummary">
        <dx:BootstrapGridView ID="GridViewCustomSummary" OnCustomSummaryCalculate="GridViewCustomSummary_CustomSummaryCalculate" OnCustomUnboundColumnData="GridViewCustomSummary_CustomUnboundColumnData" runat="server" DataSourceID="CompaniesOrdersDataSource" KeyFieldName="OrderID">
            <Settings ShowGroupPanel="true" ShowFooter="true" />
            <SettingsBehavior AutoExpandAllGroups="false" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="Country" GroupIndex="0" />
                <dx:BootstrapGridViewDataColumn FieldName="City" GroupIndex="1" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" Width="40%" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Quantity" />
                <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal" Width="20%" UnboundExpression="UnitPrice * Quantity">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Currency" Width="10%" UnboundType="String" ReadOnly="True">
                    <SettingsEditForm Visible="False" />
                </dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
            </Columns>
            <GroupSummary>
                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Custom" />
            </GroupSummary>
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="Total" ShowInColumn="Total" SummaryType="Custom" />
            </TotalSummary>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>

        <script runat="server">
            Dim usd, eur As Decimal
            Protected Sub GridViewCustomSummary_CustomSummaryCalculate(ByVal sender As Object, ByVal e As DevExpress.Data.CustomSummaryEventArgs)
                If e.IsGroupSummary Then
                    If e.SummaryProcess = DevExpress.Data.CustomSummaryProcess.Start Then
                        usd = 0
                        eur = 0
                    ElseIf e.SummaryProcess = DevExpress.Data.CustomSummaryProcess.Calculate Then
                        Dim currency As String = e.GetValue("Currency").ToString()
                        If currency = "USD" Then
                            usd += Convert.ToDecimal(e.GetValue("UnitPrice"))
                        ElseIf currency = "EUR" Then
                            eur += Convert.ToDecimal(e.GetValue("UnitPrice"))
                        End If
                    ElseIf e.SummaryProcess = DevExpress.Data.CustomSummaryProcess.Finalize Then
                        e.TotalValue = String.Format("Sum EUR: {0}; Sum USD: {1}", FormatDecimal(eur), FormatDecimal(usd))
                    End If
                ElseIf e.IsTotalSummary Then
                    If e.SummaryProcess = DevExpress.Data.CustomSummaryProcess.Start Then
                        usd = 0
                        eur = 0
                    ElseIf e.SummaryProcess = DevExpress.Data.CustomSummaryProcess.Calculate Then
                        Dim currency As String = e.GetValue("Currency").ToString()
                        If currency = "USD" Then
                            usd += Convert.ToDecimal(e.GetValue("Total"))
                        ElseIf currency = "EUR" Then
                            eur += Convert.ToDecimal(e.GetValue("Total"))
                        End If
                    ElseIf e.SummaryProcess = DevExpress.Data.CustomSummaryProcess.Finalize Then
                        e.TotalValue = String.Format("Total €{0}; ${1}", FormatDecimal(eur), FormatDecimal(usd))
                    End If
                End If
            End Sub
            Function FormatDecimal(ByVal value As Decimal) As String
                Return String.Format("{0:n}", value)
            End Function
            Protected Sub GridViewCustomSummary_CustomUnboundColumnData(ByVal sender As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapGridViewColumnDataEventArgs)
                If e.Column.FieldName = "Currency" Then
                    e.Value = If(e.ListSourceRowIndex Mod 2 = 0, "USD", "EUR")
                End If
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="BatchEditClientSummary">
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
        <dx:BootstrapGridView ID="GridViewBatchEditClientSummary" runat="server" DataSourceID="OrdersDataSource" KeyFieldName="OrderID;ProductID" >
            <SettingsEditing Mode="Batch" BatchEditSettings-HighlightSummaryItems="true" />
            <ClientSideEvents BatchEditEndEditing="onBatchEditEndEditing" />
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" />
            <Settings ShowFooter="true" />
            <SettingsBehavior AutoExpandAllGroups="true" />            
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewCommandColumn ShowCancelButton="true" ShowDeleteButton="true" ShowNewButtonInHeader="false" Width="80px" />
                <dx:BootstrapGridViewDataColumn FieldName="OrderID" GroupIndex="0"/>
                <dx:BootstrapGridViewTextColumn FieldName="ProductName"/>
                <dx:BootstrapGridViewSpinEditColumn FieldName="UnitPrice" Width="100">
                    <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000"/>
                </dx:BootstrapGridViewSpinEditColumn>
                <dx:BootstrapGridViewSpinEditColumn FieldName="Quantity" Width="100">
                    <PropertiesSpinEdit MinValue="0" MaxValue="60000" NumberType="Integer" />
                </dx:BootstrapGridViewSpinEditColumn>
                <dx:BootstrapGridViewSpinEditColumn FieldName="Discount" Width="150">
                    <PropertiesSpinEdit MinValue="0" MaxValue="1" DecimalPlaces="2" Increment="0.1" NumberType="Float" DisplayFormatString="p0" />
                </dx:BootstrapGridViewSpinEditColumn>
                <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="[UnitPrice] * [Quantity] * (1 - [Discount])">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="ProductName" SummaryType="Count" />
                <dx:ASPxSummaryItem FieldName="Discount" SummaryType="Max" DisplayFormat="Max Discount={0:p0}" />
                <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
            </TotalSummary>
            <GroupSummary>
                <dx:ASPxSummaryItem FieldName="ProductName" SummaryType="Count" />
                <dx:ASPxSummaryItem FieldName="Discount" SummaryType="Max" DisplayFormat="Max Discount={0:p0}" />
                <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
            </GroupSummary>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6" />            
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="OrdersDataSource" IdentityKey="ProductID" DataSourceID="CompaniesOrdersDataSource" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="CompaniesOrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT c.CompanyName, i.City, i.Region, i.Country, i.Salesperson, i.OrderID, i.OrderDate, i.ProductID, i.ProductName, i.UnitPrice, i.Quantity, i.Discount, i.ExtendedPrice, i.Freight FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId" />
</asp:Content>