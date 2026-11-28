<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_Templates" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Templates.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="CellTemplate">
        <script type="text/javascript">
            function initMoreButton(s, e) {
                $(s.GetMainElement()).find(".more-info").click(function() {
                    if(s.InCallback()) return;
                    var $btn = $(this);
                    s.GetRowValues($btn.attr("data-key"), 'FirstName;LastName;Title;Notes', function (values) {
                        detailsModal.SetHeaderText(values[0] + " " + values[1] + " - " + values[2]);
                        detailsModal.SetContentHtml(values[3]);
                        detailsModal.Show();
                    });
                });
            }
        </script>
        <dx:BootstrapGridView ID="GridViewCellTemplate" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <ClientSideEvents Init="initMoreButton" EndCallback="initMoreButton" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDataColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="HireDate" />
                <dx:BootstrapGridViewDataColumn FieldName="Notes" Visible="false" />
                <%--EndCollapse--%>
                <dx:BootstrapGridViewDataColumn Caption="" Width="50px" Settings-AllowDragDrop="False">
                    <DataItemTemplate>
                        <button type="button" class="btn btn-link more-info" data-key="<%# Container.VisibleIndex %>">Details...</button>
                    </DataItemTemplate>
                </dx:BootstrapGridViewDataColumn>
            </Columns>
            <SettingsPager Mode="ShowAllRecords" />
        </dx:BootstrapGridView>
        <dx:BootstrapPopupControl runat="server" ID="DetailsModal" ClientInstanceName="detailsModal" PopupAnimationType="None" CloseAnimationType="None">
            <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" />
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="PreviewTemplate">
        <dx:BootstrapGridView ID="GridViewPreviewTemplate" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID" PreviewFieldName="Notes">
            <Settings ShowPreview="true" />
            <Templates>
                <PreviewRow>
                    <div class="d-flex">
                        <dx:BootstrapBinaryImage ID="BinaryImage" runat="server" Value='<%# Eval("Photo") %>' CssClasses-Control="pe-3" />
                        <asp:Literal runat="server" Text="<%# Container.Text %>"></asp:Literal>
                    </div>
                </PreviewRow>
            </Templates>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDataColumn FieldName="HireDate" />
                <%--EndCollapse--%>
            </Columns>
            <SettingsPager PageSize="3"></SettingsPager>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataToggleInColumns">
        <script runat="server">
            protected string GetCurrentFilter(BootstrapGridViewDataColumn column) {
                return string.IsNullOrEmpty(column.FilterExpression) ? "Filter" : column.FilterExpression;
            }
        </script>
        <dx:BootstrapGridView runat="server" ID="GridViewDataToggleInColumns" KeyFieldName="CustomerID" DataSourceID="DataSourceDataToggleInColumns">
            <Settings ShowHeaderFilterButton="true" />
            <Templates>
                <Header>
                    <div>
                        <a data-toggle="gridview-column-sort" aria-label="First Name header column. Sorted ascending" href="javascript:;"><%# Container.Column.Caption %></a>
                        <div>
                            <button class="btn btn-secondary dropdown-toggle" type="button" data-toggle="gridview-column-filterpopup">
                                <%# GetCurrentFilter(Container.Column as BootstrapGridViewDataColumn) %>
                                <span class="caret"></span>
                            </button>
                        </div>
                    </div>
                </Header>
            </Templates>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" Caption="Company Name"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" Caption="Contact Name"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Country" Caption="Country"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="City" Caption="City"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Address" Caption="Address"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
            </Columns>
            <%--BeginHide--%>
            <CssClasses Control="grid-custom-header-button" />
            <%--EndHide--%>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:DemoDataSource runat="server" ID="DataSourceDataToggleInColumns" IdentityKey="EmployeeID" DataSourceID="CustomersDataSource"></demo:DemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataToggleInRows">
        <dx:BootstrapGridView runat="server" ID="GridViewDataToggleInRows" KeyFieldName="CustomerID" DataSourceID="DataSourceDataToggleInRows">
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName">
                    <DataItemTemplate>
                        <%# Eval("CompanyName") %>
                        <button type="button" class="btn btn-link" data-toggle="gridview-datarow-edit">
                            <span class="fa fa-pencil-alt"></span>
                        </button>
                        <button type="button" class="btn btn-link" data-toggle="gridview-datarow-delete">
                            <span class="fa fa-trash"></span>
                        </button>
                    </DataItemTemplate>
                </dx:BootstrapGridViewDataColumn>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Country"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="City"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Address"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
            </Columns>
            <Settings ShowTitlePanel="true" />
            <Templates>
                <TitlePanel>
                    Customers
                    <button type="button" class="btn btn-link" data-toggle="gridview-newrow">
                        <span class="fa fa-plus"></span>
                    </button>
                </TitlePanel>
            </Templates>
            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
            <%--BeginHide--%>
            <CssClasses Control="grid-centered-header" />
            <%--EndHide--%>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceDataToggleInRows" IdentityKey="EmployeeID" DataSourceID="CustomersDataSource"></demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
     <demo:BootstrapDemoItem runat="server" ID="SparklineColumn" IECompatible="false">
        <dx:BootstrapGridView ID="GridViewSparklineColumn_CustomDataSource"  runat="server" DataSourceId="ProductsDataSource" KeyFieldName="ProductID" EnableRowsCache="false">
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="ProductName"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="UnitPrice" Width="150px"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="UnitsOnOrder" Width="150px"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="ReorderLevel" Width="150px"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
                <dx:BootstrapGridViewDataColumn Width="250px" Caption="2023 sales dynamics">
                    <DataItemTemplate>
                        <dx:BootstrapSparkline  runat="server" LineColor="Orange" ArgumentField="OrderID" ValueField="Quantity" DataSource="<%# GetSparklineData((int)Container.KeyValue, Container) %>">
                        </dx:BootstrapSparkline>
                    </DataItemTemplate>
                </dx:BootstrapGridViewDataColumn>
            </Columns>
            <SettingsPager PageSize="5" ></SettingsPager>
        </dx:BootstrapGridView>
         <script runat="server">
             Dictionary<int, object> sparklineDataCache = new Dictionary<int, object>();
             public object GetSparklineData(int key, GridViewDataItemTemplateContainer container) {
                 List<int> currentPageKeys = container.Grid.GetCurrentPageRowValues(container.Grid.KeyFieldName).Cast<int>().ToList();
                 if(!sparklineDataCache.ContainsKey(key) ) {
                     var context = new NorthwindContextSL();
                     var year2023 = new DateTime(2023, 1, 1);
                     var year2024 = new DateTime(2024, 1, 1);
                     var query = from orders in context.Orders
                                 join orderDetail in context.OrderDetails on orders.OrderID equals orderDetail.OrderID
                                 where currentPageKeys.Contains(orderDetail.ProductID) && orders.OrderDate > year2023 && orders.OrderDate < year2024
                                 select new { ProductID = orderDetail.ProductID, OrderID = orderDetail.OrderID, Quantity = orderDetail.Quantity };
                     var list = query.ToList().GroupBy(g => g.ProductID).ToList();
                     foreach(var item in list) {
                        sparklineDataCache[item.Key] = item.ToList();
                     }
                 }
                 if(sparklineDataCache.ContainsKey(key)) {
                     return sparklineDataCache[key];
                 }
                 return null;
             }
         </script>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees" Where="it.Photo IS NOT NULL" />
    
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
    
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Products" />
</asp:Content>
