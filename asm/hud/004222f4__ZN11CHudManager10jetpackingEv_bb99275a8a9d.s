/* _ZN11CHudManager10jetpackingEv
 * CHudManager::jetpacking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10198
 * Address: 0x004222f4  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 10198
 * Status: analysis listing
 */

004222f4 <_ZN11CHudManager10jetpackingEv>:
  4222f4:	e92d4070 	push	{r4, r5, r6, lr}
  4222f8:	e5903004 	ldr	r3, [r0, #4]
  4222fc:	e1a04000 	mov	r4, r0
  422300:	e3530000 	cmp	r3, #0	; 0x0
  422304:	0a000016 	beq	422364 <_ZN11CHudManager10jetpackingEv+0x70>
  422308:	e1a00003 	mov	r0, r3
  42230c:	e5933000 	ldr	r3, [r3]
  422310:	e1a0e00f 	mov	lr, pc
  422314:	e593f008 	ldr	pc, [r3, #8]
  422318:	e5943004 	ldr	r3, [r4, #4]
  42231c:	e1a05000 	mov	r5, r0
  422320:	e1a00003 	mov	r0, r3
  422324:	e5933000 	ldr	r3, [r3]
  422328:	e1a0e00f 	mov	lr, pc
  42232c:	e593f004 	ldr	pc, [r3, #4]
  422330:	e594301c 	ldr	r3, [r4, #28]
  422334:	e5940038 	ldr	r0, [r4, #56]
  422338:	e3a01002 	mov	r1, #2	; 0x2
  42233c:	e5843004 	str	r3, [r4, #4]
  422340:	eb00149d 	bl	4275bc <_ZN11AnalogStick10switchModeENS_4ModeE>
  422344:	e3550000 	cmp	r5, #0	; 0x0
  422348:	08bd8070 	popeq	{r4, r5, r6, pc}
  42234c:	e5943004 	ldr	r3, [r4, #4]
  422350:	e1a00003 	mov	r0, r3
  422354:	e5933000 	ldr	r3, [r3]
  422358:	e1a0e00f 	mov	lr, pc
  42235c:	e593f000 	ldr	pc, [r3]
  422360:	e8bd8070 	pop	{r4, r5, r6, pc}
  422364:	e590301c 	ldr	r3, [r0, #28]
  422368:	e3a01002 	mov	r1, #2	; 0x2
  42236c:	e5900038 	ldr	r0, [r0, #56]
  422370:	e5843004 	str	r3, [r4, #4]
  422374:	eb001490 	bl	4275bc <_ZN11AnalogStick10switchModeENS_4ModeE>
  422378:	eafffff3 	b	42234c <_ZN11CHudManager10jetpackingEv+0x58>
