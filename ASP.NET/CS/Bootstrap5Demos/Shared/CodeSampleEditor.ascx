<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Shared_CodeSampleEditor" Codebehind="CodeSampleEditor.ascx.cs" %>
<div class="code-sample-panel row">
    <div class="col-sm-12">
        <button class="btn btn-primary runcodebtn" type="button">Run <span class="fa fa-angle-double-right"></span></button>
    </div>
    <div class="col-lg-6 col-sm-12">
        <div class="code-editor"></div>
    </div>
    <div class="col-lg-6 col-sm-12">
        <div class="list-group">
            <asp:Repeater runat="server" ID="CodeSampleRepeater">
                <ItemTemplate>
                    <button type="button" class="list-group-item list-group-item-action"
                        onclick="dxbsDemo.codeEditor.applyCodeSample(this, &quot;<%# DataBinder.Eval(Container.DataItem, "CodeSnippet").ToString() %>&quot;)">
                        <%# DataBinder.Eval(Container.DataItem, "Scenario").ToString() %>
                    </button>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</div>
