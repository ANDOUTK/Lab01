codeunit 70100 "Import From Elpalin"
{


    trigger OnRun()
    var
        Client: HttpClient;
        Response: HttpResponseMessage;
        Content: Text;
        jarray: JsonArray;
        jval: JsonValue;
        jsonObject: JsonObject;
        jsontoken: JsonToken;
        PostRec: Record "Post Buffer";
        APIUrl: Text;
        ItemCount: Integer;
        i: Integer;
    begin
        APIUrl := 'https://jsonplaceholder.typicode.com/posts';

        if not Client.Get(APIUrl, Response) then
            Error('Error fetching API.');

        if Response.IsSuccessStatusCode() then begin
            Response.Content.ReadAs(Content);

            if not jarray.ReadFrom(Content) then
                Error('Invalid JSON data received.');

            ItemCount := 0;

            for i := 0 to jarray.Count() - 1 do begin


                if jarray.Get(i, jsontoken) then
                    if jsontoken.IsObject() then begin
                        jsonObject := jsontoken.AsObject();
                        if (jsonObject.Get('userId', jsontoken)) then
                            PostRec."User Id" := jsontoken.AsValue().AsText();

                        if (jsonObject.Get('id', jsontoken)) then
                            PostRec."Post Id" := jsontoken.AsValue().AsText();

                        if (jsonObject.Get('title', jsontoken)) then
                            PostRec.Title := jsontoken.AsValue().AsText();

                        if (jsonObject.Get('body', jsontoken)) then
                            PostRec.Body := jsontoken.AsValue().AsText();
                        PostRec.Insert(true);
                    end;

            end;
            Message('%1 rows imported successfully.', ItemCount);
        end else
            Error('API call failed with status: %1', Response.HttpStatusCode());
    end;

}