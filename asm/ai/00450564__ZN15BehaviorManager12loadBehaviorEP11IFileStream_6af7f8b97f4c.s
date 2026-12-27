/* _ZN15BehaviorManager12loadBehaviorEP11IFileStream
 * BehaviorManager::loadBehavior(IFileStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2120
 * Address: 0x00450564  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 2120
 * Status: analysis listing
 */

00450564 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream>:
  450564:	e59f307c 	ldr	r3, [pc, #124]	; 4505e8 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream+0x84>
  450568:	e3a02000 	mov	r2, #0	; 0x0
  45056c:	e92d4030 	push	{r4, r5, lr}
  450570:	e59fc074 	ldr	ip, [pc, #116]	; 4505ec <_ZN15BehaviorManager12loadBehaviorEP11IFileStream+0x88>
  450574:	e59fe074 	ldr	lr, [pc, #116]	; 4505f0 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream+0x8c>
  450578:	e08f3003 	add	r3, pc, r3
  45057c:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  450580:	e28d4004 	add	r4, sp, #4	; 0x4
  450584:	e793c00c 	ldr	ip, [r3, ip]
  450588:	e793e00e 	ldr	lr, [r3, lr]
  45058c:	e1a00004 	mov	r0, r4
  450590:	e28cc008 	add	ip, ip, #8	; 0x8
  450594:	e58d2028 	str	r2, [sp, #40]
  450598:	e28ee00c 	add	lr, lr, #12	; 0xc
  45059c:	e58dc004 	str	ip, [sp, #4]
  4505a0:	e58de00c 	str	lr, [sp, #12]
  4505a4:	e58d2014 	str	r2, [sp, #20]
  4505a8:	e58d2020 	str	r2, [sp, #32]
  4505ac:	ebfffdc5 	bl	44fcc8 <_ZN4Data8Behavior4readEP11IStreamBase>
  4505b0:	e59f103c 	ldr	r1, [pc, #60]	; 4505f4 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream+0x90>
  4505b4:	e3a02064 	mov	r2, #100	; 0x64
  4505b8:	e3a03001 	mov	r3, #1	; 0x1
  4505bc:	e3a0003c 	mov	r0, #60	; 0x3c
  4505c0:	e08f1001 	add	r1, pc, r1
  4505c4:	ebfcef38 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4505c8:	e1a01004 	mov	r1, r4
  4505cc:	e1a05000 	mov	r5, r0
  4505d0:	ebfff9ee 	bl	44ed90 <_ZN8BehaviorC1ERKN4Data8BehaviorE>
  4505d4:	e1a00004 	mov	r0, r4
  4505d8:	ebfff884 	bl	44e7f0 <_ZN4Data8BehaviorD1Ev>
  4505dc:	e1a00005 	mov	r0, r5
  4505e0:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4505e4:	e8bd8030 	pop	{r4, r5, pc}
  4505e8:	00a34f2c 	.word	0x00a34f2c
  4505ec:	00003390 	.word	0x00003390
  4505f0:	000041b8 	.word	0x000041b8
  4505f4:	008e67bc 	.word	0x008e67bc
