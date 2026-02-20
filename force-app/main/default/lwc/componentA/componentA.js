import { LightningElement,wire } from 'lwc';
import { publish, MessageContext } from 'lightning/messageService';
import CREATE_CHANNEL from '@salesforce/messageChannel/CreateMessaginChannel1__c';




export default class ComponentA extends LightningElement {

    mess = '';

    @wire(MessageContext)
    messageContext;   // ✅ MUST assign to property

    handleChange(event) {
        this.mess = event.target.value;
    }

    sendMessage() {

        const payload = {
            messageText: this.mess   // must match message channel field
        };

        publish(this.messageContext, CREATE_CHANNEL, payload);
    }
}
