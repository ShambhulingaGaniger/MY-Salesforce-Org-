import { LightningElement,wire } from 'lwc';
import highrevenue from '@salesforce/apex/accountRecordList.getAccountList'
export default class HighRevenueAccount extends LightningElement {
    data=[];
    error;
    columns = [
        { label: 'Account Name', fieldName: 'Name' },
        { label: 'Annual Revenue', fieldName: 'AnnualRevenue', type: 'currency' }
    ];
    @wire(highrevenue) 
    accountHandler(response)//({error,data})
    {
       if(response.data)//(data,error is undefined)
       {
          this.data=response.data;
       }
       else if(response.error)//(error,data is undefined)
       {
            console.error(response.error);
       }

       }
       // or const {data,error}=response
    
}