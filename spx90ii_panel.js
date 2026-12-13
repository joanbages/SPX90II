// =====================================================================
//  spx90ii_panel.js  -  front panel of the Yamaha SPX90 II for [jsui] (Max 8)
//  Yamaha SPX90 II emulation for Max 8 - Joan Bages i Rubi - v1.0 - 2026 (30 programs + 9 EXTRA, 91-99)
//  Programmed with Claude Code (Anthropic) under the direction of the composer; code reviews with ChatGPT Codex (OpenAI)
//
//  Layout follows the "Panel Layout" of the SPX90 II service manual.
//  Keys work as described in the owner's manual:
//   MEMORY ^v  chooses a memory (the number blinks)  RECALL  loads it
//   PARAMETER  goes to the next parameter            DATA ^v changes the value
//   BALANCE    BALANCE -> OUT LVL                    STORE   saves (31-90; 1-30 and 91-99 are read-only)
//   UTILITY    EDIT TITLE -> MIDI CONTROL -> MIDI PGM CHANGE -> F.SW MEMORY RCL -> normal
//   BYPASS     effect out                            POWER   switches the audio on / off
//   Click on the MEMORY/TRIGGER jack = press the footswitch (next memory)
//   Click on the BYPASS jack = bypass footswitch
//  Input messages: level <f>, foot, footprev, pgm <n> <channel>, mem <n>, bypassfoot, bank <file>, reload, note <n> <vel>, frzstate <n>
//  Presets (PRESETS window, added after v1.0): psave, pover, pgo <n>, pnext, pprev, pdel, pclear, pup, pdown, pfoot <0/1>, pinfo
//  Outlet 1: parameters for gen~ (algo, rt, ...);  outlet 2: power 0/1 (the patch mutes only this rack, it does not stop the DSP)
// =====================================================================
autowatch = 1;
inlets = 1;
outlets = 2;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var W0 = 1450, H0 = 125;
var FILE = "spx90ii-memories.txt";
var bootMem = 1;

// ---------------- algorithms and parameters ----------------
var HPF_LIST = [0, 32, 40, 50, 63, 80, 100, 125, 160, 200, 250, 315, 400, 500, 630, 800, 1000];
var LPF_LIST = [1000, 1250, 1600, 2000, 2500, 3200, 4000, 5000, 6300, 8000, 10000, 11000, 0];
function P(k, lab, min, max, step, fmt) { return { k: k, lab: lab, min: min, max: max, step: step, fmt: fmt }; }
function PL(k, lab, list) { return { k: k, lab: lab, list: list, fmt: "hz" }; }
var NOTE_N = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
var BKEY = [0]; for (var nk = 36; nk <= 96; nk++) BKEY.push(nk);
var ALG = [];
ALG[0] = { name: "THRU", params: [] };
ALG[1] = { name: "REV 1 HALL", params: [P("rt", "REV TIME", 0.3, 99, 0.1, "s"), P("high", "HIGH", 0.1, 1, 0.1, "f1"),
    P("pd", "DELAY", 0.1, 1000, 0.1, "ms"), PL("hpf", "HPF", HPF_LIST), PL("lpf", "LPF", LPF_LIST)] };
ALG[2] = { name: "PITCH CHANGE B", params: [P("p1", "1 PITCH", -12, 12, 1, "sg"), P("f1", "1 FINE", -100, 100, 1, "sg"),
    P("d1", "1 DLY", 0.1, 1800, 0.1, "ms"), P("p2", "2 PITCH", -12, 12, 1, "sg"), P("f2", "2 FINE", -100, 100, 1, "sg"),
    P("d2", "2 DLY", 0.1, 1800, 0.1, "ms")] };
ALG[3] = { name: "PITCH CHANGE C", params: [P("p1", "L PITCH", -12, 12, 1, "sg"), P("f1", "L FINE", -100, 100, 1, "sg"),
    P("d1", "L DLY", 0.1, 900, 0.1, "ms"), P("p2", "R PITCH", -12, 12, 1, "sg"), P("f2", "R FINE", -100, 100, 1, "sg"),
    P("d2", "R DLY", 0.1, 900, 0.1, "ms")] };
ALG[4] = { name: "CHORUS", params: [P("cfreq", "MOD.FRQ", 0.1, 40, 0.1, "hz1"), P("dm", "DM DEPTH", 0, 100, 1, "pc"),
    P("am", "AM DEPTH", 0, 100, 1, "pc")] };
ALG[5] = { name: "SYMPHONIC", params: [P("sfreq", "MOD.FRQ", 0.1, 40, 0.1, "hz1"), P("sdepth", "MOD.DEPTH", 0, 100, 1, "pc")] };
ALG[6] = { name: "DELAY L,R", params: [P("ldly", "Lch DLY", 0.1, 2000, 0.1, "ms"), P("lfb", "Lch F.B", -99, 99, 1, "pcs"),
    P("rdly", "Rch DLY", 0.1, 2000, 0.1, "ms"), P("rfb", "Rch F.B", -99, 99, 1, "pcs"), P("fbhigh", "HIGH", 0.1, 1, 0.1, "f1")] };
ALG[7] = { name: "STEREO ECHO", params: [P("ldly", "Lch DLY", 0.1, 1000, 0.1, "ms"), P("lfb", "Lch F.B", -99, 99, 1, "pcs"),
    P("rdly", "Rch DLY", 0.1, 1000, 0.1, "ms"), P("rfb", "Rch F.B", -99, 99, 1, "pcs"), P("fbhigh", "HIGH", 0.1, 1, 0.1, "f1")] };
ALG[8] = { name: "STEREO FLANGE", params: [P("fmfrq", "MOD.FRQ", 0.1, 40, 0.1, "hz1"), P("fmdep", "MOD.DEPTH", 0, 100, 1, "pc"),
    P("fmdly", "MOD.DLY", 0.1, 100, 0.1, "ms"), P("ffb", "F.B.GAIN", 0, 99, 1, "pc")] };
ALG[9] = { name: "STEREO PHASING", params: [P("phfrq", "MOD.FRQ", 0.1, 40, 0.1, "hz1"), P("phdep", "MOD.DEPTH", 0, 100, 1, "pc"),
    P("phdly", "MOD.DLY", 0.1, 8, 0.1, "ms")] };
ALG[10] = { name: "TREMOLO", params: [P("tfrq", "MOD.FRQ", 0.1, 40, 0.1, "hz1"), P("tdep", "MOD.DEPTH", 0, 100, 1, "pc")] };
ALG[11] = { name: "PITCH CHANGE A", params: [P("p1", "PITCH", -12, 12, 1, "sg"), P("f1", "FINE", -100, 100, 1, "sg"),
    P("d1", "DELAY", 0.1, 1800, 0.1, "ms"), P("pfb", "F.B.GAIN", 0, 99, 1, "pc"), { k: "pbkey", lab: "BASE KEY", list: BKEY, fmt: "key", nogen: 1 }] };
ALG[12] = { name: "PAN", params: [P("apsp", "PAN SPEED", 0.1, 40, 0.1, "hz1"),
    { k: "apdir", lab: "DIR", list: [0, 1, 2], names: ["L<->R", "L->R", "L<-R"], fmt: "names" }, P("apdep", "DEPTH", 0, 100, 1, "pc")] };
var F6 = [315, 355, 400, 450, 500, 560, 630, 710, 800, 900, 1000, 1120, 1250, 1400, 1600, 1800, 2000, 2240, 2500, 2800, 3150, 3550, 4000, 4500, 5000, 5600, 6300, 7100, 8000];
function sub(a, lo, hi) { var r = []; for (var i = 0; i < a.length; i++) if (a[i] >= lo && a[i] <= hi) r.push(a[i]); return r; }
ALG[13] = { name: "PARAMETRIC EQ", params: [PL("eqhpf", "HPF", HPF_LIST), PL("eqmf", "MID FRQ", sub(F6, 315, 4000)),
    P("eqmg", "MID GAIN", -15, 15, 1, "db"), P("eqmq", "MID Q", 0.5, 5, 0.1, "f1"), PL("eqhf", "HI FRQ", sub(F6, 800, 8000)),
    P("eqhg", "HI GAIN", -15, 15, 1, "db"), P("eqhq", "HI Q", 0.5, 5, 0.1, "f1"),
    PL("eqlpf", "LPF", [1000, 1250, 1600, 2000, 2500, 3200, 4000, 5000, 6300, 8000, 10000, 11000, 0]), P("eqdly", "DLY", 0.1, 1800, 0.1, "ms")] };
// ROM names (1-30) from the factory program table
// ---- programs added in v0.3 (ER, gates, compressor, freeze, triggered pan, delay vibrato)
function PN(k, lab, names) { var l = []; for (var i = 0; i < names.length; i++) l.push(i); return { k: k, lab: lab, list: l, names: names, fmt: "names" }; }
function PA(k, lab, act) { return { k: k, lab: lab, action: act, fmt: "action" }; }
var MIDTRG = PN("midtrg", "MIDI TRG", ["OFF", "ON"]); MIDTRG.nogen = 1;
var TRG3 = [P("trglvl", "TRG.LEVEL", 1, 100, 1, "int"), P("trgdly", "TRG.DLY", -100, 100, 1, "msi"), P("trgmsk", "TRG.MSK", 5, 32000, 1, "msi")];
ALG[14] = { name: "EARLY REF.", fixed: ["erden"], params: [PN("ertype", "TYPE", ["HALL", "RANDOM", "REVERSE", "PLATE"]),
    P("ersize", "ROOM SIZE", 0.1, 20, 0.1, "f1"), P("erliv", "LIVENESS", 0, 10, 1, "int"), P("erdly", "DELAY", 0.1, 1800, 0.1, "ms"),
    PL("erlpf", "LPF", LPF_LIST)] };
ALG[15] = { name: "REVERB & GATE", params: [P("rt", "REV TIME", 0.3, 99, 0.1, "s"), P("high", "HIGH", 0.1, 1, 0.1, "f1"),
    P("pd", "DELAY", 0.1, 1000, 0.1, "ms"), PL("hpf", "HPF", HPF_LIST), PL("lpf", "LPF", LPF_LIST),
    P("trglvl", "TRG.LEVEL", 1, 100, 1, "int"), P("ghold", "HOLD", 1, 30000, 1, "msi"), P("grel", "RELEASE", 5, 32000, 1, "msi"), MIDTRG] };
ALG[16] = { name: "ADR-NOISE GATE", params: TRG3.concat([P("gatk", "ATTACK", 5, 32000, 1, "msi"), P("gdec", "DECAY", 5, 32000, 1, "msi"),
    P("gdlvl", "DECAY LVL", 0, 100, 1, "pc"), P("ghold", "HOLD", 1, 30000, 1, "msi"), P("grel", "RELEASE", 5, 32000, 1, "msi"), MIDTRG]) };
