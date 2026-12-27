/* _ZN13VehicleCamera5enterEv
 * VehicleCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31019
 * Address: 0x0050a7fc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31019
 * Status: analysis listing
 */

0050a7fc <_ZN13VehicleCamera5enterEv>:
  50a7fc:	e92d4010 	push	{r4, lr}
  50a800:	e5d03020 	ldrb	r3, [r0, #32]
  50a804:	e1a04000 	mov	r4, r0
  50a808:	e3530000 	cmp	r3, #0	; 0x0
  50a80c:	18bd8010 	popne	{r4, pc}
  50a810:	e5900004 	ldr	r0, [r0, #4]
  50a814:	eb048008 	bl	62a83c <_ZN7Vehicle13onCameraEnterEv>
  50a818:	e3a03001 	mov	r3, #1	; 0x1
  50a81c:	e5c43020 	strb	r3, [r4, #32]
  50a820:	e8bd8010 	pop	{r4, pc}
