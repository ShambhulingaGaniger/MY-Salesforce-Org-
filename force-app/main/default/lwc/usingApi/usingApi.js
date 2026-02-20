import { LightningElement,api } from 'lwc';

export default class UsingApi extends LightningElement {
    @api childone;
    @api childtwo;
}