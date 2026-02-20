import { LightningElement,track} from 'lwc';

export default class TrackDecoraterUse extends LightningElement {
    //primitive data type 
    lastname="";
    firstname="";
    studentData={};
    @track studentDataTrack={};
   handleFname(event)
    {
        console.log('call from handleFname method');
        // this.firstname=event.target.value;
        // this.studentData.firstname=event.target.value;
        this.studentDataTrack.firstname=event.target.value;
    }
    handleLname(event)
    {
        console.log('call from handleLname method');
        // this.lastname=event.target.value;
        // this.studentData.lastname=event.target.value;
        this.studentDataTrack.lastname=event.target.value;
        
    }

}