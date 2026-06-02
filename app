<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cinematic AI - Text to Video Creator</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:ital,wght=0,500;0,700;1,400&family=JetBrains+Mono&display=swap" rel="stylesheet">
    <!-- Lucide Icons -->
    <script src="https://unpkg.com/lucide@latest"></script>
    
    <script type="module">
     // Import the functions you need from the SDKs you need
     import { initializeApp } from "https://www.gstatic.com/firebasejs/12.14.0/firebase-app.js";
     import { getAnalytics } from "https://www.gstatic.com/firebasejs/12.14.0/firebase-analytics.js";
    // TODO: Add SDKs for Firebase products that you want to use
    // https://firebase.google.com/docs/web/setup#available-libraries

    // Your web app's Firebase configuration
    // For Firebase JS SDK v7.20.0 and later, measurementId is optional
    const firebaseConfig = {
    apiKey: "AIzaSyCpgECU7mSIYAxn3jzJ7fGQwCw-8w949V0",
    authDomain: "cinematic-c5ce0.firebaseapp.com",
    projectId: "cinematic-c5ce0",
    storageBucket: "cinematic-c5ce0.firebasestorage.app",
    messagingSenderId: "329257179753",
    appId: "1:329257179753:web:dd204a6b14fc3130cbe0f8",
    measurementId: "G-ECZ5JWNB04"
    };

     // Initialize Firebase
     const app = initializeApp(firebaseConfig);
    const analytics = getAnalytics(app);
    </script>
    
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #0b0f19;
        }
        .serif-title {
            font-family: 'Playfair Display', serif;
        }
        .mono-text {
            font-family: 'JetBrains Mono', monospace;
        }
        /* Custom scrollbar optimization */
        ::-webkit-scrollbar {
            width: 6px;
            height: 6px;
        }
        ::-webkit-scrollbar-track {
            background: #0f172a;
        }
        ::-webkit-scrollbar-thumb {
            background: #334155;
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #475569;
        }
    </style>
