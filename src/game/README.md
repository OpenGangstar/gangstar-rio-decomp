# Selected game source

Place each reconstruction in src/game/<area>/<File>.cpp, using the areas in
docs/ATTRIBUTION.md. Choose the file name supported by config/files.tsv where
one exists. Partial declarations must state their ABI and layout limits.

Configure verification units in config/android-arm.json. Keep calibration code
under tests/probes and unmatched candidates under nonmatching.
