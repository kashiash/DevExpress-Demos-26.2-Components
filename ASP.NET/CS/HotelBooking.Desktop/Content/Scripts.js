/// <reference path="jquery.min.js"/>
(function() {
    window.updateRatingLabels = function(ratingControl) {
        var prefix = ratingControl.cpLabelPrefix || "";
        if (ratingControl.cpLeftLabelID) {
            $("#" + ratingControl.cpLeftLabelID).html(prefix + ratingControl.GetPositionStart());
            $("#" + ratingControl.cpRightLabelID).html(prefix + ratingControl.GetPositionEnd());
        }
        else
            $("#" + ratingControl.cpRightLabelID).html(prefix + ratingControl.GetPosition());
    };
    window.onRoomsNavBarExpandedChanged = function(s, e) {
	    ASPxClientControl.GetControlCollection().AdjustControls(s.GetMainElement());
	};
    window.onRoomImageNavItemClick = function(roomID, pictureName) {
        setTimeout(function() {
            ImagePopupControl.PerformCallback(roomID + "|" + pictureName);
            ImagePopupControl.ShowAtElementByID("MainCallbackPanel_ContentPane");
        }, 500);
    };
    window.closeWidget = function(index) {
        var panel = window["dpw" + index];
        panel.Hide();
        if(!dpw1.IsVisible() && !dpw2.IsVisible() && !dpw3.IsVisible())
            $(".widgets").addClass("hide-panel");
    };
    window.onDataViewEndCallback = function(s, e) {
        $('html, body').animate({
            scrollTop: $(s.GetMainElement()).offset().top
        }, 300);
    };
    window.onInvoiceButtonClick = function(s, e) {
        ReportPopupControl.Show();
    };

    window.HideExportFormatsExceptPdf = function(s, e) {
        ['XLS', 'XLSX', 'Text', 'MHT', 'HTML', 'Image', 'DOCX', 'CSV', 'RTF'].forEach(function (format) { e.HideFormat(DevExpress.Reporting.Viewer.ExportFormatID[format]); });
    }
    window.CustomizeViewerMenuActions = function(s, e) {
        DevExpress.Reporting.Viewer.Settings.EditablePreviewEnabled(false);
        DevExpress.Reporting.Viewer.Settings.SearchAvailable(false);

        var visibleItemsIdSet = [
            DevExpress.Reporting.Viewer.ActionId.ExportTo,
            DevExpress.Reporting.Viewer.ActionId.FullScreen,
            DevExpress.Reporting.Viewer.ActionId.ZoomIn,
            DevExpress.Reporting.Viewer.ActionId.ZoomSelector,
            DevExpress.Reporting.Viewer.ActionId.Print,
            DevExpress.Reporting.Viewer.ActionId.ZoomOut
        ];
        e.Actions.forEach(x => { if(!visibleItemsIdSet.some(i => i == x.id)) { x.visible = false; } });
        var exportAction = e.GetById(DevExpress.Reporting.Viewer.ActionId.ExportTo);
        if(!exportAction)
            return;
        exportAction.imageTemplateName = "dxrd-svg-preview-export-export-to-pdf";
        exportAction.templateName = undefined;
        exportAction.clickAction = function(_args) {
            s.ExportTo('pdf');
        }        
    }
    window.HideDocumentViewerRightPanel = function(s, e) {
        var rightPanel = e.GetById(DevExpress.Reporting.Viewer.PreviewElements.RightPanel);
        if (rightPanel)
            e.Elements.splice(e.Elements.indexOf(rightPanel), 1);
    };
    Date.prototype.addDays = function(days) {
        var dat = new Date(this.valueOf());
        dat.setDate(dat.getDate() + days);
        return dat;
    }
})();