"use strict";

var test = require('tape');
var mapnik = require('../');
var fs = require('fs');
var path = require('path');

mapnik.register_datasource(path.join(mapnik.settings.paths.input_plugins, 'gdal+ogr.input'));

test('should render gdal vsicurl datasource', (assert) => {
  var filename = './test/tmp/renderVsiCurl.png';
  var map = new mapnik.Map(600, 400);
  map.loadSync('./test/raster-vsicurl.xml');
  map.zoomAll();
  map.renderFile(filename, function(err) {
    assert.error(err);
    assert.ok(fs.existsSync(filename));
    assert.end();
  });
});
