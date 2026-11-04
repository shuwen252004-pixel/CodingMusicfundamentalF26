// Score.ck

me.dir() + "/ModalBar.ck" => string modalPath;
me.dir() + "/Piano.ck" => string pianoPath;
me.dir() + "/Shakers.ck" => string shakersPath;
me.dir() + "/Flute.ck" => string flutePath;


// start ModalBar

Machine.add(modalPath);


// start Shakers

Machine.add(shakersPath);


// wait 10 seconds

10::second => now;


// start Piano

Machine.add(pianoPath);


// start Flute

Machine.add(flutePath);


// let the piece finish

68::second => now;