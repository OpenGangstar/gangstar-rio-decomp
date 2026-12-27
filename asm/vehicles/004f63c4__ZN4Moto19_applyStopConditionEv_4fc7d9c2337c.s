/* _ZN4Moto19_applyStopConditionEv
 * Moto::_applyStopCondition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26698
 * Address: 0x004f63c4  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 26698
 * Status: analysis listing
 */

004f63c4 <_ZN4Moto19_applyStopConditionEv>:
  4f63c4:	e5d030fc 	ldrb	r3, [r0, #252]
  4f63c8:	e92d4010 	push	{r4, lr}
  4f63cc:	e3130001 	tst	r3, #1	; 0x1
  4f63d0:	e1a04000 	mov	r4, r0
  4f63d4:	18bd8010 	popne	{r4, pc}
  4f63d8:	eef67a00 	fconsts	s15, #96
  4f63dc:	ed907a26 	flds	s14, [r0, #152]
  4f63e0:	eeb47ae7 	fcmpes	s14, s15
  4f63e4:	eef1fa10 	fmstat
  4f63e8:	88bd8010 	pophi	{r4, pc}
  4f63ec:	e5d0354e 	ldrb	r3, [r0, #1358]
  4f63f0:	e3530000 	cmp	r3, #0	; 0x0
  4f63f4:	08bd8010 	popeq	{r4, pc}
  4f63f8:	e5d03350 	ldrb	r3, [r0, #848]
  4f63fc:	e3530000 	cmp	r3, #0	; 0x0
  4f6400:	18bd8010 	popne	{r4, pc}
  4f6404:	e59032c4 	ldr	r3, [r0, #708]
  4f6408:	e3530000 	cmp	r3, #0	; 0x0
  4f640c:	1a000002 	bne	4f641c <_ZN4Moto19_applyStopConditionEv+0x58>
  4f6410:	e3a03000 	mov	r3, #0	; 0x0
  4f6414:	e5c43834 	strb	r3, [r4, #2100]
  4f6418:	e8bd8010 	pop	{r4, pc}
  4f641c:	e5903000 	ldr	r3, [r0]
  4f6420:	e1a0e00f 	mov	lr, pc
  4f6424:	e593f0c4 	ldr	pc, [r3, #196]
  4f6428:	eafffff8 	b	4f6410 <_ZN4Moto19_applyStopConditionEv+0x4c>
