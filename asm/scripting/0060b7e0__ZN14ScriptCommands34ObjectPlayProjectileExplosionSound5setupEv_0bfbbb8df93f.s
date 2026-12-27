/* _ZN14ScriptCommands34ObjectPlayProjectileExplosionSound5setupEv
 * ScriptCommands::ObjectPlayProjectileExplosionSound::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28544
 * Address: 0x0060b7e0  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28544
 * Status: analysis listing
 */

0060b7e0 <_ZN14ScriptCommands34ObjectPlayProjectileExplosionSound5setupEv>:
  60b7e0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  60b7e4:	e2801010 	add	r1, r0, #16	; 0x10
  60b7e8:	e5900004 	ldr	r0, [r0, #4]
  60b7ec:	e3a04002 	mov	r4, #2	; 0x2
  60b7f0:	ebf9dca1 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60b7f4:	e3a05000 	mov	r5, #0	; 0x0
  60b7f8:	e590304c 	ldr	r3, [r0, #76]
  60b7fc:	e1c361d8 	ldrd	r6, [r3, #24]
  60b800:	e0062004 	and	r2, r6, r4
  60b804:	e0073005 	and	r3, r7, r5
  60b808:	e1921003 	orrs	r1, r2, r3
  60b80c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60b810:	e5901904 	ldr	r1, [r0, #2308]
  60b814:	e3710001 	cmn	r1, #1	; 0x1
  60b818:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60b81c:	e59f301c 	ldr	r3, [pc, #28]	; 60b840 <_ZN14ScriptCommands34ObjectPlayProjectileExplosionSound5setupEv+0x60>
  60b820:	e79f0003 	ldr	r0, [pc, r3]
  60b824:	ebff4724 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  60b828:	e3500000 	cmp	r0, #0	; 0x0
  60b82c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60b830:	e3a01000 	mov	r1, #0	; 0x0
  60b834:	e3a02001 	mov	r2, #1	; 0x1
  60b838:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  60b83c:	eaf8e572 	b	444e0c <_ZN10Projectile7explodeEbb>
  60b840:	0087d284 	.word	0x0087d284
