#!/bin/sh
set -eu

echo "stage: $JLCPCB_HOOK_STAGE"
echo "board: $JLCPCB_BOARD_PATH"
echo "count: $JLCPCB_GENERATION_COUNT"

if [ "$JLCPCB_HOOK_STAGE" = "post" ]; then
  echo "zip: $JLCPCB_ARTIFACT_GERBER_ZIP"
  mkdir -p Production_Outputs
  rm -rf Production_Outputs/jlcpcb
  mv jlcpcb Production_Outputs/
fi
