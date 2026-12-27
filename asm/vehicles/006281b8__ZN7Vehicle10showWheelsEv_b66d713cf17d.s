/* _ZN7Vehicle10showWheelsEv
 * Vehicle::showWheels()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30194
 * Address: 0x006281b8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 30194
 * Status: analysis listing
 */

006281b8 <_ZN7Vehicle10showWheelsEv>:
  6281b8:	e92d4070 	push	{r4, r5, r6, lr}
  6281bc:	e59032dc 	ldr	r3, [r0, #732]
  6281c0:	e1a06000 	mov	r6, r0
  6281c4:	e3530000 	cmp	r3, #0	; 0x0
  6281c8:	d8bd8070 	pople	{r4, r5, r6, pc}
  6281cc:	e3a04000 	mov	r4, #0	; 0x0
  6281d0:	e1a05004 	mov	r5, r4
  6281d4:	e59632e0 	ldr	r3, [r6, #736]
  6281d8:	e3a01001 	mov	r1, #1	; 0x1
  6281dc:	e0855001 	add	r5, r5, r1
  6281e0:	e7930004 	ldr	r0, [r3, r4]
  6281e4:	e2844050 	add	r4, r4, #80	; 0x50
  6281e8:	ebf60532 	bl	3a96b8 <_ZN9GS3DStuff13SetVisibilityEPN6glitch5scene10ISceneNodeEb>
  6281ec:	e59632dc 	ldr	r3, [r6, #732]
  6281f0:	e1530005 	cmp	r3, r5
  6281f4:	cafffff6 	bgt	6281d4 <_ZN7Vehicle10showWheelsEv+0x1c>
  6281f8:	e8bd8070 	pop	{r4, r5, r6, pc}
