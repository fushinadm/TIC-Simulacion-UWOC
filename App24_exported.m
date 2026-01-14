classdef App24_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UTNTelecomunicacionesUIFigure  matlab.ui.Figure
        Toolbar                        matlab.ui.container.Toolbar
        PushTool                       matlab.ui.container.toolbar.PushTool
        RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel  matlab.ui.container.Panel
        ParametroTAB                   matlab.ui.control.Table
        SaveToExcelButton              matlab.ui.control.StateButton
        EditField                      matlab.ui.control.EditField
        Switch1                        matlab.ui.control.Switch
        LimitadordeDistanciaLabel      matlab.ui.control.Label
        distancianodos                 matlab.ui.control.Spinner
        DistanciaentreNodosLabel       matlab.ui.control.Label
        watertype                      matlab.ui.control.DropDown
        TipodeAguaDropDownLabel        matlab.ui.control.Label
        FrequencyInput                 matlab.ui.control.Spinner
        FrecuenciaHZLabel              matlab.ui.control.Label
        RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel  matlab.ui.container.Panel
        GUARDARButton                  matlab.ui.control.Button
        ParametroTAB2                  matlab.ui.control.Table
        LoadFileButton                 matlab.ui.control.Button
        GRAFICASDERENDIMIENTOCOMUNICACINACSTICAPanel  matlab.ui.container.Panel
        TabGroup2                      matlab.ui.container.TabGroup
        TXTab_2                        matlab.ui.container.Tab
        TXII                           matlab.ui.control.UIAxes
        PerdidaTab_2                   matlab.ui.container.Tab
        PerdidaII                      matlab.ui.control.UIAxes
        BERTab_2                       matlab.ui.container.Tab
        BERII                          matlab.ui.control.UIAxes
        SNRTab_2                       matlab.ui.container.Tab
        SNRII                          matlab.ui.control.UIAxes
        RXTab_2                        matlab.ui.container.Tab
        RXII                           matlab.ui.control.UIAxes
        GRAFICASDERENDIMIENTOCOMUNICACINPTICAPanel  matlab.ui.container.Panel
        TabGroup                       matlab.ui.container.TabGroup
        TXTab                          matlab.ui.container.Tab
        SignalAxesTX                   matlab.ui.control.UIAxes
        PotTxTab                       matlab.ui.container.Tab
        EnergyAxes                     matlab.ui.control.UIAxes
        PerdidaTab                     matlab.ui.container.Tab
        LossAxes                       matlab.ui.control.UIAxes
        BERTab                         matlab.ui.container.Tab
        BERAxes                        matlab.ui.control.UIAxes
        SNRTab                         matlab.ui.container.Tab
        SNRAxes                        matlab.ui.control.UIAxes
        RXTab                          matlab.ui.container.Tab
        SignalAxesRX                   matlab.ui.control.UIAxes
        CONTENIDOMULTIMEDIACOPTICAPanel_2  matlab.ui.container.Panel
        MediaRxAcustico                matlab.ui.control.UIAxes
        MediaTxAcustico                matlab.ui.control.UIAxes
        CONTENIDOMULTIMEDIACOPTICAPanel  matlab.ui.container.Panel
        MediaRx                        matlab.ui.control.UIAxes
        MediaTx                        matlab.ui.control.UIAxes
        ENCOMNPanel                    matlab.ui.container.Panel
        LongituddeOndaLabel_2          matlab.ui.control.Label
        TemperaturaSlider              matlab.ui.control.Slider
        COMUNICACIONESACUSTICASPanel   matlab.ui.container.Panel
        RuidoacusticoambientalSlider   matlab.ui.control.Slider
        RuidoacsticoambientalLabel     matlab.ui.control.Label
        NiveldepresionsonoraSlider     matlab.ui.control.Slider
        NiveldepresinsonoraSPLdBrePaLabel  matlab.ui.control.Label
        SalinidaddelaguaPSUSlider      matlab.ui.control.Slider
        SalinidaddelaguaPSULabel       matlab.ui.control.Label
        ProfundidadmSlider             matlab.ui.control.Slider
        ProfundidadmSliderLabel        matlab.ui.control.Label
        RandNodosButton                matlab.ui.control.Button
        SimulateButton                 matlab.ui.control.Button
        COMUNICACIONESOPTICASPanel     matlab.ui.container.Panel
        RuidoAmbientalLabel            matlab.ui.control.Label
        NoiseSlider                    matlab.ui.control.Slider
        PotenciaindBmLabel             matlab.ui.control.Label
        PowerSlider                    matlab.ui.control.Slider
        AtenuacinLabel_2               matlab.ui.control.Label
        TurbidezNTUSlider              matlab.ui.control.Slider
        AtenuacinLabel                 matlab.ui.control.Label
        AttenuationSlider              matlab.ui.control.Slider
        LongituddeOndaLabel            matlab.ui.control.Label
        WavelengthSlider               matlab.ui.control.Slider
        SimulationAxes                 matlab.ui.control.UIAxes
    end


    % Public properties that correspond to the Simulink model
    properties (Access = public, Transient)
        Simulation simulink.Simulation
    end

    properties (Access = public)
    nodeTransmitter % Nodo transmisor
    nodeReceiver % Nodo receptor
    DistanceLabel 
    % Etiquetas [Metricas de calidad]
    BERLabel
    DataRateLabel
    LatencyLabel 
    PacketLossLabel
    JitterLabel
    BERALabel
    DataRateALabel
    LatencyALabel 
    PacketLossALabel
    JitterALabel
    SelectedFile % Ruta del archivo seleccionado
    FileType % Tipo de archivo (imagen o video)
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Code that executes after component creation
        function startupFcn(app)
%**********************************************************************
%      INICIALIZACIÓN DE LOS NODOS EN 3D CON CONTROL DE DISTANCIA     *
%**********************************************************************
zlabel(app.SimulationAxes, 'Profundidad (m)');
title(app.SimulationAxes, 'Posicionamiento Tridimensional de los Nodos');
view(app.SimulationAxes, 3); % Vista 3D
grid(app.SimulationAxes, 'on');
hold(app.SimulationAxes, 'on');

%--------------------------------------------------------------
% Control de límites según el estado del switch o spinner
%--------------------------------------------------------------
distanciaManual = app.distancianodos.Value; % valor del spinner

if distanciaManual > 0
    % --- USO DEL SPINNER ---
    distancia = distanciaManual;

    % Generar dirección aleatoria para colocar el receptor a esa distancia
    % ángulo horizontal aleatorio
    anguloXY = rand() * 2 * pi;         
    % ángulo vertical controlado (entre 15° y 45°)
    anguloZ = rand() * (pi/6) + pi/12; 

    % Coordenadas del receptor
    xReceiver = distancia * cos(anguloXY) * cos(anguloZ);
    yReceiver = distancia * sin(anguloXY) * cos(anguloZ);
    zReceiver = -distancia * sin(anguloZ);

    % Ajustar automáticamente los límites de visualización
    lim = max(100, distancia);
    xlim(app.SimulationAxes, [-lim lim]);
    ylim(app.SimulationAxes, [-lim lim]);
    zlim(app.SimulationAxes, [-lim 0]);

else
    % --- USO NORMAL DEL SWITCH ---
    if strcmp(app.Switch1.Value, 'On')
        % Limitación activada (entorno cercano)
        maxDist = 1000;  % límite máximo de distancia entre nodos
        xlim(app.SimulationAxes, [-100, 100]);
        ylim(app.SimulationAxes, [-100, 100]);
        zlim(app.SimulationAxes, [-100, 0]);  % Profundidad de 0 (superficie) a -100 m
    else
        % Limitación desactivada (entorno extendido)
        maxDist = 10000; % distancia máxima ampliada
        xlim(app.SimulationAxes, [-maxDist/2, maxDist/2]);
        ylim(app.SimulationAxes, [-maxDist/2, maxDist/2]);
        zlim(app.SimulationAxes, [-5000, 0]);  % más profundidad para grandes distancias
    end

    % Nodo receptor: posición aleatoria dentro del rango permitido
    xReceiver = rand()*maxDist - maxDist/2;
    yReceiver = rand()*maxDist - maxDist/2;
    zReceiver = -abs(rand()*100 + 10); % profundidad aleatoria entre -10 y -110 m
    distancia = sqrt(xReceiver^2 + yReceiver^2 + zReceiver^2);
end

%--------------------------------------------------------------
% Inicialización de nodos
%--------------------------------------------------------------
% Nodo transmisor en (0, 0, 0) -> superficie
app.nodeTransmitter = plot3(app.SimulationAxes, 0, 0, 0, 'ro', 'MarkerSize', 10, 'Tag', 'Transmitter');

% Nodo receptor en posición calculada
app.nodeReceiver = plot3(app.SimulationAxes, xReceiver, yReceiver, zReceiver, ...
    'bo', 'MarkerSize', 10, 'Tag', 'Receiver');

% Conectar nodos visualmente (línea)
line(app.SimulationAxes, [0 xReceiver], [0 yReceiver], [0 zReceiver], ...
    'Color', [0 0.5 1], 'LineStyle', '--', 'LineWidth', 1.5, 'Tag', 'Link');

% Mostrar distancia actual
text(app.SimulationAxes, xReceiver/2, yReceiver/2, zReceiver/2, ...
    sprintf('%.1f m', distancia), 'Color', 'w', 'FontSize', 10, 'FontWeight', 'bold');

hold(app.SimulationAxes, 'off');

% % Crear etiquetas de parámetros
% app.DistanceLabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [10, 20, 200, 30], 'Text', 'Distancia: 0 m','FontSize', 9);
% app.BERLabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [120, 20, 200, 30], 'Text', 'BER: 0','FontSize', 9);
% app.DataRateLabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [230, 20, 200, 30], 'Text', 'Data Rate: 0 bps','FontSize', 9);
% app.LatencyLabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [360, 20, 200, 30], 'Text', 'Latencia: 0 ms','FontSize', 9);
% app.PacketLossLabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [480, 20, 200, 30], 'Text', 'Pérdida de Paquetes: 0%','FontSize', 9);
% app.JitterLabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [650, 20, 200, 30], 'Text', 'Jitter: 0 ms','FontSize', 9);
% 
% app.BERALabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [120, 0, 200, 30], 'Text', 'BER: 0','FontSize', 9);
% app.DataRateALabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [230, 0, 200, 30], 'Text', 'Data Rate: 0 bps','FontSize', 9);
% app.LatencyALabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [360, 0, 200, 30], 'Text', 'Latencia: 0 ms','FontSize', 9);
% app.PacketLossALabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [480, 0, 200, 30], 'Text', 'Pérdida de Paquetes: 0%','FontSize', 9);
% app.JitterALabel = uilabel(app.UTNTelecomunicacionesUIFigure, 'Position', [650, 0, 200, 30], 'Text', 'Jitter: 0 ms','FontSize', 9);
% 


% Configuración de sliders
app.PowerSlider.Limits = [-30, 30];
app.PowerSlider.Value = 0;

app.WavelengthSlider.Limits = [400, 495];
app.WavelengthSlider.Value = 425;

app.AttenuationSlider.Limits = [0, 10];
app.AttenuationSlider.Value = 1;

app.TemperaturaSlider.Limits = [0, 40];
app.TemperaturaSlider.Value = 20;

app.NoiseSlider.Limits = [-120, -50];
app.NoiseSlider.Value = -100;

