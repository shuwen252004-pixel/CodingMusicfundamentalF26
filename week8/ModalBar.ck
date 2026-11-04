// ModalBar.ck

ModalBar modal => Gain modalGain => NRev reverb => dac.left;
ModalBar modal2 => Gain modalGain2 => NRev reverb2 => dac.right;

.1 => reverb.mix;
.1 => reverb2.mix;

7 => modal.preset;
7 => modal2.preset;

.9 => modal.strikePosition;
.9 => modal2.strikePosition;

1.0 => modalGain.gain;
1.0 => modalGain2.gain;


// main pattern

for(0 => int j; j < 45; j++)
{
    // first note
    1 => modal.strike;
    1 => modal2.strike;
    300::ms => now;

    // second note
    .7 => modal.strike;
    .75 => modal2.strike;
    300::ms => now;

    // repeated notes
    repeat(6)
    {
        .5 => modal.strike;
        .5 => modal2.strike;
        100::ms => now;
    }
}


// fade out

1.0 => float level;

for(0 => int i; i < 20; i++)
{
    level => modalGain.gain;
    level => modalGain2.gain;

    level - .05 => level;

    200::ms => now;
}

0 => modalGain.gain;
0 => modalGain2.gain;

2::second => now;