ALG[17] = { name: "COMPRESSOR", params: TRG3.concat([P("gatk", "ATTACK", 5, 32000, 1, "msi"), P("ghold", "HOLD", 1, 30000, 1, "msi"),
    P("chlvl", "HOLD LEVEL", 0, 100, 1, "pc"), P("grel", "RELEASE", 5, 32000, 1, "msi"), MIDTRG]) };
var FRZ_COMMON = [{ k: "frecmode", lab: "REC MODE", list: [1, 0], names: ["MANUAL", "AUTO"], fmt: "names" }, P("frtrgdly", "TRG.DLY", -2000, 2000, 1, "msi"),
    PA("_rec", "RECORD", "frec"), PA("_odub", "OVER DUB", "fodub"), PA("_play", "PLAY", "fplay")];
var FLOOP = PN("floop", "LOOP", ["OFF", "ON"]);   // v1.0: continuous loop of the recording
ALG[18] = { name: "FREEZE A", params: FRZ_COMMON.concat([FLOOP, P("fstart", "START", 0, 2000, 1, "msi"), P("fend", "END", 0, 2000, 1, "msi"),
    PN("finput", "INPUT TRG", ["OFF", "ON"]), P("fmask", "TRG.MSK", 0, 2000, 1, "msi")]) };
var BK = { k: "fbkey", lab: "BASE KEY", list: BKEY, fmt: "key", nogen: 1 };
ALG[21] = { name: "FREEZE B", params: FRZ_COMMON.concat([FLOOP, P("fbp", "PITCH", -12, 12, 1, "sg"), P("fbf", "FINE", -100, 100, 1, "sg"), BK]) };
ALG[19] = { name: "TRIGGERED PAN", params: TRG3.concat([P("gatk", "ATTACK", 5, 32000, 1, "msi"), P("tppan", "PANNING", 5, 32000, 1, "msi"),
    P("grel", "RELEASE", 5, 32000, 1, "msi"), PN("tpdir", "DIRECTION", ["L->R", "L<-R"]), P("tpbal", "L/R BALANCE", 0, 100, 1, "pc"), MIDTRG]) };
ALG[20] = { name: "DELAY VIBRATO", params: [P("trglvl", "TRG.LEVEL", 1, 100, 1, "int"), P("vdly", "VIB DLY", 0, 30000, 1, "msi"),
    P("vrise", "VIB RISE", 5, 32000, 1, "msi"), P("vfrq", "VIB FRQ", 0.1, 20, 0.1, "hz1"), P("vdep", "VIB DEPTH", 0, 100, 1, "pc"), MIDTRG] };
// ---- EXTRA programs (v0.8): not part of the SPX90 II; memories 91-99, read-only ----
var LOGF = []; for (var lf = 0; lf <= 103; lf++) LOGF.push(Math.round(20 * Math.pow(2, lf / 12)));   // 20 Hz - 7.9 kHz, semitones
var LOGR = []; for (var lr = 0; lr <= 147; lr++) LOGR.push(Math.round(10 * Math.pow(2, lr / 12)) / 10); // 1 Hz - 4,9 kHz
LOGR.push(5000);
var GBK = { k: "gbkey", lab: "BASE KEY", list: BKEY, fmt: "key", nogen: 1 };
var REVP = [P("rt", "REV TIME", 0.3, 99, 0.1, "s"), P("high", "HIGH", 0.1, 1, 0.1, "f1"),
    P("pd", "DELAY", 0.1, 1000, 0.1, "ms"), PL("hpf", "HPF", HPF_LIST), PL("lpf", "LPF", LPF_LIST)];
ALG[22] = { name: "REVERSE DELAY", params: [P("rvlen", "LENGTH", 50, 1000, 1, "msi"), P("rvfb", "F.B.GAIN", 0, 99, 1, "pc"),
    P("rvhigh", "HIGH", 0.1, 1, 0.1, "f1")] };
ALG[23] = { name: "DYN FILTER", params: [PN("dftype", "TYPE", ["LPF", "BPF", "HPF"]), PL("dffrq", "FREQ", LOGF),
    P("dfdep", "SENS", -100, 100, 1, "pcs"), P("dfres", "RESONANCE", 0.5, 10, 0.1, "f1"), P("dfatk", "ATTACK", 1, 500, 1, "msi"),
    P("dfrel", "RELEASE", 5, 2000, 1, "msi")] };
ALG[24] = { name: "FREQ SHIFT", params: [P("fsfrq", "SHIFT", -2000, 2000, 0.1, "hzs"), PN("fsmode", "MODE", ["UP", "DOWN", "L UP R DN"]),
    P("fslfo", "LFO FRQ", 0, 20, 0.1, "hz1"), P("fsdep", "LFO DEP", 0, 1000, 1, "hzi"), P("fsfb", "F.B.GAIN", 0, 90, 1, "pc")] };
ALG[25] = { name: "RING MOD", params: [{ k: "rmfrq", lab: "MOD FRQ", list: LOGR, fmt: "hzr" }, P("rmlfo", "LFO FRQ", 0, 20, 0.1, "hz1"),
    P("rmdep", "LFO DEPTH", 0, 100, 1, "pc"), { k: "rmkey", lab: "KEY TRACK", list: [0, 1], names: ["OFF", "ON"], fmt: "names", nogen: 1 }] };
ALG[26] = { name: "SHIMMER", params: REVP.concat([P("shpit", "PITCH", -12, 12, 1, "sg"), P("shamt", "SHIMMER", 0, 100, 1, "pc")]) };
ALG[27] = { name: "GRAIN FREEZE", params: FRZ_COMMON.slice(0, 4).concat([P("gsize", "SIZE", 10, 500, 1, "msi"),
    P("gdens", "DENSITY", 1, 200, 1, "ps"), P("gpos", "POSITION", 0, 2000, 1, "msi"), P("gscat", "SCATTER", 0, 2000, 1, "msi"),
    P("gpit", "PITCH", -12, 12, 1, "sg"), P("gprnd", "PITCH RND", 0, 12, 1, "int"), P("gsprd", "SPREAD", 0, 100, 1, "pc"), GBK]) };
ALG[28] = { name: "GRANULAR", params: [P("gsize", "SIZE", 10, 500, 1, "msi"), P("gdens", "DENSITY", 1, 200, 1, "ps"),
    P("gscat", "SCATTER", 0, 2000, 1, "msi"), P("gpit", "PITCH", -12, 12, 1, "sg"), P("gprnd", "PITCH RND", 0, 12, 1, "int"),
    P("gsprd", "SPREAD", 0, 100, 1, "pc"), P("gfb", "F.B.GAIN", 0, 90, 1, "pc"), GBK] };
ALG[29] = { name: "RESYNTH", fixed: ["high", "pd", "hpf", "lpf"], params: [P("rsnh", "HARMONICS", 1, 16, 1, "int"),
    PN("rswave", "WAVE", ["SINE", "TRIANGLE", "SQUARE", "FM"]), P("rstr", "TRANSPOSE", -24, 24, 1, "sg"),
    P("rsfmr", "FM RATIO", 0.5, 8, 0.5, "f1"), P("rsfmi", "FM INDEX", 0, 10, 0.1, "f1"), P("rsdel", "P.DELAY", -2000, 2000, 1, "msis"),
    P("rsrev", "REVERB", 0, 100, 1, "pc"), P("rt", "REV TIME", 0.3, 99, 0.1, "s")] };
var XNAMES = ["REVERSE DELAY", "DYN FILTER", "FREQ SHIFT", "RING MOD", "SHIMMER", "GRAIN FREEZE", "GRANULAR", "REVERSE IN", "RESYNTH"];
var ROM_NAMES = ["", "REV 1 HALL", "REV 2 ROOM", "REV 3 VOCAL", "REV 4 PLATE", "EARLY REF. 1", "EARLY REF. 2", "DELAY L,R",
    "STEREO ECHO", "STEREO FLANGE A", "STEREO FLANGE B", "CHORUS A", "CHORUS B", "STEREO PHASING", "TREMOLO", "SYMPHONIC",
    "GATE REVERB", "REVERSE GATE", "ADR-NOISE GATE", "COMPRESSOR", "REVERB & GATE", "PITCH CHANGE A", "PITCH CHANGE B",
    "PITCH CHANGE C", "PITCH CHANGE D", "FREEZE A", "FREEZE B", "PAN", "TRIGGERED PAN", "DELAY VIBRATO", "PARAMETRIC EQ."];

var DEF = { algo: 1, rt: 2.6, high: 0.6, pd: 30, hpf: 0, lpf: 8000, p1: 0, f1: 8, d1: 0.1, p2: 0, f2: -8, d2: 20,
    cfreq: 0.2, dm: 50, am: 40, sfreq: 0.7, sdepth: 50, ldly: 100, lfb: 0, rdly: 200, rfb: 0, fbhigh: 1,
    fmfrq: 0.5, fmdep: 50, fmdly: 1.2, ffb: 35, phfrq: 1.1, phdep: 100, phdly: 3, tfrq: 6, tdep: 50, pfb: 0,
    apsp: 0.7, apdir: 0, apdep: 75, eqhpf: 0, eqmf: 500, eqmg: 0, eqmq: 1, eqhf: 2000, eqhg: 0, eqhq: 1, eqlpf: 0, eqdly: 0.1,
    ertype: 0, ersize: 2, erliv: 5, erdly: 10, erlpf: 0, erden: 1,
    trglvl: 65, trgdly: 0, trgmsk: 5, gatk: 5, gdec: 5, gdlvl: 100, ghold: 90, grel: 5, chlvl: 1, midtrg: 0,
    tppan: 525, tpdir: 0, tpbal: 30, vdly: 400, vrise: 1400, vfrq: 7, vdep: 40,
    frecmode: 1, frtrgdly: -5, fstart: 0, fend: 2000, floop: 0, finput: 0, fmask: 60, pbkey: 60, fbp: 0, fbf: 0, fbkey: 60,
    rvlen: 400, rvfb: 30, rvhigh: 0.7, dftype: 0, dffrq: 320, dfdep: 80, dfres: 4, dfatk: 5, dfrel: 200,
    fsfrq: 7, fsmode: 2, fslfo: 0, fsdep: 0, fsfb: 0, rmfrq: 440, rmlfo: 0, rmdep: 0, rmkey: 0, shpit: 12, shamt: 50,
    gsize: 80, gdens: 30, gpos: 500, gscat: 400, gpit: 0, gprnd: 0, gsprd: 70, gfb: 20, gbkey: 0,
    rsnh: 8, rswave: 0, rstr: 0, rsfmr: 2, rsfmi: 0, rsdel: 0, rsrev: 25,
    bal: 100, lvl: 100 };

