/* _ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi
 * StoryManager::GetLevelThatUnlockWeaponItem(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30601
 * Address: 0x00463b60  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 30601
 * Status: analysis listing
 */

00463b60 <_ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi>:
  463b60:	e92d0030 	push	{r4, r5}
  463b64:	e590304c 	ldr	r3, [r0, #76]
  463b68:	e5904048 	ldr	r4, [r0, #72]
  463b6c:	e0643003 	rsb	r3, r4, r3
  463b70:	e1a03143 	asr	r3, r3, #2
  463b74:	e0832103 	add	r2, r3, r3, lsl #2
  463b78:	e0822202 	add	r2, r2, r2, lsl #4
  463b7c:	e0822402 	add	r2, r2, r2, lsl #8
  463b80:	e0822802 	add	r2, r2, r2, lsl #16
  463b84:	e0935082 	adds	r5, r3, r2, lsl #1
  463b88:	0a00000f 	beq	463bcc <_ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi+0x6c>
  463b8c:	e3a03000 	mov	r3, #0	; 0x0
  463b90:	e1a00003 	mov	r0, r3
  463b94:	e0833083 	add	r3, r3, r3, lsl #1
  463b98:	e0842103 	add	r2, r4, r3, lsl #2
  463b9c:	e7943103 	ldr	r3, [r4, r3, lsl #2]
  463ba0:	e592c004 	ldr	ip, [r2, #4]
  463ba4:	ea000002 	b	463bb4 <_ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi+0x54>
  463ba8:	e4932004 	ldr	r2, [r3], #4
  463bac:	e1520001 	cmp	r2, r1
  463bb0:	0a000006 	beq	463bd0 <_ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi+0x70>
  463bb4:	e15c0003 	cmp	ip, r3
  463bb8:	1afffffa 	bne	463ba8 <_ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi+0x48>
  463bbc:	e2800001 	add	r0, r0, #1	; 0x1
  463bc0:	e1500005 	cmp	r0, r5
  463bc4:	e1a03000 	mov	r3, r0
  463bc8:	1afffff1 	bne	463b94 <_ZNK12StoryManager28GetLevelThatUnlockWeaponItemEi+0x34>
  463bcc:	e3e00000 	mvn	r0, #0	; 0x0
  463bd0:	e8bd0030 	pop	{r4, r5}
  463bd4:	e12fff1e 	bx	lr
