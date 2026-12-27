/* _ZN9HudScreen4dragEv
 * HudScreen::drag()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5056
 * Address: 0x00439218  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5056
 * Status: analysis listing
 */

00439218 <_ZN9HudScreen4dragEv>:
  439218:	e92d4010 	push	{r4, lr}
  43921c:	e1a04000 	mov	r4, r0
  439220:	eb0320df 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  439224:	e590301c 	ldr	r3, [r0, #28]
  439228:	e3530000 	cmp	r3, #0	; 0x0
  43922c:	08bd8010 	popeq	{r4, pc}
  439230:	e5942074 	ldr	r2, [r4, #116]
  439234:	e5943078 	ldr	r3, [r4, #120]
  439238:	e1520003 	cmp	r2, r3
  43923c:	08bd8010 	popeq	{r4, pc}
  439240:	eb0320d7 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  439244:	e1d427fe 	ldrsh	r2, [r4, #126]
  439248:	e1d417fc 	ldrsh	r1, [r4, #124]
  43924c:	e590301c 	ldr	r3, [r0, #28]
  439250:	e1a00003 	mov	r0, r3
  439254:	e5933000 	ldr	r3, [r3]
  439258:	e1a0e00f 	mov	lr, pc
  43925c:	e593f028 	ldr	pc, [r3, #40]
  439260:	e8bd8010 	pop	{r4, pc}
