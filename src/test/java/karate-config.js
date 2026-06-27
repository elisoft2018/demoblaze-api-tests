function fn() {
    var config = {

        baseUrl: 'https://api.demoblaze.com'
    };
    karate.configure('connectTimeout', 5000);
    karate.configure('readTimeout', 5000);

    return config;
}