app.TurbidezNTUSlider.Limits = [0, 100];
app.TurbidezNTUSlider.Value = 10;

% Sliders comunicación Acústica
app.ProfundidadmSlider.Limits = [1, 1000];
app.ProfundidadmSlider.Value = 50;

app.SalinidaddelaguaPSUSlider.Limits = [30, 40];
app.SalinidaddelaguaPSUSlider.Value = 35;

app.NiveldepresionsonoraSlider.Limits = [70, 190];
app.NiveldepresionsonoraSlider.Value = 160;

app.RuidoacusticoambientalSlider.Limits = [40, 90];
app.RuidoacusticoambientalSlider.Value = 60;


% Configuración de ejes adicionales
xlabel(app.SignalAxesTX, 'Tiempo (ms)');
ylabel(app.SignalAxesTX, 'Amplitud');
title(app.SignalAxesTX, 'Señal Transmitida - Modulación Posición Pulso');

xlabel(app.SignalAxesRX, 'Tiempo (ms)');
ylabel(app.SignalAxesRX, 'Amplitud');
title(app.SignalAxesRX, 'Señal Recibida - Modulación Posición Pulso');

xlabel(app.EnergyAxes, 'Distancia (m)');
ylabel(app.EnergyAxes, 'Potencia de Transmisión (dBm)');
title(app.EnergyAxes, 'Potencia Tx');

xlabel(app.LossAxes, 'Distancia (m)');
ylabel(app.LossAxes, 'Loss (dB)');
title(app.LossAxes, 'Perdida en funcion de la distancia');

xlabel(app.BERAxes, 'Potencia de Recepción (dBm)');
ylabel(app.BERAxes, 'BER');
title(app.BERAxes, 'BIT ERROR RATE');

xlabel(app.SNRAxes, 'Distancia (m)');
ylabel(app.SNRAxes, 'SNR (dB)');
title(app.SNRAxes, 'RELACION SEÑAL-RUIDO');

% Inicializar tabla
app.ParametroTAB.ColumnName = {'Ejecución #', 'Posición Tx (X,Y,Z)', 'Posición Rx (X,Y,Z)', 'Frecuencia (Hz)', 'Distancia (m)', 'SNR (dB)', 'Data Rate (Mbps)', 'BER', 'Paquet Loss (%)', 'Jitter (s)', 'Atenuación Beer Lambert (dB)', 'Intensidad de señal optica recibida (%)'};
app.ParametroTAB.Data = {};

app.ParametroTAB2.ColumnName = {'Ejecución #', 'Posición Tx (X,Y,Z)', 'Posición Rx (X,Y,Z)', 'Frecuencia (Hz)', 'Distancia (m)', 'SNR (dB)', 'Atenuación (F. Thorp) (dB/km)', 'Data Rate (Mbps)', 'BER', 'Packet Loss (%)', 'Jitter (s)'};
app.ParametroTAB2.Data = {};


        end

        % Button pushed function: SimulateButton
        function SimulateButtonPushed(app, event)
%**********************************************************************
% PARAMETROS DE SIMULACION
%**********************************************************************

% Posiciones de los nodos en 3D
txPos = [app.nodeTransmitter.XData, app.nodeTransmitter.YData, app.nodeTransmitter.ZData];
rxPos = [app.nodeReceiver.XData, app.nodeReceiver.YData, app.nodeReceiver.ZData];

% Calcular distancia en 3D
distance = norm(txPos - rxPos);
app.DistanceLabel.Text = sprintf('Distance: %.2f m', distance);

%**********************************************************************
% SIMULACIÓN PARA COMUNICACIÓN ÓPTICA
%**********************************************************************

% Parámetros del usuario
power_dBm = app.PowerSlider.Value;
frequency_Hz = app.FrequencyInput.Value;
wavelength_nm = app.WavelengthSlider.Value;
attenuation_dB_per_m = app.AttenuationSlider.Value;
temperature_C = app.TemperaturaSlider.Value;
noise_dBm = app.NoiseSlider.Value;
turbidity_NTU = app.TurbidezNTUSlider.Value;

% Potencia en mW
power_mW = 10^((power_dBm - 30) / 10);

% Atenuación total
total_attenuation_dB = attenuation_dB_per_m * distance;

% Potencia recibida
received_power_dBm = power_dBm - total_attenuation_dB;

% SNR (dB)
snr = received_power_dBm - noise_dBm;
snr_linear = 10^(snr / 10);

% MODULACIÓN PPM
M = 4; % Modulación 4-PPM
ber = ((M - 1) / (M * log2(M))) * 0.5 * erfc(sqrt(snr_linear / (2 * (M - 1))));

% Velocidad de transmisión
% Ancho de banda típico en comunicaciones ópticas subacuáticas (ajustable)
B = 10e6; % 10 MHz
% Capacidad teórica del canal óptico
data_rate_ideal = B * log2(1 + snr_linear);
% Data rate efectivo considerando errores
data_rate = data_rate_ideal * (1 - ber);

% Latencia
speed_of_light = 3e8;
latency = distance / speed_of_light;

% Pérdida de paquetes
% packet_loss = max(0, 1 - snr / 10);
packet_loss = min(1, ber * 10);  % escala proporcional al nivel de error

% Jitter
latency_variation = randn(1, 10) * 0.05;
jitter = std(latency_variation);

% Actualizar etiquetas
app.BERLabel.Text = sprintf('BER: %.2e', ber);
app.DataRateLabel.Text = sprintf('Data Rate: %.2f Mbps', data_rate/1e6);
app.LatencyLabel.Text = sprintf('Latency: %.6f s', latency);
app.PacketLossLabel.Text = sprintf('Packet Loss: %.2f %%', packet_loss * 100);
app.JitterLabel.Text = sprintf('Jitter: %.6f s', jitter);


%***************************************************************
% CÁLCULO DE ATENUACIÓN ÓPTICA SUBACUÁTICA
% Dependiendo de la longitud de onda y el tipo de agua
%***************************************************************

lambda = wavelength_nm;                % Longitud de onda [nm]
d = distance;                          % Distancia [m]
I0 = power_mW;                         % Intensidad inicial 
waterType = app.watertype.Value;       % Tipo de agua seleccionado en el DropDown

%--------------------------------------------------------------
% Coeficientes base (a0 y b0) a 470 nm según tipo de agua
%--------------------------------------------------------------
switch waterType
    case 'Clara'
        a0 = 0.03;   % Coeficiente de absorción [1/m]
        b0 = 0.05;   % Coeficiente de dispersión [1/m]
    case 'Costera'
        a0 = 0.10;
        b0 = 0.25;
    case 'Turbia'
        a0 = 0.40;
        b0 = 1.50;
    otherwise
        a0 = 0.05;   % Valor por defecto
        b0 = 0.20;
end

%--------------------------------------------------------------
% Dependencia espectral aproximada con longitud de onda
% (relación inversa: absorción/dispersión ↓ cuando λ ↑)
%--------------------------------------------------------------
a = a0 * (425 / lambda);
b = b0 * (425 / lambda);

%--------------------------------------------------------------
% Cálculo de atenuación
%--------------------------------------------------------------
c = a + b;                      % Coeficiente total [1/m]
Id = I0 * exp(-c * d) * 100;    % Intensidad recibida
Atenuacion_dB = 4.343 * c * d;  % Atenuación en decibelios

%--------------------------------------------------------------
% Cálculo de absorbancia - formula adaptada Beer Lambert
%--------------------------------------------------------------
% Absorbancia = log10(I0 / Id);


% Gráfica 1: Energía vs distancia
distances = linspace(0, distance, 100);
power_transmitted = power_dBm * ones(size(distances));
plot(app.EnergyAxes, distances, power_transmitted, 'r', 'LineWidth', 2);

% Gráfica 2: Pérdidas vs distancia
losses = attenuation_dB_per_m * distances;
plot(app.LossAxes, distances, losses, 'b', 'LineWidth', 2);

% Gráfica 3: BER vs potencia recibida
received_powers = power_dBm - losses;
snr_values = received_powers - noise_dBm;
snr_linear_vals = 10.^(snr_values / 10);
bers = ((M - 1) ./ (2 * M)) .* erfc(sqrt(snr_linear_vals * log2(M)));
plot(app.BERAxes, received_powers, bers, 'g', 'LineWidth', 2);

% Gráfica 4: SNR vs distancia
plot(app.SNRAxes, distances, snr_values, 'm', 'LineWidth', 2);

% Animación en 3D
hold(app.SimulationAxes, 'on');
plot3(app.SimulationAxes, ...
    [txPos(1), rxPos(1)], ...
    [txPos(2), rxPos(2)], ...
    [txPos(3), rxPos(3)], ...
    'k--', 'LineWidth', 2);
hold(app.SimulationAxes, 'off');

% PROCESAMIENTO DE MEDIOS
if ~isempty(app.SelectedFile)
    attenuationFactor = exp(-0.01 * distance) * (1 + turbidity_NTU / 100);
    temperatureFactor = 1 - (0.01 * (temperature_C - 25));
    noiseFactor = 1 + (0.05 * snr);
    finalAttenuation = attenuationFactor * temperatureFactor * noiseFactor;

    if strcmp(app.FileType, 'image')
        img = imread(app.SelectedFile);
        grayImage = rgb2gray(img);
        transmittedSignal = grayImage(:);
        noisySignal = finalAttenuation * transmittedSignal;
        receivedImage = reshape(noisySignal, size(grayImage));

        imshow(grayImage, 'Parent', app.MediaTx);
        imshow(receivedImage, 'Parent', app.MediaRx);

    elseif strcmp(app.FileType, 'video')
        videoReader = VideoReader(app.SelectedFile);
        while hasFrame(videoReader)
            videoFrame = readFrame(videoReader);
            grayFrame = rgb2gray(videoFrame);
            transmittedSignal = grayFrame(:);
            noisySignal = finalAttenuation * transmittedSignal;
            receivedFrame = reshape(noisySignal, size(grayFrame));

            imshow(videoFrame, 'Parent', app.MediaTx);
            imshow(receivedFrame, 'Parent', app.MediaRx);

            pause(1 / videoReader.FrameRate);
        end
    end
end

% SEÑALES TX Y RX CON MODULACIÓN PPM
cla(app.SignalAxesTX);
cla(app.SignalAxesRX);

numSymbols = 10;
symbolDuration = 1e-3;  % 1 ms por símbolo
samplesPerSymbol = 100;
t = linspace(0, numSymbols * symbolDuration, numSymbols * samplesPerSymbol);
signalTX = zeros(size(t));
signalRX = zeros(size(t));

% PPM: codificar bits como posiciones de pulsos
for i = 1:numSymbols
    symbolIndex = randi(M);  % número aleatorio entre 1 y M
    pulsePosition = (i - 1) * samplesPerSymbol + round((symbolIndex - 0.5) * samplesPerSymbol / M);
    if pulsePosition <= length(signalTX)
        signalTX(pulsePosition) = power_mW;
        signalRX(pulsePosition) = finalAttenuation * power_mW;
    end
end

xlim(app.SignalAxesTX, [0 max(t)*1000]);
xlim(app.SignalAxesRX, [0 max(t)*1000]);
ylim(app.SignalAxesTX, [0, power_mW * 1.2]);
upperLimit = max(1, power_mW * finalAttenuation * 1.2); % Asegura al menos 1
ylim(app.SignalAxesRX, [0, upperLimit]);


