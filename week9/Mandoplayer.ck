public class MandoPlayer
{
    Mandolin m[4];
    
    m[0] => JCRev rev => Gain master => dac;
    m[1] => rev;
    m[2] => rev;
    m[3] => rev;
    
    0.02 => rev.mix;
    0.4 => master.gain;
    
    
    fun void freqs(float gStr, float aStr, float dStr, float eStr)
    {
        m[0].freq(gStr);
        m[1].freq(aStr);
        m[2].freq(dStr);
        m[3].freq(eStr);
    }
    
    
    fun void notes(int gNote, int aNote, int dNote, int eNote)
    {
        m[0].freq(Std.mtof(gNote));
        m[1].freq(Std.mtof(aNote));
        m[2].freq(Std.mtof(dNote));
        m[3].freq(Std.mtof(eNote));
    }
    
    
    fun void damp(float amount)
    {
        for(0 => int i; i < 4; i++)
        {
            amount => m[i].stringDamping;
        }
    }
    
    
    fun void chord(string which)
    {
        if(which == "G")
        {
            this.notes(55,62,71,70);
        }
        
        if(which == "D")
        {
            this.notes(55,64,72,79);
        }
        
        if(which == "E")
        {
            this.notes(57,62,69,78);
        }
    }
    
    
    fun void roll(string chordName, dur rate)
    {
        this.chord(chordName);
        
        for(0 => int i; i < 4; i++)
        {
            1 => m[i].noteOn;
            rate => now;
        }
    }
    
    
    fun void strum(int note, dur howlong)
    {
        int whichString;
        
        if(note < 62)
        {
            0 => whichString;
        }
        else if(note < 69)
        {
            1 => whichString;
        }
        else if(note < 76)
        {
            2 => whichString;
        }
        else
        {
            3 => whichString;
        }
        
        now + howlong => time stop;
        
        Std.mtof(note) => m[whichString].freq;
        
        while(now < stop)
        {
            Std.rand2f(0.5,1.0) => m[whichString].noteOn;
            Std.rand2f(0.06,0.09)::second => now;
        }
    }
}