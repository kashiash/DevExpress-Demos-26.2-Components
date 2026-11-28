<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Splitter_ControlsResizing" Codebehind="ControlsResizing.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .metropolisPane {
            border: 1px solid #c0c0c0 !important;
        }
        .youthfulPane {
            border: 1px solid #d3e4a6 !important;
        }
        .custom-form-layout,
        .custom-form-layout > table,
        .custom-form-layout .dxflGroupSys  {
            width: 100%!important;
            height: 100%!important;
        }
        .custom-group {
            height: 100%!important;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function OnSplitterPaneResized(s, e) {
            var name = e.pane.name;
            if(name == 'listBoxContainer')
                ResizeControl(sampleListBox, e.pane);
            else if(name == 'gridContainer')
                ResizeControl(sampleGrid, e.pane);
        }
        function ResizeControl(control, splitterPane) {
            control.SetWidth(splitterPane.GetClientWidth());
            control.SetHeight(splitterPane.GetClientHeight());
        }
        function OnGridEndCallback() {
            sampleSplitter.GetPaneByName("gridContainer").RaiseResizedEvent();
        }
        function OnGetRowValues(values) {
            textBoxContactName.SetText(values[0]);
            textBoxCompanyName.SetText(values[1]);
            var memoText = '';
            if(values[2] != null) memoText += 'City: ' + values[2] + '\n';
            if(values[3] != null) memoText += 'Address: ' + values[3] + '\n';
            if(values[4] != null) memoText += 'Phone: ' + values[4] + '\n';
            if(values[5] != null) memoText += 'Fax: ' + values[5] + '\n';
            memoStuff.SetText(memoText);
        }
        function UpdateEditorsValues() {
            sampleGrid.GetRowValues(sampleGrid.GetFocusedRowIndex(), 'ContactName;CompanyName;City;Address;Phone;Fax', OnGetRowValues);
        }
        var updateEditorsOnEndCallback = false;
        function OnListBoxValueChanged() {
            sampleGrid.Refresh();
            updateEditorsOnEndCallback = true;
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSplitter ID="ASPxSplitter1" runat="server" Height="460px" ClientInstanceName="sampleSplitter">
        <Styles>
            <Pane>
                <Paddings Padding="0px" />
            </Pane>
        </Styles>
        <Panes>
            <dx:SplitterPane Size="20%" Name="listBoxContainer" ShowCollapseBackwardButton="True">
                <ContentCollection>
                    <dx:SplitterContentControl runat="server">
                        <dx:ASPxListBox runat="server" ID="ASPxListBox1" ClientInstanceName="sampleListBox"
                            DataSourceID="EmployeesDataSource" TextField="Name" ValueField="EmployeeID" ValueType="System.Int32"
                            SelectedIndex="0" Height="100%">
                            <Border BorderWidth="0px" />
                            <ClientSideEvents ValueChanged="OnListBoxValueChanged" />
                        </dx:ASPxListBox>
                    </dx:SplitterContentControl>
                </ContentCollection>
            </dx:SplitterPane>
            <dx:SplitterPane MinSize="350">
                <Panes>
                    <dx:SplitterPane Name="gridContainer" Size="60%" MinSize="100">
                        <ContentCollection>
                            <dx:SplitterContentControl runat="server">
                                <dx:ASPxGridView runat="server" Width="100%" ID="ASPxGridView1" ClientInstanceName="sampleGrid"
                                    AutoGenerateColumns="False" DataSourceID="OrdersDataSource" KeyFieldName="OrderID">
                                    <Settings VerticalScrollBarMode="Visible" VerticalScrollableHeight="100" />
                                    <Border BorderWidth="0px"></Border>
                                    <Columns>
                                        <dx:GridViewDataTextColumn FieldName="OrderID" VisibleIndex="0">
                                            <EditFormSettings Visible="False" />
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ShipName" VisibleIndex="1" Width="200px">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="Quantity" VisibleIndex="2">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="UnitPrice" VisibleIndex="3">
                                            <PropertiesTextEdit DisplayFormatString="c" />
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="ContactName" Visible="False">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="CompanyName" Visible="False">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="City" Visible="False">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="Address" Visible="False">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="Phone" Visible="False">
                                        </dx:GridViewDataTextColumn>
                                        <dx:GridViewDataTextColumn FieldName="Fax" Visible="False">
                                        </dx:GridViewDataTextColumn>
                                    </Columns>
                                    <SettingsBehavior AllowFocusedRow="True" />
                                    <SettingsPager Mode="ShowAllRecords" />
                                    <ClientSideEvents EndCallback="function(s, e) {
                                        OnGridEndCallback();
                                        if(updateEditorsOnEndCallback) {
                                            updateEditorsOnEndCallback = false;
                                            UpdateEditorsValues();
                                        }
                                    }"
                                        FocusedRowChanged="UpdateEditorsValues" />
                                </dx:ASPxGridView>
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                    <dx:SplitterPane Name="editorsContainer" MinSize="100" ShowCollapseForwardButton="True">
                        <ContentCollection>
                            <dx:SplitterContentControl runat="server">
                                <dx:ASPxFormLayout runat="server" CssClass="custom-form-layout">
                                    <Items>
                                        <dx:LayoutGroup GroupBoxDecoration="None">
                                            <Items>
                                                <dx:LayoutItem Caption="Customer name:">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxTextBox ID="tbContactName" runat="server" Width="100%" ClientInstanceName="textBoxContactName">
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem Caption="Company name:">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            
                                                            <dx:ASPxTextBox ID="tbCompanyName" runat="server" Width="100%" ClientInstanceName="textBoxCompanyName">
                                                            </dx:ASPxTextBox>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                                <dx:LayoutItem Caption="Contacts:" Height="100%" CssClass="custom-group">
                                                    <LayoutItemNestedControlCollection>
                                                        <dx:LayoutItemNestedControlContainer>
                                                            <dx:ASPxMemo ID="mContacts" runat="server" Width="100%" Height="100%" ClientInstanceName="memoStuff">
                                                            </dx:ASPxMemo>
                                                        </dx:LayoutItemNestedControlContainer>
                                                    </LayoutItemNestedControlCollection>
                                                </dx:LayoutItem>
                                            </Items>
                                        </dx:LayoutGroup>
                                    </Items>
                                </dx:ASPxFormLayout>
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                </Panes>
            </dx:SplitterPane>
        </Panes>
        <ClientSideEvents PaneResized="OnSplitterPaneResized" />
    </dx:ASPxSplitter>
    <ef:EntityDataSource ID="EmployeesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        CommandText="SELECT e.EmployeeID, e.LastName + ' ' + e.FirstName AS Name FROM Employees as e" />
    <ef:EntityDataSource ID="OrdersDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        CommandText="SELECT O.OrderID, O.ShipName, OD.Quantity, OD.UnitPrice, C.ContactName, C.CompanyName, C.City, C.Address, C.Phone, C.Fax FROM Orders AS O INNER JOIN OrderDetails AS OD ON O.OrderID = OD.OrderID INNER JOIN Customers AS C ON O.CustomerID = C.CustomerID WHERE O.EmployeeID = @EmployeeID">
        <CommandParameters>
            <asp:ControlParameter ControlID="ASPxSplitter1$ASPxListBox1" Name="EmployeeID" PropertyName="Value" Type="Int32" />
        </CommandParameters>
    </ef:EntityDataSource>
</asp:Content>
