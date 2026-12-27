/* _ZN21JetpackControlHandler8enteringEv
 * JetpackControlHandler::entering()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25677
 * Address: 0x00440794  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25677
 * Status: analysis listing
 */

00440794 <_ZN21JetpackControlHandler8enteringEv>:
  440794:	e92d4010 	push	{r4, lr}
  440798:	eb030381 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  44079c:	e8bd4010 	pop	{r4, lr}
  4407a0:	ea0306c1 	b	5022ac <_ZNK13CameraManager10hasEnteredEv>
