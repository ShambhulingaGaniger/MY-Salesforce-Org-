import { LightningElement } from 'lwc';

export default class ErrorDemoChildComponent extends LightningElement {
    constructor() {
        // super();
        console.log('Child component constructor called');
    }
    connectedCallback() {
        console.log('Child component connectedCallback called');
    }
    renderedCallback(){
        console.log('Child component renderedCallback called');
    }
    disconnectedCallback() {
        console.log('Child component disconnectedCallback called');
    }
    
}