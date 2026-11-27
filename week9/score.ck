BPM tempo;

tempo.tempo(100.0);


// drum files

me.dir() + "/kick.ck" => string kickPath;
me.dir() + "/hat.ck" => string hatPath;


// start drums

Machine.add(kickPath) => int kickID;
Machine.add(hatPath) => int hatID;


// wait four beats

4.0 * tempo.quarterNote => now;


// create MandoPlayer

MandoPlayer m;


// eighth-note pulse

tempo.eighthNote => dur eighth;


// chord progression

["G","D","E","G","D","E","G"] @=> string chords[];

0 => int i;

while(i < chords.cap())
{
    m.roll(chords[i], eighth);
    i++;
}


// short melody / strumming

[67,69,71,74] @=> int melody[];

0 => i;

while(i < melody.cap())
{
    m.strum(melody[i], tempo.quarterNote);
    i++;
}


// final G chord

m.damp(1.0);

m.roll("G", 0.03::second);

2.0::second => now;


// let the strings ring, then damp them

m.damp(0.1);

2.0::second => now;


// stop drums

Machine.remove(kickID);
Machine.remove(hatID);