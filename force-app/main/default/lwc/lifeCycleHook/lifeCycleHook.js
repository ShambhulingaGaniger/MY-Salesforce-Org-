import { LightningElement } from 'lwc';

export default class LifeCycleHook extends LightningElement {
    constructor() {
        super();
        console.log('Child component constructor called');
    }
    connectedCallback() {
        console.log('Child component connectedCallback called');
        
        
}
    renderedCallback(){
        console.log('Child component renderedCallback called');
    }
    errorCallback(stack, error) 
        {
            console.log('Child component errorcallback called');
        }
    
}
