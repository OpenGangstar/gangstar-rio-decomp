/* _ZN7Vehicle10hideWheelsEv
 * Vehicle::hideWheels()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25648
 * Address: 0x00628174  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 25648
 * Status: analysis listing
 */

00628174 <_ZN7Vehicle10hideWheelsEv>:
  628174:	e92d4070 	push	{r4, r5, r6, lr}
  628178:	e59032dc 	ldr	r3, [r0, #732]
  62817c:	e1a06000 	mov	r6, r0
  628180:	e3530000 	cmp	r3, #0	; 0x0
  628184:	d8bd8070 	pople	{r4, r5, r6, pc}
  628188:	e3a04000 	mov	r4, #0	; 0x0
  62818c:	e1a05004 	mov	r5, r4
  628190:	e59632e0 	ldr	r3, [r6, #736]
  628194:	e3a01000 	mov	r1, #0	; 0x0
  628198:	e2855001 	add	r5, r5, #1	; 0x1
  62819c:	e7930004 	ldr	r0, [r3, r4]
  6281a0:	e2844050 	add	r4, r4, #80	; 0x50
  6281a4:	ebf60543 	bl	3a96b8 <_ZN9GS3DStuff13SetVisibilityEPN6glitch5scene10ISceneNodeEb>
  6281a8:	e59632dc 	ldr	r3, [r6, #732]
  6281ac:	e1530005 	cmp	r3, r5
  6281b0:	cafffff6 	bgt	628190 <_ZN7Vehicle10hideWheelsEv+0x1c>
  6281b4:	e8bd8070 	pop	{r4, r5, r6, pc}
