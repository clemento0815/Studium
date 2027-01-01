model Inkubator
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor thermische_Masse(C = 8000, T(start = 293.15, fixed = true, displayUnit = "K")) annotation(
    Placement(visible = true, transformation(origin = {0.5, 28.5}, extent = {{-14.5, -14.5}, {14.5, 14.5}}, rotation = 0)));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Heizung(T_ref(displayUnit = "K")) annotation(
    Placement(visible = true, transformation(origin = {-30.5, -9.5}, extent = {{-12.5, -12.5}, {12.5, 12.5}}, rotation = 0)));
  Modelica.Thermal.HeatTransfer.Components.Convection Konvektion_Wand annotation(
    Placement(visible = true, transformation(origin = {62.5, 2.5}, extent = {{-12.5, -12.5}, {12.5, 12.5}}, rotation = 0)));
  Modelica.Thermal.HeatTransfer.Components.ThermalConductor Waermeleitung_Wand(G = 5) annotation(
    Placement(visible = true, transformation(origin = {62, -35}, extent = {{-13, -13}, {13, 13}}, rotation = 0)));
  Modelica.Thermal.HeatTransfer.Sources.FixedTemperature UmgebungsTemperatur(T(displayUnit = "K") = 293.15) annotation(
    Placement(visible = true, transformation(origin = {181, -35}, extent = {{10, -10}, {-10, 10}}, rotation = 0)));
  Modelica.Blocks.Sources.Constant Waermekonvektion_Koeff(k = 10) annotation(
    Placement(visible = true, transformation(origin = {39, 47}, extent = {{-11, -11}, {11, 11}}, rotation = 0)));
  Modelica.Blocks.Math.Feedback feedback annotation(
    Placement(visible = true, transformation(origin = {-118, -9}, extent = {{-13, -13}, {13, 13}}, rotation = 0)));
  Modelica.Blocks.Sources.Step step(height = 16, offset = 20, startTime = 1) annotation(
    Placement(visible = true, transformation(origin = {-170, -9}, extent = {{-13, -13}, {13, 13}}, rotation = 0)));
  Modelica.Blocks.Continuous.PID Regler(Td = 1, Ti = 150, k = 25) annotation(
    Placement(visible = true, transformation(origin = {-74, -9}, extent = {{-12, -12}, {12, 12}}, rotation = 0)));
  Modelica.Thermal.HeatTransfer.Components.Convection HandOeffnung annotation(
    Placement(visible = true, transformation(origin = {126, 41}, extent = {{-13, -13}, {13, 13}}, rotation = 0)));
  Modelica.Blocks.Sources.Step Oeffnen(height = 5, offset = 0, startTime = 2400) annotation(
    Placement(visible = true, transformation(origin = {82, 65}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  // MSL 4.x: Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor was removed.
  // Replaced by the Kelvin sensor followed by a K -> degC conversion block.
  Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temperatureSensor1 annotation(
    Placement(visible = true, transformation(origin = {185, 14}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  Modelica.Blocks.Math.UnitConversions.To_degC to_degC annotation(
    Placement(visible = true, transformation(origin = {218, 14}, extent = {{-8, -8}, {8, 8}}, rotation = 0)));
equation
  connect(Heizung.port, thermische_Masse.port) annotation(
    Line(points = {{-18, -9.5}, {2, -9.5}, {2, 14}, {0.5, 14}}, color = {191, 0, 0}));
  connect(Konvektion_Wand.solid, thermische_Masse.port) annotation(
    Line(points = {{50, 3}, {2, 3}, {2, 14}, {0.5, 14}}, color = {191, 0, 0}));
  connect(Waermeleitung_Wand.port_a, thermische_Masse.port) annotation(
    Line(points = {{49, -35}, {2, -35}, {2, 14}, {0.5, 14}}, color = {191, 0, 0}));
  connect(Waermeleitung_Wand.port_b, UmgebungsTemperatur.port) annotation(
    Line(points = {{75, -35}, {171, -35}}, color = {191, 0, 0}));
  connect(Konvektion_Wand.fluid, UmgebungsTemperatur.port) annotation(
    Line(points = {{75, 3}, {110, 3}, {110, -35}, {171, -35}}, color = {191, 0, 0}));
  connect(Waermekonvektion_Koeff.y, Konvektion_Wand.Gc) annotation(
    Line(points = {{51, 47}, {63, 47}, {63, 15}}, color = {0, 0, 127}));
  connect(step.y, feedback.u1) annotation(
    Line(points = {{-156, -9}, {-128, -9}}, color = {0, 0, 127}));
  connect(feedback.y, Regler.u) annotation(
    Line(points = {{-106, -9}, {-88, -9}}, color = {0, 0, 127}));
  connect(Regler.y, Heizung.Q_flow) annotation(
    Line(points = {{-61, -9}, {-43, -9}}, color = {0, 0, 127}));
  connect(HandOeffnung.fluid, UmgebungsTemperatur.port) annotation(
    Line(points = {{139, 41}, {146, 41}, {146, -35}, {171, -35}}, color = {191, 0, 0}));
  connect(Oeffnen.y, HandOeffnung.Gc) annotation(
    Line(points = {{93, 65}, {126, 65}, {126, 54}}, color = {0, 0, 127}));
  connect(HandOeffnung.solid, thermische_Masse.port) annotation(
    Line(points = {{113, 41}, {95, 41}, {95, 14}, {1, 14}}, color = {191, 0, 0}));
  connect(temperatureSensor1.port, thermische_Masse.port) annotation(
    Line(points = {{175, 14}, {1, 14}}, color = {191, 0, 0}));
  connect(temperatureSensor1.T, to_degC.u) annotation(
    Line(points = {{196, 14}, {208, 14}}, color = {0, 0, 127}));
  connect(to_degC.y, feedback.u2) annotation(
    Line(points = {{227, 14}, {235, 14}, {235, -60}, {-118, -60}, {-118, -19}}, color = {0, 0, 127}));
  annotation(
    Diagram(coordinateSystem(extent = {{-300, -200}, {300, 200}}, grid = {1, 1})),
    uses(Modelica(version = "4.1.0")),
    Icon(coordinateSystem(extent = {{-300, -200}, {300, 200}}, grid = {1, 1})),
    version = "");
end Inkubator;