</head>
<body class="text-slate-100 min-h-screen flex flex-col selection:bg-indigo-500 selection:text-white">

    <!-- Navigation / Header -->
    <header class="border-b border-slate-800 bg-slate-900/80 backdrop-blur-md sticky top-0 z-50 px-6 py-4 flex items-center justify-between">
        <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-indigo-500 via-purple-500 to-pink-500 flex items-center justify-center shadow-lg shadow-indigo-500/20">
                <i data-lucide="clapperboard" class="w-5 h-5 text-white"></i>
            </div>
            <div>
                <h1 class="font-extrabold text-lg tracking-tight bg-gradient-to-r from-white via-slate-200 to-indigo-400 bg-clip-text text-transparent flex items-center gap-2">
                    Cinematic AI <span class="text-xs px-2 py-0.5 rounded-full bg-indigo-500/20 border border-indigo-500/30 text-indigo-300 font-medium">Studio</span>
                </h1>
                <p class="text-xs text-slate-400">Generate full-fledged cinematic videos with visual scripts, native narration, and transitions</p>
            </div>
        </div>
        <div class="flex items-center gap-4">
            <div id="api-status-indicator" class="flex items-center gap-2 text-xs bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 px-3 py-1.5 rounded-full">
                <span class="w-2.5 h-2.5 rounded-full bg-emerald-400 animate-pulse"></span>
                <span>Gemini Multilingual engine Active</span>
            </div>
        </div>
    </header>

    <!-- Main Workspace Grid -->
    <main class="flex-1 max-w-7xl w-full mx-auto p-4 md:p-6 grid grid-cols-1 lg:grid-cols-12 gap-6">
        
        <!-- Left Panel: Video Composer (Storyboard / Prompter) -->
        <section class="lg:col-span-7 flex flex-col gap-6">
            
            <!-- Creator Control Input -->
            <div class="bg-slate-900/60 border border-slate-800/80 rounded-2xl p-6 shadow-xl relative overflow-hidden">
                <div class="absolute top-0 right-0 w-32 h-32 bg-indigo-500/10 rounded-full blur-3xl pointer-events-none"></div>
                
                <h2 class="text-base font-bold text-slate-200 mb-4 flex items-center gap-2">
                    <i data-lucide="sparkles" class="w-4 h-4 text-indigo-400"></i>
                    <span>၁။ ဗီဒီယိုအကြောင်းအရာ ရေးသားရန် (Write Theme)</span>
                </h2>
                
                <div class="space-y-4">
                    <div>
                        <textarea id="video-theme-input" 
                            class="w-full bg-slate-950 border border-slate-800 focus:border-indigo-500 focus:ring-1 focus:ring-indigo-500 rounded-xl p-4 text-sm text-slate-200 placeholder:text-slate-500 transition-all duration-200 outline-none resize-none" 
                            rows="3" 
                            placeholder="ဥပမာ- ရှေးဟောင်းပုဂံပြည်၏ ညနေဆည်းဆာအလှနှင့် ဘုရားစေတီပုထိုးများ..."></textarea>
                    </div>

                    <!-- Voiceover & Style Controls -->
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div>
                            <label class="block text-xs font-semibold text-slate-400 mb-1.5 flex items-center gap-1.5">
                                <i data-lucide="mic" class="w-3.5 h-3.5 text-slate-400"></i> Narrator Voice Style (အသံပုံစံ)
                            </label>
                            <select id="narrator-voice" class="w-full bg-slate-950 border border-slate-800 focus:border-indigo-500 rounded-xl px-3 py-2 text-sm text-slate-200 outline-none cursor-pointer">
                                <option value="Zephyr" selected>မြန်မာအသံ - ကြည်လင်ပျော့ပျောင်းသော (Warm Female)</option>
                                <option value="Charon">မြန်မာအသံ - တည်ငြိမ်လေးနက်သော (Deep Male)</option>
                                <option value="Puck">မြန်မာအသံ - တက်ကြွရွှင်လန်းသော (Upbeat Energetic)</option>
                                <option value="Kore">မြန်မာအသံ - အာဏာသံပါသော (Firm Authority)</option>
                            </select>
                        </div>
                        <div>
                            <label class="block text-xs font-semibold text-slate-400 mb-1.5 flex items-center gap-1.5">
                                <i data-lucide="music" class="w-3.5 h-3.5 text-slate-400"></i> Background Score (နောက်ခံတေးဂီတ)
                            </label>
                            <select id="music-style" class="w-full bg-slate-950 border border-slate-800 focus:border-indigo-500 rounded-xl px-3 py-2 text-sm text-slate-200 outline-none cursor-pointer">
                                <option value="ambient" selected>Ambient Cosmic Drone</option>
                                <option value="cyberpunk">Cyberpunk Synthwave</option>
                                <option value="cinematic">Cinematic Orchestral</option>
                                <option value="none">Mute Soundtrack</option>
                            </select>
                        </div>
                    </div>

                    <div class="flex justify-between items-center pt-2">
                        <span class="text-xs text-slate-400 flex items-center gap-1">
                            <i data-lucide="info" class="w-3.5 h-3.5 text-indigo-400"></i> မြန်မာစာသားဖြင့် ရေးသားပါက မြန်မာစကားသံ ပီပီသသ ထွက်ရှိပါမည်။
                        </span>
                        <button id="generate-script-btn" class="bg-indigo-600 hover:bg-indigo-500 active:scale-95 text-white text-sm font-semibold px-5 py-2.5 rounded-xl flex items-center gap-2 transition-all duration-200 shadow-lg shadow-indigo-600/20">
                            <span>Write Script with AI</span>
                            <i data-lucide="arrow-right" class="w-4 h-4"></i>
                        </button>
                    </div>
                </div>
            </div>

            <!-- Storyboard Scenes Row -->
            <div class="flex-1 flex flex-col gap-4">
                <div class="flex justify-between items-center px-2">
                    <h2 class="text-base font-bold text-slate-200 flex items-center gap-2">
                        <i data-lucide="film" class="w-4 h-4 text-indigo-400"></i>
                        <span>၂။ Storyboard & Scene Assets (ဇာတ်ကွက်ပြင်ဆင်ခြင်း)</span>
                    </h2>
                    <div class="flex items-center gap-2">
                        <button id="add-scene-btn" class="hidden bg-indigo-600/30 hover:bg-indigo-600/50 text-indigo-300 border border-indigo-500/20 text-xs font-semibold px-3 py-1.5 rounded-lg flex items-center gap-1.5 transition">
                            <i data-lucide="plus" class="w-3.5 h-3.5"></i>
                            <span>Add Scene (+)</span>
                        </button>
                        <button id="generate-all-assets-btn" class="hidden bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-semibold px-4 py-1.5 rounded-lg items-center gap-1.5 transition-all duration-200 shadow-md shadow-emerald-600/20">
                            <i data-lucide="zap" class="w-3.5 h-3.5"></i>
                            <span>Generate All Assets</span>
                        </button>
                    </div>
                </div>

                <!-- Storyboard Timeline Container -->
                <div id="storyboard-container" class="space-y-4 max-h-[580px] overflow-y-auto pr-1">
                    <!-- Default State Placeholder -->
                    <div id="storyboard-placeholder" class="border border-dashed border-slate-800 rounded-2xl p-10 text-center bg-slate-900/20">
                        <div class="w-12 h-12 rounded-full bg-slate-800/50 flex items-center justify-center mx-auto mb-3">
                            <i data-lucide="video" class="w-6 h-6 text-slate-500"></i>
                        </div>
                        <p class="text-sm text-slate-300 font-semibold mb-1">ဇာတ်ညွှန်း မရှိသေးပါ</p>
                        <p class="text-xs text-slate-500 max-w-sm mx-auto">အပေါ်ရှိ အကွက်တွင် ဗီဒီယိုအကြောင်းအရာ ရေးသားပြီး "Write Script" ကို နှိပ်၍ ဇာတ်ကွက်များ ဖန်တီးပါ။</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Right Panel: Video Player, Compilation, & Downloader -->
        <section class="lg:col-span-5 flex flex-col gap-6">
            
            <!-- Custom Canvas Cinematic Player -->
            <div class="bg-slate-900 border border-slate-800 rounded-2xl overflow-hidden shadow-2xl flex flex-col">
                <!-- Player Header -->
                <div class="px-4 py-3 bg-slate-950 border-b border-slate-800/80 flex items-center justify-between">
                    <div class="flex items-center gap-2">
                        <span class="w-2.5 h-2.5 rounded-full bg-rose-500"></span>
                        <span class="text-xs font-semibold text-slate-300 uppercase tracking-widest mono-text">Preview Monitor</span>
                    </div>
                    <div id="player-time" class="text-xs text-slate-400 mono-text">0:00 / 0:00</div>
                </div>

                <!-- Canvas Preview Area -->
                <div class="relative bg-black aspect-video flex items-center justify-center overflow-hidden group">
                    <canvas id="video-canvas" width="640" height="360" class="w-full h-full object-cover shadow-inner"></canvas>
                    
                    <!-- Subtitle text overlay layer (Double-Line Ready) -->
                    <div id="player-subtitle-overlay" class="absolute bottom-6 left-4 right-4 text-center pointer-events-none flex flex-col items-center gap-1">
                        <span id="sub-line-1" class="bg-black/85 text-white px-4 py-1 rounded-lg text-sm md:text-base border border-slate-700/50 shadow-lg serif-title font-medium hidden"></span>
                        <span id="sub-line-2" class="bg-black/85 text-white px-4 py-1 rounded-lg text-sm md:text-base border border-slate-700/50 shadow-lg serif-title font-medium hidden"></span>
                    </div>

                    <!-- Overlay Controls / States -->
                    <div id="player-overlay" class="absolute inset-0 bg-slate-950/80 backdrop-blur-sm flex flex-col items-center justify-center p-6 text-center transition-all duration-300">
                        <div class="w-16 h-16 rounded-full bg-slate-800 border border-slate-700 flex items-center justify-center shadow-lg mb-4">
                            <i data-lucide="play" class="w-7 h-7 text-slate-300"></i>
                        </div>
                        <p class="text-sm font-semibold text-slate-200">ဇာတ်ကွက်ဖိုင်များ အဆင်သင့်ပြင်ပါ</p>
                        <p class="text-xs text-slate-400 mt-1 max-w-xs">ဇာတ်ကွက်တစ်ခုချင်းစီအတွက် ပုံနှင့် အသံဖိုင်များကို ဖန်တီး (သို့မဟုတ်) တင်သွင်းပြီးမှ စမ်းသပ်ကြည့်ရှုနိုင်မည် ဖြစ်သည်။</p>
                    </div>
                </div>

                <!-- Control Bar -->
                <div class="px-4 py-3 bg-slate-950/50 flex flex-col gap-3">
                    <!-- Progress track -->
                    <div id="progress-bar-container" class="relative w-full h-1.5 bg-slate-800 rounded-full cursor-pointer overflow-hidden">
                        <div id="progress-bar-fill" class="h-full bg-indigo-500 w-0 rounded-full transition-all duration-100"></div>
                    </div>

                    <div class="flex items-center justify-between">
                        <div class="flex items-center gap-3">
                            <button id="play-btn" class="p-2 rounded-lg hover:bg-slate-800 text-slate-300 hover:text-white transition-all active:scale-95" disabled>
                                <i data-lucide="play" class="w-5 h-5"></i>
                            </button>
                            <button id="stop-btn" class="p-2 rounded-lg hover:bg-slate-800 text-slate-300 hover:text-white transition-all active:scale-95" disabled>
                                <i data-lucide="square" class="w-4 h-4"></i>
                            </button>
                            <span class="w-px h-4 bg-slate-800"></span>
                            <div class="flex items-center gap-2">
                                <button id="bg-sound-btn" class="p-2 rounded-lg text-slate-400 hover:text-slate-200">
                                    <i data-lucide="music" class="w-4 h-4"></i>
                                </button>
                                <input type="range" id="bg-sound-volume" min="0" max="1" step="0.05" value="0.2" class="w-16 accent-indigo-500 bg-slate-800 rounded-lg appearance-none h-1 cursor-pointer">
                            </div>
                        </div>
                        
                        <div class="flex items-center gap-2">
                            <button id="open-recorder-btn" class="bg-indigo-600 hover:bg-indigo-500 disabled:bg-slate-800 disabled:text-slate-500 disabled:shadow-none font-semibold text-xs text-white px-4 py-2 rounded-lg flex items-center gap-1.5 transition-all" disabled>
                                <i data-lucide="video" class="w-4 h-4"></i>
                                <span>Export Video (MP4/WebM)</span>
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Export Status Box -->
            <div id="exporter-box" class="bg-slate-900 border border-slate-800 rounded-2xl p-6 hidden">
                <div class="flex items-center justify-between mb-4">
                    <h3 class="text-sm font-bold text-slate-200 flex items-center gap-2">
                        <i data-lucide="clapperboard" class="w-4 h-4 text-emerald-400"></i>
                        <span>Cinematic Video Renderer</span>
                    </h3>
                    <span id="export-percentage" class="text-xs font-semibold text-emerald-400 mono-text">0%</span>
                </div>
                
                <div class="w-full bg-slate-950 h-2 rounded-full overflow-hidden mb-4">
                    <div id="export-progress-fill" class="h-full bg-gradient-to-r from-emerald-500 to-teal-400 w-0 rounded-full transition-all"></div>
                </div>

                <p id="export-status-label" class="text-xs text-slate-400 mb-4">Encoding dynamic image frame vectors and mixing narration sound fields...</p>

                <div class="flex justify-end gap-3">
                    <button id="cancel-export-btn" class="text-xs text-slate-400 hover:text-slate-200 px-3 py-2">Cancel</button>
                    <button id="download-video-btn" class="hidden bg-emerald-600 hover:bg-emerald-500 text-white font-bold text-xs px-5 py-2 rounded-lg flex items-center gap-1.5 transition-all shadow-md shadow-emerald-600/15">
                        <i data-lucide="download" class="w-4 h-4"></i>
                        <span>Save Completed Video</span>
                    </button>
                </div>
            </div>

            <!-- Creator Guidelines Card -->
            <div class="bg-slate-900/40 border border-slate-800/60 rounded-2xl p-5 space-y-3">
                <h4 class="text-xs font-bold text-slate-300 uppercase tracking-widest flex items-center gap-2">
                    <i data-lucide="list-checks" class="w-4 h-4 text-indigo-400"></i> အသုံးပြုပုံ အဆင့်ဆင့်
                </h4>
                <ul class="space-y-2 text-xs text-slate-400">
                    <li class="flex items-start gap-2">
                        <span class="w-1.5 h-1.5 rounded-full bg-indigo-500 mt-1"></span>
                        <span>ဗီဒီယို ဖန်တီးလိုသော အကြောင်းအရာကို ရေးသားပြီး <strong>Write Script with AI</strong> ကို နှိပ်ပါ။</span>
                    </li>
                    <li class="flex items-start gap-2">
                        <span class="w-1.5 h-1.5 rounded-full bg-indigo-500 mt-1"></span>
                        <span>ဇာတ်ကွက်တိုင်းတွင် <strong>AI စနစ်ဖြင့် ပုံနှင့် အသံဖန်တီးနိုင်သလို</strong>၊ မိမိကိုယ်ပိုင် <strong>ပုံနှင့် အသံများကိုလည်း တိုက်ရိုက် Upload တင်သွင်းနိုင်ပါသည်</strong>။</span>
                    </li>
                    <li class="flex items-start gap-2">
                        <span class="w-1.5 h-1.5 rounded-full bg-indigo-500 mt-1"></span>
                        <span>မြန်မာစာလုံးဖြင့် ရေးသားထားသော စာများကို Gemini TTS က <strong>မြန်မာစကားသံ အစစ်အမှန်အတိုင်း ပီပီသသ</strong> ရွတ်ဖတ်ပေးပါမည်။</span>
                    </li>
                </ul>
            </div>
        </section>
    </main>

    <!-- Modal Notifications -->
    <div id="toast" class="fixed bottom-6 right-6 bg-slate-900 border border-slate-700/80 rounded-xl px-4 py-3 shadow-2xl flex items-center gap-3 transform translate-y-20 opacity-0 pointer-events-none transition-all duration-300 z-50">
        <div id="toast-icon-bg" class="w-8 h-8 rounded-lg flex items-center justify-center">
            <i id="toast-icon" data-lucide="info" class="w-4 h-4"></i>
        </div>
        <div>
            <p id="toast-title" class="text-xs font-bold text-slate-200">System Notification</p>
            <p id="toast-msg" class="text-xs text-slate-400 mt-0.5">Performing action item...</p>
        </div>
    </div>

    <footer class="border-t border-slate-900 bg-slate-950 text-center py-6 px-4">
        <p class="text-xs text-slate-500">© 2026 Cinematic AI Studio. All generation processed using gemini-2.5-flash-preview model architectures.</p>
    </footer>

    <!-- Javascript Logical Pipeline -->
    <script>

        // Global State Store
        const state = {
            apiKey: "", // Blank key delegates to client canvas runner injection
            scenes: [], // Holds current scene objects
            isPlaying: false,
            playbackStartTime: 0,
            playbackDuration: 0,
            activeSceneIndex: 0,
            animationFrameId: null,
            audioContext: null,
            activeAudioNode: null,
            backgroundMusicSource: null,
            backgroundMusicGain: null,
            mixedAudioDest: null,
            synthSequenceId: null,
            exporting: false
        };

        // DOM elements cache
        const dom = {
            themeInput: document.getElementById('video-theme-input'),
            narratorVoice: document.getElementById('narrator-voice'),
            musicStyle: document.getElementById('music-style'),
            generateScriptBtn: document.getElementById('generate-script-btn'),
            generateAllBtn: document.getElementById('generate-all-assets-btn'),
            addSceneBtn: document.getElementById('add-scene-btn'),
            storyboardContainer: document.getElementById('storyboard-container'),
            storyboardPlaceholder: document.getElementById('storyboard-placeholder'),
            canvas: document.getElementById('video-canvas'),
            playBtn: document.getElementById('play-btn'),
            stopBtn: document.getElementById('stop-btn'),
            progressBarContainer: document.getElementById('progress-bar-container'),
            progressBarFill: document.getElementById('progress-bar-fill'),
            playerTime: document.getElementById('player-time'),
            subtitleOverlay: document.getElementById('player-subtitle-overlay'),
            subLine1: document.getElementById('sub-line-1'),
            subLine2: document.getElementById('sub-line-2'),
            playerOverlay: document.getElementById('player-overlay'),
            openRecorderBtn: document.getElementById('open-recorder-btn'),
            exporterBox: document.getElementById('exporter-box'),
            exportProgressFill: document.getElementById('export-progress-fill'),
            exportPercentage: document.getElementById('export-percentage'),
            exportStatusLabel: document.getElementById('export-status-label'),
            cancelExportBtn: document.getElementById('cancel-export-btn'),
            downloadVideoBtn: document.getElementById('download-video-btn'),
            bgSoundBtn: document.getElementById('bg-sound-btn'),
            bgSoundVolume: document.getElementById('bg-sound-volume'),
            toast: document.getElementById('toast'),
            toastIconBg: document.getElementById('toast-icon-bg'),
            toastIcon: document.getElementById('toast-icon'),
            toastTitle: document.getElementById('toast-title'),
            toastMsg: document.getElementById('toast-msg')
        };

        const ctx = dom.canvas.getContext('2d');

        // Helper to split subtitles into two balanced lines
        function splitSubtitleIntoTwoLines(text) {
            if (!text) return ["", ""];
            
            // Explicit manual splits
            if (text.includes('\n')) {
                const parts = text.split('\n');
                return [parts || "", parts || ""];
            }
            if (text.includes('|')) {
                const parts = text.split('|');
                return [parts?.trim() || "", parts?.trim() || ""];
            }

            // Automatic splits for longer texts
            const words = text.split(/\s+/);
            if (words.length <= 4 || text.length < 35) {
                return [text, ""];
            }

            const midChar = text.length / 2;
            let currentLen = 0;
            let splitIdx = 0;
            for (let i = 0; i < words.length; i++) {
                currentLen += words[i].length + 1;
                if (currentLen >= midChar) {
                    splitIdx = i;
                    break;
                }
            }

            if (splitIdx === 0 || splitIdx === words.length - 1) {
                const half = Math.ceil(text.length / 2);
                return [text.substring(0, half), text.substring(half)];
            }

            const line1 = words.slice(0, splitIdx + 1).join(" ");
            const line2 = words.slice(splitIdx + 1).join(" ");
            return [line1, line2];
        }

        // Helper: Alert/Toast system (avoid alert()!)
        function showToast(title, msg, type = 'info') {
            dom.toastTitle.innerText = title;
            dom.toastMsg.innerText = msg;
            
            if (type === 'success') {
                dom.toastIconBg.className = "w-8 h-8 rounded-lg flex items-center justify-center bg-emerald-500/20 text-emerald-400 border border-emerald-500/30";
                dom.toastIcon.setAttribute('data-lucide', 'check');
            } else if (type === 'error') {
                dom.toastIconBg.className = "w-8 h-8 rounded-lg flex items-center justify-center bg-rose-500/20 text-rose-400 border border-rose-500/30";
                dom.toastIcon.setAttribute('data-lucide', 'alert-triangle');
            } else {
                dom.toastIconBg.className = "w-8 h-8 rounded-lg flex items-center justify-center bg-indigo-500/20 text-indigo-400 border border-indigo-500/30";
                dom.toastIcon.setAttribute('data-lucide', 'info');
            }
            
            lucide.createIcons(); // Force refresh Icons

            dom.toast.classList.remove('translate-y-20', 'opacity-0', 'pointer-events-none');
            dom.toast.classList.add('translate-y-0', 'opacity-100');

            setTimeout(() => {
                dom.toast.classList.add('translate-y-20', 'opacity-0', 'pointer-events-none');
                dom.toast.classList.remove('translate-y-0', 'opacity-100');
            }, 4000);
        }

        // Exponential backoff fetch helper
        async function fetchWithRetry(url, options, retries = 3, delay = 1000) {
            for (let i = 0; i < retries; i++) {
                try {
                    const response = await fetch(url, options);
                    if (response.ok) return response;
                    if (response.status === 429) {
                        console.warn(`Rate limit hit (429). Retrying in ${delay}ms...`);
                    } else {
                        throw new Error(`HTTP Error Status: ${response.status}`);
                    }
                } catch (e) {
                    if (i === retries - 1) throw e;
                }
                await new Promise(res => setTimeout(res, delay));
                delay *= 2; // Exponential Backoff
            }
        }

        // Event: Auto-Write Scripts & Prompts
        dom.generateScriptBtn.addEventListener('click', async () => {
            const promptValue = dom.themeInput.value.trim();
            if (!promptValue) {
                showToast("ဖော်ပြချက် ထည့်သွင်းပါ", "ဇာတ်ကွက်ရေးဆွဲရန် ဗီဒီယိုအကြောင်းအရာ တစ်ခုခု အရင်ရေးသားပေးပါ။", "error");
                return;
            }

            dom.generateScriptBtn.disabled = true;
            dom.generateScriptBtn.innerHTML = `
                <span class="animate-spin inline-block w-4 h-4 border-2 border-current border-t-transparent rounded-full mr-2"></span>
                <span>Structuring Video...</span>
            `;

            try {
                const systemPrompt = `You are an expert AI Video Storyboard director. Break the user's video theme into 10 distinct scenes. Return only a JSON array matching the specified JSON schema structure.`;
                const userQuery = `Write a 10-scene video storyboard in English or Myanmar according to script language for: "${promptValue}". Detail each scene with highly specific visual directives for standard cinematic diffusion networks, custom character action/subtitles, and scene length. Format each scene in strict conformance to the responseSchema provided. Ensure narration script corresponds to what is happening.`;

                const payload = {
                    contents: [{ parts: [{ text: userQuery }] }],
                    generationConfig: {
                        responseMimeType: "application/json",
                        responseSchema: {
                            type: "ARRAY",
                            items: {
                                type: "OBJECT",
                                properties: {
                                    sceneNumber: { type: "INTEGER" },
                                    visualPrompt: { type: "STRING", description: "Vivid cinematic detailed imagery descriptions, visual properties, colors, textures." },
                                    narrationScript: { type: "STRING", description: "The voiceover or script narrator line, strictly matching character actions. 10 to 20 words maximum." },
                                    duration: { type: "INTEGER", description: "Length of the scene in seconds, generally between 4 and 7 seconds." }
                                },
                                required: ["sceneNumber", "visualPrompt", "narrationScript", "duration"]
                            }
                        }
                    },
                    systemInstruction: {
                        parts: [{ text: systemPrompt }]
                    }
                };

                const apiUrl = `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-09-2025:generateContent?key=${state.apiKey}`;
                const response = await fetchWithRetry(apiUrl, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(payload)
                });

                const result = await response.json();
                const jsonText = result?.candidates?.?.content?.parts?.?.text;
                if (!jsonText) throw new Error("Invalid response envelope structure from model.");

                const parsedScenes = JSON.parse(jsonText);
                initializeStoryboard(parsedScenes);
                showToast("ဇာတ်ညွှန်း ရေးဆွဲပြီးပါပြီ", "ဇာတ်ကွက် (၁၀) ကွက်ကို အောင်မြင်စွာ ဖန်တီးလိုက်ပါပြီ။", "success");

            } catch (err) {
                console.error(err);
                showToast("Script Generation Failed", err.message || "Failed to generate script layout.", "error");
            } finally {
                dom.generateScriptBtn.disabled = false;
                dom.generateScriptBtn.innerHTML = `
                    <span>Write Script with AI</span>
                    <i data-lucide="arrow-right" class="w-4 h-4"></i>
                `;
                lucide.createIcons();
            }
        });

        // Parse scene responses and build timeline DOM elements
        function initializeStoryboard(scenes) {
            state.scenes = scenes.map(s => ({
                ...s,
                imageBlobUrl: null,
                audioBlobUrl: null,
                imageLoaded: false,
                audioLoaded: false
            }));

            dom.addSceneBtn.classList.remove('hidden');
            dom.addSceneBtn.classList.add('flex');
            renderStoryboard();
        }

        // Render the active scenes lists dynamically
        function renderStoryboard() {
            if (state.scenes.length === 0) {
                dom.storyboardPlaceholder.classList.remove('hidden');
                dom.generateAllBtn.classList.add('hidden');
                dom.addSceneBtn.classList.add('hidden');
                dom.storyboardContainer.innerHTML = '';
                updatePlayerStatus();
                return;
            }

            dom.storyboardPlaceholder.classList.add('hidden');
            dom.storyboardContainer.innerHTML = '';
            dom.generateAllBtn.classList.remove('hidden');
            dom.generateAllBtn.classList.add('flex');
            dom.addSceneBtn.classList.remove('hidden');
            dom.addSceneBtn.classList.add('flex');

            state.scenes.forEach((scene, index) => {
                const card = document.createElement('div');
                card.id = `scene-card-${index}`;
                card.className = "bg-slate-900 border border-slate-800 hover:border-slate-700 rounded-2xl p-4 transition-all duration-300 relative group";
                
                // Set initial status labels based on current state variables
                const imgStatusHTML = scene.imageLoaded 
                    ? `<i data-lucide="check" class="w-3 h-3 text-emerald-400"></i><span>ပုံဖိုင် အဆင်သင့်ဖြစ်ပါပြီ</span>`
                    : `<span class="w-1.5 h-1.5 rounded-full bg-slate-600"></span><span>ပုံဖိုင် မရှိသေးပါ</span>`;
                const imgStatusClass = scene.imageLoaded
                    ? "text-[10px] bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium"
                    : "text-[10px] bg-slate-950 border border-slate-800 text-slate-500 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";

                const audioStatusHTML = scene.audioLoaded 
                    ? `<i data-lucide="check" class="w-3 h-3 text-emerald-400"></i><span>အသံဖိုင် အဆင်သင့်ဖြစ်ပါပြီ</span>`
                    : `<span class="w-1.5 h-1.5 rounded-full bg-slate-600"></span><span>အသံဖိုင် မရှိသေးပါ</span>`;
                const audioStatusClass = scene.audioLoaded
                    ? "text-[10px] bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium"
                    : "text-[10px] bg-slate-950 border border-slate-800 text-slate-500 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";

                card.innerHTML = `
                    <div class="absolute top-4 left-4 w-7 h-7 bg-slate-950 border border-slate-800 rounded-lg flex items-center justify-center text-xs font-bold text-slate-400">
                        ${index + 1}
                    </div>

                    <div class="pl-10 space-y-4">
                        <!-- Head / Actions -->
                        <div class="flex items-start justify-between gap-4">
                            <div class="flex-1 flex flex-wrap items-center gap-2">
                                <span class="text-[10px] uppercase font-bold tracking-widest text-indigo-400">Scene Directives</span>
                                <div class="flex items-center gap-1.5 bg-slate-950 px-2 py-1 rounded-lg border border-slate-800/80">
                                    <label class="text-[10px] font-semibold text-slate-500 uppercase">Length:</label>
                                    <input type="number" id="duration-input-${index}" min="1" max="30" value="${scene.duration}" 
                                        onchange="updateSceneDuration(${index}, this.value)" 
                                        class="w-12 bg-transparent text-xs text-indigo-300 font-bold focus:outline-none border-b border-dashed border-slate-800 focus:border-indigo-500 px-1 mono-text" 
                                        title="Adjust scene duration in seconds">
                                    <span class="text-[10px] text-slate-500">sec</span>
                                </div>
                            </div>
                            <div class="flex items-center gap-1.5">
                                <!-- Image options (AI & Upload) -->
                                <button onclick="generateSceneImage(${index})" id="img-gen-btn-${index}" class="p-2 rounded-lg bg-slate-950 border border-slate-800 hover:bg-slate-800 text-slate-300 hover:text-indigo-400 transition animate-fade" title="Generate Scene Art (AI)">
                                    <i data-lucide="image" class="w-4 h-4"></i>
                                </button>
                                <button onclick="document.getElementById('img-upload-${index}').click()" class="p-2 rounded-lg bg-slate-950 border border-slate-800 hover:bg-slate-800 text-slate-300 hover:text-indigo-400 transition" title="Upload Custom Image">
                                    <i data-lucide="upload" class="w-4 h-4"></i>
                                </button>
                                <input type="file" id="img-upload-${index}" accept="image/*" class="hidden" onchange="uploadSceneImage(${index}, this)">

                                <span class="w-px h-6 bg-slate-800"></span>

                                <!-- Audio options (AI & Upload) -->
                                <button onclick="generateSceneTTS(${index})" id="audio-gen-btn-${index}" class="p-2 rounded-lg bg-slate-950 border border-slate-800 hover:bg-slate-800 text-slate-300 hover:text-pink-400 transition" title="Generate Scene Voice (AI)">
                                    <i data-lucide="mic" class="w-4 h-4"></i>
                                </button>
                                <button onclick="document.getElementById('audio-upload-${index}').click()" class="p-2 rounded-lg bg-slate-950 border border-slate-800 hover:bg-slate-800 text-slate-300 hover:text-pink-400 transition" title="Upload Custom Audio">
                                    <i data-lucide="volume-2" class="w-4 h-4"></i>
                                </button>
                                <input type="file" id="audio-upload-${index}" accept="audio/*" class="hidden" onchange="uploadSceneAudio(${index}, this)">

                                <span class="w-px h-6 bg-slate-800"></span>

                                <!-- Delete -->
                                <button onclick="deleteScene(${index})" class="p-2 rounded-lg bg-slate-950 border border-slate-800 hover:bg-rose-950 hover:border-rose-800 text-slate-400 hover:text-rose-400 transition" title="Delete Scene">
                                    <i data-lucide="trash-2" class="w-4 h-4"></i>
                                </button>
                            </div>
                        </div>

                        <!-- Editable Fields -->
                        <div class="space-y-3">
                            <div>
                                <label class="block text-[10px] text-slate-500 font-bold uppercase tracking-wider mb-1">Visual Art Prompt</label>
                                <textarea id="prompt-edit-${index}" oninput="state.scenes[${index}].visualPrompt = this.value" class="w-full bg-slate-950 border border-slate-800/85 focus:border-indigo-500 rounded-lg p-2 text-xs text-slate-200 outline-none resize-none" rows="2">${scene.visualPrompt}</textarea>
                            </div>
                            <div>
                                <label class="block text-[10px] text-slate-500 font-bold uppercase tracking-wider mb-1">NARRATION SCRIPT / စာတန်းထိုး</label>
                                <input id="script-edit-${index}" oninput="state.scenes[${index}].narrationScript = this.value" type="text" class="w-full bg-slate-950 border border-slate-800/85 focus:border-indigo-500 rounded-lg p-2 text-xs text-slate-200 outline-none" value="${scene.narrationScript}">
                            </div>
                        </div>

                        <!-- Asset Readiness status -->
                        <div class="flex flex-wrap items-center gap-2 pt-2 border-t border-slate-800/50">
                            <!-- Image Status -->
                            <div id="img-status-${index}" class="${imgStatusClass}">
                                ${imgStatusHTML}
                            </div>
                            <!-- Audio Status -->
                            <div id="audio-status-${index}" class="${audioStatusClass}">
                                ${audioStatusHTML}
                            </div>
                        </div>
                    </div>
                `;
                dom.storyboardContainer.appendChild(card);
            });

            lucide.createIcons();
            updatePlayerStatus();
        }

        // Live modification handler: Update Scene duration directly
        function updateSceneDuration(index, val) {
            const parsed = parseInt(val, 10);
            if (isNaN(parsed) || parsed < 1) {
                state.scenes[index].duration = 5; 
            } else {
                state.scenes[index].duration = Math.min(parsed, 30); 
            }
            updatePlayerStatus();
        }

        // Event Action: Add Manual Scene Block
        dom.addSceneBtn.addEventListener('click', () => {
            const nextIdx = state.scenes.length + 1;
            const newScene = {
                sceneNumber: nextIdx,
                visualPrompt: `Cinematic visualization for Scene ${nextIdx}, dramatic lighting, deep focus, detail resolution.`,
                narrationScript: `This is the spoken narration sequence for scene number ${nextIdx}.`,
                duration: 5,
                imageBlobUrl: null,
                audioBlobUrl: null,
                imageLoaded: false,
                audioLoaded: false
            };
            state.scenes.push(newScene);
            renderStoryboard();
            showToast(`Scene ${nextIdx} Appended`, "ဇာတ်ကွက်အသစ်တစ်ခုကို ထည့်သွင်းပြီးပါပြီ။", "success");
        });

        // Event Action: Remove targeted Scene Block
        function deleteScene(index) {
            state.scenes.splice(index, 1);
            state.scenes.forEach((s, idx) => {
                s.sceneNumber = idx + 1;
            });
            renderStoryboard();
            showToast("Scene Deleted", "ဇာတ်ကွက်ကို Timeline မှ ဖယ်ရှားလိုက်ပါပြီ။", "info");
        }

        // Action: Upload Custom Image File manually
        function uploadSceneImage(index, input) {
            if (input.files && input.files) {
                const file = input.files;
                const blobUrl = URL.createObjectURL(file);
                
                state.scenes[index].imageBlobUrl = blobUrl;
                state.scenes[index].imageLoaded = true;

                const statusIndicator = document.getElementById(`img-status-${index}`);
                if (statusIndicator) {
                    statusIndicator.className = "text-[10px] bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";
                    statusIndicator.innerHTML = `<i data-lucide="check" class="w-3 h-3 text-emerald-400"></i><span>ပုံဖိုင် အဆင်သင့်ဖြစ်ပါပြီ</span>`;
                }

                showToast("ပုံတင်ပြီးပါပြီ", `လုပ်ကွက် ${index + 1} အတွက် ပုံဖိုင်ကို အောင်မြင်စွာ တင်သွင်းပြီးပါပြီ။`, "success");
                lucide.createIcons();
                updatePlayerStatus();
                
                if (index === state.activeSceneIndex) {
                    drawSceneToCanvas(index);
                }
            }
        }

        // Action: Upload Custom Audio File manually
        function uploadSceneAudio(index, input) {
            if (input.files && input.files) {
                const file = input.files;
                const blobUrl = URL.createObjectURL(file);

                state.scenes[index].audioBlobUrl = blobUrl;
                state.scenes[index].audioLoaded = true;

                const statusIndicator = document.getElementById(`audio-status-${index}`);
                if (statusIndicator) {
                    statusIndicator.className = "text-[10px] bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";
                    statusIndicator.innerHTML = `<i data-lucide="check" class="w-3 h-3 text-emerald-400"></i><span>အသံဖိုင် အဆင်သင့်ဖြစ်ပါပြီ</span>`;
                }

                showToast("အသံဖိုင်တင်ပြီးပါပြီ", `လုပ်ကွက် ${index + 1} အတွက် အသံဖိုင်ကို အောင်မြင်စွာ တင်သွင်းပြီးပါပြီ။`, "success");
                lucide.createIcons();
                updatePlayerStatus();
            }
        }

        // Event: Generate Individual Scene Image
        async function generateSceneImage(index) {
            const promptField = document.getElementById(`prompt-edit-${index}`);
            const promptText = promptField ? promptField.value.trim() : state.scenes[index].visualPrompt;
            
            const btn = document.getElementById(`img-gen-btn-${index}`);
            const statusIndicator = document.getElementById(`img-status-${index}`);

            btn.disabled = true;
            btn.innerHTML = `<span class="animate-spin inline-block w-4 h-4 border-2 border-indigo-400 border-t-transparent rounded-full"></span>`;
            statusIndicator.className = "text-[10px] bg-indigo-500/10 border border-indigo-500/20 text-indigo-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";
            statusIndicator.innerHTML = `<span class="w-1.5 h-1.5 rounded-full bg-indigo-400 animate-pulse"></span><span>Generating Frame...</span>`;

            try {
                const payload = { 
                    instances: { prompt: promptText }, 
                    parameters: { "sampleCount": 1 } 
                };
                const apiUrl = `https://generativelanguage.googleapis.com/v1beta/models/imagen-4.0-generate-001:predict?key=${state.apiKey}`;

                const response = await fetchWithRetry(apiUrl, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(payload)
                });

                const result = await response.json();
                const base64Data = result?.predictions?.?.bytesBase64Encoded;

                if (!base64Data) throw new Error("Image byte generation failed.");

                const byteCharacters = atob(base64Data);
                const byteNumbers = new Array(byteCharacters.length);
                for (let i = 0; i < byteCharacters.length; i++) {
                    byteNumbers[i] = byteCharacters.charCodeAt(i);
                }
                const byteArray = new Uint8Array(byteNumbers);
                const imageBlob = new Blob([byteArray], { type: 'image/png' });
                const blobUrl = URL.createObjectURL(imageBlob);

                state.scenes[index].imageBlobUrl = blobUrl;
                state.scenes[index].imageLoaded = true;

                statusIndicator.className = "text-[10px] bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";
                statusIndicator.innerHTML = `<i data-lucide="check" class="w-3 h-3"></i><span>ပုံဖိုင် အဆင်သင့်ဖြစ်ပါပြီ</span>`;
                showToast(`Scene ${index + 1} Styled`, "Visual asset rendered successfully.", "success");

                if (index === state.activeSceneIndex) {
                    drawSceneToCanvas(index);
                }

            } catch (err) {
                console.error(err);
                statusIndicator.className = "text-[10px] bg-rose-500/10 border border-rose-500/20 text-rose-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";
                statusIndicator.innerHTML = `<i data-lucide="alert-triangle" class="w-3 h-3 text-rose-400"></i><span>Failed to Render</span>`;
                showToast("Imaging Error", err.message || "Failed to generate visual frame.", "error");
            } finally {
                btn.disabled = false;
                btn.innerHTML = `<i data-lucide="image" class="w-4 h-4"></i>`;
                lucide.createIcons();
                updatePlayerStatus();
            }
        }

        // Event: Generate Individual Scene Voiceover
        async function generateSceneTTS(index) {
            const scriptField = document.getElementById(`script-edit-${index}`);
            const textValue = scriptField ? scriptField.value.trim() : state.scenes[index].narrationScript;
            
            const btn = document.getElementById(`audio-gen-btn-${index}`);
            const statusIndicator = document.getElementById(`audio-status-${index}`);
            const voice = dom.narratorVoice.value;

            btn.disabled = true;
            btn.innerHTML = `<span class="animate-spin inline-block w-4 h-4 border-2 border-pink-400 border-t-transparent rounded-full"></span>`;
            statusIndicator.className = "text-[10px] bg-pink-500/10 border border-pink-500/20 text-pink-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";
            statusIndicator.innerHTML = `<span class="w-1.5 h-1.5 rounded-full bg-pink-400 animate-pulse"></span><span>Encoding Speech...</span>`;

            try {
                // Myanmar/Burmese Character Range Detection: \u1000-\u109F
                const hasBurmese = /[\u1000-\u109F]/.test(textValue);
                let promptModifier = "";

                if (hasBurmese) {
                    // Directing the Multimodal TTS Model specifically for authentic, clear Burmese articulation
                    promptModifier = `You are a native Burmese (မြန်မာ) professional voice actor. Speak the following script with clear native Myanmar accent, natural phrasing, correct tonal pronunciation, and warm presentation. Do not sound like a foreigner. Script: "${textValue}"`;
                } else {
                    promptModifier = `Say with clear articulation, standard pause markers, and cinematic tone matching the voice identity: "${textValue}"`;
                }

                const payload = {
                    contents: [{ parts: [{ text: promptModifier }] }],
                    generationConfig: {
                        responseModalities: ["AUDIO"],
                        speechConfig: {
                            voiceConfig: {
                                prebuiltVoiceConfig: { voiceName: voice }
                            }
                        }
                    }
                };

                const apiUrl = `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-tts:generateContent?key=${state.apiKey}`;
                const response = await fetchWithRetry(apiUrl, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(payload)
                });

                const result = await response.json();
                const part = result?.candidates?.?.content?.parts?.;
                const audioBase64 = part?.inlineData?.data;
                const mimeType = part?.inlineData?.mimeType;

                if (!audioBase64 || !mimeType) throw new Error("Audio PCM synthesizer failed.");

                let sampleRate = 24000;
                const rateMatch = mimeType.match(/rate=(\d+)/);
                if (rateMatch) {
                    sampleRate = parseInt(rateMatch, 10);
                }

                const pcm16Data = base64ToArrayBuffer(audioBase64);
                const pcm16 = new Int16Array(pcm16Data);
                const wavBlob = pcmToWav(pcm16, sampleRate);
                const audioUrl = URL.createObjectURL(wavBlob);

                state.scenes[index].audioBlobUrl = audioUrl;
                state.scenes[index].audioLoaded = true;

                // Auto-calculate duration logic: Audio length + 1 second
                const audioEl = new Audio(audioUrl);
                audioEl.onloadedmetadata = () => {
                    const calculatedDur = Math.ceil(audioEl.duration + 1);
                    state.scenes[index].duration = calculatedDur;
                    const durInput = document.getElementById(`duration-input-${index}`);
                    if (durInput) durInput.value = calculatedDur;
                    updatePlayerStatus();
                };

                statusIndicator.className = "text-[10px] bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";
                statusIndicator.innerHTML = `<i data-lucide="check" class="w-3 h-3"></i><span>အသံဖိုင် အဆင်သင့်ဖြစ်ပါပြီ</span>`;
                showToast(`Scene ${index + 1} Speech Ready`, "မြန်မာစကားသံအား အောင်မြင်စွာ ဖန်တီးပြီးပါပြီ။", "success");

            } catch (err) {
                console.error(err);
                statusIndicator.className = "text-[10px] bg-rose-500/10 border border-rose-500/20 text-rose-400 px-2.5 py-1 rounded-full flex items-center gap-1.5 font-medium";
                statusIndicator.innerHTML = `<i data-lucide="alert-triangle" class="w-3 h-3 text-rose-400"></i><span>Failed Speech Synthesizer</span>`;
                showToast("Voice Over Failure", err.message || "Failed to compile Myanmar narration.", "error");
            } finally {
                btn.disabled = false;
                btn.innerHTML = `<i data-lucide="mic" class="w-4 h-4"></i>`;
                lucide.createIcons();
                updatePlayerStatus();
            }
        }

        // Helper: Convert Base64 payload string directly into standard ArrayBuffer
        function base64ToArrayBuffer(base64) {
            const binaryString = atob(base64);
            const len = binaryString.length;
            const bytes = new Uint8Array(len);
            for (let i = 0; i < len; i++) {
                bytes[i] = binaryString.charCodeAt(i);
            }
            return bytes.buffer;
        }

        // Helper: Package signed PCM16 frame streams into binary WAV files
        function pcmToWav(pcm16, sampleRate) {
            const buffer = new ArrayBuffer(44 + pcm16.length * 2);
            const view = new DataView(buffer);
            
            writeString(view, 0, 'RIFF');
            view.setUint32(4, 36 + pcm16.length * 2, true);
            writeString(view, 8, 'WAVE');
            
            writeString(view, 12, 'fmt ');
            view.setUint32(16, 16, true);
            view.setUint16(20, 1, true); 
            view.setUint16(22, 1, true); 
            view.setUint32(24, sampleRate, true);
            view.setUint32(28, sampleRate * 2, true); 
            view.setUint16(32, 2, true); 
            view.setUint16(34, 16, true); 
            
            writeString(view, 36, 'data');
            view.setUint32(40, pcm16.length * 2, true);
            
            let offset = 44;
            for (let i = 0; i < pcm16.length; i++, offset += 2) {
                view.setInt16(offset, pcm16[i], true);
            }
            
            return new Blob([view], { type: 'audio/wav' });
        }

        function writeString(view, offset, string) {
            for (let i = 0; i < string.length; i++) {
                view.setUint8(offset + i, string.charCodeAt(i));
            }
        }

        // Event: Run asset compilations for all items
        dom.generateAllBtn.addEventListener('click', async () => {
            if (!state.scenes.length) return;
            showToast("Bulk Rendering Started", "Processing custom image vectors and dialogue sequences parallelly.", "info");
            
            const promises = [];
            for (let i = 0; i < state.scenes.length; i++) {
                if (!state.scenes[i].imageLoaded) promises.push(generateSceneImage(i));
                if (!state.scenes[i].audioLoaded) promises.push(generateSceneTTS(i));
            }
            
            await Promise.all(promises);
            showToast("Project Production Ready", "All media elements compiled. Access playback monitor.", "success");
        });

        // Verify status variables to enable player controls
        function updatePlayerStatus() {
            const hasDraft = state.scenes.length > 0;
            const allAssetsLoaded = hasDraft && state.scenes.every(s => s.imageLoaded && s.audioLoaded);

            if (hasDraft) {
                dom.playerOverlay.classList.remove('flex');
                dom.playerOverlay.classList.add('hidden');
            } else {
                dom.playerOverlay.classList.remove('hidden');
                dom.playerOverlay.classList.add('flex');
            }

            if (allAssetsLoaded) {
                dom.playBtn.disabled = false;
                dom.stopBtn.disabled = false;
                dom.openRecorderBtn.disabled = false;
                
                state.playbackDuration = state.scenes.reduce((acc, val) => acc + val.duration, 0);
                dom.playerTime.innerText = `0:00 / 0:${state.playbackDuration.toString().padStart(2, '0')}`;
            } else {
                dom.playBtn.disabled = true;
                dom.stopBtn.disabled = true;
                dom.openRecorderBtn.disabled = true;
            }
        }

        // Background Web Audio Soundboard Generator
        function playBackgroundSound() {
            if (dom.musicStyle.value === 'none') return;
            
            if (!state.audioContext) {
                state.audioContext = new (window.AudioContext || window.webkitAudioContext)();
            }

            state.backgroundMusicGain = state.audioContext.createGain();
            state.backgroundMusicGain.gain.setValueAtTime(parseFloat(dom.bgSoundVolume.value), state.audioContext.currentTime);
            
            if (state.mixedAudioDest) {
                state.backgroundMusicGain.connect(state.mixedAudioDest);
            } else {
                state.backgroundMusicGain.connect(state.audioContext.destination);
            }

            const ctx = state.audioContext;
            const now = ctx.currentTime;

            if (dom.musicStyle.value === 'ambient') {
                const osc1 = ctx.createOscillator();
                const osc2 = ctx.createOscillator();
                const filter = ctx.createBiquadFilter();

                osc1.type = 'sawtooth';
                osc2.type = 'triangle';
                
                osc1.frequency.setValueAtTime(65.41, now); 
                osc2.frequency.setValueAtTime(97.99, now); 

                filter.type = 'lowpass';
                filter.frequency.setValueAtTime(220, now);

                const lfo = ctx.createOscillator();
                const lfoGain = ctx.createGain();
                lfo.frequency.setValueAtTime(0.15, now); 
                lfoGain.gain.setValueAtTime(100, now);

                osc1.connect(filter);
                osc2.connect(filter);
                lfo.connect(lfoGain);
                lfoGain.connect(filter.frequency);

                filter.connect(state.backgroundMusicGain);
                
                osc1.start(now);
                osc2.start(now);
                lfo.start(now);

                state.backgroundMusicSource = [osc1, osc2, lfo];

            } else if (dom.musicStyle.value === 'cyberpunk') {
                let step = 0;
                const notes = [55.00, 55.00, 55.00, 55.00, 65.41, 65.41, 73.42, 73.42]; 
                
                function playStep() {
                    const time = ctx.currentTime;
                    const osc = ctx.createOscillator();
                    const gain = ctx.createGain();
                    
                    osc.type = 'sawtooth';
                    osc.frequency.setValueAtTime(notes[step % notes.length], time);

                    gain.gain.setValueAtTime(0.4, time);
                    gain.gain.exponentialRampToValueAtTime(0.01, time + 0.18);

                    const filter = ctx.createBiquadFilter();
                    filter.type = 'lowpass';
                    filter.frequency.setValueAtTime(350, time);

                    osc.connect(filter);
                    filter.connect(gain);
                    gain.connect(state.backgroundMusicGain);

                    osc.start(time);
                    osc.stop(time + 0.2);

                    step++;
                    state.synthSequenceId = setTimeout(playStep, 200); 
                }
                playStep();

            } else if (dom.musicStyle.value === 'cinematic') {
                const oscs = [110.00, 138.59, 164.81, 220.00].map(freq => { 
                    const osc = ctx.createOscillator();
                    osc.type = 'triangle';
                    osc.frequency.setValueAtTime(freq, now);
                    return osc;
                });

                const filter = ctx.createBiquadFilter();
                filter.type = 'lowpass';
                filter.frequency.setValueAtTime(80, now);
                filter.frequency.exponentialRampToValueAtTime(1200, now + 4);

                oscs.forEach(osc => osc.connect(filter));
                filter.connect(state.backgroundMusicGain);

                oscs.forEach(osc => osc.start(now));
                state.backgroundMusicSource = oscs;
            }
        }

        function stopBackgroundSound() {
            if (state.synthSequenceId) {
                clearTimeout(state.synthSequenceId);
                state.synthSequenceId = null;
            }
            if (Array.isArray(state.backgroundMusicSource)) {
                state.backgroundMusicSource.forEach(source => {
                    try { source.stop(); } catch(e){}
                });
                state.backgroundMusicSource = null;
            }
        }

        // Master playback system
        async function playVideo() {
            if (state.isPlaying) {
                pauseVideo();
                return;
            }

            if (!state.audioContext) {
                state.audioContext = new (window.AudioContext || window.webkitAudioContext)();
            }

            if (state.audioContext.state === 'suspended') {
                await state.audioContext.resume();
            }

            state.isPlaying = true;
            state.playbackStartTime = Date.now();
            dom.playBtn.innerHTML = `<i data-lucide="pause" class="w-5 h-5 text-indigo-400"></i>`;
            lucide.createIcons();

            playBackgroundSound();
            tick();
        }

        // Pause playing thread
        function pauseVideo() {
            state.isPlaying = false;
            dom.playBtn.innerHTML = `<i data-lucide="play" class="w-5 h-5"></i>`;
            lucide.createIcons();

            if (state.activeAudioNode) {
                try { state.activeAudioNode.pause(); } catch(e){}
            }

            stopBackgroundSound();

            if (state.animationFrameId) {
                cancelAnimationFrame(state.animationFrameId);
                state.animationFrameId = null;
            }
        }

        // Stop and rewind
        function stopVideo() {
            pauseVideo();
            state.activeSceneIndex = 0;
            if (state.activeAudioNode) {
                try {
                    state.activeAudioNode.pause();
                    state.activeAudioNode.currentTime = 0;
                } catch(e){}
                state.activeAudioNode = null;
            }
            
            ctx.clearRect(0, 0, dom.canvas.width, dom.canvas.height);
            dom.progressBarFill.style.width = '0%';
            dom.playerTime.innerText = `0:00 / 0:${state.playbackDuration.toString().padStart(2, '0')}`;
            dom.subtitleOverlay.classList.add('hidden');

            drawSceneToCanvas(0);
        }

        dom.bgSoundVolume.addEventListener('input', (e) => {
            const vol = parseFloat(e.target.value);
            if (state.backgroundMusicGain) {
                state.backgroundMusicGain.gain.setValueAtTime(vol, state.audioContext.currentTime);
            }
        });

        // Central Timeline tick thread loop
        function tick() {
            if (!state.isPlaying) return;

            const elapsedSec = (Date.now() - state.playbackStartTime) / 1000;
            
            if (elapsedSec >= state.playbackDuration) {
                stopVideo();
                return;
            }

            let totalAccumulatedSec = 0;
            let targetSceneIndex = 0;

            for (let i = 0; i < state.scenes.length; i++) {
                const limit = totalAccumulatedSec + state.scenes[i].duration;
                if (elapsedSec >= totalAccumulatedSec && elapsedSec < limit) {
                    targetSceneIndex = i;
                    break;
                }
                totalAccumulatedSec += state.scenes[i].duration;
            }

            const currentScene = state.scenes[targetSceneIndex];
            const sceneElapsed = elapsedSec - totalAccumulatedSec;

            if (targetSceneIndex !== state.activeSceneIndex || !state.activeAudioNode) {
                if (state.activeAudioNode) {
                    try { state.activeAudioNode.pause(); } catch(e){}
                }

                state.activeSceneIndex = targetSceneIndex;

                const audio = new Audio(currentScene.audioBlobUrl);
                if (state.audioContext) {
                    const source = state.audioContext.createMediaElementSource(audio);
                    if (state.mixedAudioDest) {
                        source.connect(state.mixedAudioDest);
                    } else {
                        source.connect(state.audioContext.destination);
                    }
                }

                audio.play().catch(e => console.warn("Auto-play blocked audio: ", e));
                state.activeAudioNode = audio;
            }

            renderFrame(targetSceneIndex, sceneElapsed, currentScene.duration);

            const percent = (elapsedSec / state.playbackDuration) * 100;
            dom.progressBarFill.style.width = `${percent}%`;
            dom.playerTime.innerText = `0:${Math.floor(elapsedSec).toString().padStart(2, '0')} / 0:${state.playbackDuration.toString().padStart(2, '0')}`;

            // Handle Double-Line Subtitle Display
            const [line1, line2] = splitSubtitleIntoTwoLines(currentScene.narrationScript);
            
            dom.subtitleOverlay.classList.remove('hidden');
            if (line1) {
                dom.subLine1.innerText = line1;
                dom.subLine1.classList.remove('hidden');
            } else {
                dom.subLine1.classList.add('hidden');
            }

            if (line2) {
                dom.subLine2.innerText = line2;
                dom.subLine2.classList.remove('hidden');
            } else {
                dom.subLine2.classList.add('hidden');
            }

            state.animationFrameId = requestAnimationFrame(tick);
        }

        // Render Frame Canvas pipeline applying zoom (Ken Burns) and transition animations
        function renderFrame(sceneIdx, sceneElapsed, sceneTotalDur) {
            const scene = state.scenes[sceneIdx];
            if (!scene.imageLoaded) return;

            const img = new Image();
            img.src = scene.imageBlobUrl;

            const zoomProgress = sceneElapsed / sceneTotalDur;
            const scale = 1.0 + (zoomProgress * 0.15);

            ctx.clearRect(0, 0, dom.canvas.width, dom.canvas.height);
            ctx.save();
            
            ctx.translate(dom.canvas.width / 2, dom.canvas.height / 2);
            ctx.scale(scale, scale);
            ctx.translate(-dom.canvas.width / 2, -dom.canvas.height / 2);
            
            ctx.drawImage(img, 0, 0, dom.canvas.width, dom.canvas.height);
            ctx.restore();

            const transitionDuration = 1.0;
            if (sceneElapsed >= (sceneTotalDur - transitionDuration) && sceneIdx < state.scenes.length - 1) {
                const nextScene = state.scenes[sceneIdx + 1];
                if (nextScene.imageLoaded) {
                    const nextImg = new Image();
                    nextImg.src = nextScene.imageBlobUrl;

                    const transitionPercent = (sceneElapsed - (sceneTotalDur - transitionDuration)) / transitionDuration;

                    ctx.save();
                    ctx.globalAlpha = transitionPercent;
                    ctx.drawImage(nextImg, 0, 0, dom.canvas.width, dom.canvas.height);
                    ctx.restore();
                }
            }
        }

        // Draw flat scene onto canvas preview
        function drawSceneToCanvas(index) {
            const scene = state.scenes[index];
            if (!scene.imageBlobUrl) return;

            const img = new Image();
            img.onload = () => {
                ctx.clearRect(0, 0, dom.canvas.width, dom.canvas.height);
                ctx.drawImage(img, 0, 0, dom.canvas.width, dom.canvas.height);
            };
            img.src = scene.imageBlobUrl;
        }

        // Timeline manual seek handlers
        dom.progressBarContainer.addEventListener('click', (e) => {
            if (!state.playbackDuration) return;
            const rect = dom.progressBarContainer.getBoundingClientRect();
            const clickPercent = (e.clientX - rect.left) / rect.width;
            const targetSec = clickPercent * state.playbackDuration;

            state.playbackStartTime = Date.now() - (targetSec * 1000);
            
            if (!state.isPlaying) {
                let totalAccumulatedSec = 0;
                let targetSceneIndex = 0;
                for (let i = 0; i < state.scenes.length; i++) {
                    const limit = totalAccumulatedSec + state.scenes[i].duration;
                    if (targetSec >= totalAccumulatedSec && targetSec < limit) {
                        targetSceneIndex = i;
                        break;
                    }
                    totalAccumulatedSec += state.scenes[i].duration;
                }
                const sceneElapsed = targetSec - totalAccumulatedSec;
                renderFrame(targetSceneIndex, sceneElapsed, state.scenes[targetSceneIndex].duration);
                
                dom.progressBarFill.style.width = `${clickPercent * 100}%`;
                dom.playerTime.innerText = `0:${Math.floor(targetSec).toString().padStart(2, '0')} / 0:${state.playbackDuration.toString().padStart(2, '0')}`;
            }
        });

        dom.playBtn.addEventListener('click', playVideo);
        dom.stopBtn.addEventListener('click', stopVideo);

        // Video Creator Canvas Recording & Pipeline Compiler
        dom.openRecorderBtn.addEventListener('click', async () => {
            if (state.exporting) return;
            
            stopVideo(); 
            
            state.exporting = true;
            dom.exporterBox.classList.remove('hidden');
            dom.downloadVideoBtn.classList.add('hidden');
            dom.exportStatusLabel.innerText = "Configuring rendering streams and syncing sound tracks...";
            dom.exportProgressFill.style.width = "0%";
            dom.exportPercentage.innerText = "0%";

            try {
                if (!state.audioContext) {
                    state.audioContext = new (window.AudioContext || window.webkitAudioContext)();
                }

                state.mixedAudioDest = state.audioContext.createMediaStreamDestination();

                const canvasStream = dom.canvas.captureStream(30);
                const audioTracks = state.mixedAudioDest.stream.getAudioTracks();

                const combinedStream = new MediaStream([canvasStream.getVideoTracks()]);
                if (audioTracks.length > 0) {
                    combinedStream.addTrack(audioTracks);
                }

                let options = { mimeType: 'video/webm;codecs=vp9,opus' };
                if (!MediaRecorder.isTypeSupported(options.mimeType)) {
                    options = { mimeType: 'video/webm;codecs=vp8,opus' };
                }
                if (!MediaRecorder.isTypeSupported(options.mimeType)) {
                    options = { mimeType: 'video/webm' }; 
                }

                const mediaRecorder = new MediaRecorder(combinedStream, options);
                const recordedChunks = [];

                mediaRecorder.ondataavailable = (event) => {
                    if (event.data.size > 0) {
                        recordedChunks.push(event.data);
                    }
                };

                mediaRecorder.onstop = () => {
                    const videoBlob = new Blob(recordedChunks, { type: mediaRecorder.mimeType });
                    const videoUrl = URL.createObjectURL(videoBlob);
                    
                    dom.downloadVideoBtn.classList.remove('hidden');
                    dom.downloadVideoBtn.onclick = () => {
                        const a = document.createElement('a');
                        a.href = videoUrl;
                        a.download = `Cinematic_AI_${Date.now()}.mp4`;
                        a.click();
                        showToast("ဗီဒီယိုကို သိမ်းဆည်းလိုက်ပါပြီ", "Save compile file directly onto device filesystem.", "success");
                    };

                    dom.exportStatusLabel.innerText = "Cinematic video compile successful! File packaged.";
                    state.exporting = false;
                    state.mixedAudioDest = null; 
                };

                mediaRecorder.start();

                await state.audioContext.resume();
                state.isPlaying = true;
                state.playbackStartTime = Date.now();
                playBackgroundSound();

                function recordingTick() {
                    if (!state.isPlaying) return;

                    const elapsed = (Date.now() - state.playbackStartTime) / 1000;
                    const percent = Math.min((elapsed / state.playbackDuration) * 100, 100);
                    
                    dom.exportProgressFill.style.width = `${percent}%`;
                    dom.exportPercentage.innerText = `${Math.floor(percent)}%`;
                    dom.exportStatusLabel.innerText = `Recording frame vectors... 0:${Math.floor(elapsed).toString().padStart(2, '0')} elapsed`;

                    if (elapsed >= state.playbackDuration) {
                        mediaRecorder.stop();
                        stopVideo();
                        return;
                    }

                    let totalAccumulatedSec = 0;
                    let targetSceneIndex = 0;

                    for (let i = 0; i < state.scenes.length; i++) {
                        const limit = totalAccumulatedSec + state.scenes[i].duration;
                        if (elapsed >= totalAccumulatedSec && elapsed < limit) {
                            targetSceneIndex = i;
                            break;
                        }
                        totalAccumulatedSec += state.scenes[i].duration;
                    }

                    const currentScene = state.scenes[targetSceneIndex];
                    const sceneElapsed = elapsed - totalAccumulatedSec;

                    if (targetSceneIndex !== state.activeSceneIndex || !state.activeAudioNode) {
                        if (state.activeAudioNode) {
                            try { state.activeAudioNode.pause(); } catch(e){}
                        }
                        state.activeSceneIndex = targetSceneIndex;

                        const audio = new Audio(currentScene.audioBlobUrl);
                        const source = state.audioContext.createMediaElementSource(audio);
                        source.connect(state.mixedAudioDest);
                        source.connect(state.audioContext.destination);

                        audio.play().catch(e => console.warn(e));
                        state.activeAudioNode = audio;
                    }

                    renderFrame(targetSceneIndex, sceneElapsed, currentScene.duration);

                    // Overlay and render hardcoded dual-line subtitles directly into exported canvas frame bytes
                    ctx.save();
                    ctx.font = "bold 16px 'Inter', sans-serif";
                    ctx.textAlign = "center";
                    ctx.shadowColor = "black";
                    ctx.shadowBlur = 6;
                    
                    const [l1, l2] = splitSubtitleIntoTwoLines(currentScene.narrationScript);
                    
                    if (l2) {
                        const w1 = ctx.measureText(l1).width;
                        const w2 = ctx.measureText(l2).width;
                        const maxW = Math.max(w1, w2);
                        
                        ctx.fillStyle = "rgba(0,0,0,0.75)";
                        ctx.fillRect((dom.canvas.width / 2) - (maxW / 2) - 15, dom.canvas.height - 65, maxW + 30, 52);

                        ctx.fillStyle = "white";
                        ctx.fillText(l1, dom.canvas.width / 2, dom.canvas.height - 44);
                        ctx.fillText(l2, dom.canvas.width / 2, dom.canvas.height - 24);
                    } else {
                        const w1 = ctx.measureText(l1).width;
                        
                        ctx.fillStyle = "rgba(0,0,0,0.75)";
                        ctx.fillRect((dom.canvas.width / 2) - (w1 / 2) - 15, dom.canvas.height - 45, w1 + 30, 30);

                        ctx.fillStyle = "white";
                        ctx.fillText(l1, dom.canvas.width / 2, dom.canvas.height - 25);
                    }
                    
                    ctx.restore();

                    requestAnimationFrame(recordingTick);
                }

                recordingTick();

            } catch (err) {
                console.error(err);
                showToast("Video Compile Failed", err.message || "Failed to encode streams.", "error");
                dom.exporterBox.classList.add('hidden');
                state.exporting = false;
            }
        });

        dom.cancelExportBtn.addEventListener('click', () => {
            stopVideo();
            dom.exporterBox.classList.add('hidden');
            state.exporting = false;
        });

        // Initialize UI Elements on window load
        window.onload = function() {
            lucide.createIcons();
            showToast("System Online", "Awaiting narrative prompt inputs.", "info");
        };

    </script>
</body>
</html>
