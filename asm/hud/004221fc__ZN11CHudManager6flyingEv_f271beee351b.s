/* _ZN11CHudManager6flyingEv
 * CHudManager::flying()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8044
 * Address: 0x004221fc  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 8044
 * Status: analysis listing
 */

004221fc <_ZN11CHudManager6flyingEv>:
  4221fc:	e92d4070 	push	{r4, r5, r6, lr}
  422200:	e5903004 	ldr	r3, [r0, #4]
  422204:	e1a04000 	mov	r4, r0
  422208:	e1a00003 	mov	r0, r3
  42220c:	e5933000 	ldr	r3, [r3]
  422210:	e1a0e00f 	mov	lr, pc
  422214:	e593f008 	ldr	pc, [r3, #8]
  422218:	e5943004 	ldr	r3, [r4, #4]
  42221c:	e1a05000 	mov	r5, r0
  422220:	e1a00003 	mov	r0, r3
  422224:	e5933000 	ldr	r3, [r3]
  422228:	e1a0e00f 	mov	lr, pc
  42222c:	e593f004 	ldr	pc, [r3, #4]
  422230:	e5943010 	ldr	r3, [r4, #16]
  422234:	e5940038 	ldr	r0, [r4, #56]
  422238:	e3a01002 	mov	r1, #2	; 0x2
  42223c:	e5843004 	str	r3, [r4, #4]
  422240:	eb0014dd 	bl	4275bc <_ZN11AnalogStick10switchModeENS_4ModeE>
  422244:	e3550000 	cmp	r5, #0	; 0x0
  422248:	08bd8070 	popeq	{r4, r5, r6, pc}
  42224c:	e5943004 	ldr	r3, [r4, #4]
  422250:	e1a00003 	mov	r0, r3
  422254:	e5933000 	ldr	r3, [r3]
  422258:	e1a0e00f 	mov	lr, pc
  42225c:	e593f000 	ldr	pc, [r3]
  422260:	e8bd8070 	pop	{r4, r5, r6, pc}
