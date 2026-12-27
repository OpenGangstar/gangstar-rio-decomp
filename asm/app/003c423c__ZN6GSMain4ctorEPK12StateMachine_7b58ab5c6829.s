/* _ZN6GSMain4ctorEPK12StateMachine
 * GSMain::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9238
 * Address: 0x003c423c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9238
 * Status: analysis listing
 */

003c423c <_ZN6GSMain4ctorEPK12StateMachine>:
  3c423c:	e92d4070 	push	{r4, r5, r6, lr}
  3c4240:	e1a04000 	mov	r4, r0
  3c4244:	ebfeb77f 	bl	372048 <_ZN3glf31AndroidGetGangster4ButtonSwitchEv>
  3c4248:	e5945008 	ldr	r5, [r4, #8]
  3c424c:	e5950004 	ldr	r0, [r5, #4]
  3c4250:	e3500000 	cmp	r0, #0	; 0x0
  3c4254:	0a000000 	beq	3c425c <_ZN6GSMain4ctorEPK12StateMachine+0x20>
  3c4258:	eb07eb30 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3c425c:	e5953010 	ldr	r3, [r5, #16]
  3c4260:	e3530000 	cmp	r3, #0	; 0x0
  3c4264:	0a000004 	beq	3c427c <_ZN6GSMain4ctorEPK12StateMachine+0x40>
  3c4268:	e3a03000 	mov	r3, #0	; 0x0
  3c426c:	e5c4300e 	strb	r3, [r4, #14]
  3c4270:	e5c4300c 	strb	r3, [r4, #12]
  3c4274:	e5c4300d 	strb	r3, [r4, #13]
  3c4278:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c427c:	e59f1030 	ldr	r1, [pc, #48]	; 3c42b4 <_ZN6GSMain4ctorEPK12StateMachine+0x78>
  3c4280:	e3a03001 	mov	r3, #1	; 0x1
  3c4284:	e3002428 	movw	r2, #1064	; 0x428
  3c4288:	e3a0000c 	mov	r0, #12	; 0xc
  3c428c:	e08f1001 	add	r1, pc, r1
  3c4290:	ebff2005 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c4294:	e1a06000 	mov	r6, r0
  3c4298:	eb07eee8 	bl	5bfe40 <_ZN14MainMenuLayoutC1Ev>
  3c429c:	e5856010 	str	r6, [r5, #16]
  3c42a0:	e3a03000 	mov	r3, #0	; 0x0
  3c42a4:	e5c4300e 	strb	r3, [r4, #14]
  3c42a8:	e5c4300c 	strb	r3, [r4, #12]
  3c42ac:	e5c4300d 	strb	r3, [r4, #13]
  3c42b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c42b4:	009690b4 	.word	0x009690b4