// ROM: factory programs 1-30 (values from the service manual table). Read-only.
var ROM = [
    "1, algo 1 rt 2.6 high 0.6 pd 30 hpf 0 lpf 8000",
    "2, algo 1 rt 1.5 high 0.7 pd 20 hpf 0 lpf 8000",
    "3, algo 1 rt 2.4 high 0.5 pd 45 hpf 80 lpf 8000",
    "4, algo 1 rt 1.8 high 0.7 pd 10 hpf 40 lpf 10000",
    "5, algo 14 erden 1 ertype 0 ersize 2.0 erliv 5 erdly 10 erlpf 0",
    "6, algo 14 erden 2 ertype 0 ersize 2.0 erliv 5 erdly 10 erlpf 0",
    "7, algo 6 ldly 100 lfb 0 rdly 200 rfb 0 fbhigh 1.0",
    "8, algo 7 ldly 170 lfb 60 rdly 178 rfb 58 fbhigh 0.9",
    "9, algo 8 fmfrq 2.5 fmdep 50 fmdly 1.2 ffb 35 bal 50",
    "10, algo 8 fmfrq 0.5 fmdep 90 fmdly 1.0 ffb 40 bal 75",
    "11, algo 4 cfreq 0.2 dm 50 am 40",
    "12, algo 4 cfreq 0.6 dm 50 am 10",
    "13, algo 9 phfrq 1.1 phdep 100 phdly 3.0",
    "14, algo 10 tfrq 6.0 tdep 50",
    "15, algo 5 sfreq 0.7 sdepth 50",
    "16, algo 14 erden 2 ertype 1 ersize 2.0 erliv 5 erdly 20 erlpf 6300",
    "17, algo 14 erden 2 ertype 2 ersize 3.3 erliv 5 erdly 29 erlpf 0",
    "18, algo 16 trglvl 65 trgdly -7 trgmsk 5 gatk 5 gdec 5 gdlvl 100 ghold 90 grel 5 midtrg 0",
    "19, algo 17 trglvl 89 trgdly -25 trgmsk 420 gatk 22 ghold 28 chlvl 1 grel 525 midtrg 0",
    "20, algo 15 rt 2.0 high 0.6 pd 10 hpf 0 lpf 0 trglvl 65 ghold 150 grel 5 midtrg 0",
    "21, algo 11 p1 0 f1 0 d1 0.1 pfb 0 pbkey 60",
    "22, algo 2 p1 0 f1 8 d1 0.1 p2 0 f2 -8 d2 20",
    "23, algo 3 p1 0 f1 8 d1 0.1 p2 0 f2 -8 d2 0.1",
    "24, algo 11 p1 0 f1 0 d1 0.1 pfb 0 pbkey 60",
    "25, algo 18 frecmode 1 frtrgdly -5 fstart 0 fend 2000 finput 0 fmask 60",
    "26, algo 21 frecmode 0 frtrgdly -50 fbp 0 fbf 0 fbkey 60",
    "27, algo 12 apsp 0.7 apdir 0 apdep 75",
    "28, algo 19 trglvl 65 trgdly 10 trgmsk 1000 gatk 22 tppan 525 grel 840 tpdir 0 tpbal 30 midtrg 0",
    "29, algo 20 trglvl 100 vdly 400 vrise 1400 vfrq 7.0 vdep 40 midtrg 1",
    "30, algo 13 eqhpf 0 eqmf 500 eqmg 0 eqmq 1.0 eqhf 2000 eqhg 0 eqhq 1.0 eqlpf 0 eqdly 0.1",
    // EXTRA (v0.8): added programs, not part of the SPX90 II
    "91, algo 22 rvlen 400 rvfb 30 rvhigh 0.7 bal 60",
    "92, algo 23 dftype 0 dffrq 320 dfdep 80 dfres 4 dfatk 5 dfrel 200",
    "93, algo 24 fsfrq 7 fsmode 2 fslfo 0 fsdep 0 fsfb 0",
    "94, algo 25 rmfrq 440 rmlfo 0 rmdep 0 rmkey 0",
    "95, algo 26 rt 6 high 0.6 pd 20 hpf 0 lpf 8000 shpit 12 shamt 45 bal 60",
    "96, algo 27 frecmode 1 frtrgdly -5 gsize 80 gdens 30 gpos 500 gscat 400 gpit 0 gprnd 0 gsprd 70 gbkey 0",
    "97, algo 28 gsize 60 gdens 25 gscat 800 gpit 0 gprnd 2 gsprd 80 gfb 20 gbkey 0 bal 70",
    "98, algo 22 rvlen 150 rvfb 0 rvhigh 1",
    "99, algo 29 rsnh 8 rswave 0 rstr 0 rsfmr 2 rsfmi 0 rsdel 0 rsrev 25 rt 1.2 high 0.5 pd 20 hpf 0 lpf 8000"
];
var DEFAULT_MEMS = ["0, first 31 last 90 boot 1"];

// ---------------- state ----------------
var mems = [];
var power = 0, booting = 0;
var cur = 32, sel = 32;
var edit = null;
var pIndex = 0;
var mode = "param";      // param | bal | lvl | title | midictl | pgmchg | range
var bypass = 0, footTrig = 0;
var knob = 8.0;
var rangeFirst = 32, rangeLast = 41, rangeField = 0;
// MIDI CONTROL / MIDI PGM CHANGE (manual p. 8-9): 4 banks A-D, one channel per bank, table PGM 1-128 -> MEM 1-90 (+ EXTRA 91-99)
// Defaults of this emulation (the manual does not give them): bank A, OMNI, PGM n = MEM n (100-128 -> 99)
var midiBank = 0, pgmSel = 1;
var bankCh = [17, 17, 17, 17];        // 0 = OFF, 1-16, 17 = OMNI
var pgmMap = [];
function defaultMaps() { pgmMap = []; for (var b = 0; b < 4; b++) { var m = []; for (var p = 1; p <= 128; p++) m.push(Math.min(p, 99)); pgmMap.push(m); } bankCh = [17, 17, 17, 17]; midiBank = 0; }
defaultMaps();
function chText(c) { return c == 0 ? "OFF" : (c == 17 ? "OMNI" : (c < 10 ? " " : "") + c); }
function pad3(n) { n = String(n); while (n.length < 3) n = " " + n; return n; }
var titleCursor = 0;
var msgText = null, msgName = null;
var blinkOn = 1;
var pressed = null;
var hits = [];
var repeatKey = null, repeatCount = 0;
var dragKnob = 0, dragY = 0, dragKnob0 = 8;
var inited = 0;
var jackFlash = 0, jackFlash2 = 0;

var TITLE_CHARS = " ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+-.,:#/()*&%!?_=";

// ---------------- utilities ----------------
function clone(o) { var r = {}; for (var k in o) r[k] = o[k]; return r; }
function pad(s, n) { s = String(s); while (s.length < n) s += " "; return s.substring(0, n); }
function fmtNum(v, dec) { var p = Math.pow(10, dec); return (Math.round(v * p) / p).toFixed(dec); }
function fmtVal(p, v) {
    if (p.fmt == "s") return fmtNum(v, v < 10 ? 1 : 0) + "s";
    if (p.fmt == "f1") return fmtNum(v, 1);
    if (p.fmt == "ms") return fmtNum(v, 1) + "ms";
    if (p.fmt == "sg") return (v > 0 ? "+" : "") + Math.round(v);
    if (p.fmt == "hz1") return fmtNum(v, 1) + "Hz";
    if (p.fmt == "pc") return Math.round(v) + "%";
    if (p.fmt == "pcs") return (v > 0 ? "+" : "") + Math.round(v) + "%";
    if (p.fmt == "db") return (v > 0 ? "+" : "") + Math.round(v) + "dB";
    if (p.fmt == "names") return p.names[Math.round(v)] || "";
    if (p.fmt == "int") return String(Math.round(v));
    if (p.fmt == "msi") return Math.round(v) + "ms";
    if (p.fmt == "key") { if (!v) return "OFF"; return NOTE_N[v % 12] + (Math.floor(v / 12) - 2); }
    if (p.fmt == "action") return frzText(p);
    if (p.fmt == "hzs") return (v > 0 ? "+" : "") + (Math.abs(v) < 100 ? fmtNum(v, 1) : Math.round(v)) + "Hz";
    if (p.fmt == "hzi") return v >= 1000 ? fmtNum(v / 1000, 2) + "kHz" : Math.round(v) + "Hz";
    if (p.fmt == "hzr") return v >= 1000 ? fmtNum(v / 1000, 2) + "kHz" : (v < 100 ? fmtNum(v, 1) : Math.round(v)) + "Hz";
    if (p.fmt == "ps") return Math.round(v) + "/s";
    if (p.fmt == "msis") return (v > 0 ? "+" : "") + Math.round(v) + "ms";
    if (p.fmt == "hz") {
        if (v == 0) return "THRU";
        if (v >= 1000) return fmtNum(v / 1000, 1) + "kHz";
        return Math.round(v) + "Hz";
    }
    return String(v);
}
var NOGEN = null;                    // parameters used only by the panel (BASE KEY, KEY TRACK, MIDI TRG...)
function out(k, v) {
    if (!NOGEN) {
        NOGEN = {};
        for (var ai = 0; ai < ALG.length; ai++) { if (!ALG[ai]) continue; var pl = ALG[ai].params; for (var pi = 0; pi < pl.length; pi++) if (pl[pi].nogen) NOGEN[pl[pi].k] = 1; }
    }
    if (NOGEN[k]) return;            // gen~ does not know them: they are never sent to it
    outlet(0, k, v);
}
function sendAll() {
    if (!edit) return;
    out("algo", edit.algo);
    var ps = ALG[edit.algo].params;
    for (var i = 0; i < ps.length; i++) if (!ps[i].nogen && !ps[i].action) out(ps[i].k, edit[ps[i].k]);
    var fx = ALG[edit.algo].fixed || [];
    for (var fi = 0; fi < fx.length; fi++) out(fx[fi], edit[fx[fi]]);
    var hasLoop = 0;
    for (var li = 0; li < ps.length; li++) if (ps[li].k == "floop") hasLoop = 1;
    if (!hasLoop) out("floop", 0);
    out("fnote", 0);
    out("bal", edit.bal); out("lvl", edit.lvl);
    mlKnobNames();
}
function mlKnobNames() {             // parameter names of MiniLab knobs 1-8 (MINILAB 3 MAP window)
    if (!edit) return;
    var ps = ALG[edit.algo].params, c = 0;
    for (var i = 0; i < ps.length && c < 8; i++) { if (ps[i].action) continue; c++; messnamed.apply(this, ["spx_mlknobs", c].concat(ps[i].lab.split(" "))); }
    for (; c < 8; ) { c++; messnamed("spx_mlknobs", c, "-"); }
}
function showMsg(t, ms) {
    msgText = t;
    var tk = new Task(function () { msgText = null; mgraphics.redraw(); }, this);
    tk.schedule(ms || 1200);
    mgraphics.redraw();
}

