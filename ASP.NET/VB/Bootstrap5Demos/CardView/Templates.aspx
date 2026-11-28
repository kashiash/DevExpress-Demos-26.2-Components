<%@ Page Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_Templates" MasterPageFile="~/Shared/DemoLayout.master" Codebehind="Templates.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="CardTemplate">
        <dx:BootstrapCardView ID="CardViewTemplate" runat="server" DataSourceID="EmployeesDataSource" EnableCardsCache="false">
            <CssClasses Card="animated-card" />
            <Columns>
                <dx:BootstrapCardViewBinaryImageColumn FieldName="Photo">
                    <PropertiesBinaryImage ImageWidth="150px" ImageHeight="150px" />
                </dx:BootstrapCardViewBinaryImageColumn>
                <dx:BootstrapCardViewColumn FieldName="FirstName" />
                <dx:BootstrapCardViewColumn FieldName="LastName" />
                <dx:BootstrapCardViewColumn FieldName="FullName" UnboundType="String" UnboundExpression="[FirstName] + '&nbsp;' + [LastName]" />
                <dx:BootstrapCardViewColumn FieldName="Title" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
                <dx:BootstrapCardViewColumn FieldName="City" />
                <dx:BootstrapCardViewColumn FieldName="Location" UnboundType="String" UnboundExpression="[Country] + '&nbsp;' + [City]" />
                <dx:BootstrapCardViewColumn FieldName="Address" />
            </Columns>
            <Templates>
                <Card>
                    <dx:BootstrapBinaryImage ID="Photo" runat="server" Value='<%#Eval("Photo")%>' />
                    <div class="info">
                        <p><%#Eval("FullName")%></p>
                        <span><%#Eval("Title")%></span>
                        <div class="address">
                            <span><%#Eval("Location")%></span>
                            <br />
                            <span><%#Eval("Address")%></span>
                        </div>
                    </div>
                </Card>
            </Templates>
            <%--BeginCollapse--%>
            <SettingsPager ItemsPerPage="6"></SettingsPager>
            <SettingsLayout CardColSpanLg="4" CardColSpanMd="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataToggleInHeaders">
        <script runat="server">
            Protected Function GetCurrentFilter(ByVal column As BootstrapCardViewColumn) As String
                Return If(String.IsNullOrEmpty(column.FilterExpression), "Filter", column.FilterExpression)
            End Function
        </script>
        <dx:BootstrapCardView runat="server" ID="CardViewDataToggleInColumns" KeyFieldName="CustomerID" DataSourceID="DataSourceDataToggleInColumns">
            <Settings ShowHeaderPanel="true" ShowHeaderFilterButton="true" />
            <Templates>
                <Header>
                    <div>
                        <a data-toggle="cardview-column-sort" aria-label="First Name header column. Sorted ascending" href="javascript:;"><%#Container.Column.Caption%></a>
                        <div>
                            <button class="btn btn-secondary dropdown-toggle" type="button" data-toggle="cardview-column-filterpopup">
                                <%#GetCurrentFilter(TryCast(Container.Column, BootstrapCardViewColumn))%>
                                <span class="caret"></span>
                            </button>
                        </div>
                    </div>
                </Header>
            </Templates>
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="CompanyName" Caption="Company Name"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="ContactName" Caption="Contact Name"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="Country" Caption="Country"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="City" Caption="City"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="Address" Caption="Address"></dx:BootstrapCardViewColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager ItemsPerPage="2" NumericButtonCount="6"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClasses Control="cards-custom-header-button" />
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <demo:DemoDataSource runat="server" ID="DataSourceDataToggleInColumns" IdentityKey="EmployeeID" DataSourceID="CustomersDataSource"></demo:DemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataToggleInCards">
        <dx:BootstrapCardView runat="server" ID="CardViewDataToggleInRows" KeyFieldName="CustomerID" DataSourceID="DataSourceDataToggleInRows">
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="CompanyName">
                    <DataItemTemplate>
                        <%#Eval("CompanyName")%>
                        <button type="button" class="btn btn-link" data-toggle="cardview-card-edit">
                            <span class="fa fa-pencil-alt"></span>
                        </button>
                        <button type="button" class="btn btn-link" data-toggle="cardview-card-delete">
                            <span class="fa fa-trash"></span>
                        </button>
                    </DataItemTemplate>
                </dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="ContactName"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="Country"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="City"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="Address"></dx:BootstrapCardViewColumn>
            </Columns>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="CompanyName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="ContactName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="City" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Country" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Address" />
                    <dx:BootstrapEditModeCommandLayoutItem></dx:BootstrapEditModeCommandLayoutItem>
                </Items>
            </CardLayoutProperties>
            <Settings ShowTitlePanel="true" />
            <Templates>
                <TitlePanel>
                    Customers
                    <button type="button" class="btn btn-link" data-toggle="cardview-newcard">
                        <span class="fa fa-plus"></span>
                    </button>
                </TitlePanel>
            </Templates>
            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
            <%--BeginCollapse--%>
            <SettingsPager ItemsPerPage="2" NumericButtonCount="6"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClasses Control="cards-centered-header" />
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceDataToggleInRows" IdentityKey="EmployeeID" DataSourceID="CustomersDataSource"></demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees" Where="it.Photo IS NOT NULL" />

    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
</asp:Content>