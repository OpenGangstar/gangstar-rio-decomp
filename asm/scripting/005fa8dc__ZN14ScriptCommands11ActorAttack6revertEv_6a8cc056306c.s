/* _ZN14ScriptCommands11ActorAttack6revertEv
 * ScriptCommands::ActorAttack::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5992
 * Address: 0x005fa8dc  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5992
 * Status: analysis listing
 */

005fa8dc <_ZN14ScriptCommands11ActorAttack6revertEv>:
  5fa8dc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5fa8e0:	e2801018 	add	r1, r0, #24	; 0x18
  5fa8e4:	e1a05000 	mov	r5, r0
  5fa8e8:	e5900004 	ldr	r0, [r0, #4]
  5fa8ec:	ebfa2062 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fa8f0:	e2504000 	subs	r4, r0, #0	; 0x0
  5fa8f4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fa8f8:	e59f10f4 	ldr	r1, [pc, #244]	; 5fa9f4 <_ZN14ScriptCommands11ActorAttack6revertEv+0x118>
  5fa8fc:	e285701c 	add	r7, r5, #28	; 0x1c
  5fa900:	e3a03000 	mov	r3, #0	; 0x0
  5fa904:	e1a00007 	mov	r0, r7
  5fa908:	e5843960 	str	r3, [r4, #2400]
  5fa90c:	e08f1001 	add	r1, pc, r1
  5fa910:	ebf7f5e3 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  5fa914:	e2506000 	subs	r6, r0, #0	; 0x0
  5fa918:	0a000021 	beq	5fa9a4 <_ZN14ScriptCommands11ActorAttack6revertEv+0xc8>
  5fa91c:	e1a01007 	mov	r1, r7
  5fa920:	e5950004 	ldr	r0, [r5, #4]
  5fa924:	ebfa2054 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fa928:	e2506000 	subs	r6, r0, #0	; 0x0
  5fa92c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fa930:	e1a00004 	mov	r0, r4
  5fa934:	ebfdc0ec 	bl	56acec <_ZNK9Character8isPlayerEv>
  5fa938:	e3500000 	cmp	r0, #0	; 0x0
  5fa93c:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fa940:	e596304c 	ldr	r3, [r6, #76]
  5fa944:	e3a01000 	mov	r1, #0	; 0x0
  5fa948:	e3a00002 	mov	r0, #2	; 0x2
  5fa94c:	e1c381d8 	ldrd	r8, [r3, #24]
  5fa950:	e0082000 	and	r2, r8, r0
  5fa954:	e0093001 	and	r3, r9, r1
  5fa958:	e1921003 	orrs	r1, r2, r3
  5fa95c:	1a00001e 	bne	5fa9dc <_ZN14ScriptCommands11ActorAttack6revertEv+0x100>
  5fa960:	e3a05000 	mov	r5, #0	; 0x0
  5fa964:	e1a00004 	mov	r0, r4
  5fa968:	e3a01092 	mov	r1, #146	; 0x92
  5fa96c:	e1a02005 	mov	r2, r5
  5fa970:	e5943000 	ldr	r3, [r4]
  5fa974:	e5845960 	str	r5, [r4, #2400]
  5fa978:	e1a0e00f 	mov	lr, pc
  5fa97c:	e593f028 	ldr	pc, [r3, #40]
  5fa980:	e5943000 	ldr	r3, [r4]
  5fa984:	e1a00004 	mov	r0, r4
  5fa988:	e3a01091 	mov	r1, #145	; 0x91
  5fa98c:	e1a02005 	mov	r2, r5
  5fa990:	e1a0e00f 	mov	lr, pc
  5fa994:	e593f028 	ldr	pc, [r3, #40]
  5fa998:	e5845a58 	str	r5, [r4, #2648]
  5fa99c:	e5c456a8 	strb	r5, [r4, #1704]
  5fa9a0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fa9a4:	e1a00004 	mov	r0, r4
  5fa9a8:	e3a01092 	mov	r1, #146	; 0x92
  5fa9ac:	e1a02006 	mov	r2, r6
  5fa9b0:	e5943000 	ldr	r3, [r4]
  5fa9b4:	e1a0e00f 	mov	lr, pc
  5fa9b8:	e593f028 	ldr	pc, [r3, #40]
  5fa9bc:	e5943000 	ldr	r3, [r4]
  5fa9c0:	e1a00004 	mov	r0, r4
  5fa9c4:	e3a01091 	mov	r1, #145	; 0x91
  5fa9c8:	e1a02006 	mov	r2, r6
  5fa9cc:	e1a0e00f 	mov	lr, pc
  5fa9d0:	e593f028 	ldr	pc, [r3, #40]
  5fa9d4:	e5c466a8 	strb	r6, [r4, #1704]
  5fa9d8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fa9dc:	ebf656bc 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  5fa9e0:	e59628d0 	ldr	r2, [r6, #2256]
  5fa9e4:	e5953020 	ldr	r3, [r5, #32]
  5fa9e8:	e59418d0 	ldr	r1, [r4, #2256]
  5fa9ec:	ebfa3df2 	bl	48a1bc <_ZN15FactionsManager18setReputationLevelEiii>
  5fa9f0:	eaffffda 	b	5fa960 <_ZN14ScriptCommands11ActorAttack6revertEv+0x84>
  5fa9f4:	00773abc 	.word	0x00773abc
