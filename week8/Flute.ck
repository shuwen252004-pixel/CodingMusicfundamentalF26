// Flute.ck

Flute flute => Gain fluteGain => JCRev rev => dac;

fluteGain => Delay d => d => rev;

0.25 => fluteGain.gain;

0.1 => rev.mix;

0.8::second => d.max => d.delay;

0.15 => d.gain;

[67,70,72,70,67,65,63,60] @=> int melody[];

[67,70,75,72,70,67,65,63] @=> int melody2[];

[72,70,67,65,63,60] @=> int ending[];

for(0 => int section; section < 6; section++)
{
    for(0 => int i; i < melody.cap(); i++)
    {
        Std.mtof(melody[i]) => flute.freq;
        
        0.3 => flute.noteOn;
        
        500::ms => now;
        
        1 => flute.noteOff;
        
        200::ms => now;
    }
}

for(0 => int section; section < 3; section++)
{
    for(0 => int i; i < melody2.cap(); i++)
    {
        Std.mtof(melody2[i]) => flute.freq;
        
        0.3 => flute.noteOn;
        
        550::ms => now;
        
        1 => flute.noteOff;
        
        300::ms => now;
    }
}

for(0 => int i; i < ending.cap(); i++)
{
    Std.mtof(ending[i]) => flute.freq;
    
    0.25 => flute.noteOn;
    
    600::ms => now;
    
    1 => flute.noteOff;
    
    1000::ms => now;
}

1.0 => float level;

for(0 => int i; i < 20; i++)
{
    level => fluteGain.gain;
    
    level - .05 => level;
    
    200::ms => now;
}

0 => fluteGain.gain;