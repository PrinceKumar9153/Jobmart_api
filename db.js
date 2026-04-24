const mysql = require('mysql2');

//DEV/LOCAL
module.exports = mysql.createConnection({
    host: '162.241.85.140',
    user: 'codeapzu_jobmartadmin',
    password: 'jobmartadmin',
    database: 'codeapzu_jobmart'
});

//PROD
// module.exports = mysql.createConnection({
//     host: 'localhost',
//     user: 'hashfdjq_',
//     password: '',
//     database: ''
// });
