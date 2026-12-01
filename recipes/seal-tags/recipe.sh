# WARNING: This is not a real shell script, although it is meant to look and
# feel like one. Each line, unless it starts with #, is interpreted as a
# workflow step.

ogr2ogr -non-existant-option -fail /output_dir/nothing.tif /input_dir/does_not_exist.csv
