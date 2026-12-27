/* _ZN18AchievementManager11recordDeathER9Character
 * AchievementManager::recordDeath(Character&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6900
 * Address: 0x0045e8bc  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6900
 * Status: analysis listing
 */

0045e8bc <_ZN18AchievementManager11recordDeathER9Character>:
  45e8bc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45e8c0:	e1a05000 	mov	r5, r0
  45e8c4:	e1a00001 	mov	r0, r1
  45e8c8:	e1a04001 	mov	r4, r1
  45e8cc:	eb04310c 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  45e8d0:	e3500000 	cmp	r0, #0	; 0x0
  45e8d4:	1a000031 	bne	45e9a0 <_ZN18AchievementManager11recordDeathER9Character+0xe4>
  45e8d8:	e1a00005 	mov	r0, r5
  45e8dc:	e3a01006 	mov	r1, #6	; 0x6
  45e8e0:	e3a02001 	mov	r2, #1	; 0x1
  45e8e4:	eb0000a8 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  45e8e8:	e59438d0 	ldr	r3, [r4, #2256]
  45e8ec:	e2433001 	sub	r3, r3, #1	; 0x1
  45e8f0:	e3530004 	cmp	r3, #4	; 0x4
  45e8f4:	908ff103 	addls	pc, pc, r3, lsl #2
  45e8f8:	ea000008 	b	45e920 <_ZN18AchievementManager11recordDeathER9Character+0x64>
  45e8fc:	ea000034 	b	45e9d4 <_ZN18AchievementManager11recordDeathER9Character+0x118>
  45e900:	ea00002b 	b	45e9b4 <_ZN18AchievementManager11recordDeathER9Character+0xf8>
  45e904:	ea000001 	b	45e910 <_ZN18AchievementManager11recordDeathER9Character+0x54>
  45e908:	ea000000 	b	45e910 <_ZN18AchievementManager11recordDeathER9Character+0x54>
  45e90c:	eaffffff 	b	45e910 <_ZN18AchievementManager11recordDeathER9Character+0x54>
  45e910:	e1a00005 	mov	r0, r5
  45e914:	e3a01009 	mov	r1, #9	; 0x9
  45e918:	e3a02001 	mov	r2, #1	; 0x1
  45e91c:	eb00009a 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  45e920:	e5943050 	ldr	r3, [r4, #80]
  45e924:	e35300f1 	cmp	r3, #241	; 0xf1
  45e928:	0a000017 	beq	45e98c <_ZN18AchievementManager11recordDeathER9Character+0xd0>
  45e92c:	e3002189 	movw	r2, #393	; 0x189
  45e930:	e1530002 	cmp	r3, r2
  45e934:	1a000003 	bne	45e948 <_ZN18AchievementManager11recordDeathER9Character+0x8c>
  45e938:	e1a00005 	mov	r0, r5
  45e93c:	e3a0100b 	mov	r1, #11	; 0xb
  45e940:	e3a02001 	mov	r2, #1	; 0x1
  45e944:	eb000090 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  45e948:	e5943000 	ldr	r3, [r4]
  45e94c:	e1a00004 	mov	r0, r4
  45e950:	e1a0e00f 	mov	lr, pc
  45e954:	e593f124 	ldr	pc, [r3, #292]
  45e958:	e3a01000 	mov	r1, #0	; 0x0
  45e95c:	e590304c 	ldr	r3, [r0, #76]
  45e960:	e3a00008 	mov	r0, #8	; 0x8
  45e964:	e1c361d8 	ldrd	r6, [r3, #24]
  45e968:	e0062000 	and	r2, r6, r0
  45e96c:	e0073001 	and	r3, r7, r1
  45e970:	e1921003 	orrs	r1, r2, r3
  45e974:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  45e978:	e1a00005 	mov	r0, r5
  45e97c:	e3a01013 	mov	r1, #19	; 0x13
  45e980:	e3a02001 	mov	r2, #1	; 0x1
  45e984:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  45e988:	ea00007f 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
  45e98c:	e1a00005 	mov	r0, r5
  45e990:	e3a0100c 	mov	r1, #12	; 0xc
  45e994:	e3a02001 	mov	r2, #1	; 0x1
  45e998:	eb00007b 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  45e99c:	eaffffe9 	b	45e948 <_ZN18AchievementManager11recordDeathER9Character+0x8c>
  45e9a0:	e1a00005 	mov	r0, r5
  45e9a4:	e3a01017 	mov	r1, #23	; 0x17
  45e9a8:	e3a02001 	mov	r2, #1	; 0x1
  45e9ac:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  45e9b0:	ea000075 	b	45eb8c <_ZN18AchievementManager13incrementStatEii>
  45e9b4:	e1a00005 	mov	r0, r5
  45e9b8:	e3a0100a 	mov	r1, #10	; 0xa
  45e9bc:	e3a02001 	mov	r2, #1	; 0x1
  45e9c0:	eb000071 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  45e9c4:	e5943050 	ldr	r3, [r4, #80]
  45e9c8:	e35300f1 	cmp	r3, #241	; 0xf1
  45e9cc:	1affffd6 	bne	45e92c <_ZN18AchievementManager11recordDeathER9Character+0x70>
  45e9d0:	eaffffed 	b	45e98c <_ZN18AchievementManager11recordDeathER9Character+0xd0>
  45e9d4:	e1a00005 	mov	r0, r5
  45e9d8:	e3a01008 	mov	r1, #8	; 0x8
  45e9dc:	e3a02001 	mov	r2, #1	; 0x1
  45e9e0:	eb000069 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  45e9e4:	e5943050 	ldr	r3, [r4, #80]
  45e9e8:	e35300f1 	cmp	r3, #241	; 0xf1
  45e9ec:	1affffce 	bne	45e92c <_ZN18AchievementManager11recordDeathER9Character+0x70>
  45e9f0:	eaffffe5 	b	45e98c <_ZN18AchievementManager11recordDeathER9Character+0xd0>