// ---------------- memory file ----------------
var thePatcher = this.patcher;
function dirPath() {
    var fp = thePatcher ? thePatcher.filepath : "";
    if (!fp) return null;
    return fp.substring(0, fp.lastIndexOf("/") + 1);
}
var fromRom = 0;
function parseLine(line) {
    line = line.replace(/;\s*$/, "");
    var c = line.indexOf(",");
    if (c < 0) return;
    var n = parseInt(line.substring(0, c), 10);
    var t = line.substring(c + 1).replace(/^\s+|\s+$/g, "").split(/\s+/);
    if (n == 0) {
        for (var i = 0; i + 1 < t.length; i += 2) {
            if (t[i] == "first") rangeFirst = parseInt(t[i + 1], 10);
            if (t[i] == "last") rangeLast = parseInt(t[i + 1], 10);
            if (t[i] == "boot") bootMem = parseInt(t[i + 1], 10);
            if (t[i] == "bank") midiBank = Math.max(0, Math.min(3, parseInt(t[i + 1], 10)));
        }
        return;
    }
    if (n <= -1 && n >= -4) {            // -1..-4: bank A..D -> "ch <c> map <128 memories>"
        var bk = -n - 1;
        for (var q = 0; q < t.length; q++) {
            if (t[q] == "ch") bankCh[bk] = Math.max(0, Math.min(17, parseInt(t[q + 1], 10)));
            if (t[q] == "map") { for (var r2 = 0; r2 < 128 && q + 1 + r2 < t.length; r2++) { var mv = parseInt(t[q + 1 + r2], 10); if (mv >= 1 && mv <= 99) pgmMap[bk][r2] = mv; } }
        }
        return;
    }
    if (isNaN(n) || n < 1 || n > 99) return;
    var m = clone(DEF);
    m.name = "";
    for (var j = 0; j + 1 < t.length; j += 2) {
        if (t[j] == "name") m.name = t[j + 1].replace(/_/g, " ");
        else m[t[j]] = parseFloat(t[j + 1]);
    }
    if (!m.name) m.name = n <= 30 ? ROM_NAMES[n] : (n >= 91 ? XNAMES[n - 91] : (ALG[m.algo] ? ALG[m.algo].name : "USER"));
    if ((n <= 30 || n >= 91) && !fromRom) return;     // the ROM (1-30) and the EXTRA programs (91-99) are never overwritten from the file
    mems[n] = m;
}
function loadMems() {
    mems = [];
    bootMem = 1; rangeFirst = 31; rangeLast = 90;
    defaultMaps();
    fromRom = 1;
    for (var r = 0; r < ROM.length; r++) parseLine(ROM[r]);
    fromRom = 0;
    var ok = 0;
    var d = dirPath();
    if (d) {
        var f = new File(d + FILE, "read");
        if (f.isopen) {
            while (f.position < f.eof) {
                var l = f.readline(1024);
                if (l && l.length > 2) { parseLine(l); ok = 1; }
            }
            f.close();
        }
    }
    if (!ok) { for (var i = 0; i < DEFAULT_MEMS.length; i++) parseLine(DEFAULT_MEMS[i]); }
    return ok;
}
function progStr(m) {              // "algo <a> name <name> <param> <value> ... bal <b> lvl <l>"
    var s = "algo " + m.algo + " name " + (m.name || "").replace(/\s/g, "_");
    var ps = ALG[m.algo].params;
    for (var i = 0; i < ps.length; i++) if (!ps[i].action) s += " " + ps[i].k + " " + m[ps[i].k];
    var fx = ALG[m.algo].fixed || [];
    for (var fi = 0; fi < fx.length; fi++) s += " " + fx[fi] + " " + m[fx[fi]];
    return s + " bal " + m.bal + " lvl " + m.lvl;
}
function saveMems() {
    var d = dirPath();
    if (!d) { showMsg("SAVE PATCH FIRST", 1500); return 0; }
    var f = new File(d + FILE, "write", "TEXT");
    if (!f.isopen) { showMsg("WRITE ERROR", 1500); return 0; }
    f.eof = 0;
    for (var n = 31; n <= 90; n++) {
        var m = mems[n];
        if (!m) continue;
        f.writeline(n + ", " + progStr(m) + ";");
    }
    f.writeline("0, first " + rangeFirst + " last " + rangeLast + " boot " + cur + " bank " + midiBank + ";");
    for (var bk = 0; bk < 4; bk++) f.writeline((-bk - 1) + ", ch " + bankCh[bk] + " map " + pgmMap[bk].join(" ") + ";");
    f.close();
    return 1;
}

// ---------------- actions ----------------
function recall(n) {
    if (!power) return;
    sel = n;
    if (!mems[n]) {
        if (n <= 30) { msgName = ROM_NAMES[n]; showMsg("NOT EMULATED", 1500); }
        else { msgName = null; showMsg("NO DATA", 1200); }
        return;
    }
    msgName = null;
    cur = n;
    edit = clone(mems[n]);
    pIndex = 0;
    mode = "param";
    sendAll();
    mgraphics.redraw();
}
function store(n) {
    if (!power || !edit) return;
    if (n <= 30) { showMsg("#1~#30 READ ONLY", 1500); return; }
    if (n >= 91) { showMsg("#91~99 READ ONLY", 1500); return; }
    mems[n] = clone(edit);
    cur = n;
    if (saveMems()) showMsg("STORED #" + n, 1000);
}
function dataStep(dir, mult) {
    if (!power || !edit) return;
    if (mode == "bal" || mode == "lvl") {
        var k = mode == "bal" ? "bal" : "lvl";
        edit[k] = Math.max(0, Math.min(100, edit[k] + dir * mult));
        out(k, edit[k]);
    } else if (mode == "midictl") {
        midiBank = Math.max(0, Math.min(3, midiBank + dir));
    } else if (mode == "pgmchg") {
        pgmSel = Math.max(1, Math.min(128, pgmSel + dir * mult));
    } else if (mode == "range") {
        if (rangeField == 0) rangeFirst = Math.max(1, Math.min(99, rangeFirst + dir));
        else rangeLast = Math.max(1, Math.min(99, rangeLast + dir));
    } else if (mode == "title") {
        var nm = pad(edit.name, 16);
        var ch = nm.charAt(titleCursor);
        var idx = TITLE_CHARS.indexOf(ch);
        if (idx < 0) idx = 0;
        idx = (idx + dir + TITLE_CHARS.length) % TITLE_CHARS.length;
        nm = nm.substring(0, titleCursor) + TITLE_CHARS.charAt(idx) + nm.substring(titleCursor + 1);
        edit.name = nm.replace(/\s+$/, "");
    } else {
        var ps = ALG[edit.algo].params;
        if (!ps.length) return;
        var p = ps[pIndex];
        if (p.action) {
            cmdCount++;
            if (p.action == "frec" || p.action == "fodub") lastRec = p.action;
            if (p.action == "fplay" || dir < 0) out(p.action, cmdCount);   // DATA v = REC READY (as on the original)
            else out("xtrig", cmdCount);                                   // DATA ^ = manual trigger
            mgraphics.redraw();
            return;
        }
        var v = edit[p.k];
        if (p.list) {
            var i = 0, bd = 1e12;
            for (var j = 0; j < p.list.length; j++) if (Math.abs(p.list[j] - v) < bd) { bd = Math.abs(p.list[j] - v); i = j; }
            i = Math.max(0, Math.min(p.list.length - 1, i + dir));
            v = p.list[i];
        } else {
            var st = p.step;
            if (p.k == "rt" && v >= 10) st = 1;
            v = v + dir * st * mult;
            v = Math.round(v / p.step) * p.step;
            v = Math.max(p.min, Math.min(p.max, v));
            v = parseFloat(v.toFixed(3));
        }
        edit[p.k] = v;
        if (!p.nogen) out(p.k, v);       // BASE KEY, KEY TRACK, MIDI TRG: panel only, not sent to gen~
    }
    mgraphics.redraw();
}
function footNext(dir) {
    if (!power) return;
    if (pFoot) { if (dir > 0) pnext(); else pprev(); return; }   // PRESETS window: the pedal steps the presets
    if (footTrig) { cmdCount++; out("xtrig", cmdCount); return; }
    var a = Math.min(rangeFirst, rangeLast), b = Math.max(rangeFirst, rangeLast);
    if (rangeFirst > rangeLast) dir = -dir;   // reverse sequence: 34 33 32 31 34...
    var n = cur;
    for (var tries = 0; tries <= b - a + 1; tries++) {
        if (n < a || n > b) n = dir > 0 ? a : b;
        else n = n + dir;
        if (n > b) n = a;
        if (n < a) n = b;
        if (mems[n]) break;
    }
    if (!mems[n]) { showMsg("RANGE: NO DATA", 1500); return; }
    recall(n);
}
function setPower(v) {
    power = v ? 1 : 0;
    outlet(1, "power", power);
    if (power) {
        booting = 1;
        mgraphics.redraw();
        var tk = new Task(function () { booting = 0; recall(cur); }, this);
        tk.schedule(1800);
    } else {
        booting = 0; levelVal = 0; msgText = null;
        saveMems();   // the original remembers the selected program when switched off
    }
    mgraphics.redraw();
}
function knobToDb(k) {
    if (k <= 0.05) return -60;
    if (k >= 8) return 12 * (k - 8) / 2;
    return Math.max(-60, 40 * Math.log(k / 8) / Math.LN10);
}