plot(app.SignalAxesTX, t * 1000, signalTX, 'b', 'LineWidth', 2);
plot(app.SignalAxesRX, t * 1000, signalRX, 'r', 'LineWidth', 2);

% ACTUALIZAR TABLA
executionNumber = size(app.ParametroTAB.Data, 1) + 1;
currentRow = { ...
    executionNumber, ...
    sprintf('(%0.2f, %0.2f, %0.2f)', txPos(1), txPos(2), txPos(3)), ...
    sprintf('(%0.2f, %0.2f, %0.2f)', rxPos(1), rxPos(2), rxPos(3)), ...
    app.FrequencyInput.Value, ...
    distance, ...
    snr, ...
    data_rate/1e6, ...
    ber, ...
    packet_loss * 100, ...
    jitter, ...
    Atenuacion_dB, ...
    Id ...
};
app.ParametroTAB.Data = [app.ParametroTAB.Data; currentRow];








%**********************************************************************
% SIMULACIÓN PARA COMUNICACIÓN ACÚSTICA 
%**********************************************************************

% Parámetros desde sliders acústicos
profundidad = app.ProfundidadmSlider.Value;             % m
salinidad = app.SalinidaddelaguaPSUSlider.Value;       % PSU
presion_nivel = app.NiveldepresionsonoraSlider.Value;  % (SPL)dB re µPa
ruido_amb = app.RuidoacusticoambientalSlider.Value;    % dB re µPa
temperatura_C = app.TemperaturaSlider.Value;           % °C

% Potencia total transmitida
potencia_tx_total = presion_nivel;

% Velocidad del sonido (Mackenzie)
T = temperatura_C; S = salinidad; D = profundidad;
velocidad_sonido = 1448.96 + 4.591*T - 5.304e-2*T^2 + 2.374e-4*T^3 ...
                   + 1.340*(S - 35) + 1.630e-2*D + 1.675e-7*D^2 ...
                   - 1.025e-2*T*(S - 35) - 7.139e-13*T*D^3;

% Atenuación con fórmula de Thorp
f_kHz = frequency_Hz / 1e3;
alpha_dB_per_km = 0.11 * (f_kHz^2) / (1 + f_kHz^2) + ...
                  44 * (f_kHz^2) / (4100 + f_kHz^2) + ...
                  2.75e-4 * f_kHz^2 + 0.003;
attenuation_acoustic_dB_per_m = alpha_dB_per_km / 1000;
attenuation_acoustic_total = attenuation_acoustic_dB_per_m * distance;

% Potencia recibida
rx_acoustic_power = potencia_tx_total - attenuation_acoustic_total;

% SNR
snr_acoustic = rx_acoustic_power - ruido_amb;
snr_linear_acoustic = 10^(snr_acoustic / 10);

% BER (canal PSK AWGN aproximado)
ber_acoustic = 0.5 * exp(-snr_linear_acoustic / 2);

% Data rate
% data_rate_acoustic = 1000 / (1 + ber_acoustic); % bps
% Ancho de banda típico para canal acústico (ajustable)
B = 2000; % Hz

% Capacidad teórica del canal (Shannon)
data_rate_ideal = B * log2(1 + snr_linear_acoustic);

% Data rate efectivo considerando errores de bits
data_rate_acoustic = data_rate_ideal * (1 - ber_acoustic);

% Latencia
latency_acoustic = distance / velocidad_sonido;

% Pérdida de paquetes
% packet_loss_acoustic = max(0, 1 - snr_acoustic / 10);
packet_loss_acoustic = min(1, ber_acoustic*2);  % escala proporcional al nivel de error

% Jitter
latency_var_acoustic = randn(1, 10) * 0.1;
jitter_acoustic = std(latency_var_acoustic);

% Actualizar etiquetas
app.BERALabel.Text = sprintf('BER: %.2e', ber_acoustic);
app.DataRateALabel.Text = sprintf('Data Rate: %.2f Mbps', data_rate_acoustic/1e6);
app.LatencyALabel.Text = sprintf('Latency: %.6f s', latency_acoustic);
app.PacketLossALabel.Text = sprintf('Packet Loss: %.2f %%', packet_loss_acoustic * 100);
app.JitterALabel.Text = sprintf('Jitter: %.6f s', jitter_acoustic);

%**********************************************************************
% SEÑALES TX Y RX ACÚSTICAS BASADAS EN MULTIMEDIA + VISUALIZACIÓN (PSK)
%**********************************************************************

if ~isempty(app.SelectedFile)
    % Atenuación y ruido realistas
    attenuationFactorAcoustic = exp(-attenuation_acoustic_total / 10);
    noiseFactorAcoustic = min(1, ruido_amb / (ruido_amb + abs(snr_acoustic)));
    finalAttenuationAcoustic = attenuationFactorAcoustic * noiseFactorAcoustic;

    % Parámetros de modulación PSK
    M = 2; % BPSK (puede ampliarse a QPSK, 8-PSK, etc.)
    
    if strcmp(app.FileType, 'image')
        img = imread(app.SelectedFile);
        grayImage = rgb2gray(img);
        transmittedSignal_acoustic = double(grayImage(:));

        % Conversión a binario
        dataBits = de2bi(transmittedSignal_acoustic, 8, 'left-msb');
        dataBits = dataBits(:);

        % Modulación PSK
        modSignal = pskmod(dataBits, M);

        % Canal acústico
        noisySignal = modSignal * finalAttenuationAcoustic;
        receivedSignal = awgn(noisySignal, snr_acoustic, 'measured');

        % Demodulación PSK
        demodBits = pskdemod(receivedSignal, M);
        demodBits = reshape(demodBits, [], 8);
        receivedData = bi2de(demodBits, 'left-msb');

        % Reconstrucción de imagen
        receivedImage_acoustic = reshape(receivedData, size(grayImage));

        % Mostrar TX/RX
        imshow(grayImage, 'Parent', app.MediaTxAcustico);
        imshow(uint8(receivedImage_acoustic), 'Parent', app.MediaRxAcustico);

        % Señales TX/RX para graficar (fragmento)
        signalTX_acoustic = real(modSignal);
        signalRX_acoustic = real(receivedSignal);
        t = linspace(0, length(signalTX_acoustic)/1000, length(signalTX_acoustic));

        fragmentLength = min(2000, length(signalTX_acoustic));
        t_fragment = t(1:fragmentLength) * 1000;  
        signalTX_fragment = signalTX_acoustic(1:fragmentLength);
        signalRX_fragment = signalRX_acoustic(1:fragmentLength);

        plot(app.TXII, t_fragment, signalTX_fragment, 'b');
        xlabel(app.TXII, 'Tiempo (ms)');
        ylabel(app.TXII, 'Amplitud señal TX');
        title(app.TXII, 'Señal Transmitida (fragmento) - Modulación PSK');

        plot(app.RXII, t_fragment, signalRX_fragment, 'r');
        xlabel(app.RXII, 'Tiempo (ms)');
        ylabel(app.RXII, 'Amplitud señal RX');
        title(app.RXII, 'Señal Recibida (fragmento) - Modulación PSK');

    elseif strcmp(app.FileType, 'video')
        videoReader = VideoReader(app.SelectedFile);
        while hasFrame(videoReader)
            frame = readFrame(videoReader);
            grayFrame = rgb2gray(frame);
            transmittedSignal_acoustic = double(grayFrame(:));

            % Conversión a binario
            dataBits = de2bi(transmittedSignal_acoustic, 8, 'left-msb');
            dataBits = dataBits(:);

            % Modulación PSK
            modSignal = pskmod(dataBits, M);

            % Canal acústico
            noisySignal = modSignal * finalAttenuationAcoustic;
            receivedSignal = awgn(noisySignal, snr_acoustic, 'measured');

            % Demodulación PSK
            demodBits = pskdemod(receivedSignal, M);
            demodBits = reshape(demodBits, [], 8);
            receivedData = bi2de(demodBits, 'left-msb');

            % Reconstrucción de frame
            receivedFrame_acoustic = reshape(receivedData, size(grayFrame));

            % Mostrar TX/RX
            imshow(frame, 'Parent', app.MediaTxAcustico);
            imshow(uint8(receivedFrame_acoustic), 'Parent', app.MediaRxAcustico);

            % Señales TX/RX para graficar (fragmento)
            signalTX_acoustic = real(modSignal);
            signalRX_acoustic = real(receivedSignal);
            t = linspace(0, length(signalTX_acoustic)/1000, length(signalTX_acoustic));

            fragmentLength = min(2000, length(signalTX_acoustic));
            t_fragment = t(1:fragmentLength) * 1000;  
            signalTX_fragment = signalTX_acoustic(1:fragmentLength);
            signalRX_fragment = signalRX_acoustic(1:fragmentLength);

            plot(app.TXII, t_fragment, signalTX_fragment, 'b');
            xlabel(app.TXII, 'Tiempo (ms)');
            ylabel(app.TXII, 'Amplitud señal TX');
            title(app.TXII, 'Señal Transmitida (fragmento)');

            plot(app.RXII, t_fragment, signalRX_fragment, 'r');
            xlabel(app.RXII, 'Tiempo (ms)');
            ylabel(app.RXII, 'Amplitud señal RX');
            title(app.RXII, 'Señal Recibida (fragmento)');

            pause(1 / videoReader.FrameRate);
        end
    end
end

%**********************************************************************
% GRÁFICAS DE RENDIMIENTO ACÚSTICO
%**********************************************************************

distances = linspace(0, distance, 100);
% Grafica de Perdida
loss_vals = potencia_tx_total - attenuation_acoustic_dB_per_m * distances;
plot(app.PerdidaII, distances, loss_vals, 'g', 'LineWidth', 2);
xlabel(app.PerdidaII, 'Distancia (m)');
ylabel(app.PerdidaII, 'Potencia Recibida (dB re µPa)');
title(app.PerdidaII, 'Perdidas de potencia en funcion de la distancia');

rx_powers = potencia_tx_total - attenuation_acoustic_dB_per_m * distances;
snrs_acoustic = rx_powers - ruido_amb;
snr_lin_vals = 10.^(snrs_acoustic / 10);
ber_vals = 0.5 * exp(-snr_lin_vals / 2);

% Grafica de BER
plot(app.BERII, rx_powers, ber_vals, 'm', 'LineWidth', 2);
xlabel(app.BERII, 'Potencia Recibida (dB re µPa)');
ylabel(app.BERII, 'BER');
title(app.BERII, 'BIT ERROR RATE');

% Grafica de SNR
plot(app.SNRII, distances, snrs_acoustic, 'c', 'LineWidth', 2);
xlabel(app.SNRII, 'Distancia (m)');
ylabel(app.SNRII, 'SNR (dB)');
title(app.SNRII, 'Relación Señal-Ruido');
%**********************************************************************
% ACTUALIZAR TABLA PARAMETROTAB2 CON RESULTADOS ACÚSTICOS
%**********************************************************************

executionNumber2 = size(app.ParametroTAB2.Data, 1) + 1;

rowAcoustic = { ...
    executionNumber2, ...
    sprintf('(%0.2f, %0.2f, %0.2f)', txPos(1), txPos(2), txPos(3)), ...
    sprintf('(%0.2f, %0.2f, %0.2f)', rxPos(1), rxPos(2), rxPos(3)), ...
    frequency_Hz, ...
    distance, ...
    snr_acoustic, ...
    alpha_dB_per_km, ...
    data_rate_acoustic/1e6, ...
    ber_acoustic, ...
    packet_loss_acoustic * 100, ...
    jitter_acoustic ...
};

