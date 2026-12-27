/* _ZN11CHudManager7drivingEv
 * CHudManager::driving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21451
 * Address: 0x00422194  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 21451
 * Status: analysis listing
 */

00422194 <_ZN11CHudManager7drivingEv>:
  422194:	e92d4070 	push	{r4, r5, r6, lr}
  422198:	e5903004 	ldr	r3, [r0, #4]
  42219c:	e1a04000 	mov	r4, r0
  4221a0:	e1a00003 	mov	r0, r3
  4221a4:	e5933000 	ldr	r3, [r3]
  4221a8:	e1a0e00f 	mov	lr, pc
  4221ac:	e593f008 	ldr	pc, [r3, #8]
  4221b0:	e5943004 	ldr	r3, [r4, #4]
  4221b4:	e1a05000 	mov	r5, r0
  4221b8:	e1a00003 	mov	r0, r3
  4221bc:	e5933000 	ldr	r3, [r3]
  4221c0:	e1a0e00f 	mov	lr, pc
  4221c4:	e593f004 	ldr	pc, [r3, #4]
  4221c8:	e594300c 	ldr	r3, [r4, #12]
  4221cc:	e5940038 	ldr	r0, [r4, #56]
  4221d0:	e3a01000 	mov	r1, #0	; 0x0
  4221d4:	e5843004 	str	r3, [r4, #4]
  4221d8:	eb0014f7 	bl	4275bc <_ZN11AnalogStick10switchModeENS_4ModeE>
  4221dc:	e3550000 	cmp	r5, #0	; 0x0
  4221e0:	08bd8070 	popeq	{r4, r5, r6, pc}
  4221e4:	e5943004 	ldr	r3, [r4, #4]
  4221e8:	e1a00003 	mov	r0, r3
  4221ec:	e5933000 	ldr	r3, [r3]
  4221f0:	e1a0e00f 	mov	lr, pc
  4221f4:	e593f000 	ldr	pc, [r3]
  4221f8:	e8bd8070 	pop	{r4, r5, r6, pc}
