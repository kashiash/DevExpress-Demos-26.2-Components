<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.FloatingActionButton_Features" Codebehind="Features.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <style type="text/css">
        #content {
            position: relative;
        }
    </style>
    <script type="text/javascript">
        function OnInit(s, e) {
            fab.SetActionContext("ShareItemContext", true);
            AttachEvents();
        }
        function ChangeHorizontalPosition(value) {
            fab.SetHorizontalPosition(value);
        }
        function ChangeVerticalPosition(value) {
            fab.SetVerticalPosition(value);
        }
        function ChangeContext(value) {
            fab.SetActionContext(value, true);
        }
        function AttachEvents() {
            AttachClickEvent("demoFabHeader", function(e) {
                ChangeFABContext("NewItemContext", false, e.currentTarget);
            });
            AttachClickEvent("demoFabItem1", function(e) {
                ChangeFABContext("EditItemContext", true, e.currentTarget);
            });
            AttachClickEvent("demoFabItem2", function(e) {
                ChangeFABContext("ShareItemContext", true, e.currentTarget);
            });
            AttachClickEvent("demoFabItem3", function(e) {
                ChangeFABContext("CommentItemContext", false, e.currentTarget);
            });
        }
        function AttachClickEvent(elementId, handler) {
            ASPxClientUtils.AttachEventToElement(document.getElementById(elementId), "click", handler);
        }
        function ChangeFABContext(contextName, expand, element) {
            fab.SetActionContext(contextName, expand);
            document.getElementsByClassName("demo-fab-item-selected")[0].classList.remove("demo-fab-item-selected");
            element.classList.add("demo-fab-item-selected");
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <%--start highlighted block--%>
    <link href="../Content/FloatingActionButton/Features.css" rel="stylesheet" type="text/css" />
    <div class="demo-fab-mainContainer">
        <div class="demo-fab-container demo-fab-border-radius">
            <div class="demo-fab-header demo-fab-border-radius" id="demoFabHeader">
                <div class="demo-fab-buttonsContainer">
                    <div class="demo-fab-button"></div>
                    <div class="demo-fab-button"></div>
                    <div class="demo-fab-button"></div>
                    <div class="demo-fab-button"></div>
                </div>
                <div class="demo-fab-title"></div>
            </div>
            <div id="demoFabContent">
                <div class="demo-fab-item" id="demoFabItem1">
                    <div class="demo-fab-image"></div>
                    <div style="width: 100%;">
                        <div class="demo-fab-caption"></div>
                        <div class="demo-fab-text" style="max-width: 350px;"></div>
                        <div class="demo-fab-text" style="max-width: 200px;"></div>
                    </div>
                </div>
                <div class="demo-fab-item demo-fab-item-selected" id="demoFabItem2">
                    <div class="demo-fab-image"></div>
                    <div style="width: 100%;">
                        <div class="demo-fab-caption"></div>
                        <div class="demo-fab-text" style="max-width: 270px;"></div>
                        <div class="demo-fab-text" style="max-width: 100px;"></div>
                    </div>
                </div>
                <div class="demo-fab-item" id="demoFabItem3">
                    <div class="demo-fab-image"></div>
                    <div style="width: 100%;">
                        <div class="demo-fab-caption"></div>
                        <div class="demo-fab-text" style="max-width: 320px;"></div>
                        <div class="demo-fab-text" style="max-width: 280px;"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%--end highlighted block--%>
    <dx:ASPxFloatingActionButton ID="ASPxFloatingActionButton1" runat="server" ClientInstanceName="fab" ContainerElementID="demoFabContent">
        <ClientSideEvents Init="OnInit" />
        <Items>
            <dx:FABAction ContextName="NewItemContext" Text="New Item" ActionName="NewItem">
            </dx:FABAction>
            <dx:FABActionGroup ContextName="ShareItemContext" Text="Share">
                <ExpandImage Url="../Content/FloatingActionButton/Images/Share.svg"></ExpandImage>
                <Items>
                    <dx:FABActionItem ActionName="Email">
                        <Image Url="../Content/FloatingActionButton/Images/Email.svg"></Image>
                    </dx:FABActionItem>
                    <dx:FABActionItem ActionName="Copy">
                        <Image Url="../Content/FloatingActionButton/Images/Copy.svg"></Image>
                    </dx:FABActionItem>
                    <dx:FABActionItem ActionName="GooglePlus">
                        <Image Url="../Content/FloatingActionButton/Images/GooglePlus.svg"></Image>
                    </dx:FABActionItem>
                    <dx:FABActionItem ActionName="Facebook">
                        <Image Url="../Content/FloatingActionButton/Images/Facebook.svg"></Image>
                    </dx:FABActionItem>
                </Items>
            </dx:FABActionGroup>
            <dx:FABActionGroup ContextName="EditItemContext">
                <Items>
                    <dx:FABActionItem ActionName="Delete" Text="Delete">
                        <Image Url="../Content/FloatingActionButton/Images/Delete.svg"></Image>
                    </dx:FABActionItem>
                    <dx:FABActionItem ActionName="Edit" Text="Edit">
                        <Image Url="../Content/FloatingActionButton/Images/Edit.svg"></Image>
                    </dx:FABActionItem>
                </Items>
            </dx:FABActionGroup>
            <dx:FABActionGroup ContextName="CommentItemContext">
                <ExpandImage Url="../Content/FloatingActionButton/Images/CommentItemContext.svg"></ExpandImage>
                <Items>
                    <dx:FABActionItem ActionName="Comment">
                        <Image Url="../Content/FloatingActionButton/Images/Comment.svg"></Image>
                    </dx:FABActionItem>
                    <dx:FABActionItem ActionName="MultipleComment">
                        <Image Url="../Content/FloatingActionButton/Images/MultipleComment.svg"></Image>
                    </dx:FABActionItem>
                    <dx:FABActionItem ActionName="RemoveComment">
                        <Image Url="../Content/FloatingActionButton/Images/RemoveComment.svg"></Image>
                    </dx:FABActionItem>
                </Items>
            </dx:FABActionGroup>
        </Items>
    </dx:ASPxFloatingActionButton>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Horizontal Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbHorizontalPosition" runat="server" EnableViewState="False" ValueType="System.String" ClientInstanceName="cb" SelectedIndex="3">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ChangeHorizontalPosition(s.GetValue()); }"></ClientSideEvents>
                                    <Items>
                                        <dx:ListEditItem Value="Left" Text="Left" />
                                        <dx:ListEditItem Value="Center" Text="Center" />
                                        <dx:ListEditItem Value="Right" Text="Right" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Vertical Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbVerticalPosition" runat="server" EnableViewState="False" ValueType="System.String" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ChangeVerticalPosition(s.GetValue()); }"></ClientSideEvents>
                                    <Items>
                                        <dx:ListEditItem Value="Bottom" Text="Bottom" />
                                        <dx:ListEditItem Value="Top" Text="Top" />
                                        <dx:ListEditItem Value="TopEdge" Text="TopEdge" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
