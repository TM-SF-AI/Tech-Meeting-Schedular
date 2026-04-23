global class ZoomApiActionMock implements HttpCalloutMock {
    global HTTPResponse respond(HTTPRequest req) {
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        // Request
        res.setBody('{'+
                    '"id": "KdYKjnimT4KPd8FFgQt9FQ",'+
                    '"first_name": "Jane",'+
                    '"last_name": "Dev",'+
                    '"email": "jane.dev@email.com",'+
                    '"type": 2,'+
                    '"role_name": "Owner",'+
                    '"pmi": 1234567890,'+
                    '"use_pmi": false,'+
                    '"vanity_url": "https://janedevinc.zoom.us/my/janedev",'+
                    '"personal_meeting_url": "https://janedevinc.zoom.us/j/1234567890",'+
                    '"timezone": "America/Denver",'+
                    '"verified": 1,'+
                    '"dept": "",'+
                    '"created_at": "2019-04-05T15:24:32Z",'+
                    '"last_login_time": "2019-12-16T18:02:48Z",'+
                    '"last_client_version": "4.6.12611.1124(mac)",'+
                    '"pic_url": "https://janedev.zoom.us/p/KdYKjnimFR5Td8KKdQt9FQ/19f6430f-ca72-4154-8998-ede6be4542c7-837",'+
                    '"host_key": "533895",'+
                    '"jid": "kdykjnimt4kpd8kkdqt9fq@xmpp.zoom.us",'+
                    '"group_ids": [],'+
                    '"im_group_ids": ['+
                    '"3NXCD9VFTCOUH8LD-QciGw"'+
                    '],'+
                    '"account_id": "gVcjZnYYRLDbb_MfgHuaxg",'+
                    '"language": "en-US",'+
                    '"phone_country": "US",'+
                    '"phone_number": "+1 1234567891",'+
                    '"status": "active"'+
                    '}');
        res.setStatusCode(401);
        return res;
    }
}
/*
'{'+
'"access_token": "eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiI8S0lEPiJ9.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiI8Q2xpZW50X0lEPiIsImNvZGUiOiI8Q29kZT4iLCJpc3MiOiJ1cm46em9vbTpjb25uZWN0OmNsaWVudGlkOjxDbGllbnRfSUQ-IiwiYXV0aGVudGljYXRpb25JZCI6IjxBdXRoZW50aWNhdGlvbl9JRD4iLCJ1c2VySWQiOiI8VXNlcl9JRD4iLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoiPEFjY291bnRfSUQ-IiwibmJmIjoxNTgwMTQ2OTkzLCJleHAiOjE1ODAxNTA1OTMsInRva2VuVHlwZSI6ImFjY2Vzc190b2tlbiIsImlhdCI6MTU4MDE0Njk5MywianRpIjoiPEpUST4iLCJ0b2xlcmFuY2VJZCI6MjV9.F9o_w7_lde4Jlmk_yspIlDc-6QGmVrCbe_6El-xrZehnMx7qyoZPUzyuNAKUKcHfbdZa6Q4QBSvpd6eIFXvjHw",'+
'"token_type": "bearer",'+
'"refresh_token": "eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiI8S0lEPiJ9.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiI8Q2xpZW50X0lEPiIsImNvZGUiOiI8Q29kZT4iLCJpc3MiOiJ1cm46em9vbTpjb25uZWN0OmNsaWVudGlkOjxDbGllbnRfSUQ-IiwiYXV0aGVudGljYXRpb25JZCI6IjxBdXRoZW50aWNhdGlvbl9JRD4iLCJ1c2VySWQiOiI8VXNlcl9JRD4iLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoiPEFjY291bnRfSUQ-IiwibmJmIjoxNTgwMTQ2OTkzLCJleHAiOjIwNTMxODY5OTMsInRva2VuVHlwZSI6InJlZnJlc2hfdG9rZW4iLCJpYXQiOjE1ODAxNDY5OTMsImp0aSI6IjxKVEk-IiwidG9sZXJhbmNlSWQiOjI1fQ.Xcn_1i_tE6n-wy6_-3JZArIEbiP4AS3paSD0hzb0OZwvYSf-iebQBr0Nucupe57HUDB5NfR9VuyvQ3b74qZAfA",'+
'"expires_in": 3599,'+
'"scope": "user:read:admin"'+
'}'

=================
'{'+
'"client_id": "qwer1234",'+
'"client_secret": "asdf5678",'+
'"code": "zxcv90",'+
'"redirect_uri": "https://example.com/redirect",'+
'"grant_type": "authorization_code"'+
'}'
*/