% Autor: Clemens Loher
% Date: 27.11.2026
% ----------------------------------------------------------------------
% MATLAB Version: 25.2.0.2998904 (R2025b)
% MATLAB License Number: 40641888
% Operating System: Microsoft Windows 11 Home Version 10.0 (Build 26300)
% Java Version: Java is not enabled
% ----------------------------------------------------------------------
% MATLAB                                                Version 25.2        (R2025b)
% Simulink                                              Version 25.2        (R2025b)
% Signal Processing Toolbox                             Version 25.2        (R2025b)
% 
% Betriebsystemname	Microsoft Windows 11 Home
% Version	10.0.26300 Build 26300
% Weitere Betriebsystembeschreibung 	Nicht verfügbar
% Betriebsystemhersteller	Microsoft Corporation
% Systemname	CLAPTOP
% Systemhersteller	Acer
% Systemmodell	Swift SF14-11
% Systemtyp	ARM64-based PC
% System-SKU	0000000000000000
% Prozessor	Snapdragon(R) X Plus - X1P64100 - Qualcomm(R) Oryon(TM) CPU, 3417 MHz, 10 Kern(e), 10 logische(r) Prozessor(en)
% BIOS-Version/-Datum	Insyde Corp. V1.24, 12.05.2025
% SMBIOS-Version	3.6
% Version des eingebetteten Controllers	1.21
% BIOS-Modus	UEFI
% BaseBoard-Hersteller	SX1
% BaseBoard-Produkt	Bluetang_SX1
% BaseBoard-Version	V1.24
% Plattformrolle	Mobil
% Sicherer Startzustand	Ein
% PCR7-Konfiguration	Erweiterung zum Anzeigen erforderlich
% Windows-Verzeichnis	C:\Windows
% Systemverzeichnis	C:\Windows\system32
% Startgerät	\Device\HarddiskVolume1
% Gebietsschema	Deutschland
% Hardwareabstraktionsebene	Version = "10.0.26100.1"
% Benutzername	Claptop\cleme
% Zeitzone	Mitteleuropäische Zeit
% Installierter physischer Speicher (RAM)	16,0 GB
% Gesamter physischer Speicher	15,6 GB
% Verfügbarer physischer Speicher	2,34 GB
% Gesamter virtueller Speicher	55,0 GB
% Verfügbarer virtueller Speicher	31,8 GB
% Größe der Auslagerungsdatei	39,4 GB
% Auslagerungsdatei	C:\pagefile.sys
% Kernel-DMA-Schutz	Ein
% Virtualisierungsbasierte Sicherheit	Wird ausgeführt...
% Virtualisierungsbasierte Sicherheit – erforderliche Sicherheitseigenschaften	Allgemeine Virtualisierungsunterstützung
% Virtualisierungsbasierte Sicherheit – verfügbare Sicherheitseigenschaften	Allgemeine Virtualisierungsunterstützung, Sicherer Start, DMA-Schutz, UEFI-Code Readonly, Modusbasierte Ausführungssteuerung
% Virtualisierungsbasierte Sicherheit – konfigurierte Dienste	Durch Hypervisor erzwungene Codeintegrität, Sicherer Start
% Virtualisierungsbasierte Sicherheit – ausgeführte Dienste	Durch Hypervisor erzwungene Codeintegrität, Sicherer Start
% App Control for Business-Richtlinie	Erzwungen
% App Control for Business-Benutzermodusrichtlinie	Aus
% Sicherheitsfeatures aktiviert	Absenderadressensignierung (Kernelmodus)
% Unterstützung für automatische Geräteverschlüsselung	Erweiterung zum Anzeigen erforderlich
% Es wurde ein Hypervisor erkannt. Features, die für Hyper-V erforderlich sind, werden nicht angezeigt.	

%% Diskrete Fourier-Transformation
clc
clear
close all

%% Parameter
fs = 1000;               % Abtastfrequenz (Hz)
N  = 1000;               % Anzahl der Abtastwerte
t  = (0:N-1) / fs;       % Zeitvektor

%% 2.2 Kosinussignal
f0 = 50;                 % Signalfrequenz (Hz)
x  = cos(2*pi*f0*t);
[f, H] = meineDFT(t, x);

figure;
subplot(4,1,1); plot(t, x); grid on; xlim([0 0.1]);
xlabel('Zeit (s)'); ylabel('Amplitude'); title('2.2 Kosinussignal');
subplot(4,1,2); plot(f, real(H)); grid on; ylabel('Realteil');
subplot(4,1,3); plot(f, imag(H)); grid on; ylabel('Imaginärteil');
subplot(4,1,4); plot(f, abs(H));  grid on; ylabel('Betrag'); xlabel('Frequenz (Hz)');

%% 2.3 Sinussignal
x = sin(2*pi*f0*t);
[f, H] = meineDFT(t, x);

figure;
subplot(4,1,1); plot(t, x); grid on; xlim([0 0.1]);
xlabel('Zeit (s)'); ylabel('Amplitude'); title('2.3 Sinussignal');
subplot(4,1,2); plot(f, real(H)); grid on; ylabel('Realteil');
subplot(4,1,3); plot(f, imag(H)); grid on; ylabel('Imaginärteil');
subplot(4,1,4); plot(f, abs(H));  grid on; ylabel('Betrag'); xlabel('Frequenz (Hz)');

