/* _ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc
 * ScriptCommands::StoryWaitBeaten::addTarget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10777
 * Address: 0x0060f858  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10777
 * Status: analysis listing
 */

0060f858 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>:
  60f858:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  60f85c:	e1d130d0 	ldrsb	r3, [r1]
  60f860:	e24dd014 	sub	sp, sp, #20	; 0x14
  60f864:	e1a05000 	mov	r5, r0
  60f868:	e3530000 	cmp	r3, #0	; 0x0
  60f86c:	0a00001e 	beq	60f8ec <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x94>
  60f870:	e28d4004 	add	r4, sp, #4	; 0x4
  60f874:	e5906004 	ldr	r6, [r0, #4]
  60f878:	e28d200c 	add	r2, sp, #12	; 0xc
  60f87c:	e1a00004 	mov	r0, r4
  60f880:	ebf795f0 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60f884:	e1a01004 	mov	r1, r4
  60f888:	e1a00006 	mov	r0, r6
  60f88c:	ebf9cc7a 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60f890:	e28d1008 	add	r1, sp, #8	; 0x8
  60f894:	e1a04000 	mov	r4, r0
  60f898:	e59d0004 	ldr	r0, [sp, #4]
  60f89c:	e240000c 	sub	r0, r0, #12	; 0xc
  60f8a0:	ebf7d5ee 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60f8a4:	ebf9457c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60f8a8:	e1a02004 	mov	r2, r4
  60f8ac:	e2851024 	add	r1, r5, #36	; 0x24
  60f8b0:	ebf94938 	bl	461d98 <_ZN12StoryManager12addHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_>
  60f8b4:	e594304c 	ldr	r3, [r4, #76]
  60f8b8:	e5932010 	ldr	r2, [r3, #16]
  60f8bc:	e352000a 	cmp	r2, #10	; 0xa
  60f8c0:	0a000017 	beq	60f924 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0xcc>
  60f8c4:	e5d32020 	ldrb	r2, [r3, #32]
  60f8c8:	e3520000 	cmp	r2, #0	; 0x0
  60f8cc:	1a00000f 	bne	60f910 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0xb8>
  60f8d0:	e1c361d8 	ldrd	r6, [r3, #24]
  60f8d4:	e3a01000 	mov	r1, #0	; 0x0
  60f8d8:	e3a00008 	mov	r0, #8	; 0x8
  60f8dc:	e0062000 	and	r2, r6, r0
  60f8e0:	e0073001 	and	r3, r7, r1
  60f8e4:	e1921003 	orrs	r1, r2, r3
  60f8e8:	1a000001 	bne	60f8f4 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x9c>
  60f8ec:	e28dd014 	add	sp, sp, #20	; 0x14
  60f8f0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  60f8f4:	e3a01001 	mov	r1, #1	; 0x1
  60f8f8:	e1a00004 	mov	r0, r4
  60f8fc:	e5943000 	ldr	r3, [r4]
  60f900:	e1a02001 	mov	r2, r1
  60f904:	e1a0e00f 	mov	lr, pc
  60f908:	e593f144 	ldr	pc, [r3, #324]
  60f90c:	eafffff6 	b	60f8ec <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x94>
  60f910:	e3a01001 	mov	r1, #1	; 0x1
  60f914:	e1a00004 	mov	r0, r4
  60f918:	e1a02001 	mov	r2, r1
  60f91c:	eb00688c 	bl	629b54 <_ZN7Vehicle10tagForKillEbb>
  60f920:	eafffff1 	b	60f8ec <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x94>
  60f924:	e3a01001 	mov	r1, #1	; 0x1
  60f928:	e1a00004 	mov	r0, r4
  60f92c:	e1a02001 	mov	r2, r1
  60f930:	ebfa6751 	bl	4a967c <_ZN3NPC10tagForKillEbb>
  60f934:	e3a03001 	mov	r3, #1	; 0x1
  60f938:	e5c43903 	strb	r3, [r4, #2307]
  60f93c:	eaffffea 	b	60f8ec <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x94>
