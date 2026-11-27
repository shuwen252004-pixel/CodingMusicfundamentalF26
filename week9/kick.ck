SndBuf kick => dac;

me.dir() + "/audio/kick_04.wav" => kick.read;

<<< "Kick samples:", kick.samples() >>>;
<<< "Kick gain:", kick.gain() >>>;

BPM tempo;

<<< "Quarter:", tempo.quarterNote / second >>>;
<<< "Eighth:", tempo.eighthNote / second >>>;

while(true)
{
    tempo.quarterNote => dur quarter;
    
    for(0 => int beat; beat < 4; beat++)
    {
        0 => kick.pos;
        quarter => now;
    }
}