// ---------------- messages from the patch ----------------
function level(v) { var nv = Math.abs(v); if (Math.abs(nv - levelVal) > 0.002) { levelVal = nv; if (power) mgraphics.redraw(); } }
var levelVal = 0;
function foot() { flashJack(1); footNext(1); }
function footprev() { footNext(-1); }
var cmdCount = 0, frzState = 0, lastRec = "frec";   // lastRec: which parameter (RECORD / OVER DUB) made the last recording
function frzstate(v) {
    v = Math.round(v);
    if (v == frzState) return;
    var o = frzState % 10, nw = v % 10;
    frzState = v;
    if ((o == 1 && nw == 2) || (o == 3 && nw == 4)) showMsg("TRIGGER!", 400);
    if (power) mgraphics.redraw();
}
function frzText(p) {
    var st = frzState % 10, playing = frzState >= 10;
    if (p.action == "frec") return st == 1 ? "REC READY" : (st == 2 ? ". . . . . . . ." : (st == 5 && lastRec == "frec" ? "OK" : ""));
    if (p.action == "fodub") return st == 3 ? "REC READY" : (st == 4 ? ". . . . . . . ." : (st == 5 && lastRec == "fodub" ? "OK" : ""));
    if (p.action == "fplay") return playing ? "PLAYING" : "";
    return "";
}
function note(n, v, ch) {
    var isPad = (ch == ML_PADCH && n >= ML_PADNOTE0 && n < ML_PADNOTE0 + 8);
    if (!isPad) { mlKey(n, v > 0); if (v) mon("NOTE " + n + "  vel " + v + "  ch" + ch + (power ? "" : "  (rack OFF)")); }
    if (isPad && v) { mlPad(n - ML_PADNOTE0, "NOTE " + n + " ch10"); return; }
    if (!power || !edit || !v || isPad) return;
    var a = edit.algo;
    if (a == 11 && edit.pbkey) {
        var sm = n - edit.pbkey;
        while (sm > 12) sm -= 12;
        while (sm < -12) sm += 12;
        edit.p1 = sm; out("p1", sm); mgraphics.redraw(); return;
    }
    // FREEZE B with BASE KEY: the note transposes and triggers playback. According to the specifications
    // in the manual, MIDI notes are only accepted in PITCH CHANGE A/D and FREEZE B (FREEZE A does not respond).
    if (a == 21 && edit.fbkey) { out("fnote", n - edit.fbkey); cmdCount++; out("fkplay", cmdCount); return; }
    // EXTRA: GRAIN FREEZE / GRANULAR with BASE KEY (the note transposes the grains) and RING MOD with KEY TRACK
    if ((a == 27 || a == 28) && edit.gbkey) {
        var gs = n - edit.gbkey;
        while (gs > 12) gs -= 12;
        while (gs < -12) gs += 12;
        edit.gpit = gs; out("gpit", gs); mgraphics.redraw(); return;
    }
    if (a == 25 && edit.rmkey) {
        var rf = Math.max(1, Math.min(5000, 440 * Math.pow(2, (n - 69) / 12)));
        edit.rmfrq = parseFloat(rf.toFixed(1)); out("rmfrq", edit.rmfrq); mgraphics.redraw(); return;
    }
    if ((a == 15 || a == 16 || a == 17 || a == 19 || a == 20) && edit.midtrg) { cmdCount++; out("xtrig", cmdCount); }
}
// ---------------- ARTURIA MINILAB 3 (v1.0) ----------------
// CC numbers from Arturia's official MiniLab 3 table: the "Arturia" program (factory default) and, just in case,
// the "DAW" program. Pads: notes 36-43 on channel 10 (pads send notes by default) or CC 102-109.
var ML_KNOB = { 74: 0, 71: 1, 76: 2, 77: 3, 93: 4, 18: 5, 19: 6, 16: 7, 86: 0, 87: 1, 89: 2, 90: 3, 110: 4, 111: 5, 116: 6, 117: 7 };
var ML_FADER = { 82: 0, 83: 1, 85: 2, 17: 3, 14: 0, 15: 1, 30: 2, 31: 3 };
var ML_PADCC = { 102: 0, 103: 1, 104: 2, 105: 3, 106: 4, 107: 5, 108: 6, 109: 7 };
var ML_ENC = { 114: 1, 28: 1 }, ML_SENC = { 112: 1, 29: 1 }, ML_CLICK = { 115: 1, 118: 1 }, ML_SCLICK = { 113: 1, 119: 1 };
var ML_MOD = 1, ML_PADNOTE0 = 36, ML_PADCH = 10;
var ML_PADNAMES = ["PARAMETER", "DATA v", "DATA ^", "LOOP", "STOP", "PLAY", "REC", "BYPASS"];
var padTime = [0, 0, 0, 0, 0, 0, 0, 0];
function mon(t) { messnamed.apply(this, ["spx_midimon", "set"].concat(String(t).replace(/^\s+|\s+$/g, "").split(/\s+/))); }   // separate words: no quotes
function relDir(v) {                   // main encoder, relative (binary offset 64 or two's complement)
    if (v == 64 || v == 0) return 0;
    if (v >= 56 && v <= 72) return v > 64 ? 1 : -1;
    return v < 64 ? 1 : -1;
}
function utilMode() { return mode == "title" || mode == "midictl" || mode == "pgmchg" || mode == "range"; }
function setFromCtl(i, v) {            // parameter i of the current program <- MIDI value 0-127
    var p = ALG[edit.algo].params[i], x = Math.max(0, Math.min(127, v)) / 127, nv;
    if (p.list) nv = p.list[Math.round(x * (p.list.length - 1))];
    else {
        if (p.min > 0 && p.max / p.min >= 50) nv = p.min * Math.pow(p.max / p.min, x);   // wide ranges: logarithmic curve
        else nv = p.min + (p.max - p.min) * x;
        nv = Math.round(nv / p.step) * p.step;
        nv = parseFloat(Math.max(p.min, Math.min(p.max, nv)).toFixed(3));
    }
    edit[p.k] = nv;
    if (!p.nogen) out(p.k, nv);
    mode = "param"; pIndex = i;
    mgraphics.redraw();
    return p.lab + "= " + fmtVal(p, nv);
}
function cc(v, n, ch) {
    if (n == 64) return;                                   // sustain pedal: already handled by the patch (ctlin 64)
    mlVisCC(v, n);
    var src = "CC" + n + "=" + v + "  ";
    if (!power || booting) { mon(src + "(rack OFF)"); return; }
    if (n in ML_KNOB || n == ML_MOD) {
        if (!edit) return;
        if (utilMode()) { mon(src + "UTILITY is on: knobs inactive"); return; }
        var ps = ALG[edit.algo].params, idx = -1;
        if (n == ML_MOD) {
            if (mode == "bal" || mode == "lvl") { var kk = mode; edit[kk] = Math.round(v / 127 * 100); out(kk, edit[kk]); mgraphics.redraw(); mon(src + "MOD -> " + (kk == "bal" ? "BALANCE" : "OUT LVL") + "= " + edit[kk] + "%"); return; }
            if (ps.length && !ps[pIndex].action) idx = pIndex;
            if (idx < 0) { mon(src + "MOD: no value on the LCD"); return; }
            mon(src + "MOD -> " + setFromCtl(idx, v)); return;
        }
        var want = ML_KNOB[n], c = 0;
        for (var i = 0; i < ps.length; i++) { if (ps[i].action) continue; if (c == want) { idx = i; break; } c++; }
        if (idx < 0) { mon(src + "KNOB " + (want + 1) + ": this program has no parameter " + (want + 1)); return; }
        mon(src + "KNOB " + (want + 1) + " -> " + setFromCtl(idx, v));
        return;
    }
    if (n in ML_FADER) {
        var f = ML_FADER[n];
        if (f == 0) { knob = v / 127 * 10; out("ingain", knobToDb(knob)); mgraphics.redraw(); mon(src + "FADER 1 -> INPUT " + Math.round(knobToDb(knob)) + " dB"); }
        else if (f == 3) { var sv = v / 127 * 82; messnamed("spx_vol", sv); mon(src + "FADER 4 -> VOLUME " + Math.round(sv - 70) + " dB"); }
        else if (edit && !utilMode()) {
            var k2 = f == 1 ? "bal" : "lvl";
            edit[k2] = Math.round(v / 127 * 100); out(k2, edit[k2]); mode = k2; mgraphics.redraw();
            mon(src + "FADER " + (f + 1) + " -> " + (f == 1 ? "BALANCE" : "OUT LVL") + "= " + edit[k2] + "%");
        }
        return;
    }
    if (n in ML_PADCC) { if (v > 0) mlPad(ML_PADCC[n], src); return; }
    if (n in ML_ENC) { var d = relDir(v); if (d) { doKey(d > 0 ? "mup" : "mdown", 1); mon(src + "ENCODER -> MEMORY " + sel + " (click = RECALL)"); } return; }
    if (n in ML_SENC) { var d2 = relDir(v); if (d2) { doKey(d2 > 0 ? "dup" : "ddown", 1); mon(src + "SHIFT+ENCODER -> DATA " + (d2 > 0 ? "^" : "v")); } return; }
    if (n in ML_CLICK) { if (v > 63) { doKey("recall", 1); mon(src + "ENCODER CLICK -> RECALL " + sel); } return; }
    if (n in ML_SCLICK) { if (v > 63) { doKey("param", 1); mon(src + "SHIFT+CLICK -> PARAMETER"); } return; }
    mon(src + "(not used)");
}
// --- live drawing of the MINILAB 3 MAP window (p minilab3, varname "mlmap") ---
var mlSub = null;
function mlGet(n) {
    try {
        if (!mlSub) { var b = thePatcher ? thePatcher.getnamed("mlmap") : null; if (!b) return null; mlSub = b.subpatcher(); }
        return mlSub ? mlSub.getnamed(n) : null;
    } catch (e) { mlSub = null; return null; }
}
function mlSet(n, a) { var o = mlGet(n); if (o) { try { o.message.apply(o, a); } catch (e) { } } }
var ML_PADCOL = [[0.35, 0.6, 0.95], [0.35, 0.6, 0.95], [0.35, 0.6, 0.95], [0.95, 0.65, 0.5], [0.35, 0.6, 0.95], [0.4, 0.85, 0.5], [0.95, 0.4, 0.4], [0.95, 0.85, 0.4]];
var mlTasks = {};
function mlFlash(n, col, base, ms) {          // lights an element and returns it to its base colour
    mlSet(n, ["bgcolor", col[0], col[1], col[2], 1]);
    if (!mlTasks[n]) mlTasks[n] = new Task(function () { mlSet(n, ["bgcolor", base[0], base[1], base[2], 1]); }, this);
    mlTasks[n].cancel(); mlTasks[n].schedule(ms || 160);
}
var mlKeyOn = {};
function mlKey(n, on) {                       // two octaves drawn: C3 (48) to C5 (72); outside this range the note is folded in
    var k = n == 72 ? 24 : (((n - 48) % 24) + 24) % 24;
    var semi = k % 12, black = (semi == 1 || semi == 3 || semi == 6 || semi == 8 || semi == 10);
    mlKeyOn[k] = Math.max(0, (mlKeyOn[k] || 0) + (on ? 1 : -1));
    if (mlKeyOn[k] > 0) mlSet("ml_key" + k, ["bgcolor", 1, black ? 0.6 : 0.78, black ? 0.15 : 0.3, 1]);
    else { var c = black ? 0.05 : 0.95; mlSet("ml_key" + k, ["bgcolor", c, c, c, 1]); }
}
function mlVisCC(v, n) {
    if (n in ML_KNOB) mlSet("ml_kn" + (ML_KNOB[n] + 1), ["set", v]);
    else if (n in ML_FADER) mlSet("ml_fd" + (ML_FADER[n] + 1), ["set", v]);
    else if (n == ML_MOD) mlSet("ml_mod", ["set", v]);
    else if ((n in ML_ENC) || (n in ML_SENC) || ((n in ML_CLICK || n in ML_SCLICK) && v > 63)) mlFlash("ml_enc", [1, 0.82, 0.35], [0.14, 0.14, 0.16], 140);
}
function mlPad(i, src) {
    var now = new Date().getTime();
    if (now - padTime[i] < 40) return;                    // in case the pad sends a note and a CC at the same time
    padTime[i] = now;
    mlFlash("ml_pad" + (i + 1), ML_PADCOL[i], [0.1, 0.1, 0.11], 180);
    src = (src || "") + "  PAD " + (i + 1) + " -> " + ML_PADNAMES[i];
    if (!power || booting) { mon(src + " (rack OFF)"); return; }
    var a = edit ? edit.algo : -1, frz = (a == 18 || a == 21);
    if (i == 0) doKey("param", 1);
    else if (i == 1) doKey("ddown", 1);
    else if (i == 2) doKey("dup", 1);
    else if (i == 7) doKey("bypass", 1);
    else if (i == 6) {
        if (a == 18 || a == 21 || a == 27) {
            var st = frzState % 10;
            cmdCount++;
            if (st == 1 || st == 3) { out("xtrig", cmdCount); src += " (record now)"; }
            else { lastRec = "frec"; out("frec", cmdCount); src += " (REC READY)"; }
        } else { showMsg("FREEZE ONLY", 900); src += " (FREEZE only)"; }
    }
    else if (!frz) { showMsg("FREEZE A/B ONLY", 900); src += " (FREEZE A/B only)"; }
    else if (i == 3) { edit.floop = edit.floop ? 0 : 1; out("floop", edit.floop); showMsg("LOOP= " + (edit.floop ? "ON" : "OFF"), 900); src += " " + (edit.floop ? "ON" : "OFF"); }
    else if (i == 4) { cmdCount++; out("fstopc", cmdCount); }
    else if (i == 5) { cmdCount++; out("fplay", cmdCount); }
    mgraphics.redraw();
    mon(src);
}
function bypassfoot() { flashJack(2); toggleBypass(); }
function pgm(n, ch) {             // MIDI Program Change (pgmin: 1-128, channel 1-16)
    var c = bankCh[midiBank];
    if (c == 0) return;                                   // ch = OFF: reception disabled
    if (c != 17 && ch !== undefined && Math.round(ch) != c) return;
    var p = Math.max(1, Math.min(128, Math.round(n)));
    recall(pgmMap[midiBank][p - 1]);
}
function mem(n) { recall(Math.max(1, Math.min(99, Math.round(n)))); }   // direct recall (PROGRAM LIST window)

