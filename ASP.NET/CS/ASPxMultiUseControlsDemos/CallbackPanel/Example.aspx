<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.CallbackPanel_Example" Codebehind="Example.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .custom-form-layout .dxflCaptionCellSys {
            font-weight: bold;
        }
        .custom-image {
            width: 160px;
            height: 170px;
            float: left;
        }
    </style>
    <%--start highlighted block--%>
    <script>
        var postponedCallbackRequired = false;
        function OnListBoxIndexChanged(s, e) {
            if(CallbackPanel.InCallback())
                postponedCallbackRequired = true;
            else
                CallbackPanel.PerformCallback();
        }
        function OnEndCallback(s, e) {
            if(postponedCallbackRequired) {
                CallbackPanel.PerformCallback();
                postponedCallbackRequired = false;
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRoundPanel ID="ASPxRoundPanel2" runat="server" HeaderText="Personal information" Width="100%">
        <PanelCollection>
            <dx:PanelContent ID="PanelContent2" runat="server">
                <dx:ASPxCallbackPanel runat="server" ID="ASPxCallbackPanel1" Height="250px" ClientInstanceName="CallbackPanel" RenderMode="Table">
                    <ClientSideEvents EndCallback="OnEndCallback"></ClientSideEvents>
                    <PanelCollection>
                        <dx:PanelContent ID="PanelContent3" runat="server">
                            <asp:Repeater runat="server" DataSourceID="EmployeesDataSource2" ID="Repeater1">
                                <ItemTemplate>
                                    <dx:ASPxBinaryImage ID="ASPxBinaryImage1" runat="server" CssClass="custom-image" Value='<%# Eval("Photo") %>'>
                                    </dx:ASPxBinaryImage>
                                    <dx:ASPxFormLayout runat="server" CssClass="custom-form-layout">
                                        <Items>
                                            <dx:LayoutItem Caption="ID">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="EmployeeIDLabel" runat="server" Text='<%# Eval("EmployeeID") %>' />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="First Name">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="FirstNameLabel" runat="server" Text='<%# Eval("FirstName") %>' />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Last Name">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="LastNameLabel" runat="server" Text='<%# Eval("LastName") %>' />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Birth Date">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="BirthDateLabel" runat="server" Text='<%# String.Format("{0:d}",Eval("BirthDate")) %>' />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="City">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="CityLabel" runat="server" Text='<%# Eval("City") %>' />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Region">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="RegionLabel" runat="server" Text='<%# Eval("Region") %>' />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                            <dx:LayoutItem Caption="Notes">
                                                <LayoutItemNestedControlCollection>
                                                    <dx:LayoutItemNestedControlContainer>
                                                        <dx:ASPxLabel ID="NotesLabel" runat="server" Text='<%# Eval("Notes") %>' />
                                                    </dx:LayoutItemNestedControlContainer>
                                                </LayoutItemNestedControlCollection>
                                            </dx:LayoutItem>
                                        </Items>
                                    </dx:ASPxFormLayout>
                                </ItemTemplate>
                            </asp:Repeater>
                        </dx:PanelContent>
                    </PanelCollection>
                </dx:ASPxCallbackPanel>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
    <ef:EntityDataSource ID="EmployeesDataSource2" runat="server" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees"
        Where="it.EmployeeID = @EmployeeId">
        <WhereParameters>
            <asp:Parameter DefaultValue="1" Name="EmployeeID" Type="Int32" />
        </WhereParameters>
    </ef:EntityDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Employee">
                <Items>
                    <dx:LayoutItem ShowCaption="false">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxListBox runat="server" Height="290px" Width="100%" TextField="Name" DataSourceID="EmployeesDataSource1"
                                    ValueField="EmployeeID" ID="ASPxListBox1" ClientInstanceName="ListBox" BackColor="Transparent">
                                    <Border BorderWidth="0px"></Border>
                                    <ClientSideEvents SelectedIndexChanged="OnListBoxIndexChanged" />
                                </dx:ASPxListBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem ShowCaption="false">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="cbEnableAnimation" AutoPostBack="true" CssClass="DemoCheckBox OptionsBottomMargin" Text="EnableCallbackAnimation" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <ef:EntityDataSource ID="EmployeesDataSource1" runat="server" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees"
        Select="it.EmployeeID, it.FirstName + ' ' + it.LastName  AS Name" OrderBy="it.Name" />
</asp:Content>
