/* _ZN14ScriptCommands10ActorGuard5setupEv
 * ScriptCommands::ActorGuard::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32957
 * Address: 0x006017e4  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32957
 * Status: analysis listing
 */

006017e4 <_ZN14ScriptCommands10ActorGuard5setupEv>:
  6017e4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  6017e8:	e2801010 	add	r1, r0, #16	; 0x10
  6017ec:	e5900004 	ldr	r0, [r0, #4]
  6017f0:	ebfa04a1 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6017f4:	e1a04000 	mov	r4, r0
  6017f8:	ebf63d08 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6017fc:	ebfd5442 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  601800:	e3500000 	cmp	r0, #0	; 0x0
  601804:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  601808:	e59f3074 	ldr	r3, [pc, #116]	; 601884 <_ZN14ScriptCommands10ActorGuard5setupEv+0xa0>
  60180c:	e1a00004 	mov	r0, r4
  601810:	e79f5003 	ldr	r5, [pc, r3]
  601814:	e5951000 	ldr	r1, [r5]
  601818:	ebfdf5e1 	bl	57efa4 <_ZN9Character15canDetectTargetEPS_>
  60181c:	e3500000 	cmp	r0, #0	; 0x0
  601820:	1a00000f 	bne	601864 <_ZN14ScriptCommands10ActorGuard5setupEv+0x80>
  601824:	e5941960 	ldr	r1, [r4, #2400]
  601828:	e3510000 	cmp	r1, #0	; 0x0
  60182c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  601830:	e591304c 	ldr	r3, [r1, #76]
  601834:	e3a06002 	mov	r6, #2	; 0x2
  601838:	e3a07000 	mov	r7, #0	; 0x0
  60183c:	e1c381d8 	ldrd	r8, [r3, #24]
  601840:	e0082006 	and	r2, r8, r6
  601844:	e0093007 	and	r3, r9, r7
  601848:	e1920003 	orrs	r0, r2, r3
  60184c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  601850:	e1a00004 	mov	r0, r4
  601854:	ebfdf432 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  601858:	e3500000 	cmp	r0, #0	; 0x0
  60185c:	05840960 	streq	r0, [r4, #2400]
  601860:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  601864:	e1a00004 	mov	r0, r4
  601868:	e5951000 	ldr	r1, [r5]
  60186c:	ebfdf42c 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  601870:	e3500000 	cmp	r0, #0	; 0x0
  601874:	0affffea 	beq	601824 <_ZN14ScriptCommands10ActorGuard5setupEv+0x40>
  601878:	e5953000 	ldr	r3, [r5]
  60187c:	e5843960 	str	r3, [r4, #2400]
  601880:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  601884:	008873dc 	.word	0x008873dc
