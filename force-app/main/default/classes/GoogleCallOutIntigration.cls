public with sharing class GoogleCallOutIntigration {

    /**public static void getData()
    {
        String apiKey = 'AIzaSyC3FC2LfMrDouH6X2QZygeV9KsTiNXxNLs';
        String channelId = 'UC_x5XG1OV2P6uZZ5FSM9Ttw';
        Http http=new Http();
        HTTPRequest  request=new HTTPRequest();
        request.setEndpoint('https://www.googleapis.com/youtube/v3/channels'
            + '?part=snippet,statistics'
            + '&id=' + channelId
            + '&key=' + apiKey
        );
        request.setMethod('GET');
        HTTPResponse respond=http.send(request);
        if(respond.getStatusCode()==200)
        {
            system.debug(respond.getBody());
        }
    }**/

    public static void testBasicAuth() {

        String username = 'user';
        String password = 'pass';

        // Combine username and password
        String combined = username + ':' + password;

        // Encode in Base64
        String encoded = EncodingUtil.base64Encode(
            Blob.valueOf(combined)
        );

        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://httpbin.org/basic-auth/user/pass');
        req.setMethod('GET');

        // Set Authorization header
        req.setHeader('Authorization', 'Basic ' + encoded);

        Http http = new Http();
        HttpResponse res = http.send(req);

        System.debug('Status Code: ' + res.getStatusCode());
        System.debug('Response: ' + res.getBody());
    }


}