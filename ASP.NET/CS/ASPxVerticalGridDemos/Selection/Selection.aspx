<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Records_Selection" Codebehind="Selection.aspx.cs" %>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function OnInit(s, e) {
            UpdateSelectedValuesListBox();
        }
        function OnRecordSelectionChanged(s, e) {
            UpdateSelectedValuesListBox();
        }
        function UpdateSelectedValuesListBox() {
            grid.GetSelectedFieldValues("Model;Price", GetSelectedFieldValuesCallback);
        }
        function GetSelectedFieldValuesCallback(values) {
            selectionList.BeginUpdate();
            try {
                selectionList.ClearItems();
                for(var i = 0; i < values.length; i++) {
                    selectionList.AddItem(values[i].join(', '));
                }
            } finally {
                selectionList.EndUpdate();
            }
            document.getElementById("selCount").innerHTML = grid.GetSelectedRecordCount();
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <div style="float: left; width: 20%">
        <div class="BottomPadding">
            Selected values:
        </div>
        <dx:ASPxListBox ID="ASPxListBox1" ClientInstanceName="selectionList" runat="server" Height="250px" Width="100%">
            <ClientSideEvents Init="OnInit" />
        </dx:ASPxListBox>
        <div class="TopPadding">
            Selected count: <span id="selCount" style="font-weight: bold">0</span>
        </div>
    </div>
    <div style="float: right; width: 78%">
        <dx:ASPxVerticalGrid ID="VerticalGrid" ClientInstanceName="grid" runat="server" DataSourceID="HeadphonesDataSource" Width="100%" KeyFieldName="ID">
            <ClientSideEvents SelectionChanged="OnRecordSelectionChanged" />
            <Rows>
                <dx:VerticalGridCommandRow ShowSelectCheckbox="true" />
                <dx:VerticalGridImageRow FieldName="PhotoUrl" Caption="Photo">
                    <PropertiesImage ImageHeight="180" />
                </dx:VerticalGridImageRow>
                <dx:VerticalGridDataRow FieldName="Brand" RecordStyle-HorizontalAlign="Center" />
                <dx:VerticalGridDataRow FieldName="Model" RecordStyle-HorizontalAlign="Center" />
                <dx:VerticalGridDataRow FieldName="Rating" RecordStyle-HorizontalAlign="Center">
                    <DataItemTemplate>
                        <dx:ASPxRatingControl runat="server" Value="<%# Convert.ToDecimal(Container.Text) %>" ReadOnly="true" />
                    </DataItemTemplate>
                </dx:VerticalGridDataRow>
                <dx:VerticalGridTextRow FieldName="Price">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:VerticalGridTextRow>
                <dx:VerticalGridTextRow FieldName="Discount">
                    <RecordStyle ForeColor="Red" />
                    <PropertiesTextEdit DisplayFormatString="{0}%" />
                </dx:VerticalGridTextRow>
                <dx:VerticalGridTextRow FieldName="Total" UnboundType="Decimal" UnboundExpression="[Price]- [Price] * [Discount] / 100">
                    <RecordStyle Font-Bold="true" />
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:VerticalGridTextRow>
            </Rows>
            <Settings HeaderAreaWidth="100" RecordWidth="200" HorizontalScrollBarMode="Auto" />
            <SettingsPager PageSize="10" EnableAdaptivity="true" />
        </dx:ASPxVerticalGrid>
    </div>
    <asp:ObjectDataSource ID="HeadphonesDataSource" runat="server" SelectMethod="SelectHeadphones" TypeName="DevExpress.Web.Demos.HeadphonesDataProvider" />
</asp:Content>
