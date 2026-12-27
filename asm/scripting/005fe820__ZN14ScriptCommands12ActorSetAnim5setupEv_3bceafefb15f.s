/* _ZN14ScriptCommands12ActorSetAnim5setupEv
 * ScriptCommands::ActorSetAnim::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21329
 * Address: 0x005fe820  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21329
 * Status: analysis listing
 */

005fe820 <_ZN14ScriptCommands12ActorSetAnim5setupEv>:
  5fe820:	e92d4030 	push	{r4, r5, lr}
  5fe824:	e280101c 	add	r1, r0, #28	; 0x1c
  5fe828:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5fe82c:	e1a04000 	mov	r4, r0
  5fe830:	e5900004 	ldr	r0, [r0, #4]
  5fe834:	ebfa1090 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fe838:	e59f3098 	ldr	r3, [pc, #152]	; 5fe8d8 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0xb8>
  5fe83c:	e79f3003 	ldr	r3, [pc, r3]
  5fe840:	e5d33000 	ldrb	r3, [r3]
  5fe844:	e3530000 	cmp	r3, #0	; 0x0
  5fe848:	e1a05000 	mov	r5, r0
  5fe84c:	1a000016 	bne	5fe8ac <_ZN14ScriptCommands12ActorSetAnim5setupEv+0x8c>
  5fe850:	e5953000 	ldr	r3, [r5]
  5fe854:	e1a00005 	mov	r0, r5
  5fe858:	e1a0e00f 	mov	lr, pc
  5fe85c:	e593f098 	ldr	pc, [r3, #152]
  5fe860:	e3500000 	cmp	r0, #0	; 0x0
  5fe864:	0a000001 	beq	5fe870 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0x50>
  5fe868:	e28dd00c 	add	sp, sp, #12	; 0xc
  5fe86c:	e8bd8030 	pop	{r4, r5, pc}
  5fe870:	e1a00005 	mov	r0, r5
  5fe874:	ebfe15e7 	bl	584018 <_ZN9Character21removeRandomAnimationEv>
  5fe878:	e594c014 	ldr	ip, [r4, #20]
  5fe87c:	e35c0000 	cmp	ip, #0	; 0x0
  5fe880:	1a00000e 	bne	5fe8c0 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0xa0>
  5fe884:	e5941010 	ldr	r1, [r4, #16]
  5fe888:	e1a00005 	mov	r0, r5
  5fe88c:	e5942018 	ldr	r2, [r4, #24]
  5fe890:	e3a0307d 	mov	r3, #125	; 0x7d
  5fe894:	e58dc004 	str	ip, [sp, #4]
  5fe898:	e59fc03c 	ldr	ip, [pc, #60]	; 5fe8dc <_ZN14ScriptCommands12ActorSetAnim5setupEv+0xbc>
  5fe89c:	e79fc00c 	ldr	ip, [pc, ip]
  5fe8a0:	e58dc000 	str	ip, [sp]
  5fe8a4:	ebfde275 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5fe8a8:	eaffffee 	b	5fe868 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0x48>
  5fe8ac:	e59f002c 	ldr	r0, [pc, #44]	; 5fe8e0 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0xc0>
  5fe8b0:	e5941010 	ldr	r1, [r4, #16]
  5fe8b4:	e08f0000 	add	r0, pc, r0
  5fe8b8:	eb0c1992 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fe8bc:	eaffffe3 	b	5fe850 <_ZN14ScriptCommands12ActorSetAnim5setupEv+0x30>
  5fe8c0:	e1a00005 	mov	r0, r5
  5fe8c4:	e5941010 	ldr	r1, [r4, #16]
  5fe8c8:	e3a02003 	mov	r2, #3	; 0x3
  5fe8cc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5fe8d0:	e8bd4030 	pop	{r4, r5, lr}
  5fe8d4:	eafe15f9 	b	5840c0 <_ZN9Character18setRandomAnimationEii>
  5fe8d8:	0088b14c 	.word	0x0088b14c
  5fe8dc:	00888f48 	.word	0x00888f48
  5fe8e0:	00755020 	.word	0x00755020
