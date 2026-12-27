/* _ZN6Player9meleeZoomEv
 * Player::meleeZoom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16956
 * Address: 0x004b9280  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 16956
 * Status: analysis listing
 */

004b9280 <_ZN6Player9meleeZoomEv>:
  4b9280:	e92d4010 	push	{r4, lr}
  4b9284:	e1a04000 	mov	r4, r0
  4b9288:	eb0120c5 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b928c:	e3001000 	movw	r1, #0	; 0x0
  4b9290:	e3a02000 	mov	r2, #0	; 0x0
  4b9294:	e3441296 	movt	r1, #17046	; 0x4296
  4b9298:	eb012326 	bl	501f38 <_ZN13CameraManager4zoomEff>
  4b929c:	e3a03001 	mov	r3, #1	; 0x1
  4b92a0:	e5c43b0e 	strb	r3, [r4, #2830]
  4b92a4:	e8bd8010 	pop	{r4, pc}
