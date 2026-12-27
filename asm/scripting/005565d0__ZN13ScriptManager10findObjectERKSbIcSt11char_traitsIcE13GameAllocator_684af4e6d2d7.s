/* _ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * ScriptManager::findObject(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5449
 * Address: 0x005565d0  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 5449
 * Status: analysis listing
 */

005565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  5565d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5565d4:	e5905000 	ldr	r5, [r0]
  5565d8:	e59f1100 	ldr	r1, [pc, #256]	; 5566e0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x110>
  5565dc:	e1a07000 	mov	r7, r0
  5565e0:	e1a00005 	mov	r0, r5
  5565e4:	e59f40f8 	ldr	r4, [pc, #248]	; 5566e4 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x114>
  5565e8:	e515600c 	ldr	r6, [r5, #-12]
  5565ec:	e08f1001 	add	r1, pc, r1
  5565f0:	e08f4004 	add	r4, pc, r4
  5565f4:	e3560006 	cmp	r6, #6	; 0x6
  5565f8:	31a02006 	movcc	r2, r6
  5565fc:	23a02006 	movcs	r2, #6	; 0x6
  556600:	ebf869c3 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  556604:	e3500000 	cmp	r0, #0	; 0x0
  556608:	1a000006 	bne	556628 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x58>
  55660c:	e3560006 	cmp	r6, #6	; 0x6
  556610:	1a000004 	bne	556628 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x58>
  556614:	e59f30cc 	ldr	r3, [pc, #204]	; 5566e8 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x118>
  556618:	e7943003 	ldr	r3, [r4, r3]
  55661c:	e5935000 	ldr	r5, [r3]
  556620:	e1a00005 	mov	r0, r5
  556624:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  556628:	e59f10bc 	ldr	r1, [pc, #188]	; 5566ec <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x11c>
  55662c:	e3560002 	cmp	r6, #2	; 0x2
  556630:	31a02006 	movcc	r2, r6
  556634:	23a02002 	movcs	r2, #2	; 0x2
  556638:	e1a00005 	mov	r0, r5
  55663c:	e08f1001 	add	r1, pc, r1
  556640:	ebf869b3 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  556644:	e3500000 	cmp	r0, #0	; 0x0
  556648:	1a000006 	bne	556668 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x98>
  55664c:	e3560002 	cmp	r6, #2	; 0x2
  556650:	1a000004 	bne	556668 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x98>
  556654:	e59f3094 	ldr	r3, [pc, #148]	; 5566f0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x120>
  556658:	e7943003 	ldr	r3, [r4, r3]
  55665c:	e5935000 	ldr	r5, [r3]
  556660:	e1a00005 	mov	r0, r5
  556664:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  556668:	e59f3084 	ldr	r3, [pc, #132]	; 5566f4 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x124>
  55666c:	e1a01005 	mov	r1, r5
  556670:	e3a02000 	mov	r2, #0	; 0x0
  556674:	e7940003 	ldr	r0, [r4, r3]
  556678:	eb021c29 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  55667c:	e2505000 	subs	r5, r0, #0	; 0x0
  556680:	1affffe6 	bne	556620 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x50>
  556684:	e59f306c 	ldr	r3, [pc, #108]	; 5566f8 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x128>
  556688:	e1a00007 	mov	r0, r7
  55668c:	e7946003 	ldr	r6, [r4, r3]
  556690:	e5963000 	ldr	r3, [r6]
  556694:	e5931030 	ldr	r1, [r3, #48]
  556698:	ebfa8681 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  55669c:	e3500000 	cmp	r0, #0	; 0x0
  5566a0:	05965000 	ldreq	r5, [r6]
  5566a4:	0affffdd 	beq	556620 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x50>
  5566a8:	e59f3038 	ldr	r3, [pc, #56]	; 5566e8 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x118>
  5566ac:	e1a00007 	mov	r0, r7
  5566b0:	e7944003 	ldr	r4, [r4, r3]
  5566b4:	e5943000 	ldr	r3, [r4]
  5566b8:	e5931030 	ldr	r1, [r3, #48]
  5566bc:	ebfa8678 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5566c0:	e3500000 	cmp	r0, #0	; 0x0
  5566c4:	05945000 	ldreq	r5, [r4]
  5566c8:	0affffd4 	beq	556620 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x50>
  5566cc:	e59f0028 	ldr	r0, [pc, #40]	; 5566fc <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12c>
  5566d0:	e5971000 	ldr	r1, [r7]
  5566d4:	e08f0000 	add	r0, pc, r0
  5566d8:	eb0eba0a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5566dc:	eaffffcf 	b	556620 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x50>
  5566e0:	007fd7e0 	.word	0x007fd7e0
  5566e4:	0092eeb4 	.word	0x0092eeb4
  5566e8:	00003748 	.word	0x00003748
  5566ec:	007f57f4 	.word	0x007f57f4
  5566f0:	00000c7c 	.word	0x00000c7c
  5566f4:	00003600 	.word	0x00003600
  5566f8:	0000460c 	.word	0x0000460c
  5566fc:	007f5760 	.word	0x007f5760
