// Shakers.ck

Shakers shak => Gain shakGain => dac;

17 => shak.preset;

1.0 => shakGain.gain;

for(0 => int i; i < 55; i++)
{
    Math.random2f(0.0,128.0) => shak.objects;
    Math.random2f(0.0,1.0) => shak.decay;
    1.0 => shak.energy;

    1.0::second => now;
}

1.0 => float level;

for(0 => int i; i < 20; i++)
{
    level => shakGain.gain;
    level - .05 => level;
    200::ms => now;
}

0 => shakGain.gain;