// ---------------- presets (added after v1.0): a list of snapshots, parallel to the memories ----------------
// A preset keeps the sound exactly as it is when saved (program, every parameter, BALANCE, OUT LVL and
// the name, also edits not stored in a memory), plus the memory number, the INPUT knob, BYPASS and FOOT
// TRIGGER. Presets do not depend on the memories: changing a memory later does not change a preset.
// File: spx90ii-presets.txt next to the patch. Line 0: current preset and pedal mode; then one line per preset.
var PFILE = "spx90ii-presets.txt";
var presets = [], pCur = -1, pFoot = 0, pClearArm = 0;
// Every change is written to the file at once. If the file cannot be written, the change is undone,
// so that the window never shows a list that would not be there after reopening the patch.
function pKeep() { return { list: presets.slice(), cur: pCur, foot: pFoot }; }
function pCommit(old) {
    if (savePresets()) return 1;
    presets = old.list; pCur = old.cur; pFoot = old.foot;
    pInfo(); pStat(pStatText + " — not saved, nothing changed");
    return 0;
}
function pSnap() { return { m: clone(edit), mem: cur, knob: knob, byp: bypass, ftrg: footTrig }; }
function savePresets() {
    var d = dirPath();
    if (!d) { pStat("Save the patch first"); return 0; }
    var f = new File(d + PFILE, "write", "TEXT");
    if (!f.isopen) { pStat("Write error: " + PFILE); return 0; }
    f.eof = 0;
    f.writeline("0, current " + (pCur + 1) + " pedal " + pFoot + ";");
    for (var i = 0; i < presets.length; i++) {
        var p = presets[i];
        f.writeline((i + 1) + ", mem " + p.mem + " knob " + p.knob + " byp " + p.byp + " ftrg " + p.ftrg + " " + progStr(p.m) + ";");
    }
    f.close();
    return 1;
}
function loadPresets() {
    presets = []; pCur = -1; pFoot = 0;
    var d = dirPath(); if (!d) return;
    var f = new File(d + PFILE, "read");
    if (!f.isopen) return;
    var cur0 = 0, list = [];
    while (f.position < f.eof) {
        var line = f.readline(4096);
        if (!line || line.length < 3) continue;
        line = line.replace(/;\s*$/, "");
        var c = line.indexOf(","); if (c < 0) continue;
        var n = parseInt(line.substring(0, c), 10);
        var t = line.substring(c + 1).replace(/^\s+|\s+$/g, "").split(/\s+/);
        if (n == 0) {
            for (var i = 0; i + 1 < t.length; i += 2) {
                if (t[i] == "current") cur0 = parseInt(t[i + 1], 10);
                if (t[i] == "pedal") pFoot = parseInt(t[i + 1], 10) ? 1 : 0;
            }
            continue;
        }
        if (isNaN(n) || n < 1) continue;
        var p = { m: clone(DEF), mem: 1, knob: 8, byp: 0, ftrg: 0 };
        p.m.name = "";
        for (var j = 0; j + 1 < t.length; j += 2) {
            var k = t[j], v = t[j + 1];
            if (k == "mem") p.mem = parseInt(v, 10);
            else if (k == "knob") p.knob = parseFloat(v);
            else if (k == "byp") p.byp = parseInt(v, 10) ? 1 : 0;
            else if (k == "ftrg") p.ftrg = parseInt(v, 10) ? 1 : 0;
            else if (k == "name") p.m.name = v.replace(/_/g, " ");
            else p.m[k] = parseFloat(v);
        }
        if (!ALG[p.m.algo]) continue;
        if (!p.m.name) p.m.name = ALG[p.m.algo].name || "PRESET";
        list.push([n, p]);
    }
    f.close();
    list.sort(function (a, b) { return a[0] - b[0]; });
    for (var q = 0; q < list.length; q++) presets.push(list[q][1]);
    pCur = (cur0 >= 1 && cur0 <= presets.length) ? cur0 - 1 : (presets.length ? 0 : -1);
}
var pStatText = "";
function pStat(t) { pStatText = t; messnamed.apply(this, ["spx_pstat", "set"].concat(String(t).split(/\s+/))); }
function pInfo() {                    // refresh the PRESETS window
    var n = presets.length;
    if (!n) messnamed("spx_pinfo", "set", "NO", "PRESETS");
    else if (pCur < 0) messnamed("spx_pinfo", "set", "-", "/", n);
    else messnamed("spx_pinfo", "set", "PRESET", pCur + 1, "/", n);
    if (pCur >= 0 && presets[pCur]) {
        var p = presets[pCur];
        messnamed.apply(this, ["spx_pname", "set"].concat(String(p.m.name || "-").split(/\s+/), ["·", "memory", p.mem, "·", "INPUT", fmtNum(p.knob, 1)], p.byp ? ["·", "BYPASS"] : [], p.ftrg ? ["·", "FOOT", "TRIGGER"] : []));
    } else messnamed("spx_pname", "set", "SAVE", "NEW", "stores", "the", "sound", "you", "hear", "now");
    messnamed("spx_plist", "clear");
    for (var i = 0; i < n; i++) messnamed.apply(this, ["spx_plist", "append", i + 1].concat(String(presets[i].m.name || "-").split(/\s+/)));
    if (pCur >= 0) messnamed("spx_plist", "set", pCur);
    messnamed("spx_pfoot", "set", pFoot);
}
function pinfo() { pInfo(); pStat(pStatText); }
function pReady() {
    if (!power || booting || !edit) { pStat("Switch the rack on (POWER) first"); return 0; }
    return 1;
}
function pRecall(i) {
    if (!pReady()) return;
    if (!presets.length) { pStat("No presets yet: press SAVE NEW"); showMsg("NO PRESETS", 1200); return; }
    i = Math.max(0, Math.min(presets.length - 1, i));
    var p = presets[i];
    pCur = i;
    edit = clone(p.m);
    cur = sel = p.mem;
    pIndex = 0; mode = "param";
    knob = Math.max(0, Math.min(10, p.knob)); out("ingain", knobToDb(knob));
    bypass = p.byp; out("bypass", bypass);
    footTrig = p.ftrg;
    sendAll();
    msgName = edit.name;
    showMsg("PRESET " + (i + 1) + "/" + presets.length, 1200);
    pInfo(); pStat("Preset " + (i + 1) + " loaded");
}
function psave() {
    if (!pReady()) return;
    var old = pKeep();
    presets.push(pSnap()); pCur = presets.length - 1;
    if (!pCommit(old)) return;
    msgName = edit.name; showMsg("PRESET " + (pCur + 1) + " SAVED", 1200); pStat("Saved as preset " + (pCur + 1));
    pInfo();
}
function pover() {
    if (!pReady()) return;
    if (pCur < 0 || !presets[pCur]) { psave(); return; }
    var old = pKeep();
    presets[pCur] = pSnap();
    if (!pCommit(old)) return;
    msgName = edit.name; showMsg("PRESET " + (pCur + 1) + " UPDATED", 1200); pStat("Preset " + (pCur + 1) + " overwritten");
    pInfo();
}
function pgo(n) { pRecall(Math.round(n) - 1); }
function pnext() { if (!presets.length) { pRecall(0); return; } pRecall(pCur < 0 || pCur >= presets.length - 1 ? 0 : pCur + 1); }
function pprev() { if (!presets.length) { pRecall(0); return; } pRecall(pCur <= 0 ? presets.length - 1 : pCur - 1); }
function pdel() {
    if (pCur < 0 || !presets[pCur]) { pStat("No preset selected"); return; }
    var gone = pCur + 1, old = pKeep();
    presets.splice(pCur, 1);
    if (pCur >= presets.length) pCur = presets.length - 1;
    if (!pCommit(old)) return;
    pInfo(); pStat("Preset " + gone + " deleted (the sound is not changed)");
}
function pclear() {
    if (!presets.length) { pStat("There are no presets"); return; }
    if (!pClearArm) {
        pClearArm = 1; pStat("Press CLEAR ALL again to delete all " + presets.length + " presets");
        var tk = new Task(function () { if (pClearArm) { pClearArm = 0; pStat("CLEAR ALL cancelled"); } }, this);
        tk.schedule(3000);
        return;
    }
    pClearArm = 0;
    var n = presets.length, old = pKeep();
    presets = []; pCur = -1;
    if (!pCommit(old)) return;
    pInfo(); pStat("All " + n + " presets deleted");
}
function pMove(d) {
    if (pCur < 0 || !presets[pCur]) { pStat("No preset selected"); return; }
    var j = pCur + d;
    if (j < 0 || j >= presets.length) return;
    var old = pKeep();
    var t = presets[pCur]; presets[pCur] = presets[j]; presets[j] = t; pCur = j;
    if (!pCommit(old)) return;
    pInfo(); pStat("Moved to number " + (j + 1));
}
function pup() { pMove(-1); }
function pdown() { pMove(1); }
function pfoot(v) {
    var old = pKeep();
    pFoot = v ? 1 : 0;
    if (!pCommit(old)) return;
    pInfo();
    pStat(pFoot ? "Foot switch: next / previous PRESET" : "Foot switch: memories (F.SW MEMORY RCL range)");
}
function toggleBypass() { if (!power) return; bypass = 1 - bypass; out("bypass", bypass); mgraphics.redraw(); }
function flashJack(w) {
    if (w == 1) jackFlash = 1; else jackFlash2 = 1;
    var tk = new Task(function () { jackFlash = 0; jackFlash2 = 0; mgraphics.redraw(); }, this);
    tk.schedule(150);
}
function bank(name) {
    FILE = String(name);
    loadMems();
    sel = cur = (bootMem >= 1 && bootMem <= 99 && mems[bootMem]) ? bootMem : (mems[rangeFirst] ? rangeFirst : 1);
    if (power) recall(cur);
    showMsg("BANK LOADED", 1200);
}
function reload() { loadMems(); loadPresets(); pInfo(); if (power) recall(cur); mgraphics.redraw(); }
function init() {
    if (inited) return;
    inited = 1;
    loadMems();
    sel = cur = (bootMem >= 1 && bootMem <= 99 && mems[bootMem]) ? bootMem : 1;
    edit = mems[cur] ? clone(mems[cur]) : clone(DEF);
    if (!edit.name) edit.name = "";
    out("ingain", knobToDb(knob));
    loadPresets(); pInfo(); pStat("");
    mgraphics.redraw();
}
function loadbang() { inited = 0; init(); }

