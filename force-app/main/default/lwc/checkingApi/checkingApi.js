import { LightningElement } from 'lwc';

export default class CheckingApi extends LightningElement {
    handleClick(event)
    {
        this.template.querySelector('c-using-api').childtwo = event.target.value;
    }
}