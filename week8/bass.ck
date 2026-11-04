// ModalBar.ck

ModalBar bellL => Delay delayL => NRev reverbL => dac.left;
ModalBar bellR => Delay delayR => NRev reverbR => dac.right;

0.2::second => delayL.max => delayL.delay;
0.2::second => delayR.max => delayR.delay;

0.35 => delayL.gain;
0.35 => delayR.gain;

0.15 => reverbL.mix;
0.15 => reverbR.mix;

7 => bellL.preset;
3 => bellR.preset;

0.9 => bellL.strikePosition => bellR.strikePosition;

[60,63,65,67,70,72,75] @=> int scale[];

while (true)
{
    Math.random2(0,scale.cap()-1) => int note;
    
    Std.mtof(scale[note]) => bellL.freq;
    0.8 => bellL.strike;
    
    250::ms => now;
    
    Std.mtof(scale[note] + 12) => bellR.freq;
    0.55 => bellR.strike;
    
    350::ms => now;
}