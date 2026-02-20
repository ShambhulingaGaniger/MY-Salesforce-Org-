import { LightningElement, wire } from 'lwc';
import { subscribe, MessageContext } from 'lightning/messageService';
import CREATE_CHANNEL from '@salesforce/messageChannel/CreateMessaginChannel1__c';

export default class ComponentB extends LightningElement {

    receivedMessage = '';
    subscription = null;

    // Required for LMS
    @wire(MessageContext)
    messageContext;

    connectedCallback() {
        this.subscribeToMessageChannel();
    }

    subscribeToMessageChannel() {
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                CREATE_CHANNEL,
                (message) => this.handleMessage(message)
            );
        }
    }

    handleMessage(message) {
        // Field name must match XML
        this.receivedMessage = message.messageText;
    }
}
