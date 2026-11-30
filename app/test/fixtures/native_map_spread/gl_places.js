// Writes gl_places.json: where the GL map's spreading
// (lib/views/map/map_gl_spread_script.dart) draws a set of crowded markers
// at each of several zooms, for native_map_spread_test.dart to hold the
// native map's port to. Run it again after any change to that script:
//   node test/fixtures/native_map_spread/gl_places.js > test/fixtures/native_map_spread/gl_places.json
const fs = require('fs');
const path = require('path');

let seed = 7;
const rnd = () => {
  seed = (seed * 16807) % 2147483647;
  return seed / 2147483647;
};
const markers = [];
const add = (lat, lon, size) => markers.push({ id: 'm' + markers.length, lat, lon, sizeFactor: size / 14 });
// Three listings of one park, two just off it, a cluster of mixed sizes, one
// marker alone, and a crowd of a dozen.
for (let i = 0; i < 3; i++) add(40, -74, 14);
add(40.0005, -74.0003, 14);
add(40.0007, -74.0001, 20);
for (let i = 0; i < 7; i++) add(40.01 + rnd() * 0.002, -74.01 + rnd() * 0.002, 14 + (i % 3) * 3);
add(40.2, -74.3, 14);
for (let i = 0; i < 12; i++) add(41 + rnd() * 0.01, -75 + rnd() * 0.01, 14);

const script = fs.readFileSync(path.join(__dirname, '../../../lib/views/map/map_gl_spread_script.dart'), 'utf8').split("'''")[1];
const places = {};
for (const zoom of [9, 10.5, 12, 13, 14, 16, 18]) {
  const map = { getZoom: () => zoom, on() {}, getSource: () => null };
  const api = new Function(
    'map',
    'requestAnimationFrame',
    'report',
    'EMPTY',
    script +
      '\nreturn { run(list) { spreadable = list; spreadTargets(SPREAD_FULL_ZOOM);' +
      ' const fullScale = 512 * Math.pow(2, SPREAD_FULL_ZOOM);' +
      ' spreadGroups.forEach(function (g) { sharesAt(g, fullScale); g.forEach(function (e) { e.fx *= e.share; e.fy *= e.share; }); });' +
      ' for (let i = 0; i < 300 && positionSpread(); i++) {} return spreadable; } };',
  )(map, () => 0, () => {}, {});
  const list = markers.map((m) => {
    const sin = Math.sin((m.lat * Math.PI) / 180);
    return {
      id: m.id,
      geometry: { coordinates: [m.lon, m.lat] },
      size: 14 * m.sizeFactor,
      color: '#00ff00',
      strokeColor: '#000000',
      lon: m.lon,
      lat: m.lat,
      ux: (m.lon + 180) / 360,
      uy: 0.5 - Math.log((1 + sin) / (1 - sin)) / (4 * Math.PI),
      ox: 0,
      oy: 0,
    };
  });
  places[zoom] = Object.fromEntries(api.run(list).map((e) => [e.id, e.geometry.coordinates]));
}
console.log(JSON.stringify({ markers, places }, null, 1));