// ---------------- blinking ----------------
var blinkTask = new Task(function () { blinkOn = 1 - blinkOn; if (power && (sel != cur || mode == "title" || mode == "range")) mgraphics.redraw(); }, this);
blinkTask.interval = 300;
blinkTask.repeat();

var repTask = new Task(function () {
    if (!repeatKey) { repTask.cancel(); return; }
    repeatCount++;
    if (repeatCount < 7) return;
    var m = repeatCount > 60 ? 100 : (repeatCount > 25 ? 10 : 1);
    doKey(repeatKey, m);
}, this);
repTask.interval = 60;

// ---------------- front panel keys ----------------
function doKey(k, mult) {
    mult = mult || 1;
    if (k == "power") { setPower(!power); return; }
    if (!power || booting) return;
    if (k == "dup") dataStep(1, mult);
    else if (k == "ddown") dataStep(-1, mult);
    else if (k == "mup" || k == "mdown") {
        var md = k == "mup" ? 1 : -1;
        if (mode == "midictl") bankCh[midiBank] = Math.max(0, Math.min(17, bankCh[midiBank] + md));
        else if (mode == "pgmchg") pgmMap[midiBank][pgmSel - 1] = Math.max(1, Math.min(99, pgmMap[midiBank][pgmSel - 1] + md * mult));
        else if (mode == "title" || mode == "range") { }   // with UTILITY on, the MEMORY keys do not choose a memory (manual p. 8)
        else sel = md > 0 ? (sel >= 99 ? 1 : sel + 1) : (sel <= 1 ? 99 : sel - 1);
    }
    else if (k == "param") {
        if (mode == "title") titleCursor = Math.max(0, titleCursor - 1);
        else if (mode == "range") rangeField = 1 - rangeField;
        else if (mode == "bal" || mode == "lvl") mode = "param";
        else { var n = edit ? ALG[edit.algo].params.length : 0; if (n) pIndex = (pIndex + 1) % n; }
    }
    else if (k == "bal") {
        if (mode == "title") titleCursor = Math.min(15, titleCursor + 1);
        else if (mode == "bal") mode = "lvl";
        else if (mode != "range") mode = "bal";
    }
    else if (k == "store") store(sel);
    else if (k == "recall") recall(sel);
    else if (k == "util") {
        if (mode == "title") mode = "midictl";
        else if (mode == "midictl") mode = "pgmchg";
        else if (mode == "pgmchg") { mode = "range"; rangeField = 0; }
        else if (mode == "range") { mode = "param"; saveMems(); }
        else { mode = "title"; titleCursor = 0; }
    }
    else if (k == "foottrig") footTrig = 1 - footTrig;
    else if (k == "bypass") toggleBypass();
    else if (k == "jack1") foot();
    else if (k == "jack2") bypassfoot();
    mgraphics.redraw();
}

// ---------------- LCD ----------------
function lcdLines() {
    if (!power) return ["", ""];
    if (booting) return [" YAMAHA SPX90II ", "DIGITAL MULTI-FX"];
    var l1 = edit ? edit.name : "", l2 = "";
    if (mode == "title") { l2 = "EDIT TITLE"; }
    else if (mode == "midictl") {
        l1 = "MIDI CONTROL";
        var cv = chText(bankCh[midiBank]).replace(/^\s+/, ""); while (cv.length < 5) cv = " " + cv;
        l2 = "BANK:" + "ABCD".charAt(midiBank) + "  ch=" + cv;
    }
    else if (mode == "pgmchg") {
        l1 = "MIDI PGM CHANGE";
        l2 = "PGM" + pad3(pgmSel) + " = MEM" + pad3(pgmMap[midiBank][pgmSel - 1]);
    }
    else if (mode == "range") {
        l1 = "F.SW MEMORY RCL";
        l2 = " RANGE " + (rangeField == 0 && blinkOn ? "  " : (rangeFirst < 10 ? " " : "") + rangeFirst) + " TO "
            + (rangeField == 1 && blinkOn ? "  " : (rangeLast < 10 ? " " : "") + rangeLast);
    }
    else if (!edit) { l2 = ""; }
    else if (mode == "bal") l2 = "BALANCE= " + Math.round(edit.bal) + "%";
    else if (mode == "lvl") l2 = "OUT LVL= " + Math.round(edit.lvl) + "%";
    else {
        var ps = ALG[edit.algo].params;
        var pp = ps[pIndex];
        if (!ps.length) l2 = "";
        else if (pp.action) { var tx = frzText(pp); l2 = tx ? tx : pp.lab; }
        else l2 = pp.lab + "= " + fmtVal(pp, edit[pp.k]);
    }
    if (msgText) { l2 = msgText; if (msgName) l1 = msgName; }
    return [l1, l2];
}