app.ParametroTAB2.Data = [app.ParametroTAB2.Data; rowAcoustic];





        end

        % Button down function: SimulationAxes
        function SimulationAxesButtonDown(app, event)
    
% Verificar si los nodos son válidos
if isvalid(app.nodeTransmitter) && isvalid(app.nodeReceiver)

    % Obtener la posición del clic en el espacio de los axes (X, Y, Z)
    clickPosition = app.SimulationAxes.CurrentPoint(1, 1:3);  % Coordenadas 3D

    % Posiciones actuales de los nodos
    txPos = [app.nodeTransmitter.XData, app.nodeTransmitter.YData, app.nodeTransmitter.ZData];
    rxPos = [app.nodeReceiver.XData, app.nodeReceiver.YData, app.nodeReceiver.ZData];

    % Calcular distancias desde el clic a cada nodo en 3D
    distanceTransmitter = norm(clickPosition - txPos);
    distanceReceiver = norm(clickPosition - rxPos);

    % Si se hace clic cerca del nodo transmisor, moverlo
    if distanceTransmitter < 3
        app.nodeTransmitter.XData = clickPosition(1);
        app.nodeTransmitter.YData = clickPosition(2);
        app.nodeTransmitter.ZData = clickPosition(3);

    % Si se hace clic cerca del nodo receptor, moverlo
    elseif distanceReceiver < 3
        app.nodeReceiver.XData = clickPosition(1);
        app.nodeReceiver.YData = clickPosition(2);
        app.nodeReceiver.ZData = clickPosition(3);
    end

    % Recalcular distancia entre nodos en 3D
    distance = norm([app.nodeTransmitter.XData, app.nodeTransmitter.YData, app.nodeTransmitter.ZData] - ...
                    [app.nodeReceiver.XData, app.nodeReceiver.YData, app.nodeReceiver.ZData]);

    % Mostrar la nueva distancia
    app.DistanceLabel.Text = ['Distancia: ', num2str(distance), ' m'];

    % Ajustar dinámicamente los límites de los ejes para incluir ambos nodos
    xlim(app.SimulationAxes, [min(app.nodeTransmitter.XData, app.nodeReceiver.XData) - 5, ...
                              max(app.nodeTransmitter.XData, app.nodeReceiver.XData) + 5]);
    ylim(app.SimulationAxes, [min(app.nodeTransmitter.YData, app.nodeReceiver.YData) - 5, ...
                              max(app.nodeTransmitter.YData, app.nodeReceiver.YData) + 5]);
    zlim(app.SimulationAxes, [min(app.nodeTransmitter.ZData, app.nodeReceiver.ZData) - 5, ...
                              max(app.nodeTransmitter.ZData, app.nodeReceiver.ZData) + 5]);

else
    % Si alguno de los nodos no es válido
    disp('Nodo no válido o eliminado');
end


        end

        % Value changed function: SaveToExcelButton
        function SaveToExcelButtonValueChanged(app, event)
%**********************************************************************
% GUARDAR RESULTADOS DE COMUNICACIÓN ÓPTICA EN EXCEL
%**********************************************************************
% Obtener los datos de la tabla
tableData = app.ParametroTAB.Data;

% Verificar si la tabla contiene datos
if isempty(tableData)
    uialert(app.UTNTelecomunicacionesUIFigure, 'No hay datos para guardar', 'Error', 'Icon', 'error');
    return;
end

% Definir los nombres de las columnas
columnNames = {'Execution #', ...
               'Posición Tx (X,Y,Z)', 'Posición Rx (X,Y,Z)', 'Frecuencia (Hz)', ...
               'Distancia (m)', 'SNR (dB)', ...
               'Data Rate (Mbps)', 'BER', 'Packet Loss (%)', 'Jitter (s)', ...
               'Atenuación Beer Lambert (dB)', 'Intensidad de señal optica recibida (%)'};

% Convertir los datos a tabla
try
    tableToSave = cell2table(tableData, 'VariableNames', columnNames);
catch
    uialert(app.UTNTelecomunicacionesUIFigure, 'Error al procesar los datos. Verifique que las columnas coincidan con los datos.', ...
            'Error de estructura', 'Icon', 'error');
    return;
end

% Pedir al usuario el nombre del archivo
[fileName, filePath] = uiputfile('*.xlsx', 'Guardar archivo como');

if ischar(fileName) && ischar(filePath)
    fullFileName = fullfile(filePath, fileName);
    try
        % Guardar la tabla principal
        writetable(tableToSave, fullFileName, 'WriteVariableNames', true);

        % Abrir Excel con ActiveX
        excel = actxserver('Excel.Application');
        excel.Visible = true;
        workbook = excel.Workbooks.Open(fullFileName);
        sheet = workbook.Sheets.Item(1);
        sheet.Activate;

        % Columnas numéricas a graficar (desde D hasta K)
        columnasExcel = {'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L'};
        titulos = {'Frequency (Hz)', 'Distance (m)', 'SNR (dB)', ...
                   'Data Rate (Mbps)', 'BER', ...
                   'Packet Loss', 'Jitter', 'Atenuación Beer Lambert (dB)', ...
                   'Intensidad de señal optica recibida (%)'};

        % Insertar gráficos para cada columna
        charts = sheet.ChartObjects;
        startX = 1200; startY = 50;
        offsetY = 320;

        for i = 1:length(columnasExcel)
            col = columnasExcel{i};
            titleText = titulos{i};

            % Calcular el número real de filas no vacías
            usedRange = sheet.UsedRange;
            numRows = usedRange.Rows.Count;

            % Construir rango de datos
            dataRange = sprintf('%s2:%s%d', col, col, numRows);

            % Crear gráfico
            chartObj = charts.Add(startX, startY + (i-1)*offsetY, 400, 250);
            chart = chartObj.Chart;

            % Tipo de gráfico
            chart.ChartType = 'xlLineMarkers';

            % Fuente de datos
            chart.SetSourceData(sheet.Range(dataRange));

            % Título
            chart.HasTitle = true;
            chart.ChartTitle.Text = ['Histograma: ', titleText];

            % *********************************************************
            % ************* TÍTULOS DE LOS EJES ***********************
            % *********************************************************
            % Eje X (Categoría)
            chart.Axes(1).HasTitle = true;
            chart.Axes(1).AxisTitle.Text = 'Ejecuciones';

            % Eje Y (Valores)
            chart.Axes(2).HasTitle = true;
            chart.Axes(2).AxisTitle.Text = titleText;
        end

        % *************************************************************
        % *** CÁLCULO Y ESCRITURA DE ESTADÍSTICOS EN EL ARCHIVO ***
        % *************************************************************
        % Determinar la fila donde termina la tabla
        usedRange = sheet.UsedRange;
        lastRow = usedRange.Rows.Count + 2; % Dejar una fila vacía

        % Escribir encabezado para los estadísticos
        sheet.Range(sprintf('A%d', lastRow)).Value = 'Estadísticos';
        sheet.Range(sprintf('A%d', lastRow)).Font.Bold = true;

        % Definir etiquetas de estadísticos
        estadisticos = {'Media', 'Mediana', 'Moda', 'Varianza'};

        % Escribir etiquetas en la primera columna
        for j = 1:length(estadisticos)
            sheet.Range(sprintf('A%d', lastRow + j)).Value = estadisticos{j};
            sheet.Range(sprintf('A%d', lastRow + j)).Font.Bold = true;
        end

        % Calcular y escribir estadísticas para cada columna numérica (D a K)
        for c = 1:length(columnasExcel)
            colLetter = columnasExcel{c};

            % Determinar rango de datos
            numRows = usedRange.Rows.Count;
            dataRange = sprintf('%s2:%s%d', colLetter, colLetter, numRows);
            valores = sheet.Range(dataRange).Value;

            % Convertir a vector numérico
            valoresNum = cell2mat(valores(~cellfun(@isempty, valores)));

            if ~isempty(valoresNum)
                mediaVal = mean(valoresNum);
                medianaVal = median(valoresNum);
                modaVal = mode(valoresNum);
                varianzaVal = var(valoresNum);

                % Escribir en el Excel
                sheet.Range(sprintf('%s%d', colLetter, lastRow)).Value = titulos{c};
                sheet.Range(sprintf('%s%d', colLetter, lastRow)).Font.Bold = true;
                sheet.Range(sprintf('%s%d', colLetter, lastRow + 1)).Value = mediaVal;
                sheet.Range(sprintf('%s%d', colLetter, lastRow + 2)).Value = medianaVal;
                sheet.Range(sprintf('%s%d', colLetter, lastRow + 3)).Value = modaVal;
                sheet.Range(sprintf('%s%d', colLetter, lastRow + 4)).Value = varianzaVal;
            end
        end

        % Ajustar ancho automático de columnas
        sheet.Columns.AutoFit;

        % Guardar los cambios
        workbook.Save;
        uialert(app.UTNTelecomunicacionesUIFigure, ['Datos, gráficos y estadísticas guardados correctamente en: ', fullFileName], 'Éxito', 'Icon', 'info');

    catch ME
        uialert(app.UTNTelecomunicacionesUIFigure, ['Error al guardar o graficar en Excel: ', ME.message], 'Error', 'Icon', 'error');
    end
else
    uialert(app.UTNTelecomunicacionesUIFigure, 'No se seleccionó un archivo. Guardado cancelado.', 'Aviso', 'Icon', 'warning');
end

        end

        % Button pushed function: LoadFileButton
        function LoadFileButtonPushed(app, event)
%**********************************************************************
% CARGAR CONTENIDO MULTIMEDIA
%**********************************************************************
[fileName, filePath] = uigetfile({'*.jpg;*.png;*.mp4', 'Media Files (*.jpg, *.png, *.mp4)'}, 'Select Media File');
if isequal(fileName, 0)
    return; % El usuario canceló la selección
end
app.SelectedFile = fullfile(filePath, fileName); % Guarda el archivo seleccionado

% Determina el tipo de archivo
[~, ~, ext] = fileparts(app.SelectedFile);
if ismember(ext, {'.jpg', '.png'})
    app.FileType = 'image';
elseif ismember(ext, {'.mp4'})
    app.FileType = 'video';
end

% Mostrar ventana emergente de confirmación
uialert(app.UTNTelecomunicacionesUIFigure, ['File "' fileName '" has been successfully loaded.'], 'File Loaded');
% Evitar que la app se minimice después del uialert
figure(app.UTNTelecomunicacionesUIFigure);
drawnow();

% Visualizar el archivo en los componentes MediaTx y MediaTxAcustico
if strcmp(app.FileType, 'image')
    % Mostrar imagen en óptico y acústico
    imshow(app.SelectedFile, 'Parent', app.MediaTx); 
    imshow(app.SelectedFile, 'Parent', app.MediaTxAcustico);

elseif strcmp(app.FileType, 'video')
    % Crear objeto VideoReader para leer el video
    videoReader = VideoReader(app.SelectedFile);
    
    % Leer y mostrar fotogramas del video en ambos ejes
    while hasFrame(videoReader)
        videoFrame = readFrame(videoReader);
        
        % Mostrar el fotograma en los ejes óptico y acústico
        imshow(videoFrame, 'Parent', app.MediaTx); 
        imshow(videoFrame, 'Parent', app.MediaTxAcustico);
        
        % Controlar la velocidad de fotogramas
        pause(1 / videoReader.FrameRate); % Pausa para sincronización
    end
