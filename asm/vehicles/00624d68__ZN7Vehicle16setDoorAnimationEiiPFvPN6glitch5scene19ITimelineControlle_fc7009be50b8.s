/* _ZN7Vehicle16setDoorAnimationEiiPFvPN6glitch5scene19ITimelineControllerEPvE
 * Vehicle::setDoorAnimation(int, int, void (*)(glitch::scene::ITimelineController*, void*))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33705
 * Address: 0x00624d68  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 33705
 * Status: analysis listing
 */

00624d68 <_ZN7Vehicle16setDoorAnimationEiiPFvPN6glitch5scene19ITimelineControllerEPvE>:
  624d68:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  624d6c:	e2515000 	subs	r5, r1, #0	; 0x0
  624d70:	e1a04000 	mov	r4, r0
  624d74:	e1a08003 	mov	r8, r3
  624d78:	b8bd81f0 	poplt	{r4, r5, r6, r7, r8, pc}
  624d7c:	e59037d4 	ldr	r3, [r0, #2004]
  624d80:	e1550003 	cmp	r5, r3
  624d84:	a8bd81f0 	popge	{r4, r5, r6, r7, r8, pc}
  624d88:	e3a0702c 	mov	r7, #44	; 0x2c
  624d8c:	e59037e8 	ldr	r3, [r0, #2024]
  624d90:	e0070597 	mul	r7, r7, r5
  624d94:	e0833007 	add	r3, r3, r7
  624d98:	e593c020 	ldr	ip, [r3, #32]
  624d9c:	e35c0000 	cmp	ip, #0	; 0x0
  624da0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  624da4:	e1a0000c 	mov	r0, ip
  624da8:	e59c3000 	ldr	r3, [ip]
  624dac:	e1a01002 	mov	r1, r2
  624db0:	e1a0e00f 	mov	lr, pc
  624db4:	e593f034 	ldr	pc, [r3, #52]
  624db8:	e59437e8 	ldr	r3, [r4, #2024]
  624dbc:	e0833007 	add	r3, r3, r7
  624dc0:	e5933020 	ldr	r3, [r3, #32]
  624dc4:	e1a00003 	mov	r0, r3
  624dc8:	e5933000 	ldr	r3, [r3]
  624dcc:	e1a0e00f 	mov	lr, pc
  624dd0:	e593f044 	ldr	pc, [r3, #68]
  624dd4:	e5906000 	ldr	r6, [r0]
  624dd8:	e3560000 	cmp	r6, #0	; 0x0
  624ddc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  624de0:	e5963000 	ldr	r3, [r6]
  624de4:	e1a00006 	mov	r0, r6
  624de8:	e5961010 	ldr	r1, [r6, #16]
  624dec:	e1a0e00f 	mov	lr, pc
  624df0:	e593f010 	ldr	pc, [r3, #16]
  624df4:	e59427e8 	ldr	r2, [r4, #2024]
  624df8:	e0823007 	add	r3, r2, r7
  624dfc:	e7824007 	str	r4, [r2, r7]
  624e00:	e5835004 	str	r5, [r3, #4]
  624e04:	e586300c 	str	r3, [r6, #12]
  624e08:	e5868008 	str	r8, [r6, #8]
  624e0c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
