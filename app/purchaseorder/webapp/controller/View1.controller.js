sap.ui.define([
    "sap/ui/core/mvc/Controller"
], (Controller) => {
    "use strict";

    return Controller.extend("purchaseorder.controller.View1", {

        onInit() {
        },

        hideAllpanels() {
            this.byId("_IDGenPanel").setVisible(false);
            this.byId("_IDGenPanel2").setVisible(false);
            this.byId("_IDGenApprovalPanel").setVisible(false);
            this.byId("_IDGenPurchasePanel").setVisible(false);
        },

        TabonHeader: function (oEvent) {

            var sKey = oEvent.getParameter("key");

            this.hideAllpanels();

            switch (sKey) {
                case "vendors":
                    this.byId("_IDGenPanel").setVisible(true);
                    break;

                case "purchaseOrder":
                    this.byId("_IDGenPanel2").setVisible(true);
                    break;

                case "purchaseOrderItem":
                    this.byId("_IDGenPurchasePanel").setVisible(true);
                    break;

                case "Approval":
                    this.byId("_IDGenApprovalPanel").setVisible(true);
                    break;

                default:
                    console.log("unknown should be selected");
            }
        }
    });
});