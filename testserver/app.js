


const { Client } = require("pg");


const credentials = {
  user: 'juhacaradmin', // Replace with your PostgreSQL username
  host: '204.48.24.237',
  database: 'juhacaradmin', // Replace with your database name
  password: 'm31t9Ba6i04ox58V', // Replace with your PostgreSQL password
  port: 5432,
  ssl: { rejectUnauthorized: false }
};
const client = new Client(credentials);

client.connect((err) => {
  if (err) {
    console.error(err);
    process.exit(1);
  }

//  const query = "SELECT * FROM cars";
const query = "SELECT  * FROM cars  WHERE  SIMILARITY(brand,    'توتا بيام'  ) > 0.1 "
//const query = `
//SELECT brand,
//CASE
//  WHEN year < 1970 THEN 'Low year product'
//  WHEN year > 1975 THEN 'High year product'
//ELSE
//  'Normal product'
//END
//FROM cars;
//`
//AS "year category"


  client.query(query, (err, result) => {
    if (err) {
      console.error(err);
      process.exit(1);
    }

    console.log(result.rows);

    client.end();
  });
});


