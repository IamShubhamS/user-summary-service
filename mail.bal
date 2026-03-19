import ballerina/http;

type User record {|
    int id;
    string name;
    string email;
|};

type Post record {|
    int userId;
    int id;
    string title;
    string body;
|};

type UserSummary record {|
    int id;
    string name;
    string email;
    int postCount;
|};

http:Client apiClient = check new ("https://jsonplaceholder.typicode.com");

service / on new http:Listener(8080) {

    resource function get user_summary/[int userId]() returns UserSummary|error {
        User user = check apiClient->/users/[userId];
        Post[] posts = check apiClient->/posts(userId = userId);

        return {
            id: user.id,
            name: user.name,
            email: user.email,
            postCount: posts.length()
        };
    }
}