end



        end

        % Button pushed function: RandNodosButton
        function RandNodosButtonPushed(app, event)

%**********************************************************************
% RANDOMIZACIÓN DE NODOS CON CONTROL DE DISTANCIA (Switch1 + Spinner)
%**********************************************************************

% Verificar el estado del switch para rangos de posición del transmisor
if strcmp(app.Switch1.Value, 'On')
    % Entorno cercano
    minDist = 10;      % mínima
    maxDist = 50;      % máxima
    rangoXY = 100;     % límites en eje X/Y para posicionar tx
    rangoZ = 100;      % profundidad máxima para posicionar tx
else
    % Entorno extendido
    minDist = 1000;    % mínima
    maxDist = 10000;   % máxima
    rangoXY = maxDist; % ampliar rango horizontal para posicionar tx
    rangoZ = 5000;     % mayor profundidad para posicionar tx
end

%--------------------------------------------------------------
% Posición aleatoria del nodo transmisor (siempre aleatoria)
%--------------------------------------------------------------
% Usamos rand para obtener valores reales (no solo enteros), más natural para posición
tx_x = (rand()*rangoXY) - rangoXY/2;
tx_y = (rand()*rangoXY) - rangoXY/2;
tx_z = -rand()*rangoZ; % Profundidad negativa (entre 0 y -rangoZ)
tx_pos = [tx_x, tx_y, tx_z];
% distancia_metros = num2str(tx_z);
%--------------------------------------------------------------
% Leer distancia deseada desde el spinner (app.distancianodos)
%--------------------------------------------------------------
distanciaDeseada = 0;
if isprop(app, 'distancianodos') && ~isempty(app.distancianodos.Value) && ~isnan(app.distancianodos.Value)
    distanciaDeseada = double(app.distancianodos.Value);
end

%--------------------------------------------------------------
% Generar posición del receptor
%   - Si distanciaDeseada > 0 -> colocar receptor exactamente a esa distancia.
%   - Si distanciaDeseada == 0 -> comportamiento aleatorio dentro de minDist..maxDist.
%--------------------------------------------------------------
if distanciaDeseada > 0
    % PRIORIDAD: spinner especifica distancia exacta
    dist = distanciaDeseada;

    % Dirección aleatoria (azimut y elevación)
    azimut = rand() * 2 * pi;             % 0..2pi
    elev = (rand() * (pi/3)) - (pi/6);    % elevación entre -30° y +30° (permite variación vertical)
    % Aseguramos que el componente vertical no sea tan grande
    % Vector unitario en coordenadas cartesianas
    ux = cos(elev) * cos(azimut);
    uy = cos(elev) * sin(azimut);
    uz = sin(elev);

    % Coordenadas del receptor exactamente a la distancia deseada desde el transmisor
    rx_x = tx_x + dist * ux;
    rx_y = tx_y + dist * uy;
    rx_z = tx_z - dist * uz; % restamos porque z positivo es superficie, coordenada negativa es profundidad

    % NOTA: si deseas forzar que rx_z esté dentro de [-rangoZ, 0], descomenta la siguiente línea:
    % rx_z = max(-rangoZ, min(0, rx_z));

else
    % SIN SPINNER: comportamiento aleatorio normal respetando minDist y maxDist
    valid = false;
    attempts = 0;
    while ~valid
        % generar posición aleatoria dentro de la caja horizontal/vertical
        rx_x = (rand()*rangoXY) - rangoXY/2;
        rx_y = (rand()*rangoXY) - rangoXY/2;
        rx_z = -rand()*rangoZ;

        % Calcular distancia al transmisor
        dist = norm([rx_x, rx_y, rx_z] - tx_pos);

        % Verificar que la distancia esté dentro de los límites
        if dist >= minDist && dist <= maxDist
            valid = true;
        end

        % seguridad anti-bucle infinito: ajustar si demasiados intentos
        attempts = attempts + 1;
        if attempts > 10000
            % en caso extremo, forzamos la distancia al valor mínimo
            % colocando receptor en dirección aleatoria a minDist
            azimut = rand() * 2 * pi;
            elev = (rand() * (pi/6)) - (pi/12);
            rx_x = tx_x + minDist * cos(elev) * cos(azimut);
            rx_y = tx_y + minDist * cos(elev) * sin(azimut);
            rx_z = tx_z - minDist * sin(elev);
            dist = minDist;
            valid = true;
        end
    end
end

%--------------------------------------------------------------
% Reposicionar nodos (sin borrarlos)
%--------------------------------------------------------------
set(app.nodeTransmitter, 'XData', tx_x, 'YData', tx_y, 'ZData', tx_z);
set(app.nodeReceiver, 'XData', rx_x, 'YData', rx_y, 'ZData', rx_z);

%--------------------------------------------------------------
% Ajustar automáticamente la escala del axes
%--------------------------------------------------------------
% Elegir un "maxDistVis" para escalado visual: si spinner activa, usar distanciaDeseada como referencia
if distanciaDeseada > 0
    maxDistVis = max(distanciaDeseada, 100); % al menos 100 m para visibilidad
else
    maxDistVis = max(maxDist, 100);
end
margen = 0.1 * maxDistVis; % margen visual del 10%

xlim(app.SimulationAxes, [min(tx_x, rx_x) - margen, max(tx_x, rx_x) + margen]);
ylim(app.SimulationAxes, [min(tx_y, rx_y) - margen, max(tx_y, rx_y) + margen]);

% Para zlim: mantener desde -rangoZ a 0, pero si spinner coloca por debajo de -rangoZ, ampliamos
zMinCandidate = -rangoZ;
if distanciaDeseada > 0
    zMinCandidate = min(zMinCandidate, min(tx_z, rx_z));
end
zlim(app.SimulationAxes, [zMinCandidate, 0]);

%--------------------------------------------------------------
% Actualizar etiqueta de distancia
%--------------------------------------------------------------
app.DistanceLabel.Text = sprintf('Distancia: %.2f m', dist);



%--------------------------------------------------------------
% Agregar nueva fila a la tabla (opcional)
%--------------------------------------------------------------
% newRow = { ...
%     size(app.ParametroTAB.Data, 1) + 1, ...
%     sprintf('(%d,%d,%d)', tx_x, tx_y, tx_z), ...
%     sprintf('(%d,%d,%d)', rx_x, rx_y, rx_z), ...
%     '-', dist, '-', '-' ...
% };
% app.ParametroTAB.Data = [app.ParametroTAB.Data; newRow];



        end

        % Button pushed function: GUARDARButton
        function GUARDARButtonPushed(app, event)
%**********************************************************************
% GUARDAR RESULTADOS DE COMUNICACIÓN ACÚSTICA EN EXCEL
%**********************************************************************

% Obtener los datos de la tabla acústica
tableData2 = app.ParametroTAB2.Data;

% Verificar si hay datos
if isempty(tableData2)
    uialert(app.UTNTelecomunicacionesUIFigure, 'No hay datos acústicos para guardar', 'Error', 'Icon', 'error');
    return;
end

% Definir nombres de columnas para la tabla acústica
columnNames2 = {'Execution #', ...
                'Posición Tx (X,Y,Z)', 'Posición Rx (X,Y,Z)', 'Frecuencia (Hz)', ...
                'Distancia (m)', 'SNR (dB)', 'Atenuación (F. Thorp) (dB/km)', ...
                'Data Rate (Mbps)', 'BER', 'Packet Loss (%)', 'Jitter (s)'};

% Convertir a tabla
try
    tableToSave2 = cell2table(tableData2, 'VariableNames', columnNames2);
catch
    uialert(app.UTNTelecomunicacionesUIFigure, 'Error al procesar los datos acústicos. Verifique estructura de columnas.', ...
            'Error de estructura', 'Icon', 'error');
    return;
end

% Diálogo para nombre de archivo
[fileName2, filePath2] = uiputfile('*.xlsx', 'Guardar resultados acústicos como');

if ischar(fileName2) && ischar(filePath2)
    fullFileName2 = fullfile(filePath2, fileName2);
    try
        % Guardar tabla en archivo Excel
        writetable(tableToSave2, fullFileName2, 'WriteVariableNames', true);

        % Abrir archivo en Excel
        excel2 = actxserver('Excel.Application');
        excel2.Visible = true;
        workbook2 = excel2.Workbooks.Open(fullFileName2);
        sheet2 = workbook2.Sheets.Item(1);
        sheet2.Activate;

        % Columnas numéricas a graficar (desde D hasta K)
        columnasExcel2 = {'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K'};
        titulos2 = {'Frequency (Hz)', 'Distance (m)', 'SNR (dB)', ...
                    'Atenuación Thorp (dB/km)', 'Data Rate (Mbps)', 'BER', ...
                    'Packet Loss (%)', 'Jitter (s)'};

        % Crear gráficos
        charts2 = sheet2.ChartObjects;
        startX2 = 1000; startY2 = 50;
        offsetY2 = 320;

        for i = 1:length(columnasExcel2)
            col = columnasExcel2{i};
            titleText = titulos2{i};

            usedRange2 = sheet2.UsedRange;
            numRows2 = usedRange2.Rows.Count;
            dataRange2 = sprintf('%s2:%s%d', col, col, numRows2);

            chartObj2 = charts2.Add(startX2, startY2 + (i-1)*offsetY2, 400, 250);
            chart2 = chartObj2.Chart;

            chart2.ChartType = 'xlLineMarkers';
            chart2.SetSourceData(sheet2.Range(dataRange2));
            chart2.HasTitle = true;
            chart2.ChartTitle.Text = ['Acoustic: ', titleText];

            % *********************************************************
            % ************* TÍTULOS DE LOS EJES ***********************
            % *********************************************************
            % Eje X (Categoría)
            chart2.Axes(1).HasTitle = true;
            chart2.Axes(1).AxisTitle.Text = 'Ejecuciones';

            % Eje Y (Valores)
            chart2.Axes(2).HasTitle = true;
            chart2.Axes(2).AxisTitle.Text = titleText;
        end

        % *************************************************************
        % *** CÁLCULO Y ESCRITURA DE ESTADÍSTICOS EN EL ARCHIVO ***
        % *************************************************************
        usedRange2 = sheet2.UsedRange;
        lastRow2 = usedRange2.Rows.Count + 2; % Dejar espacio

        % Encabezado para los estadísticos
        sheet2.Range(sprintf('A%d', lastRow2)).Value = 'Estadísticos';
        sheet2.Range(sprintf('A%d', lastRow2)).Font.Bold = true;

        % Definir etiquetas de estadísticos
        estadisticos2 = {'Media', 'Mediana', 'Moda', 'Varianza'};

        % Escribir etiquetas en la primera columna
        for j = 1:length(estadisticos2)
            sheet2.Range(sprintf('A%d', lastRow2 + j)).Value = estadisticos2{j};
            sheet2.Range(sprintf('A%d', lastRow2 + j)).Font.Bold = true;
        end

        % Calcular y escribir estadísticas para cada columna numérica (D a K)
        for c = 1:length(columnasExcel2)
            colLetter2 = columnasExcel2{c};

            % Determinar rango de datos
            numRows2 = usedRange2.Rows.Count;
            dataRange2 = sprintf('%s2:%s%d', colLetter2, colLetter2, numRows2);
            valores2 = sheet2.Range(dataRange2).Value;

            % Convertir a vector numérico
            valoresNum2 = cell2mat(valores2(~cellfun(@isempty, valores2)));

            if ~isempty(valoresNum2)
                mediaVal2 = mean(valoresNum2);
                medianaVal2 = median(valoresNum2);
                modaVal2 = mode(valoresNum2);
                varianzaVal2 = var(valoresNum2);

                % Escribir en el Excel
                sheet2.Range(sprintf('%s%d', colLetter2, lastRow2)).Value = titulos2{c};
                sheet2.Range(sprintf('%s%d', colLetter2, lastRow2)).Font.Bold = true;
                sheet2.Range(sprintf('%s%d', colLetter2, lastRow2 + 1)).Value = mediaVal2;
                sheet2.Range(sprintf('%s%d', colLetter2, lastRow2 + 2)).Value = medianaVal2;
                sheet2.Range(sprintf('%s%d', colLetter2, lastRow2 + 3)).Value = modaVal2;
                sheet2.Range(sprintf('%s%d', colLetter2, lastRow2 + 4)).Value = varianzaVal2;
            end
        end

        % Ajustar ancho automático de columnas
        sheet2.Columns.AutoFit;

        % Guardar cambios
        workbook2.Save;
        uialert(app.UTNTelecomunicacionesUIFigure, ['Datos acústicos, gráficos y estadísticas guardados correctamente en: ', fullFileName2], ...
                'Éxito', 'Icon', 'info');

    catch ME2
        uialert(app.UTNTelecomunicacionesUIFigure, ['Error al guardar en Excel: ', ME2.message], 'Error', 'Icon', 'error');
    end
