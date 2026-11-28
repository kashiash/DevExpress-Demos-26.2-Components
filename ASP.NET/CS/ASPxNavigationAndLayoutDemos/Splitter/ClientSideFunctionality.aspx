<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Splitter_ClientSideFunctionality" Codebehind="ClientSideFunctionality.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function AllowResize(value) {
            splitter.SetAllowResize(value);
        }
        var selectedPane = "First";
        function ComboBoxValueChanged(newValue) {
            selectedPane = newValue;
            UpdateButtonState();
        }
        var isCollapseButton = true;
        function collapseExpandButtonClick(button) {
            var pane = splitter.GetPaneByName(selectedPane);
            var secondPane = splitter.GetPaneByName((selectedPane == "First") ? "Second" : "First");
            var allowCollapse = !pane.IsCollapsed() && !secondPane.IsCollapsed();
            var allowExpand = pane.IsCollapsed();
            if(isCollapseButton && allowCollapse)
                pane.Collapse(secondPane);
            else if(!isCollapseButton && allowExpand)
                pane.Expand();
        }
        function UpdateButtonState() {
            var pane = splitter.GetPaneByName(selectedPane);
            var secondPane = splitter.GetPaneByName((selectedPane == "First") ? "Second" : "First");
            if(secondPane.IsCollapsed()) {
                isCollapseButton = true;
                collapseExpandButton.SetEnabled(false);
            }
            else {
                isCollapseButton = !pane.IsCollapsed();
                collapseExpandButton.SetEnabled(true);
            }
            if(isCollapseButton)
                collapseExpandButton.SetText("Collapse pane");
            else
                collapseExpandButton.SetText("Expand pane");
        }
        function UpdateContentUrl(s, e) {
            splitter.GetPaneByName('Second').SetContentUrl(s.GetValue());
            e.processOnServer = false;
        }
        function UpdatePaneWidth(s, e) {
            splitter.GetPaneByName('First').SetSize(s.GetValue());
            e.processOnServer = false;
        }
    </script>
    <style>
         .custom-button.dxbButtonSys {
            margin-top: 20px;
        }
    </style>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Allow sizing">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="cbAllowResize" runat="server" Checked="True">
                                    <ClientSideEvents ValueChanged="function(s, e) { AllowResize(s.GetValue()); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ContentUrl for the second pane:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox ID="cmbSecondPaneUrl" runat="server" Width="200">
                                    <Items>
                                        <dx:ListEditItem Text="Page 1" Value="SamplePages/Page1.aspx" Selected="True" />
                                        <dx:ListEditItem Text="Page 2" Value="SamplePages/Page2.aspx" />
                                        <dx:ListEditItem Text="Page 3" Value="SamplePages/Page3.aspx" />
                                    </Items>
                                    <ClientSideEvents ValueChanged="UpdateContentUrl" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Width of the first pane:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox ID="cmbFirstPaneWidth" runat="server" ClientInstanceName="paneWidthCombobox" Width="200">
                                    <Items>
                                        <dx:ListEditItem Text="15%" Value="15%" Selected="true" />
                                        <dx:ListEditItem Text="300px" Value="300px" />
                                        <dx:ListEditItem Text="400px" Value="400px" />
                                    </Items>
                                    <ClientSideEvents ValueChanged="UpdatePaneWidth" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Collapse/Expand panes:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxComboBox ID="cmbPane" runat="server" ValueType="System.String" SelectedIndex="0" Width="200">
                                    <Items>
                                        <dx:ListEditItem Text="First pane" Value="First" />
                                        <dx:ListEditItem Text="Second pane" Value="Second" />
                                    </Items>
                                    <ClientSideEvents ValueChanged="function(s, e) { ComboBoxValueChanged(s.GetValue()); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxButton ID="collapseExpandButton" runat="server" Text="Collapse pane" AutoPostBack="False" ClientInstanceName="collapseExpandButton" Width="200">
                                    <ClientSideEvents Click="collapseExpandButtonClick" />
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSplitter ID="splitter" runat="server" Height="400px" ShowCollapseBackwardButton="True"
        ShowCollapseForwardButton="True" ClientInstanceName="splitter">
        <Panes>
            <dx:SplitterPane Name="First" Size="15%">
                <ContentCollection>
                    <dx:SplitterContentControl ID="SplitterContentControl1" runat="server">
                    </dx:SplitterContentControl>
                </ContentCollection>
            </dx:SplitterPane>
            <dx:SplitterPane Name="Second" ContentUrl="SamplePages/Page1.aspx">
                <ContentCollection>
                    <dx:SplitterContentControl ID="SplitterContentControl3" runat="server">
                    </dx:SplitterContentControl>
                </ContentCollection>
            </dx:SplitterPane>
        </Panes>
        <ClientSideEvents PaneCollapsed="UpdateButtonState" PaneExpanded="UpdateButtonState" />
    </dx:ASPxSplitter>
</asp:Content>
