/* _ZN6GSMain4dtorEPK12StateMachine
 * GSMain::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7809
 * Address: 0x003c42b8  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7809
 * Status: analysis listing
 */

003c42b8 <_ZN6GSMain4dtorEPK12StateMachine>:
  3c42b8:	e92d4070 	push	{r4, r5, r6, lr}
  3c42bc:	e1a05000 	mov	r5, r0
  3c42c0:	ebff31d1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c42c4:	e1a04000 	mov	r4, r0
  3c42c8:	e5900004 	ldr	r0, [r0, #4]
  3c42cc:	e3500000 	cmp	r0, #0	; 0x0
  3c42d0:	0a000000 	beq	3c42d8 <_ZN6GSMain4dtorEPK12StateMachine+0x20>
  3c42d4:	eb07eb0e 	bl	5bef14 <_ZN16InGameTextLayout6resumeEv>
  3c42d8:	e5943018 	ldr	r3, [r4, #24]
  3c42dc:	e3530000 	cmp	r3, #0	; 0x0
  3c42e0:	0a000003 	beq	3c42f4 <_ZN6GSMain4dtorEPK12StateMachine+0x3c>
  3c42e4:	e1a00003 	mov	r0, r3
  3c42e8:	e5933000 	ldr	r3, [r3]
  3c42ec:	e1a0e00f 	mov	lr, pc
  3c42f0:	e593f004 	ldr	pc, [r3, #4]
  3c42f4:	e3a03000 	mov	r3, #0	; 0x0
  3c42f8:	e5843018 	str	r3, [r4, #24]
  3c42fc:	ebff31c2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c4300:	eb07d99a 	bl	5ba970 <_ZN7MenuMgr19RemoveUnusedTextureEv>
  3c4304:	e5954008 	ldr	r4, [r5, #8]
  3c4308:	e5943010 	ldr	r3, [r4, #16]
  3c430c:	e3530000 	cmp	r3, #0	; 0x0
  3c4310:	0a000003 	beq	3c4324 <_ZN6GSMain4dtorEPK12StateMachine+0x6c>
  3c4314:	e1a00003 	mov	r0, r3
  3c4318:	e5933000 	ldr	r3, [r3]
  3c431c:	e1a0e00f 	mov	lr, pc
  3c4320:	e593f004 	ldr	pc, [r3, #4]
  3c4324:	e3a03000 	mov	r3, #0	; 0x0
  3c4328:	e5843010 	str	r3, [r4, #16]
  3c432c:	ebff31b6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c4330:	eb07d98e 	bl	5ba970 <_ZN7MenuMgr19RemoveUnusedTextureEv>
  3c4334:	e5953004 	ldr	r3, [r5, #4]
  3c4338:	e3530000 	cmp	r3, #0	; 0x0
  3c433c:	08bd8070 	popeq	{r4, r5, r6, pc}
  3c4340:	e1a00003 	mov	r0, r3
  3c4344:	e5933000 	ldr	r3, [r3]
  3c4348:	e1a0e00f 	mov	lr, pc
  3c434c:	e593f004 	ldr	pc, [r3, #4]
  3c4350:	e8bd8070 	pop	{r4, r5, r6, pc}
