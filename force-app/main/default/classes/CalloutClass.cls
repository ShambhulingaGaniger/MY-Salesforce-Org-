public with sharing class CalloutClass {

    public static void getGitHubinfo(String userName) {

        Http http = new Http();
        HttpRequest request = new HttpRequest();

        request.setEndpoint('https://api.github.com/users/' + userName);
        request.setMethod('GET');

        HttpResponse response = http.send(request);

        if (response.getStatusCode() == 200) {
            System.debug(response.getBody());
        } else {
            System.debug('Error: ' + response.getStatus());
        }
    }
}