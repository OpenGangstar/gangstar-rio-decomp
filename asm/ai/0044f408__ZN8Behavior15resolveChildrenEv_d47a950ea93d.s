/* _ZN8Behavior15resolveChildrenEv
 * Behavior::resolveChildren()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7666
 * Address: 0x0044f408  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior; source candidate from embedded path
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Alias symbol indices: 7666
 * Status: analysis listing
 */

0044f408 <_ZN8Behavior15resolveChildrenEv>:
  44f408:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44f40c:	e1a0a000 	mov	sl, r0
  44f410:	e2806008 	add	r6, r0, #8	; 0x8
  44f414:	eb0003aa 	bl	4502c4 <_ZN15BehaviorManager11getInstanceEv>
  44f418:	e3a08000 	mov	r8, #0	; 0x0
  44f41c:	e1a07000 	mov	r7, r0
  44f420:	e4963004 	ldr	r3, [r6], #4
  44f424:	e3530000 	cmp	r3, #0	; 0x0
  44f428:	c3a04000 	movgt	r4, #0	; 0x0
  44f42c:	da000009 	ble	44f458 <_ZN8Behavior15resolveChildrenEv+0x50>
  44f430:	e5963004 	ldr	r3, [r6, #4]
  44f434:	e1a00007 	mov	r0, r7
  44f438:	e7935104 	ldr	r5, [r3, r4, lsl #2]
  44f43c:	e2844001 	add	r4, r4, #1	; 0x1
  44f440:	e5951000 	ldr	r1, [r5]
  44f444:	eb00046b 	bl	4505f8 <_ZNK15BehaviorManager11getBehaviorEi>
  44f448:	e5850008 	str	r0, [r5, #8]
  44f44c:	e5163004 	ldr	r3, [r6, #-4]
  44f450:	e1530004 	cmp	r3, r4
  44f454:	cafffff5 	bgt	44f430 <_ZN8Behavior15resolveChildrenEv+0x28>
  44f458:	e2888001 	add	r8, r8, #1	; 0x1
  44f45c:	e3580002 	cmp	r8, #2	; 0x2
  44f460:	1affffee 	bne	44f420 <_ZN8Behavior15resolveChildrenEv+0x18>
  44f464:	e59a1024 	ldr	r1, [sl, #36]
  44f468:	e3710001 	cmn	r1, #1	; 0x1
  44f46c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  44f470:	e1a00007 	mov	r0, r7
  44f474:	eb00045f 	bl	4505f8 <_ZNK15BehaviorManager11getBehaviorEi>
  44f478:	e58a0028 	str	r0, [sl, #40]
  44f47c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
