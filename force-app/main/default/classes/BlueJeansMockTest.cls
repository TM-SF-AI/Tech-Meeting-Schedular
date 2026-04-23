global class BlueJeansMockTest implements HttpCalloutMock {
    global HTTPResponse respond(HTTPRequest req) {
        // Create a fake response
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setStatusCode(200);
        res.setBody('{'+
                    '"access_token": "access_token",'+
                    '"refresh_token": "refresh_token",'+
                    '"scope": {'+
                    '"partitionName": "partitionName",'+
                    '"partition": {'+
                    '"name": "name",'+
                    '"id": 1'+
                    '},'+
                    '"user": 6'+
                    '},'+
                    '"expires_in": 0}');
        return res;
    }
}