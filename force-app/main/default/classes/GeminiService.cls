public with sharing class GeminiService {

    @AuraEnabled
    public static String getGeminiResponse(String userMessage) {

        if(String.isBlank(userMessage)) {
            return 'Message cannot be empty.';
        }

        try {

            Http http = new Http();
            HttpRequest req = new HttpRequest();

            // Named Credential (NO API KEY HERE)
            req.setEndpoint('callout:GeminiProject/v1/models/gemini-2.5-flash-lite:generateContent');
            req.setMethod('POST');
            req.setHeader('Content-Type', 'application/json');

            // Build Request Body
            Map<String, Object> requestBody = new Map<String, Object>{
                'contents' => new List<Object>{
                    new Map<String, Object>{
                        'parts' => new List<Object>{
                            new Map<String, Object>{
                                'text' => userMessage
                            }
                        }
                    }
                }
            };

            req.setBody(JSON.serialize(requestBody));

            HttpResponse res = http.send(req);

            // Success
            if(res.getStatusCode() == 200) {

                Map<String, Object> result =
                    (Map<String, Object>) JSON.deserializeUntyped(res.getBody());

                if(result.containsKey('candidates')) {

                    List<Object> candidates =
                        (List<Object>) result.get('candidates');

                    if(!candidates.isEmpty()) {

                        Map<String, Object> firstCandidate =
                            (Map<String, Object>) candidates[0];

                        Map<String, Object> content =
                            (Map<String, Object>) firstCandidate.get('content');

                        List<Object> parts =
                            (List<Object>) content.get('parts');

                        if(!parts.isEmpty()) {

                            Map<String, Object> textPart =
                                (Map<String, Object>) parts[0];

                            return (String) textPart.get('text');
                        }
                    }
                }

                return 'No response from Gemini.';

            } else {

                System.debug('Gemini Error: ' + res.getBody());
                return 'Error: ' + res.getStatus() + ' - ' + res.getBody();
            }

        } catch (Exception e) {

            System.debug('Exception: ' + e.getMessage());
            return 'System Error: ' + e.getMessage();
        }
    }
}