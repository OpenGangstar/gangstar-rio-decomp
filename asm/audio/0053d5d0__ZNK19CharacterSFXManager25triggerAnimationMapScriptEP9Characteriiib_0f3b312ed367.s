/* _ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib
 * CharacterSFXManager::triggerAnimationMapScript(Character*, int, int, int, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7643
 * Address: 0x0053d5d0  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 7643
 * Status: analysis listing
 */

0053d5d0 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib>:
  53d5d0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  53d5d4:	e5ddc024 	ldrb	ip, [sp, #36]
  53d5d8:	e1a04000 	mov	r4, r0
  53d5dc:	e1a05001 	mov	r5, r1
  53d5e0:	e35c0000 	cmp	ip, #0	; 0x0
  53d5e4:	e1a06002 	mov	r6, r2
  53d5e8:	e1a08003 	mov	r8, r3
  53d5ec:	e59da020 	ldr	sl, [sp, #32]
  53d5f0:	1a00002b 	bne	53d6a4 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0xd4>
  53d5f4:	e5903010 	ldr	r3, [r0, #16]
  53d5f8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  53d5fc:	e5931004 	ldr	r1, [r3, #4]
  53d600:	e5932000 	ldr	r2, [r3]
  53d604:	e0621001 	rsb	r1, r2, r1
  53d608:	e1b01141 	asrs	r1, r1, #2
  53d60c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  53d610:	e3580000 	cmp	r8, #0	; 0x0
  53d614:	01a03008 	moveq	r3, r8
  53d618:	0a000012 	beq	53d668 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x98>
  53d61c:	e1a0300c 	mov	r3, ip
  53d620:	e792010c 	ldr	r0, [r2, ip, lsl #2]
  53d624:	e2833001 	add	r3, r3, #1	; 0x1
  53d628:	e1a0710c 	lsl	r7, ip, #2
  53d62c:	e1a0c003 	mov	ip, r3
  53d630:	e1500008 	cmp	r0, r8
  53d634:	da000017 	ble	53d698 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0xc8>
  53d638:	e150000a 	cmp	r0, sl
  53d63c:	ca000015 	bgt	53d698 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0xc8>
  53d640:	ebf94d76 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  53d644:	e5943010 	ldr	r3, [r4, #16]
  53d648:	e3a02002 	mov	r2, #2	; 0x2
  53d64c:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  53d650:	e593300c 	ldr	r3, [r3, #12]
  53d654:	e7931007 	ldr	r1, [r3, r7]
  53d658:	eb006428 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  53d65c:	e5805018 	str	r5, [r0, #24]
  53d660:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  53d664:	eafd16e0 	b	4831ec <_ZN6Script8updateAIEv>
  53d668:	e7920108 	ldr	r0, [r2, r8, lsl #2]
  53d66c:	e2833001 	add	r3, r3, #1	; 0x1
  53d670:	e1a07108 	lsl	r7, r8, #2
  53d674:	e1a08003 	mov	r8, r3
  53d678:	e3500000 	cmp	r0, #0	; 0x0
  53d67c:	ca000000 	bgt	53d684 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0xb4>
  53d680:	1a000001 	bne	53d68c <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0xbc>
  53d684:	e15a0000 	cmp	sl, r0
  53d688:	aaffffec 	bge	53d640 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x70>
  53d68c:	e1530001 	cmp	r3, r1
  53d690:	1afffff4 	bne	53d668 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x98>
  53d694:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  53d698:	e1530001 	cmp	r3, r1
  53d69c:	1affffdf 	bne	53d620 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x50>
  53d6a0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  53d6a4:	e5903010 	ldr	r3, [r0, #16]
  53d6a8:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  53d6ac:	ebfae144 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  53d6b0:	e2501001 	subs	r1, r0, #1	; 0x1
  53d6b4:	48bd87f0 	popmi	{r4, r5, r6, r7, r8, r9, sl, pc}
  53d6b8:	e5943010 	ldr	r3, [r4, #16]
  53d6bc:	e1a07101 	lsl	r7, r1, #2
  53d6c0:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  53d6c4:	e5932000 	ldr	r2, [r3]
  53d6c8:	e7923101 	ldr	r3, [r2, r1, lsl #2]
  53d6cc:	e1580003 	cmp	r8, r3
  53d6d0:	daffffda 	ble	53d640 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x70>
  53d6d4:	e15a0003 	cmp	sl, r3
  53d6d8:	d2400002 	suble	r0, r0, #2	; 0x2
  53d6dc:	d1a07100 	lslle	r7, r0, #2
  53d6e0:	da000006 	ble	53d700 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x130>
  53d6e4:	eaffffd5 	b	53d640 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x70>
  53d6e8:	e7923007 	ldr	r3, [r2, r7]
  53d6ec:	e1530008 	cmp	r3, r8
  53d6f0:	aaffffd2 	bge	53d640 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x70>
  53d6f4:	e153000a 	cmp	r3, sl
  53d6f8:	baffffd0 	blt	53d640 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x70>
  53d6fc:	e1a07000 	mov	r7, r0
  53d700:	e2511001 	subs	r1, r1, #1	; 0x1
  53d704:	e2470004 	sub	r0, r7, #4	; 0x4
  53d708:	5afffff6 	bpl	53d6e8 <_ZNK19CharacterSFXManager25triggerAnimationMapScriptEP9Characteriiib+0x118>
  53d70c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
