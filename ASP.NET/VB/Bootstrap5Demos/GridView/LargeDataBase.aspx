<%@ Page Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_LargeDataBase" Codebehind="LargeDataBase.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="BindingToLargeDatabase">
        <%--BeginHide--%>
        <demo:CreateDatabaseControl runat="server" ID="CreateDatabaseControl" TableKey="GeneratedEmailTable" />
        <asp:PlaceHolder runat="server" ID="ExamplePlaceHolder">
        <script type="text/javascript">
            var gridViewSW;
            function onGridViewInit(s, e) {
                s.Refresh();
            }
            function onGridViewBeginCallback(s, e) {
                gridViewSW = new Date();
                var container = $(s.GetMainElement().parentNode);
                container.find(".alert > .perf-cmd-name").text(e.command);
                container.find(".alert > b").text("working...");
            }
            function onGridViewEndCallback(s, e) {
                var container = $(s.GetMainElement().parentNode);
                container.find(".alert > b").text(new Date() - gridViewSW + "ms");
            }
        </script>
        <div class="alert alert-success" role="alert"><span class="perf-cmd-name"></span>: <b>100ms</b></div>
        <%--EndHide--%>
        <dx:BootstrapGridView ID="GridViewServerMode" runat="server" DataSourceID="EntityServerModeDataSource" KeyFieldName="ID" AutoGenerateColumns="False"
            OnCustomColumnDisplayText="GridViewServerMode_CustomColumnDisplayText" OnSummaryDisplayText="GridViewServerMode_SummaryDisplayText">
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-xl-block" Ellipsis="d-none d-xl-block" Summary="d-none d-md-block" />
            <%--EndHide--%>
            <Columns>
                <dx:BootstrapGridViewTextColumn FieldName="From" />
                <dx:BootstrapGridViewTextColumn FieldName="Subject" />
                <dx:BootstrapGridViewDateColumn FieldName="Sent" Width="220px" />
                <dx:BootstrapGridViewCheckColumn Caption="Has Attachments" FieldName="HasAttachment" Width="150px" />
                <dx:BootstrapGridViewTextColumn FieldName="Size">
                    <Settings AllowAutoFilter="False" />
                </dx:BootstrapGridViewTextColumn>
            </Columns>
            <SettingsPager NumericButtonCount="4">
                <PageSizeItemSettings Visible="true" Items="10, 20, 50" />
            </SettingsPager>
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="Size" SummaryType="Sum" />
            </TotalSummary>
            <GroupSummary>
                <dx:ASPxSummaryItem SummaryType="Count" />
            </GroupSummary>
            <Settings ShowGroupPanel="True" ShowFooter="True" ShowFilterRow="true" ShowFilterRowMenu="true"/>
            <%--BeginHide--%>
            <ClientSideEvents Init="onGridViewInit" BeginCallback="onGridViewBeginCallback" EndCallback="onGridViewEndCallback" />
            <%--EndHide--%>
        </dx:BootstrapGridView>
        <dx:EntityServerModeDataSource ID="EntityServerModeDataSource" runat="server" 
            ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext" TableName="Emails" />
        <%--BeginHide--%>
        </asp:PlaceHolder>
        <%--EndHide--%>
        <script runat="server">
            Protected Sub GridViewServerMode_CustomColumnDisplayText(ByVal sender As Object, ByVal e As ASPxGridViewColumnDisplayTextEventArgs)
                If e.Column.FieldName = "Size" Then
                    e.DisplayText = FormatByteSize(e.Value)
                End If
            End Sub
            Protected Sub GridViewServerMode_SummaryDisplayText(ByVal sender As Object, ByVal e As ASPxGridViewSummaryDisplayTextEventArgs)
                If e.Item.FieldName = "Size" Then
                    e.Text = String.Format("Sum = {0}", FormatByteSize(e.Value))
                End If
            End Sub
            Protected Function FormatByteSize(ByVal value As Object) As String
                Dim sizes() As String = { "B", "KB", "MB", "GB" }
                Dim len As Double = Convert.ToDouble(value)
                Dim order As Integer = 0
                order += 1
                Do While len >= 1024 AndAlso order < sizes.Length
                    len = len / 1024
                    order += 1
                Loop
                Return String.Format("{0:0.##} {1}", len, sizes(order))
            End Function
        </script>
    </demo:BootstrapDemoItem>
</asp:Content>