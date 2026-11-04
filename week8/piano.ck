// Piano.ck

Rhodey piano[4];

Gain leftGain => dac.left;
Gain rightGain => dac.right;

piano[0] => leftGain;
piano[1] => leftGain;

piano[2] => rightGain;
piano[3] => rightGain;

[ [53,57,60,64], [51,55,60,63] ] @=> int chordz[][];

1.0 => leftGain.gain;
1.0 => rightGain.gain;

for(0 => int j; j < 25; j++)
{
    for(0 => int i; i < 4; i++)
    {
        Std.mtof(chordz[0][i]) => piano[i].freq;
        Math.random2f(0.2,.5) => piano[i].noteOn;
    }

    1.0::second => now;

    for(0 => int i; i < 4; i++)
    {
        Std.mtof(chordz[1][i]) => piano[i].freq;
        Math.random2f(0.2,.5) => piano[i].noteOn;
    }

    1.4::second => now;
}

1.0 => float level;

for(0 => int i; i < 20; i++)
{
    level => leftGain.gain;
    level => rightGain.gain;

    level - .05 => level;

    200::ms => now;
}

0 => leftGain.gain;
0 => rightGain.gain;