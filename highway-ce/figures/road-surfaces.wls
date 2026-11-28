(* Run with wolframscript -file road-surfaces.wls.
   The browser data and both previews are generated from the same surfaces. *)

Module[{
    outputDirectory, length = 80, width = 8, radius = 85,
    x, y, rho, theta, xSample, ySample, rhoSample, thetaSample,
    thetaEnd, cartesianHeight, polarHeight, cartesianSlopes, polarSlopes,
    cartesianAlong, cartesianAcross, polarAlong, polarAcross,
    samples, data, json, heights = {99.35, 100.18}, palette, heightColor,
    commonOptions, cartesianPlot, polarPlot, cartesianLines, polarLines,
    exportText, graphics, previews, cropPreview, notebookFile
  },
  outputDirectory = DirectoryName[ExpandFileName[$InputFileName]];
  thetaEnd = length/radius;

  cartesianHeight = 100 - 3 x/500 - y^2/800;
  polarHeight = 100 - (3/500) radius theta +
    (-1/50 + radius theta/2000) (rho - radius);
  cartesianSlopes = {D[cartesianHeight, x], D[cartesianHeight, y]};
  polarSlopes = {D[polarHeight, theta]/rho, D[polarHeight, rho]};

  cartesianAlong = Subdivide[0, length, 40];
  cartesianAcross = Subdivide[-width, width, 16];
  polarAlong = Subdivide[0, thetaEnd, 40];
  polarAcross = Subdivide[radius - width, radius + width, 16];

  samples = <|
    "cartesian" -> Table[
      Join[{x, y, cartesianHeight}, cartesianSlopes] /.
        {x -> xSample, y -> ySample},
      {xSample, cartesianAlong}, {ySample, cartesianAcross}
    ],
    "polar" -> Table[
      Join[{rho Cos[theta], rho Sin[theta], polarHeight}, polarSlopes] /.
        {rho -> rhoSample, theta -> thetaSample},
      {thetaSample, polarAlong}, {rhoSample, polarAcross}
    ]
  |>;

  data = <|
    "cartesian" -> <|
      "name" -> "\:76f4\:9053", "alongName" -> "X", "acrossName" -> "Y",
      "along" -> N[cartesianAlong], "across" -> N[cartesianAcross],
      "samples" -> N[Round[samples["cartesian"], 10^-8]]
    |>,
    "polar" -> <|
      "name" -> "\:8d85\:9ad8\:8fc7\:6e21\:5706\:5f2f",
      "alongName" -> "\[Theta]", "acrossName" -> "\[Rho]",
      "along" -> N[polarAlong], "across" -> N[polarAcross],
      "samples" -> N[Round[samples["polar"], 10^-8]]
    |>
  |>;
  json = ExportString[data, "RawJSON", "Compact" -> True];
  exportText = Export[
    FileNameJoin[{outputDirectory, "road-surfaces-data.js"}],
    "// Sampled by Wolfram Engine from road-surfaces.wls.\nwindow.ROAD_SURFACES = " <>
      json <> ";\n",
    "Text",
    CharacterEncoding -> "UTF-8"
  ];
  If[exportText === $Failed, Exit[1]];

  palette = RGBColor @@@ {
    {0.98, 0.93, 0.57}, {0.98, 0.64, 0.13}, {0.79, 0.31, 0.25},
    {0.48, 0.12, 0.36}, {0.17, 0.07, 0.30}
  };
  heightColor[value_] := Blend[palette, Clip[Rescale[value, heights]]];
  commonOptions = {
    AxesLabel -> {"X (m)", "Y (m)", "H (m)"},
    LabelStyle -> Directive[FontFamily -> "Arial", 14, GrayLevel[0.15]],
    Mesh -> {8, 4}, MeshStyle -> Directive[GrayLevel[0.35], Opacity[0.35]],
    PlotPoints -> {41, 17}, MaxRecursion -> 0,
    ColorFunctionScaling -> False, Lighting -> "Neutral",
    Background -> White, ImageSize -> 1000,
    SphericalRegion -> True, PlotRangePadding -> Scaled[0.045]
  };

  cartesianPlot = Plot3D[
    Evaluate[cartesianHeight], {x, 0, length}, {y, -width, width},
    Evaluate[Sequence @@ commonOptions],
    ColorFunction -> Function[{xx, yy, z}, heightColor[z]],
    PlotRange -> {All, All, heights},
    BoxRatios -> {length, 2 width, 20}, ViewPoint -> {2.1, -3.4, 1.8}
  ];
  polarPlot = ParametricPlot3D[
    Evaluate[{rho Cos[theta], rho Sin[theta], polarHeight}],
    {theta, 0, thetaEnd}, {rho, radius - width, radius + width},
    Evaluate[Sequence @@ commonOptions],
    ColorFunction -> Function[{xx, yy, z, t, r}, heightColor[z]],
    PlotRange -> {All, All, heights},
    BoxRatios -> {
      radius + width - (radius - width) Cos[thetaEnd],
      (radius + width) Sin[thetaEnd], 20
    },
    ViewPoint -> {2.0, -2.4, 2.0}
  ];

  cartesianLines = Graphics3D[{
    GrayLevel[0.18], AbsoluteThickness[2],
    Line[N[Table[{xSample, 0, (cartesianHeight /. {x -> xSample, y -> 0}) + .002},
      {xSample, cartesianAlong}]]]
  }];
  polarLines = Graphics3D[{
    GrayLevel[0.18], AbsoluteThickness[2],
    Line[N[Table[{radius Cos[thetaSample], radius Sin[thetaSample],
      (polarHeight /. {theta -> thetaSample, rho -> radius}) + .002},
      {thetaSample, polarAlong}]]],
    RGBColor[.13, .67, .71], AbsoluteThickness[3],
    Line[N[Table[{rhoSample Cos[thetaEnd/2], rhoSample Sin[thetaEnd/2],
      (polarHeight /. {theta -> thetaEnd/2, rho -> rhoSample}) + .002},
      {rhoSample, polarAcross}]]]
  }];

  cropPreview[file_] := Module[{img, gray, rows, columns},
    img = Import[file, "PNG"];
    gray = ImageData[ColorConvert[img, "Grayscale"], "Byte"];
    rows = Flatten@Position[Min /@ gray, _?(# < 235 &), {1}, Heads -> False];
    columns = Flatten@Position[Min /@ Transpose[gray], _?(# < 235 &), {1}, Heads -> False];
    If[rows === {} || columns === {}, Return[$Failed]];
    Export[file, ImagePad[ImageTake[img, {First[rows], Last[rows]},
      {First[columns], Last[columns]}], 40, White], "PNG"]
  ];
  graphics = {Show[cartesianPlot, cartesianLines], Show[polarPlot, polarLines]};
  notebookFile = FileNameJoin[{outputDirectory, "road-surfaces.nb"}];
  Put[Notebook[{
    Cell["Road surface elevation", "Title"],
    Cell["Drag either surface to rotate. The vertical scale is expanded; all axes display actual metres.", "Text"],
    Cell["Straight road in Cartesian coordinates", "Section"],
    Cell[BoxData[ToBoxes[graphics[[1]], StandardForm]], "Output"],
    Cell["Superelevation transition in polar coordinates", "Section"],
    Cell["The teal radial line is the zero cross slope section.", "Text"],
    Cell[BoxData[ToBoxes[graphics[[2]], StandardForm]], "Output"]
  }], notebookFile];
  If[!FileExistsQ[notebookFile], Exit[1]];

  previews = MapThread[
    Export[FileNameJoin[{outputDirectory, #1}], #2, "PNG", ImageResolution -> 144] &,
    {{"road-surface-cartesian.png", "road-surface-polar.png"}, graphics}
  ];
  If[MemberQ[previews, $Failed], Exit[1]];
  If[MemberQ[cropPreview /@ previews, $Failed], Exit[1]];
  Print["Generated Wolfram surface data, notebook and two previews in ", outputDirectory];
]
