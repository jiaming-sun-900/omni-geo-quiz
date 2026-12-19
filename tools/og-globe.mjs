// Projects the land outline and graticule onto an orthographic globe for the
// preview card (tools/og.html). Same atlas and colours as the home-screen globe.
// Run from the repo root: node tools/og-globe.mjs > /tmp/globe.json
import { geoOrthographic, geoPath, geoGraticule10 } from "d3-geo";
import { feature } from "topojson-client";
import atlas from "world-atlas/land-50m.json" with { type: "json" };
const R = 190;
const path = geoPath(geoOrthographic().scale(R).translate([R, R]).rotate([60, -18]).clipAngle(90));
console.log(JSON.stringify({ R, land: path(feature(atlas, atlas.objects.land)), grat: path(geoGraticule10()) }));
