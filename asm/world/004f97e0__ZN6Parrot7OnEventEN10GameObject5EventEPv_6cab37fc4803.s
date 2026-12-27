/* _ZN6Parrot7OnEventEN10GameObject5EventEPv
 * Parrot::OnEvent(GameObject::Event, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1429
 * Address: 0x004f97e0  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1429
 * Status: analysis listing
 */

004f97e0 <_ZN6Parrot7OnEventEN10GameObject5EventEPv>:
  4f97e0:	e3510003 	cmp	r1, #3	; 0x3
  4f97e4:	e92d4010 	push	{r4, lr}
  4f97e8:	e1a04000 	mov	r4, r0
  4f97ec:	18bd8010 	popne	{r4, pc}
  4f97f0:	e5903100 	ldr	r3, [r0, #256]
  4f97f4:	e3530000 	cmp	r3, #0	; 0x0
  4f97f8:	0a00000b 	beq	4f982c <_ZN6Parrot7OnEventEN10GameObject5EventEPv+0x4c>
  4f97fc:	e1a00003 	mov	r0, r3
  4f9800:	e3a01000 	mov	r1, #0	; 0x0
  4f9804:	e5933000 	ldr	r3, [r3]
  4f9808:	e1a0e00f 	mov	lr, pc
  4f980c:	e593f044 	ldr	pc, [r3, #68]
  4f9810:	e5943100 	ldr	r3, [r4, #256]
  4f9814:	e59f1064 	ldr	r1, [pc, #100]	; 4f9880 <_ZN6Parrot7OnEventEN10GameObject5EventEPv+0xa0>
  4f9818:	e1a00003 	mov	r0, r3
  4f981c:	e08f1001 	add	r1, pc, r1
  4f9820:	e5933000 	ldr	r3, [r3]
  4f9824:	e1a0e00f 	mov	lr, pc
  4f9828:	e593f018 	ldr	pc, [r3, #24]
  4f982c:	e59430b4 	ldr	r3, [r4, #180]
  4f9830:	e3130801 	tst	r3, #65536	; 0x10000
  4f9834:	1a000008 	bne	4f985c <_ZN6Parrot7OnEventEN10GameObject5EventEPv+0x7c>
  4f9838:	e59f3044 	ldr	r3, [pc, #68]	; 4f9884 <_ZN6Parrot7OnEventEN10GameObject5EventEPv+0xa4>
  4f983c:	e1a01004 	mov	r1, r4
  4f9840:	e79f0003 	ldr	r0, [pc, r3]
  4f9844:	ebfd9aaa 	bl	4602f4 <_ZN18AchievementManager21recordAssaultOnParrotERK10GameObject>
  4f9848:	e5d430fc 	ldrb	r3, [r4, #252]
  4f984c:	e3530000 	cmp	r3, #0	; 0x0
  4f9850:	03a03001 	moveq	r3, #1	; 0x1
  4f9854:	05c430fc 	strbeq	r3, [r4, #252]
  4f9858:	e8bd8010 	pop	{r4, pc}
  4f985c:	e3a01000 	mov	r1, #0	; 0x0
  4f9860:	e3a02001 	mov	r2, #1	; 0x1
  4f9864:	e5943000 	ldr	r3, [r4]
  4f9868:	e1a00004 	mov	r0, r4
  4f986c:	e1a0e00f 	mov	lr, pc
  4f9870:	e593f144 	ldr	pc, [r3, #324]
  4f9874:	ebfa5ce9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4f9878:	eb016dfb 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4f987c:	eaffffed 	b	4f9838 <_ZN6Parrot7OnEventEN10GameObject5EventEPv+0x58>
  4f9880:	0084a504 	.word	0x0084a504
  4f9884:	0098d2d4 	.word	0x0098d2d4
