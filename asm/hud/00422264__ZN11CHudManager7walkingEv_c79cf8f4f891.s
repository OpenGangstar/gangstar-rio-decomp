/* _ZN11CHudManager7walkingEv
 * CHudManager::walking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2359
 * Address: 0x00422264  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 2359
 * Status: analysis listing
 */

00422264 <_ZN11CHudManager7walkingEv>:
  422264:	e92d4070 	push	{r4, r5, r6, lr}
  422268:	e5903004 	ldr	r3, [r0, #4]
  42226c:	e1a04000 	mov	r4, r0
  422270:	e3530000 	cmp	r3, #0	; 0x0
  422274:	0a000018 	beq	4222dc <_ZN11CHudManager7walkingEv+0x78>
  422278:	e1a00003 	mov	r0, r3
  42227c:	e5933000 	ldr	r3, [r3]
  422280:	e1a0e00f 	mov	lr, pc
  422284:	e593f008 	ldr	pc, [r3, #8]
  422288:	e5943004 	ldr	r3, [r4, #4]
  42228c:	e1a05000 	mov	r5, r0
  422290:	e1a00003 	mov	r0, r3
  422294:	e5933000 	ldr	r3, [r3]
  422298:	e1a0e00f 	mov	lr, pc
  42229c:	e593f004 	ldr	pc, [r3, #4]
  4222a0:	e5943008 	ldr	r3, [r4, #8]
  4222a4:	e5940038 	ldr	r0, [r4, #56]
  4222a8:	e3a01002 	mov	r1, #2	; 0x2
  4222ac:	e5843004 	str	r3, [r4, #4]
  4222b0:	eb0014c1 	bl	4275bc <_ZN11AnalogStick10switchModeENS_4ModeE>
  4222b4:	e3550000 	cmp	r5, #0	; 0x0
  4222b8:	08bd8070 	popeq	{r4, r5, r6, pc}
  4222bc:	e5943004 	ldr	r3, [r4, #4]
  4222c0:	e1a00003 	mov	r0, r3
  4222c4:	e5933000 	ldr	r3, [r3]
  4222c8:	e1a0e00f 	mov	lr, pc
  4222cc:	e593f000 	ldr	pc, [r3]
  4222d0:	e3a03001 	mov	r3, #1	; 0x1
  4222d4:	e5c43115 	strb	r3, [r4, #277]
  4222d8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4222dc:	e5903008 	ldr	r3, [r0, #8]
  4222e0:	e3a01002 	mov	r1, #2	; 0x2
  4222e4:	e5900038 	ldr	r0, [r0, #56]
  4222e8:	e5843004 	str	r3, [r4, #4]
  4222ec:	eb0014b2 	bl	4275bc <_ZN11AnalogStick10switchModeENS_4ModeE>
  4222f0:	eafffff1 	b	4222bc <_ZN11CHudManager7walkingEv+0x58>
