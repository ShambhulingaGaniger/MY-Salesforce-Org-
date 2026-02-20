public with sharing class GitHubIntegration {

    public static void createRepo() {

        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:GitHub/user/repos');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');

        String body = '{"name":"SalesforceRepoTest","private":false}';
        req.setBody(body);

        Http http = new Http();
        HttpResponse res = http.send(req);

        System.debug('Status Code: ' + res.getStatusCode());
        System.debug('Response: ' + res.getBody());
    }
}