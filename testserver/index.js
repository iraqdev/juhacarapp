const app = require("express")();
const poolcon = require("./databaseconfig/configdb");

app.get("/employees", async (req, res) => {
    const fromDate = new Date();

    //return all rows
    const results = await poolcon.query("select * FROM cars")
    console.table(results.rows)
    console.log(new Date())
    const toDate = new Date();
    const elapsed = toDate.getTime() - fromDate.getTime();

    //send it to the wire
    res.send({"rows": results.rows, "elapsed": elapsed, "method": "poolcon"})
})

app.listen(2015, () => console.log("Listening on port 2015"))