import bcrypt from 'bcrypt';

const password = 'admin123';

const run = async () => {
  const hash = await bcrypt.hash(password, 10);
  console.log('Hash:', hash);

  const valid = await bcrypt.compare('admin123', hash);
  console.log('Cocok?', valid);
};

run();
