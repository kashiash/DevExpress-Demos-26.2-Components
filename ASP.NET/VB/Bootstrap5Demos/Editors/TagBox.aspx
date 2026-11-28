<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_TagBox" Codebehind="TagBox.aspx.vb" %>
<%@ Register assembly="DevExpress.Web.Bootstrap.v26.2" namespace="DevExpress.Web.Bootstrap" tagprefix="dx" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultTagBox">
        <script runat="server">
            Protected Sub TagBoxDefault_Load(ByVal sender As Object, ByVal e As EventArgs)
                If Not IsPostBack Then
                    Dim tagBox As BootstrapTagBox = DirectCast(sender, BootstrapTagBox)
                    tagBox.Tags.Add(tagBox.Items(0).Text)
                    tagBox.Tags.Add(tagBox.Items(1).Text)
                End If
            End Sub
        </script>
        <dx:BootstrapTagBox ID="TagBoxDefault" runat="server" OnLoad="TagBoxDefault_Load">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="Item1" Value="Item1" />
                <dx:BootstrapListEditItem Text="Item2" Value="Item2" />
                <dx:BootstrapListEditItem Text="Item3" Value="Item3" />
                <dx:BootstrapListEditItem Text="Item4" Value="Item4" />
                <dx:BootstrapListEditItem Text="Item5" Value="Item5" />
            </Items>
        </dx:BootstrapTagBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AllowCustomTags">
        <dx:BootstrapTagBox ID="TagBoxAllowCustomTags" runat="server" AllowCustomTags="true" Tags="Item6, Item7">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="Item1" Value="Item1" />
                <dx:BootstrapListEditItem Text="Item2" Value="Item2" />
                <dx:BootstrapListEditItem Text="Item3" Value="Item3" />
                <dx:BootstrapListEditItem Text="Item4" Value="Item4" />
                <dx:BootstrapListEditItem Text="Item5" Value="Item5" />
            </Items>
        </dx:BootstrapTagBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <script runat="server">
            Protected Sub TagBox_DataBound(ByVal sender As Object, ByVal e As EventArgs)
                Dim tagBox As BootstrapTagBox = DirectCast(sender, BootstrapTagBox)
                tagBox.Tags.Add(tagBox.Items(0).Text)
                tagBox.Tags.Add(tagBox.Items(1).Text)
            End Sub
        </script>
        <dx:BootstrapTagBox ID="TagBoxDataBinding" runat="server" DataSourceID="UsersDataSource"
            TextField="Email" ValueField="ID" OnDataBound="TagBox_DataBound">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTagBox>
        <ef:EntityDataSource runat="server" ID="UsersDataSource" ContextTypeName="DevExpress.Web.Demos.Bootstrap.IssueListContextSL" EntitySetName="Users">
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="IncrementalFiltering">
        <dx:BootstrapTagBox ID="TagBoxFiltering" runat="server" DataSourceID="UsersDataSource"
            TextField="Email" ValueField="ID" IncrementalFilteringMode="StartsWith">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTagBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="LoadItemsOnCallbacks">
        <script runat="server">
            Protected Sub TagBoxCallbacks_DataBound(ByVal sender As Object, ByVal e As EventArgs)
                Dim tagBox As BootstrapTagBox = DirectCast(sender, BootstrapTagBox)
                tagBox.Tags.Add(tagBox.Items(0).Text)
            End Sub
        </script>
        <dx:BootstrapTagBox ID="TagBoxCallbacks" runat="server" CallbackPageSize="10" EnableCallbackMode="true"
            DataSourceID="UsersDataSource" TextField="Email" ValueField="ID" OnDataBound="TagBoxCallbacks_DataBound">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTagBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NullText">
        <dx:BootstrapTagBox ID="TagBoxNullText" runat="server" NullText="Send To..."
            DataSourceID="UsersDataSource" TextField="Email" ValueField="ID">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTagBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapTagBox ID="TagBoxCaptionAndHelpText" runat="server" Caption="Send To" HelpText="Select the email addresses of recipients"
            DataSourceID="UsersDataSource" TextField="Email" ValueField="ID">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapTagBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Validation">
        <script type="text/javascript">
            function onValidateClick(s, e) {
                tgbValidation.Validate();
            }
        </script>
        <dx:BootstrapTagBox ID="TagBoxValidation" runat="server" ClientInstanceName="tgbValidation" Caption="Send To"
            DataSourceID="UsersDataSource" TextField="Email" ValueField="ID">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ValidationSettings ValidateOnLeave="false">
                <RequiredField IsRequired="true" ErrorText="At least one recipient is required" />
            </ValidationSettings>
        </dx:BootstrapTagBox>
        <dx:BootstrapButton ID="ButtonValidation" runat="server" Text="Validate" AutoPostBack="false" UseSubmitBehavior="false">
            <ClientSideEvents Click="onValidateClick" />
            <SettingsBootstrap RenderOption="Primary" />
            <%--BeginHide--%>
            <CssClasses Control="edit-validate-btn" />
            <%--EndHide--%>
        </dx:BootstrapButton>
    </demo:BootstrapDemoItem>
</asp:Content>