// ---------------- drawing ----------------
var g = mgraphics;
function rgb(r, gg, b, a) { g.set_source_rgba(r, gg, b, a === undefined ? 1 : a); }
function rrect(x, y, w, h, r) { g.rectangle_rounded(x, y, w, h, r, r); }
function text(s, x, y, size, font, align) {
    font = font || "Arial";
    if (font.indexOf(" Bold") > 0) g.select_font_face(font.replace(" Bold", ""), "normal", "bold");
    else g.select_font_face(font);
    g.set_font_size(size);
    var tw = g.text_measure(s)[0];
    if (align == "c") x -= tw / 2; else if (align == "r") x -= tw;
    g.move_to(x, y);
    g.show_text(s);
}
var SEG = { 0: "abcdef", 1: "bc", 2: "abged", 3: "abgcd", 4: "fgbc", 5: "afgcd", 6: "afgedc", 7: "abc", 8: "abcdefg", 9: "abcfgd" };
function digit(x, y, w, h, d, on) {
    var t = 4.5, segs = on ? SEG[d] : "";
    var all = "abcdefg";
    for (var i = 0; i < 7; i++) {
        var s = all.charAt(i);
        if (on && segs.indexOf(s) >= 0) rgb(1, 0.12, 0.08); else rgb(0.22, 0.03, 0.03);
        if (s == "a") g.rectangle(x + t, y, w - 2 * t, t);
        if (s == "g") g.rectangle(x + t, y + h / 2 - t / 2, w - 2 * t, t);
        if (s == "d") g.rectangle(x + t, y + h - t, w - 2 * t, t);
        if (s == "f") g.rectangle(x, y + t, t, h / 2 - 1.5 * t);
        if (s == "b") g.rectangle(x + w - t, y + t, t, h / 2 - 1.5 * t);
        if (s == "e") g.rectangle(x, y + h / 2 + t / 2, t, h / 2 - 1.5 * t);
        if (s == "c") g.rectangle(x + w - t, y + h / 2 + t / 2, t, h / 2 - 1.5 * t);
        g.fill();
    }
}
function key(id, x, y, w, h, label, led, ledOn, tri) {
    hits.push({ id: id, x: x, y: y, w: w, h: h });
    var pr = pressed == id;
    rgb(0.30, 0.62, 0.40); rrect(x - 3, y - 3, w + 6, h + 6, 5); g.fill();           // green trim (SPX90 II)
    rgb(0.05, 0.05, 0.05); rrect(x - 1, y - 1, w + 2, h + 2, 4); g.fill();
    if (pr) rgb(0.42, 0.42, 0.43); else rgb(0.27, 0.27, 0.28);
    rrect(x, y, w, h, 3); g.fill();
    rgb(1, 1, 1, pr ? 0.05 : 0.12); g.rectangle(x + 2, y + 1, w - 4, 2); g.fill();
    rgb(0.93, 0.93, 0.93);
    if (tri) {
        g.set_line_width(1.6);
        var cx = x + w / 2, cy = y + h / 2, s = Math.min(w, h) * 0.30;
        if (tri == "up") { g.move_to(cx, cy - s); g.line_to(cx + s, cy + s * 0.75); g.line_to(cx - s, cy + s * 0.75); }
        else { g.move_to(cx, cy + s); g.line_to(cx + s, cy - s * 0.75); g.line_to(cx - s, cy - s * 0.75); }
        g.close_path(); g.stroke();
    }
    if (label) {
        var ls = label.split("\n");
        for (var i = 0; i < ls.length; i++) text(ls[i], x + w / 2, y + h / 2 + 4 + (i - (ls.length - 1) / 2) * 10 + (led ? 4 : 0), 8.5, "Arial Bold", "c");
    }
    if (led) {
        if (ledOn && power) rgb(1, 0.15, 0.1); else rgb(0.30, 0.07, 0.06);
        g.rectangle(x + w / 2 - 6, y + 5, 12, 4); g.fill();
    }
}
function paint() {
    if (!inited) init();
    var sz = mgraphics.size, bw = sz[0], bh = sz[1];   // actual size (edit or presentation mode)
    g.scale(bw / W0, bh / H0);
    hits = [];
    // faceplate
    rgb(0.13, 0.13, 0.14); g.rectangle(0, 0, W0, H0); g.fill();
    rgb(0.22, 0.22, 0.23); g.rectangle(0, 0, W0, 3); g.fill();
    rgb(0.06, 0.06, 0.06); g.rectangle(0, H0 - 3, W0, 3); g.fill();
    // rack ears
    rgb(0.10, 0.10, 0.11); g.rectangle(0, 0, 42, H0); g.fill(); g.rectangle(W0 - 42, 0, 42, H0); g.fill();
    rgb(0.02, 0.02, 0.02);
    rrect(9, 18, 24, 11, 5); g.fill(); rrect(9, H0 - 29, 24, 11, 5); g.fill();
    rrect(W0 - 33, 18, 24, 11, 5); g.fill(); rrect(W0 - 33, H0 - 29, 24, 11, 5); g.fill();

    // POWER
    rgb(0.9, 0.9, 0.9); text("POWER", 92, 30, 8, "Arial Bold", "c");
    hits.push({ id: "power", x: 70, y: 38, w: 44, h: 44 });
    rgb(0.05, 0.05, 0.05); g.rectangle(68, 36, 48, 48); g.fill();
    if (power) rgb(0.62, 0.62, 0.62); else rgb(0.80, 0.80, 0.80);
    g.rectangle(power ? 72 : 70, power ? 40 : 38, 44 - (power ? 4 : 0), 44 - (power ? 4 : 0)); g.fill();
    rgb(0.9, 0.9, 0.9); text("▲ON  ▲OFF", 92, 98, 7, "Arial", "c");

    // INPUT knob
    var kx = 165, ky = 60, kr = 17;
    rgb(0.9, 0.9, 0.9); text("INPUT", kx, 30, 8, "Arial Bold", "c");
    text("0", kx - 18, 96, 7, "Arial", "c"); text("10", kx + 19, 96, 7, "Arial", "c");
    g.set_line_width(1);
    for (var t = 0; t <= 10; t++) {
        var a = (-135 + 27 * t - 90) * Math.PI / 180;
        g.move_to(kx + Math.cos(a) * (kr + 3), ky + Math.sin(a) * (kr + 3));
        g.line_to(kx + Math.cos(a) * (kr + 7), ky + Math.sin(a) * (kr + 7)); g.stroke();
    }
    hits.push({ id: "knob", x: kx - kr - 6, y: ky - kr - 6, w: 2 * kr + 12, h: 2 * kr + 12 });
    rgb(0.03, 0.03, 0.03); g.ellipse(kx - kr, ky - kr, 2 * kr, 2 * kr); g.fill();
    rgb(0.25, 0.25, 0.26); g.ellipse(kx - kr + 3, ky - kr + 3, 2 * kr - 6, 2 * kr - 6); g.fill();
    var ka = (-135 + 27 * knob - 90) * Math.PI / 180;
    rgb(0.95, 0.95, 0.95); g.set_line_width(2.5);
    g.move_to(kx + Math.cos(ka) * 4, ky + Math.sin(ka) * 4); g.line_to(kx + Math.cos(ka) * (kr - 2), ky + Math.sin(ka) * (kr - 2)); g.stroke();

    // black display window
    rgb(0.02, 0.02, 0.02); g.rectangle(205, 16, 600, 93); g.fill();
    rgb(0.25, 0.25, 0.25); g.set_line_width(1); g.rectangle(205, 16, 600, 93); g.stroke();
    rgb(0.92, 0.92, 0.92); text("YAMAHA", 270, 55, 17, "Arial Black", "c");
    rgb(0.75, 0.75, 0.78); text("SPX90", 222, 80, 20, "Arial Black", "l");
    g.set_line_width(1.2); g.rectangle(302, 64, 22, 20); g.stroke(); text("II", 313, 79, 13, "Times New Roman Bold", "c");
    // vumetre
    var lvDb = levelVal > 0 ? 20 * Math.log(levelVal) / Math.LN10 : -100;
    var TH = [-0.5, -3, -6, -10, -15, -20, -30], LB = ["0", "-3", "-6", "-10", "-15", "-20", "-30"];
    for (var i = 0; i < 7; i++) {
        var on = power && !booting && lvDb >= TH[i];
        if (i == 0) { if (on) rgb(1, 0.15, 0.1); else rgb(0.25, 0.05, 0.04); }
        else { if (on) rgb(0.25, 1, 0.3); else rgb(0.05, 0.2, 0.07); }
        g.rectangle(355, 24 + i * 11, 15, 8); g.fill();
        rgb(0.7, 0.7, 0.7); text(LB[i], 375, 31 + i * 11, 7, "Arial", "l");
    }
    // memory number
    var showNum = power && !booting && !(sel != cur && !blinkOn);
    digit(410, 30, 26, 48, Math.floor(sel / 10), showNum && sel >= 10);
    digit(442, 30, 26, 48, sel % 10, showNum);
    rgb(0.7, 0.7, 0.7); text("MEMORY", 440, 97, 8, "Arial Bold", "c");
    // LCD
    var lx = 510, ly = 36, lw = 282, lh = 54;
    rgb(0.35, 0.35, 0.35); g.rectangle(lx - 4, ly - 4, lw + 8, lh + 8); g.fill();
    if (power) rgb(0.64, 0.73, 0.22); else rgb(0.20, 0.23, 0.12);
    g.rectangle(lx, ly, lw, lh); g.fill();
    var L = lcdLines();
    for (var r = 0; r < 2; r++) {
        var s = pad(L[r], 16);
        for (var c = 0; c < 16; c++) {
            var cx = lx + 5 + c * 17.1, cy = ly + 4 + r * 24;
            if (power) { rgb(0.56, 0.65, 0.18); g.rectangle(cx, cy, 15, 21); g.fill(); }
            var ch = s.charAt(c);
            if (mode == "title" && r == 0 && c == titleCursor && power && !booting && blinkOn) { rgb(0.08, 0.1, 0.02); g.rectangle(cx, cy + 19, 15, 2); g.fill(); }
            if (ch != " " && power) { rgb(0.08, 0.1, 0.02); text(ch, cx + 7.5, cy + 17, 19, "Courier New Bold", "c"); }
        }
    }
    // group 1: PARAMETER / DATA / BALANCE
    key("param", 838, 44, 54, 36, "PARAM-\nETER", 1, mode == "param");
    key("dup", 900, 12, 54, 46, null, 0, 0, "up");
    key("ddown", 900, 66, 54, 46, null, 0, 0, "down");
    key("bal", 962, 44, 58, 36, "BALANCE", 1, mode == "bal" || mode == "lvl");
    // group 2: STORE / MEMORY / RECALL
    key("store", 1042, 44, 54, 36, "STORE");
    key("mup", 1104, 12, 54, 46, null, 0, 0, "up");
    key("mdown", 1104, 66, 54, 46, null, 0, 0, "down");
    key("recall", 1166, 44, 58, 36, "RECALL");
    // group 3: UTILITY / FOOT TRIGGER / BYPASS
    key("util", 1240, 44, 50, 36, "UTILITY", 1, mode == "title" || mode == "range" || mode == "midictl" || mode == "pgmchg");
    key("foottrig", 1298, 12, 54, 46, "FOOT\nTRIGGER", 1, footTrig);
    key("bypass", 1298, 66, 54, 46, "BYPASS", 1, bypass);
    // footswitch jacks
    var jx = [[1376, 34, "jack1", "MEMORY\nTRIGGER", jackFlash], [1376, 88, "jack2", "BYPASS", jackFlash2]];
    for (var j = 0; j < 2; j++) {
        var J = jx[j];
        hits.push({ id: J[2], x: J[0] - 12, y: J[1] - 12, w: 24, h: 24 });
        rgb(0.55, 0.55, 0.55); g.set_line_width(1); g.move_to(1352, J[1]); g.line_to(J[0] - 11, J[1]); g.stroke();
        rgb(0.6, 0.6, 0.62); g.ellipse(J[0] - 11, J[1] - 11, 22, 22); g.fill();
        if (J[4]) rgb(0.3, 0.9, 0.4); else rgb(0.02, 0.02, 0.02);
        g.ellipse(J[0] - 7, J[1] - 7, 14, 14); g.fill();
        rgb(0.9, 0.9, 0.9);
        var ls = J[3].split("\n");
        for (var q = 0; q < ls.length; q++) text(ls[q], J[0] + 14, J[1] - 1 + q * 9 - (ls.length - 1) * 4, 6.5, "Arial Bold", "l");
    }
}

// ---------------- ratoli ----------------
function hitTest(x, y) {
    var sz = mgraphics.size, bw = sz[0], bh = sz[1];   // actual size (edit or presentation mode)
    x = x * W0 / bw; y = y * H0 / bh;
    for (var i = hits.length - 1; i >= 0; i--) {
        var h = hits[i];
        if (x >= h.x && x <= h.x + h.w && y >= h.y && y <= h.y + h.h) return h.id;
    }
    return null;
}
function onclick(x, y, but, cmd, shift) {
    var id = hitTest(x, y);
    if (!id) return;
    if (id == "knob") { dragKnob = 1; dragY = y; dragKnob0 = knob; return; }
    pressed = id;
    doKey(id, 1);
    if (id == "dup" || id == "ddown" || id == "mup" || id == "mdown") {
        repeatKey = id; repeatCount = 0; repTask.repeat();
    }
    mgraphics.redraw();
}
onclick.local = 1;
function ondrag(x, y, but) {
    if (dragKnob) {
        if (!but) { dragKnob = 0; return; }
        knob = Math.max(0, Math.min(10, dragKnob0 + (dragY - y) / 12));
        out("ingain", knobToDb(knob));
        mgraphics.redraw();
        return;
    }
    if (!but) { pressed = null; repeatKey = null; repTask.cancel(); mgraphics.redraw(); }
}
ondrag.local = 1;
function ondblclick(x, y) { if (hitTest(x, y) == "knob") { knob = 8; out("ingain", 0); mgraphics.redraw(); } }
ondblclick.local = 1;
function onresize(w, h) { mgraphics.redraw(); }
onresize.local = 1;
