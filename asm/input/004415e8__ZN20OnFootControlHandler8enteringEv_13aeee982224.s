/* _ZN20OnFootControlHandler8enteringEv
 * OnFootControlHandler::entering()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10020
 * Address: 0x004415e8  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10020
 * Status: analysis listing
 */

004415e8 <_ZN20OnFootControlHandler8enteringEv>:
  4415e8:	e92d4010 	push	{r4, lr}
  4415ec:	eb02ffec 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4415f0:	e8bd4010 	pop	{r4, lr}
  4415f4:	ea03032c 	b	5022ac <_ZNK13CameraManager10hasEnteredEv>