else
    uialert(app.UTNTelecomunicacionesUIFigure, 'No se seleccionó archivo. Guardado cancelado.', 'Aviso', 'Icon', 'warning');
end

        end

        % Value changed function: Switch1
        function Switch1ValueChanged(app, event)
            %value = app.Switch1.Value;
        end

        % Value changed function: distancianodos
        function distancianodosValueChanged(app, event)
            %value = app.distancianodos.Value;
        end

        % Callback function: PushTool
        function PushToolClicked(app, event)
    app.PushTool.Tooltip = 'Tutorial';      
    % Crear ventana emergente
    fig = uifigure('Name', 'Instrucciones de Uso', ...
                   'Position', [0 0 920 680], ...
                   'Resize', 'on');

    % Crear componente de imagen
    img = uiimage(fig);
    img.Position = [1 1 920 680];
    img.ScaleMethod = 'fit';

    % Cargar imagen PNG (logo.png debe estar en la carpeta del .mlapp)
    img.ImageSource = "IndicacionesUso.png";


        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Get the file path for locating images
            pathToMLAPP = fileparts(mfilename('fullpath'));

            % Create UTNTelecomunicacionesUIFigure and hide until all components are created
            app.UTNTelecomunicacionesUIFigure = uifigure('Visible', 'off');
            app.UTNTelecomunicacionesUIFigure.Position = [100 100 1034 530];
            app.UTNTelecomunicacionesUIFigure.Name = 'UTN - Telecomunicaciones';
            app.UTNTelecomunicacionesUIFigure.Icon = fullfile(pathToMLAPP, 'logo-UTN-2017-300x300.png');

            % Create Toolbar
            app.Toolbar = uitoolbar(app.UTNTelecomunicacionesUIFigure);

            % Create PushTool
            app.PushTool = uipushtool(app.Toolbar);
            app.PushTool.ClickedCallback = createCallbackFcn(app, @PushToolClicked, true);
            app.PushTool.Icon = fullfile(pathToMLAPP, 'Tutorial.png');

            % Create SimulationAxes
            app.SimulationAxes = uiaxes(app.UTNTelecomunicacionesUIFigure);
            app.SimulationAxes.Box = 'on';
            app.SimulationAxes.FontSize = 9;
            app.SimulationAxes.ButtonDownFcn = createCallbackFcn(app, @SimulationAxesButtonDown, true);
            app.SimulationAxes.Position = [4 224 278 203];

            % Create COMUNICACIONESOPTICASPanel
            app.COMUNICACIONESOPTICASPanel = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.COMUNICACIONESOPTICASPanel.Title = 'COMUNICACIONES OPTICAS';
            app.COMUNICACIONESOPTICASPanel.FontName = 'Times New Roman';
            app.COMUNICACIONESOPTICASPanel.FontSize = 8;
            app.COMUNICACIONESOPTICASPanel.Position = [296 330 216 182];

            % Create WavelengthSlider
            app.WavelengthSlider = uislider(app.COMUNICACIONESOPTICASPanel);
            app.WavelengthSlider.FontName = 'Times New Roman';
            app.WavelengthSlider.FontSize = 8;
            app.WavelengthSlider.Position = [17 138 74 3];

            % Create LongituddeOndaLabel
            app.LongituddeOndaLabel = uilabel(app.COMUNICACIONESOPTICASPanel);
            app.LongituddeOndaLabel.BackgroundColor = [0 0 0];
            app.LongituddeOndaLabel.HorizontalAlignment = 'center';
            app.LongituddeOndaLabel.FontName = 'Times New Roman';
            app.LongituddeOndaLabel.FontSize = 8;
            app.LongituddeOndaLabel.FontColor = [1 1 1];
            app.LongituddeOndaLabel.Position = [10 149 88 12];
            app.LongituddeOndaLabel.Text = 'Longitud de Onda [nm]';

            % Create AttenuationSlider
            app.AttenuationSlider = uislider(app.COMUNICACIONESOPTICASPanel);
            app.AttenuationSlider.FontName = 'Times New Roman';
            app.AttenuationSlider.FontSize = 8;
            app.AttenuationSlider.Position = [120 138 73 3];

            % Create AtenuacinLabel
            app.AtenuacinLabel = uilabel(app.COMUNICACIONESOPTICASPanel);
            app.AtenuacinLabel.BackgroundColor = [0 0 0];
            app.AtenuacinLabel.HorizontalAlignment = 'center';
            app.AtenuacinLabel.FontName = 'Times New Roman';
            app.AtenuacinLabel.FontSize = 8;
            app.AtenuacinLabel.FontColor = [1 1 1];
            app.AtenuacinLabel.Position = [116 148 81 13];
            app.AtenuacinLabel.Text = 'Atenuación [dB]';

            % Create TurbidezNTUSlider
            app.TurbidezNTUSlider = uislider(app.COMUNICACIONESOPTICASPanel);
            app.TurbidezNTUSlider.FontName = 'Times New Roman';
            app.TurbidezNTUSlider.FontSize = 8;
            app.TurbidezNTUSlider.Position = [13 88 80 3];

            % Create AtenuacinLabel_2
            app.AtenuacinLabel_2 = uilabel(app.COMUNICACIONESOPTICASPanel);
            app.AtenuacinLabel_2.BackgroundColor = [0 0 0];
            app.AtenuacinLabel_2.HorizontalAlignment = 'center';
            app.AtenuacinLabel_2.FontName = 'Times New Roman';
            app.AtenuacinLabel_2.FontSize = 8;
            app.AtenuacinLabel_2.FontColor = [1 1 1];
            app.AtenuacinLabel_2.Position = [9 98 89 12];
            app.AtenuacinLabel_2.Text = 'Turbidez [NTU]';

            % Create PowerSlider
            app.PowerSlider = uislider(app.COMUNICACIONESOPTICASPanel);
            app.PowerSlider.FontName = 'Times New Roman';
            app.PowerSlider.FontSize = 8;
            app.PowerSlider.Position = [118 33 78 3];

            % Create PotenciaindBmLabel
            app.PotenciaindBmLabel = uilabel(app.COMUNICACIONESOPTICASPanel);
            app.PotenciaindBmLabel.BackgroundColor = [0 0 0];
            app.PotenciaindBmLabel.HorizontalAlignment = 'center';
            app.PotenciaindBmLabel.FontName = 'Times New Roman';
            app.PotenciaindBmLabel.FontSize = 8;
            app.PotenciaindBmLabel.FontColor = [1 1 1];
            app.PotenciaindBmLabel.Position = [113 43 83 10];
            app.PotenciaindBmLabel.Text = 'Potencia in  [dBm]';

            % Create NoiseSlider
            app.NoiseSlider = uislider(app.COMUNICACIONESOPTICASPanel);
            app.NoiseSlider.FontName = 'Times New Roman';
            app.NoiseSlider.FontSize = 8;
            app.NoiseSlider.Position = [14 31 80 3];

            % Create RuidoAmbientalLabel
            app.RuidoAmbientalLabel = uilabel(app.COMUNICACIONESOPTICASPanel);
            app.RuidoAmbientalLabel.BackgroundColor = [0 0 0];
            app.RuidoAmbientalLabel.HorizontalAlignment = 'center';
            app.RuidoAmbientalLabel.FontName = 'Times New Roman';
            app.RuidoAmbientalLabel.FontSize = 8;
            app.RuidoAmbientalLabel.FontColor = [1 1 1];
            app.RuidoAmbientalLabel.Position = [10 41 91 10];
            app.RuidoAmbientalLabel.Text = 'Ruido Ambiental [dBm]';

            % Create SimulateButton
            app.SimulateButton = uibutton(app.UTNTelecomunicacionesUIFigure, 'push');
            app.SimulateButton.ButtonPushedFcn = createCallbackFcn(app, @SimulateButtonPushed, true);
            app.SimulateButton.FontName = 'Times New Roman';
            app.SimulateButton.FontSize = 9;
            app.SimulateButton.FontWeight = 'bold';
            app.SimulateButton.Position = [161 187 114 29];
            app.SimulateButton.Text = 'SIMULAR';

            % Create RandNodosButton
            app.RandNodosButton = uibutton(app.UTNTelecomunicacionesUIFigure, 'push');
            app.RandNodosButton.ButtonPushedFcn = createCallbackFcn(app, @RandNodosButtonPushed, true);
            app.RandNodosButton.FontName = 'Times New Roman';
            app.RandNodosButton.FontSize = 9;
            app.RandNodosButton.FontWeight = 'bold';
            app.RandNodosButton.Position = [85 428 113 18];
            app.RandNodosButton.Text = 'RANDOMIZAR NODOS';

            % Create COMUNICACIONESACUSTICASPanel
            app.COMUNICACIONESACUSTICASPanel = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.COMUNICACIONESACUSTICASPanel.Title = 'COMUNICACIONES ACUSTICAS';
            app.COMUNICACIONESACUSTICASPanel.FontName = 'Times New Roman';
            app.COMUNICACIONESACUSTICASPanel.FontSize = 8;
            app.COMUNICACIONESACUSTICASPanel.Position = [511 330 221 182];

            % Create ProfundidadmSliderLabel
            app.ProfundidadmSliderLabel = uilabel(app.COMUNICACIONESACUSTICASPanel);
            app.ProfundidadmSliderLabel.BackgroundColor = [0 0 0];
            app.ProfundidadmSliderLabel.HorizontalAlignment = 'center';
            app.ProfundidadmSliderLabel.FontName = 'Times New Roman';
            app.ProfundidadmSliderLabel.FontSize = 8;
            app.ProfundidadmSliderLabel.FontColor = [1 1 1];
            app.ProfundidadmSliderLabel.Position = [12 151 84 10];
            app.ProfundidadmSliderLabel.Text = 'Profundidad [m]';

            % Create ProfundidadmSlider
            app.ProfundidadmSlider = uislider(app.COMUNICACIONESACUSTICASPanel);
            app.ProfundidadmSlider.FontName = 'Times New Roman';
            app.ProfundidadmSlider.FontSize = 8;
            app.ProfundidadmSlider.Position = [17 141 79 3];

            % Create SalinidaddelaguaPSULabel
            app.SalinidaddelaguaPSULabel = uilabel(app.COMUNICACIONESACUSTICASPanel);
            app.SalinidaddelaguaPSULabel.BackgroundColor = [0 0 0];
            app.SalinidaddelaguaPSULabel.HorizontalAlignment = 'center';
            app.SalinidaddelaguaPSULabel.FontName = 'Times New Roman';
            app.SalinidaddelaguaPSULabel.FontSize = 8;
            app.SalinidaddelaguaPSULabel.FontColor = [1 1 1];
            app.SalinidaddelaguaPSULabel.Position = [112 151 96 10];
            app.SalinidaddelaguaPSULabel.Text = 'Salinidad del agua [PSU]';

            % Create SalinidaddelaguaPSUSlider
            app.SalinidaddelaguaPSUSlider = uislider(app.COMUNICACIONESACUSTICASPanel);
            app.SalinidaddelaguaPSUSlider.FontName = 'Times New Roman';
            app.SalinidaddelaguaPSUSlider.FontSize = 8;
            app.SalinidaddelaguaPSUSlider.Position = [117 141 84 3];

            % Create NiveldepresinsonoraSPLdBrePaLabel
            app.NiveldepresinsonoraSPLdBrePaLabel = uilabel(app.COMUNICACIONESACUSTICASPanel);
            app.NiveldepresinsonoraSPLdBrePaLabel.BackgroundColor = [0 0 0];
            app.NiveldepresinsonoraSPLdBrePaLabel.HorizontalAlignment = 'center';
            app.NiveldepresinsonoraSPLdBrePaLabel.FontName = 'Times New Roman';
            app.NiveldepresinsonoraSPLdBrePaLabel.FontSize = 8;
            app.NiveldepresinsonoraSPLdBrePaLabel.FontColor = [1 1 1];
            app.NiveldepresinsonoraSPLdBrePaLabel.Position = [12 41 203 12];
            app.NiveldepresinsonoraSPLdBrePaLabel.Text = 'Nivel de presión sonora (SPL) [dB re µPa]';

            % Create NiveldepresionsonoraSlider
            app.NiveldepresionsonoraSlider = uislider(app.COMUNICACIONESACUSTICASPanel);
            app.NiveldepresionsonoraSlider.FontName = 'Times New Roman';
            app.NiveldepresionsonoraSlider.FontSize = 8;
            app.NiveldepresionsonoraSlider.Position = [17 31 192 3];

            % Create RuidoacsticoambientalLabel
            app.RuidoacsticoambientalLabel = uilabel(app.COMUNICACIONESACUSTICASPanel);
            app.RuidoacsticoambientalLabel.HorizontalAlignment = 'center';
            app.RuidoacsticoambientalLabel.FontName = 'Times New Roman';
            app.RuidoacsticoambientalLabel.FontSize = 8;
            app.RuidoacsticoambientalLabel.Position = [112 92 96 23];
            app.RuidoacsticoambientalLabel.Text = {'Ruido acústico ambiental '; '[dB re µPa]'};

            % Create RuidoacusticoambientalSlider
            app.RuidoacusticoambientalSlider = uislider(app.COMUNICACIONESACUSTICASPanel);
            app.RuidoacusticoambientalSlider.FontName = 'Times New Roman';
            app.RuidoacusticoambientalSlider.FontSize = 8;
            app.RuidoacusticoambientalSlider.Position = [117 82 84 3];

            % Create ENCOMNPanel
            app.ENCOMNPanel = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.ENCOMNPanel.Title = 'EN COMÚN';
            app.ENCOMNPanel.FontName = 'Times New Roman';
            app.ENCOMNPanel.FontSize = 8;
            app.ENCOMNPanel.Position = [414 388 198 53];

            % Create TemperaturaSlider
            app.TemperaturaSlider = uislider(app.ENCOMNPanel);
            app.TemperaturaSlider.FontName = 'Times New Roman';
            app.TemperaturaSlider.FontSize = 8;
            app.TemperaturaSlider.Position = [103 26 82 3];

            % Create LongituddeOndaLabel_2
            app.LongituddeOndaLabel_2 = uilabel(app.ENCOMNPanel);
            app.LongituddeOndaLabel_2.BackgroundColor = [0 0 0];
            app.LongituddeOndaLabel_2.HorizontalAlignment = 'center';
            app.LongituddeOndaLabel_2.FontName = 'Times New Roman';
            app.LongituddeOndaLabel_2.FontSize = 8;
            app.LongituddeOndaLabel_2.FontColor = [1 1 1];
            app.LongituddeOndaLabel_2.Position = [8 5 84 25];
            app.LongituddeOndaLabel_2.Text = {'Temperatura del Agua '; '[°C]'};

            % Create CONTENIDOMULTIMEDIACOPTICAPanel
            app.CONTENIDOMULTIMEDIACOPTICAPanel = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.CONTENIDOMULTIMEDIACOPTICAPanel.Title = 'CONTENIDO MULTIMEDIA C. OPTICA';
            app.CONTENIDOMULTIMEDIACOPTICAPanel.FontName = 'Times New Roman';
            app.CONTENIDOMULTIMEDIACOPTICAPanel.FontSize = 9;
            app.CONTENIDOMULTIMEDIACOPTICAPanel.Position = [296 164 216 167];

            % Create MediaTx
            app.MediaTx = uiaxes(app.CONTENIDOMULTIMEDIACOPTICAPanel);
            title(app.MediaTx, 'Contenido Multimedia Transmitido')
            zlabel(app.MediaTx, 'Z')
            app.MediaTx.FontName = 'Times New Roman';
            app.MediaTx.TickLabelInterpreter = 'latex';
            app.MediaTx.XLimitMethod = 'tight';
            app.MediaTx.XTick = [];
            app.MediaTx.YTick = [];
            app.MediaTx.Box = 'on';
            app.MediaTx.FontSize = 8;
            app.MediaTx.Position = [10 70 194 77];

            % Create MediaRx
            app.MediaRx = uiaxes(app.CONTENIDOMULTIMEDIACOPTICAPanel);
            title(app.MediaRx, 'Contenido Multimedia Recibido')
            zlabel(app.MediaRx, 'Z')
            app.MediaRx.FontName = 'Times New Roman';
            app.MediaRx.TickLabelInterpreter = 'latex';
            app.MediaRx.XLimitMethod = 'tight';
            app.MediaRx.XTick = [];
            app.MediaRx.YTick = [];
            app.MediaRx.Box = 'on';
            app.MediaRx.FontSize = 8;
            app.MediaRx.Position = [10 0 194 75];

            % Create CONTENIDOMULTIMEDIACOPTICAPanel_2
            app.CONTENIDOMULTIMEDIACOPTICAPanel_2 = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.CONTENIDOMULTIMEDIACOPTICAPanel_2.Title = 'CONTENIDO MULTIMEDIA C. OPTICA';
            app.CONTENIDOMULTIMEDIACOPTICAPanel_2.FontName = 'Times New Roman';
            app.CONTENIDOMULTIMEDIACOPTICAPanel_2.FontSize = 9;
            app.CONTENIDOMULTIMEDIACOPTICAPanel_2.Position = [511 164 221 167];

            % Create MediaTxAcustico
            app.MediaTxAcustico = uiaxes(app.CONTENIDOMULTIMEDIACOPTICAPanel_2);
            title(app.MediaTxAcustico, 'Contenido Multimedia Transmitido')
            app.MediaTxAcustico.FontName = 'Times New Roman';
            app.MediaTxAcustico.XTick = [];
            app.MediaTxAcustico.YTick = [];
            app.MediaTxAcustico.Box = 'on';
            app.MediaTxAcustico.FontSize = 8;
            app.MediaTxAcustico.Position = [12 70 196 77];

            % Create MediaRxAcustico
            app.MediaRxAcustico = uiaxes(app.CONTENIDOMULTIMEDIACOPTICAPanel_2);
            title(app.MediaRxAcustico, 'Contenido Multimedia Recibido')
            app.MediaRxAcustico.FontName = 'Times New Roman';
            app.MediaRxAcustico.XTick = [];
            app.MediaRxAcustico.YTick = [];
            app.MediaRxAcustico.Box = 'on';
            app.MediaRxAcustico.FontSize = 8;
            app.MediaRxAcustico.Position = [12 0 196 75];

            % Create GRAFICASDERENDIMIENTOCOMUNICACINPTICAPanel
            app.GRAFICASDERENDIMIENTOCOMUNICACINPTICAPanel = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.GRAFICASDERENDIMIENTOCOMUNICACINPTICAPanel.Title = 'GRAFICAS DE RENDIMIENTO COMUNICACIÓN ÓPTICA';
            app.GRAFICASDERENDIMIENTOCOMUNICACINPTICAPanel.FontSize = 9;
            app.GRAFICASDERENDIMIENTOCOMUNICACINPTICAPanel.Position = [0 -1 373 168];

            % Create TabGroup
            app.TabGroup = uitabgroup(app.GRAFICASDERENDIMIENTOCOMUNICACINPTICAPanel);
            app.TabGroup.Position = [10 7 354 141];

            % Create TXTab
            app.TXTab = uitab(app.TabGroup);
            app.TXTab.Title = 'TX';

            % Create SignalAxesTX
            app.SignalAxesTX = uiaxes(app.TXTab);
            title(app.SignalAxesTX, 'Title')
            xlabel(app.SignalAxesTX, 'X')
            ylabel(app.SignalAxesTX, 'Y')
            zlabel(app.SignalAxesTX, 'Z')
            app.SignalAxesTX.FontSize = 9;
            app.SignalAxesTX.Position = [7 5 342 110];

            % Create PotTxTab
            app.PotTxTab = uitab(app.TabGroup);
            app.PotTxTab.Title = 'PotTx';

            % Create EnergyAxes
            app.EnergyAxes = uiaxes(app.PotTxTab);
            title(app.EnergyAxes, 'Title')
            xlabel(app.EnergyAxes, 'X')
            ylabel(app.EnergyAxes, 'Y')
            zlabel(app.EnergyAxes, 'Z')
            app.EnergyAxes.FontSize = 9;
            app.EnergyAxes.Position = [5 4 343 109];

            % Create PerdidaTab
            app.PerdidaTab = uitab(app.TabGroup);
            app.PerdidaTab.Title = 'Perdida';

            % Create LossAxes
            app.LossAxes = uiaxes(app.PerdidaTab);
            title(app.LossAxes, 'Title')
            xlabel(app.LossAxes, 'X')
            ylabel(app.LossAxes, 'Y')
            zlabel(app.LossAxes, 'Z')
            app.LossAxes.FontSize = 9;
            app.LossAxes.Position = [7 2 338 111];

            % Create BERTab
            app.BERTab = uitab(app.TabGroup);
            app.BERTab.Title = 'BER';

            % Create BERAxes
            app.BERAxes = uiaxes(app.BERTab);
            title(app.BERAxes, 'Title')
            xlabel(app.BERAxes, 'X')
            ylabel(app.BERAxes, 'Y')
            zlabel(app.BERAxes, 'Z')
            app.BERAxes.FontSize = 9;
            app.BERAxes.Position = [6 2 342 113];

            % Create SNRTab
            app.SNRTab = uitab(app.TabGroup);
            app.SNRTab.Title = 'SNR';

            % Create SNRAxes
            app.SNRAxes = uiaxes(app.SNRTab);
            title(app.SNRAxes, 'Title')
            xlabel(app.SNRAxes, 'X')
            ylabel(app.SNRAxes, 'Y')
            zlabel(app.SNRAxes, 'Z')
            app.SNRAxes.FontSize = 9;
            app.SNRAxes.Position = [7 4 338 111];

            % Create RXTab
            app.RXTab = uitab(app.TabGroup);
            app.RXTab.Title = 'RX';

            % Create SignalAxesRX
            app.SignalAxesRX = uiaxes(app.RXTab);
            title(app.SignalAxesRX, 'Title')
            xlabel(app.SignalAxesRX, 'X')
            ylabel(app.SignalAxesRX, 'Y')
            zlabel(app.SignalAxesRX, 'Z')
            app.SignalAxesRX.FontSize = 9;
            app.SignalAxesRX.Position = [7 6 340 107];

            % Create GRAFICASDERENDIMIENTOCOMUNICACINACSTICAPanel
            app.GRAFICASDERENDIMIENTOCOMUNICACINACSTICAPanel = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.GRAFICASDERENDIMIENTOCOMUNICACINACSTICAPanel.Title = 'GRAFICAS DE RENDIMIENTO COMUNICACIÓN ACÚSTICA';
            app.GRAFICASDERENDIMIENTOCOMUNICACINACSTICAPanel.FontSize = 9;
            app.GRAFICASDERENDIMIENTOCOMUNICACINACSTICAPanel.Position = [372 -1 360 168];

            % Create TabGroup2
            app.TabGroup2 = uitabgroup(app.GRAFICASDERENDIMIENTOCOMUNICACINACSTICAPanel);
            app.TabGroup2.Position = [14 6 334 142];

            % Create TXTab_2
            app.TXTab_2 = uitab(app.TabGroup2);
            app.TXTab_2.Title = 'TX';

            % Create TXII
            app.TXII = uiaxes(app.TXTab_2);
            app.TXII.FontSize = 9;
            app.TXII.Position = [5 1 321 116];

            % Create PerdidaTab_2
            app.PerdidaTab_2 = uitab(app.TabGroup2);
            app.PerdidaTab_2.Title = 'Perdida';

            % Create PerdidaII
            app.PerdidaII = uiaxes(app.PerdidaTab_2);
            app.PerdidaII.FontSize = 9;
            app.PerdidaII.Position = [6 2 327 112];

            % Create BERTab_2
            app.BERTab_2 = uitab(app.TabGroup2);
            app.BERTab_2.Title = 'BER';

            % Create BERII
            app.BERII = uiaxes(app.BERTab_2);
            app.BERII.FontSize = 9;
            app.BERII.Position = [5 1 328 113];

            % Create SNRTab_2
            app.SNRTab_2 = uitab(app.TabGroup2);
            app.SNRTab_2.Title = 'SNR';

            % Create SNRII
            app.SNRII = uiaxes(app.SNRTab_2);
            app.SNRII.FontSize = 9;
            app.SNRII.Position = [5 2 328 112];

            % Create RXTab_2
            app.RXTab_2 = uitab(app.TabGroup2);
            app.RXTab_2.Title = 'RX';

            % Create RXII
            app.RXII = uiaxes(app.RXTab_2);
            app.RXII.FontSize = 9;
            app.RXII.Position = [7 2 325 114];

            % Create LoadFileButton
            app.LoadFileButton = uibutton(app.UTNTelecomunicacionesUIFigure, 'push');
            app.LoadFileButton.ButtonPushedFcn = createCallbackFcn(app, @LoadFileButtonPushed, true);
            app.LoadFileButton.FontName = 'Times New Roman';
            app.LoadFileButton.FontSize = 8;
            app.LoadFileButton.FontWeight = 'bold';
            app.LoadFileButton.Position = [29 187 121 29];
            app.LoadFileButton.Text = {'SELECCIONAR CONTENIDO '; 'MULTIMEDIA'};

            % Create RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel
            app.RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel.Title = 'RECOPILACION DE RESULTADOS COMUNICACIÓN ACÚSTICA';
            app.RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel.FontName = 'Times New Roman';
            app.RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel.FontSize = 10;
            app.RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel.Position = [732 -1 304 268];

            % Create ParametroTAB2
            app.ParametroTAB2 = uitable(app.RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel);
            app.ParametroTAB2.ColumnName = {'Column 1'; 'Column 2'; 'Column 3'; 'Column 4'};
            app.ParametroTAB2.RowName = {};
            app.ParametroTAB2.FontName = 'Times New Roman';
            app.ParametroTAB2.FontSize = 9;
            app.ParametroTAB2.Position = [1 38 304 213];

            % Create GUARDARButton
            app.GUARDARButton = uibutton(app.RECOPILACIONDERESULTADOSCOMUNICACINACSTICAPanel, 'push');
            app.GUARDARButton.ButtonPushedFcn = createCallbackFcn(app, @GUARDARButtonPushed, true);
            app.GUARDARButton.FontSize = 9;
            app.GUARDARButton.Position = [102 8 100 22];
            app.GUARDARButton.Text = 'GUARDAR';

            % Create FrecuenciaHZLabel
            app.FrecuenciaHZLabel = uilabel(app.UTNTelecomunicacionesUIFigure);
            app.FrecuenciaHZLabel.HorizontalAlignment = 'right';
            app.FrecuenciaHZLabel.FontName = 'Times New Roman';
            app.FrecuenciaHZLabel.FontSize = 9;
            app.FrecuenciaHZLabel.Position = [4 485 63 22];
            app.FrecuenciaHZLabel.Text = 'Frecuencia [Hz]';

            % Create FrequencyInput
            app.FrequencyInput = uispinner(app.UTNTelecomunicacionesUIFigure);
            app.FrequencyInput.FontName = 'Times New Roman';
            app.FrequencyInput.FontSize = 9;
            app.FrequencyInput.Position = [74 489 56 15];

            % Create TipodeAguaDropDownLabel
            app.TipodeAguaDropDownLabel = uilabel(app.UTNTelecomunicacionesUIFigure);
            app.TipodeAguaDropDownLabel.BackgroundColor = [0 0 0];
            app.TipodeAguaDropDownLabel.HorizontalAlignment = 'center';
            app.TipodeAguaDropDownLabel.FontName = 'Times New Roman';
            app.TipodeAguaDropDownLabel.FontSize = 9;
            app.TipodeAguaDropDownLabel.FontColor = [1 1 1];
            app.TipodeAguaDropDownLabel.Position = [149 485 64 22];
            app.TipodeAguaDropDownLabel.Text = 'Tipo de Agua';

            % Create watertype
            app.watertype = uidropdown(app.UTNTelecomunicacionesUIFigure);
            app.watertype.Items = {'Clara', 'Costera', 'Turbia'};
            app.watertype.FontName = 'Times New Roman';
            app.watertype.FontSize = 9;
            app.watertype.Position = [223 489 52 15];
            app.watertype.Value = 'Clara';

            % Create DistanciaentreNodosLabel
            app.DistanciaentreNodosLabel = uilabel(app.UTNTelecomunicacionesUIFigure);
            app.DistanciaentreNodosLabel.HorizontalAlignment = 'center';
            app.DistanciaentreNodosLabel.FontName = 'Times New Roman';
            app.DistanciaentreNodosLabel.FontSize = 9;
            app.DistanciaentreNodosLabel.Position = [10 456 56 15];
            app.DistanciaentreNodosLabel.Text = 'Distancia  [m]';

            % Create distancianodos
            app.distancianodos = uispinner(app.UTNTelecomunicacionesUIFigure);
            app.distancianodos.ValueChangedFcn = createCallbackFcn(app, @distancianodosValueChanged, true);
            app.distancianodos.FontName = 'Times New Roman';
            app.distancianodos.FontSize = 9;
            app.distancianodos.Position = [74 456 56 15];

            % Create LimitadordeDistanciaLabel
            app.LimitadordeDistanciaLabel = uilabel(app.UTNTelecomunicacionesUIFigure);
            app.LimitadordeDistanciaLabel.HorizontalAlignment = 'center';
            app.LimitadordeDistanciaLabel.FontName = 'Times New Roman';
            app.LimitadordeDistanciaLabel.FontSize = 9;
            app.LimitadordeDistanciaLabel.Position = [149 452 54 22];
            app.LimitadordeDistanciaLabel.Text = {'Limitador de '; 'Distancia'};

            % Create Switch1
            app.Switch1 = uiswitch(app.UTNTelecomunicacionesUIFigure, 'slider');
            app.Switch1.ValueChangedFcn = createCallbackFcn(app, @Switch1ValueChanged, true);
            app.Switch1.FontName = 'Times New Roman';
            app.Switch1.FontSize = 9;
            app.Switch1.Position = [230 456 34 15];

            % Create EditField
            app.EditField = uieditfield(app.UTNTelecomunicacionesUIFigure, 'text');
            app.EditField.Editable = 'off';
            app.EditField.FontName = 'Times New Roman';
            app.EditField.FontSize = 10;
            app.EditField.Position = [0 512 734 19];
            app.EditField.Value = 'ANALISIS DE COMUNICACIONES OPTICAS INALAMBRICAS BASADAS EN LUZ AZUL PARA ENTORNOS SUBACUATICOS';

            % Create RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel
            app.RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel = uipanel(app.UTNTelecomunicacionesUIFigure);
            app.RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel.Title = 'RECOPILACION DE RESULTADOS COMUNICACIÓN ÓPTICA';
            app.RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel.FontName = 'Times New Roman';
            app.RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel.FontSize = 10;
            app.RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel.Position = [732 265 304 265];

            % Create SaveToExcelButton
            app.SaveToExcelButton = uibutton(app.RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel, 'state');
            app.SaveToExcelButton.ValueChangedFcn = createCallbackFcn(app, @SaveToExcelButtonValueChanged, true);
            app.SaveToExcelButton.Text = 'GUARDAR';
            app.SaveToExcelButton.FontSize = 9;
            app.SaveToExcelButton.Position = [102 9 100 22];

            % Create ParametroTAB
            app.ParametroTAB = uitable(app.RECOPILACIONDERESULTADOSCOMUNICACINPTICAPanel);
            app.ParametroTAB.ColumnName = {'Column 1'; 'Column 2'; 'Column 3'; 'Column 4'};
            app.ParametroTAB.RowName = {};
            app.ParametroTAB.FontName = 'Times New Roman';
            app.ParametroTAB.FontSize = 9;
            app.ParametroTAB.Position = [1 43 302 204];

            % Show the figure after all components are created
            app.UTNTelecomunicacionesUIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = App24_exported

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UTNTelecomunicacionesUIFigure)

            % Execute the startup function
            runStartupFcn(app, @startupFcn)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UTNTelecomunicacionesUIFigure)
        end
    end
end