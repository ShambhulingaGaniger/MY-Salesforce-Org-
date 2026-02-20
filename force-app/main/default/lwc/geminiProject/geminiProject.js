import { LightningElement, track } from 'lwc';
import getGeminiResponse from '@salesforce/apex/GeminiService.getGeminiResponse';

export default class GeminiProject extends LightningElement {

    @track messages = [];
    userInput = '';
    messageId = 0;
    isLoading = false;

    handleChange(event) {
        this.userInput = event.target.value;
    }

    handleKeyPress(event) {
        if (event.key === 'Enter') {
            this.sendMessage();
        }
    }

    async sendMessage() {

        if (!this.userInput.trim()) return;

        const question = this.userInput;

        // Add user message
        this.messages = [
            ...this.messages,
            {
                id: this.messageId++,
                text: question,
                cssClass: 'user'
            }
        ];

        this.userInput = '';
        this.scrollToBottom();
        this.isLoading = true;

        try {
            const response = await getGeminiResponse({ userMessage: question });

            this.messages = [
                ...this.messages,
                {
                    id: this.messageId++,
                    text: response,
                    cssClass: 'bot'
                }
            ];

        } catch (error) {
            console.error(error);
        }

        this.isLoading = false;
        this.scrollToBottom();
    }

    scrollToBottom() {
        setTimeout(() => {
            const container = this.template.querySelector('.chat-body');
            if (container) {
                container.scrollTop = container.scrollHeight;
            }
        }, 100);
    }
}