%% 2.4 Signal aus mehreren Schwingungen
x = cos(2*pi*50*t) + 0.5*sin(2*pi*120*t) + 0.25*cos(2*pi*200*t);
[f, H] = meineDFT(t, x);

figure;
subplot(4,1,1); plot(t, x); grid on; xlim([0 0.1]);
xlabel('Zeit (s)'); ylabel('Amplitude'); title('2.4 Mischsignal');
subplot(4,1,2); plot(f, real(H)); grid on; ylabel('Realteil');
subplot(4,1,3); plot(f, imag(H)); grid on; ylabel('Imaginärteil');
subplot(4,1,4); plot(f, abs(H));  grid on; ylabel('Betrag'); xlabel('Frequenz (Hz)');

x_misch = x;             % für 2.8 merken

%% 2.5 Abtasttheorem verletzt (700 Hz > fs/2 = 500 Hz)
x = cos(2*pi*700*t);
[f, H] = meineDFT(t, x);

figure;
subplot(2,1,1); plot(t, x, 'o-'); grid on; xlim([0 0.02]);
xlabel('Zeit (s)'); ylabel('Amplitude'); title('2.5 Kosinus 700 Hz, fs = 1000 Hz');
subplot(2,1,2); plot(f, abs(H)); grid on; xlim([0 fs/2]);
ylabel('Betrag'); xlabel('Frequenz (Hz)');

%% 2.7 Inverse DFT eines einfachen Spektrums
f = (0:N-1) * 1;         % Frequenzvektor, Δf = 1 Hz
H = zeros(1, N);
H(51)  = 0.5;            % +50 Hz
H(951) = 0.5;            % -50 Hz (entspricht 950 Hz)
[t2, x2] = meineIDFT(f, H);

figure;
subplot(4,1,1); plot(f, abs(H)); grid on;
xlabel('Frequenz (Hz)'); ylabel('Betrag'); title('2.7 Spektrum');
subplot(4,1,2); plot(t2, real(x2)); grid on; xlim([0 0.1]); ylabel('Realteil');
subplot(4,1,3); plot(t2, imag(x2)); grid on; xlim([0 0.1]); ylabel('Imaginärteil');
subplot(4,1,4); plot(t2, abs(x2));  grid on; xlim([0 0.1]); ylabel('Betrag'); xlabel('Zeit (s)');

%% 2.8 Vergleich mit fft
[f, H_eigen] = meineDFT(t, x_misch);
H_fft = fft(x_misch) / N;          % fft rechnet ohne 1/N

abweichung = max(abs(H_eigen - H_fft));
fprintf('Maximale Abweichung: %e\n', abweichung);

figure;
plot(f, abs(H_eigen), 'y'); hold on
plot(f, abs(H_fft), 'r--'); hold off; grid on
xlabel('Frequenz (Hz)'); ylabel('Betrag');
legend('meineDFT', 'fft'); title('2.8 Vergleich mit fft');

%% 2.9 EKG-Signal
load('100.mat');
fs_ekg = 360;                       % Abtastfrequenz (Hz)
v = ecg(:,1) / 200;                 % ersten Datensatz wählen, Verstärkung 200 -> mV
v = v - mean(v);                    % Offset-Korrektur
t_ekg = (0:length(v)-1) / fs_ekg;

figure;
plot(t_ekg, v); grid on; xlim([0 10]);
xlabel('Zeit (s)'); ylabel('Spannung (mV)'); title('2.9 EKG-Signal');

N_teil = 3600;                      % 10 s des Signals
[f_ekg, H_ekg] = meineDFT(t_ekg(1:N_teil), v(1:N_teil));

figure;
plot(f_ekg, abs(H_ekg)); grid on; xlim([0 fs_ekg/2]);
xlabel('Frequenz (Hz)'); ylabel('Betrag (mV)'); title('2.9 Betragsspektrum EKG');

%% 2.1 Diskrete Fourier-Transformation
function [f, H] = meineDFT(t, x)
    N  = length(x);          % Anzahl der Abtastwerte
    TA = t(2) - t(1);        % Abtastzeit
    T0 = N * TA;             % Signalausschnitt
    df = 1 / T0;             % Frequenzauflösung
    f  = (0:N-1) * df;       % Frequenzvektor
    H  = zeros(1, N);
    for n = 0:N-1
        summe = 0;
        for k = 0:N-1
            summe = summe + x(k+1) * exp(-1j*2*pi*k*n/N);
        end
        H(n+1) = summe / N;
    end
end

%% 2.6 Inverse diskrete Fourier-Transformation
function [t, x] = meineIDFT(f, H)
    N  = length(H);          % Anzahl der Werte
    df = f(2) - f(1);        % Frequenzauflösung
    T0 = 1 / df;             % Signalausschnitt
    TA = T0 / N;             % Abtastzeit
    t  = (0:N-1) * TA;       % Zeitvektor
    x  = zeros(1, N);
    for k = 0:N-1
        summe = 0;
        for n = 0:N-1
            summe = summe + H(n+1) * exp(1j*2*pi*k*n/N);
        end
        x(k+1) = summe;
    end
end