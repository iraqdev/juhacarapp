
const {Pool} = require("pg");

const credentials = {
  user: 'juhacaradmin', // Replace with your PostgreSQL username
  host: '204.48.24.237',
  database: 'juhacaradmin', // Replace with your database name
  password: 'm31t9Ba6i04ox58V', // Replace with your PostgreSQL password
  port: 5432,
  ssl: { rejectUnauthorized: false },
  max: 20,
  connectionTimeoutMillis : 0,
  idleTimeoutMillis: 0
};
const poolcon = new Pool(credentials)

//module.exports = poolcon;
module.exports = {
  query: (text, params) => poolcon.query(text, params),
}
