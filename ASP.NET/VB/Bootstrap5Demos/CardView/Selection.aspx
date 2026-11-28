<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_Selection" Codebehind="Selection.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Focusing">
        <script type="text/javascript">
            function onFocusedCardChanged(s, e) {
                $("#focusedRowLabel").html("Focused card index: " + s.GetFocusedCardIndex());
            }
        </script>
        <%--BeginHide--%>
        <div id="focusedRowLabel" class="badge bg-secondary demo-label"></div>
        <%--EndHide--%>
        <dx:BootstrapCardView ID="CardViewFocusedCard" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <Settings ShowCardHeader="true" />
            <SettingsBehavior AllowFocusedCard="true" />
            <ClientSideEvents FocusedCardChanged="onFocusedCardChanged" />
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="ContactName" Visible="false" />
                <dx:BootstrapCardViewColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
                <dx:BootstrapCardViewColumn FieldName="City" />
            </Columns>
            <Templates>
                <CardHeader><%#Eval("ContactName")%></CardHeader>
            </Templates>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Selection">
        <script type="text/javascript">
            function onSelectionCardViewAction(s, e) {
                $("#selectionLabel").html("Total cards selected: " + s.GetSelectedCardCount());
            }
        </script>
        <%--BeginHide--%>
        <span id="selectionLabel" class="badge bg-secondary demo-label"></span>
        <%--EndHide--%>
        <dx:BootstrapCardView ID="CardViewSelection" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsBehavior AllowSelectByCardClick="true" />
            <ClientSideEvents Init="onSelectionCardViewAction" SelectionChanged="onSelectionCardViewAction" EndCallback="onSelectionCardViewAction" />
            <%--BeginCollapse--%>
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="ContactName" />
                <dx:BootstrapCardViewColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
                <dx:BootstrapCardViewColumn FieldName="City" />
            </Columns>
            <%--EndCollapse--%>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewCommandLayoutItem ShowSelectCheckbox="true" HorizontalAlign="Right" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="ContactName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="CompanyName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Country" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="City" />
                </Items>
            </CardLayoutProperties>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SelectionAPI">
        <script type="text/javascript">
            function onSelectAllCardsClick() {
                cards.SelectCards();
            }
            function onSelectAllCardsOnPageClick() {
                cards.SelectAllCardsOnPage();
            }
            function onClearSelectionClick() {
                cards.UnselectCards();
            }
            function onUpdateSelection(s, e) {
                btnSelectAllCards.SetEnabled(s.GetSelectedCardCount() < s.cpVisibleRowCount);
                btnClearSelection.SetEnabled(s.GetSelectedCardCount() > 0);
                btnSelectAllCardsOnPage.SetEnabled(s.GetSelectedKeysOnPage().length < s.GetVisibleCardsOnPage());
                $("#info4").html("Total cards selected: " + s.GetSelectedCardCount());
            }
        </script>
        <%--BeginHide--%>
        <div class="mb-3">
            <dx:BootstrapButton ClientInstanceName="btnSelectAllCards" Text="Select all cards" runat="server" ClientSideEvents-Click="onSelectAllCardsClick" AutoPostBack="false" />
            <dx:BootstrapButton ClientInstanceName="btnSelectAllCardsOnPage" Text="Select all cards on page" runat="server" ClientSideEvents-Click="onSelectAllCardsOnPageClick" AutoPostBack="false" />
            <dx:BootstrapButton ClientInstanceName="btnClearSelection" Text="Clear selection" runat="server" ClientSideEvents-Click="onClearSelectionClick" AutoPostBack="false" />
        </div>
        <span id="info4" class="badge bg-secondary demo-label"></span>
        <%--EndHide--%>
        <dx:BootstrapCardView ID="CardViewSelectionAPI" runat="server" ClientInstanceName="cards" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID"
            OnCustomJSProperties="CardViewSelectionAPI_CustomJSProperties">
            <ClientSideEvents Init="onUpdateSelection" SelectionChanged="onUpdateSelection" EndCallback="onUpdateSelection" />
            <%--BeginCollapse--%>
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="ContactName" />
                <dx:BootstrapCardViewColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
                <dx:BootstrapCardViewColumn FieldName="City" />                
            </Columns>
            <%--EndCollapse--%>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewCommandLayoutItem ShowSelectCheckbox="true" HorizontalAlign="Right" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="ContactName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="CompanyName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Country" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="City" />
                </Items>
            </CardLayoutProperties>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <script runat="server">
            Protected Sub CardViewSelectionAPI_CustomJSProperties(ByVal sender As Object, ByVal e As ASPxCardViewClientJSPropertiesEventArgs)
                e.Properties("cpVisibleRowCount") = CardViewSelectionAPI.VisibleCardCount
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
</asp:Content>