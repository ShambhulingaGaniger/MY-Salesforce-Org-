import { LightningElement,wire,api } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
const FIELDS = [ 'Account.Name','Account.Industry','Account.Phone' ];
export default class LightningDataServer extends LightningElement {
    @api recordId;
    isEdited=false;
    @wire(getRecord,{recordId:'$recordId',fields:FIELDS})
    account;

    handleEdit(){
        this.isEdited=true;
    }
    handleCancel()
    {
      this.isEdited=false;   
    }
    handleSave(){
        this.isEdited=false;
        this.dispatchEvent(
            new ShowToastEvent({
                title: "Success",
                message: "Account updated successfully!",
                variant: "success"
            })
        );
    }
}