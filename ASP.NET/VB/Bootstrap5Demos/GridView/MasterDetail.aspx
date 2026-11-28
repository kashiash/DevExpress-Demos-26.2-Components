<%@ Page Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_MasterDetail" Codebehind="MasterDetail.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="MasterDetailView">
        <dx:BootstrapGridView ID="MasterGridView" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsDetail ShowDetailRow="true" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
            <Templates>
                <DetailRow>
                    <dx:BootstrapGridView ID="DetailGridView" runat="server" DataSourceID="InvoicesDataSource" KeyFieldName="OrderID;ProductID"
                        OnBeforePerformDataSelect="detailGrid_DataSelect" OnCustomUnboundColumnData="detailGrid_CustomUnboundColumnData">
                        <Columns>
                            <dx:BootstrapGridViewDataColumn FieldName="OrderID" Caption="Order ID" />
                            <dx:BootstrapGridViewDataColumn FieldName="OrderDate" />
                            <dx:BootstrapGridViewDataColumn FieldName="ShipName" />
                            <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                                <PropertiesTextEdit DisplayFormatString="c" />
                            </dx:BootstrapGridViewTextColumn>
                            <dx:BootstrapGridViewDataColumn FieldName="Quantity" Name="Quantity" />
                            <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal">
                                <PropertiesTextEdit DisplayFormatString="c" />
                            </dx:BootstrapGridViewTextColumn>
                        </Columns>
                        <%--BeginCollapse--%>
                        <SettingsPager PageSize="5"></SettingsPager>
                        <%--EndCollapse--%>
                    </dx:BootstrapGridView>
                </DetailRow>
            </Templates>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-lg-block" />
            <%--EndHide--%>
        </dx:BootstrapGridView>
        <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
        <ef:EntityDataSource runat="server" ID="InvoicesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Invoices" Where="it.CustomerID = @CustomerID">
            <WhereParameters>
                <asp:SessionParameter Name="CustomerID" SessionField="CustomerID" Type="String" />
            </WhereParameters>
        </ef:EntityDataSource>
        <script runat="server">
            Protected Sub detailGrid_DataSelect(ByVal sender As Object, ByVal e As EventArgs)
                Session("CustomerID") = (TryCast(sender, BootstrapGridView)).GetMasterRowKeyValue()
            End Sub
            Protected Sub detailGrid_CustomUnboundColumnData(ByVal sender As Object, ByVal e As ASPxGridViewColumnDataEventArgs)
                If e.Column.FieldName = "Total" Then
                    Dim price As Decimal = CDec(e.GetListSourceFieldValue("UnitPrice"))
                    Dim quantity As Integer = Convert.ToInt32(e.GetListSourceFieldValue("Quantity"))
                    e.Value = price * quantity
                End If
            End Sub
        </script>
    </demo:BootstrapDemoItem>
</asp:Content>