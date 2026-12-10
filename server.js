import express from 'express';
import db from './db.js';

const app = express();
const port = process.env.PORT;
app.use(express.json());

app.get('/api/test', (req, res) => {
  res.json({ melding: 'Server svarer' });
});

app.get('/api/rooms', async (req, res) => {
  try {
    const [rows] = await db.execute('SELECT * FROM rooms ORDER BY name');
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Noe gikk galt med databasen' });
  }
});
app.post('/api/rooms', async (req, res) => {
    try {
      const name = req.body.name;
      const location = req.body.location;
      const frequencyDays = Number(req.body.frequency_days);
  
      if (!name || !location || !Number.isInteger(frequencyDays) || frequencyDays < 1) {
        return res.status(400).json({
          error: 'Navn og plassering må fylles ut, og frekvens må være et helt tall på minst 1'
        });
      }
  
      const [result] = await db.execute(
        'INSERT INTO rooms (name, location, frequency_days) VALUES (?, ?, ?)',
        [name, location, frequencyDays]
      );
      res.status(201).json({
        id: result.insertId,
        name: name,
        location: location,
        frequency_days: frequencyDays
      });
    } catch (error) {
      console.error(error);
      res.status(500).json({ error: 'Noe gikk galt med databasen' });
    }
  });

app.listen(port, (error) => {
  if (error) {
    console.error('Klarte ikke starte server:', error.message);
    process.exit(1);
  }
  console.log(`Server kjører på http://localhost:${port}`);
});