import { LightningElement } from 'lwc';

export default class SecondComponent extends LightningElement {
    name = '';
    age = '';
    isSubmitted = false;

    handleNameChange(event) {
        this.name = event.target.value;
    }

    handleAgeChange(event) {
        this.age = event.target.value;
    }

    handleSubmit() {
        this.isSubmitted = true;
        console.log('Name:', this.name);
        console.log('Age:', this.age);
    }
}