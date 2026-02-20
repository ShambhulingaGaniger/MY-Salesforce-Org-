import { LightningElement } from 'lwc';
import getAccountList from '@salesforce/apex/accountRecordList2.getAccountList';
export default class UsingImperative extends LightningElement {
    data=[];
    error;
    count;
    columns=[
        {label:'Name',fieldName:'Name'},
        {label:'Annual Revenue',fieldName:'AnnualRevenue'}
    ];
    handleInputChange(event)
    {
        this.count=event.target.value;
    }
    handleButtonClick()
    {
        getAccountList({countValue:this.count})
        .then(result=>{
            this.data=result;
            this.error=undefined;
        })
        .catch(error=>{
            this.error=error;
        })

    }
}