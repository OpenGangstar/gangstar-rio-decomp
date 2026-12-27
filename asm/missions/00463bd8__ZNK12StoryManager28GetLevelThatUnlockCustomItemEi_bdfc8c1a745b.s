/* _ZNK12StoryManager28GetLevelThatUnlockCustomItemEi
 * StoryManager::GetLevelThatUnlockCustomItem(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16887
 * Address: 0x00463bd8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 16887
 * Status: analysis listing
 */

00463bd8 <_ZNK12StoryManager28GetLevelThatUnlockCustomItemEi>:
  463bd8:	e92d0030 	push	{r4, r5}
  463bdc:	e5903040 	ldr	r3, [r0, #64]
  463be0:	e590403c 	ldr	r4, [r0, #60]
  463be4:	e0643003 	rsb	r3, r4, r3
  463be8:	e1a03143 	asr	r3, r3, #2
  463bec:	e0832103 	add	r2, r3, r3, lsl #2
  463bf0:	e0822202 	add	r2, r2, r2, lsl #4
  463bf4:	e0822402 	add	r2, r2, r2, lsl #8
  463bf8:	e0822802 	add	r2, r2, r2, lsl #16
  463bfc:	e0935082 	adds	r5, r3, r2, lsl #1
  463c00:	0a00000f 	beq	463c44 <_ZNK12StoryManager28GetLevelThatUnlockCustomItemEi+0x6c>
  463c04:	e3a03000 	mov	r3, #0	; 0x0
  463c08:	e1a00003 	mov	r0, r3
  463c0c:	e0833083 	add	r3, r3, r3, lsl #1
  463c10:	e0842103 	add	r2, r4, r3, lsl #2
  463c14:	e7943103 	ldr	r3, [r4, r3, lsl #2]
  463c18:	e592c004 	ldr	ip, [r2, #4]
  463c1c:	ea000002 	b	463c2c <_ZNK12StoryManager28GetLevelThatUnlockCustomItemEi+0x54>
  463c20:	e4932004 	ldr	r2, [r3], #4
  463c24:	e1520001 	cmp	r2, r1
  463c28:	0a000006 	beq	463c48 <_ZNK12StoryManager28GetLevelThatUnlockCustomItemEi+0x70>
  463c2c:	e15c0003 	cmp	ip, r3
  463c30:	1afffffa 	bne	463c20 <_ZNK12StoryManager28GetLevelThatUnlockCustomItemEi+0x48>
  463c34:	e2800001 	add	r0, r0, #1	; 0x1
  463c38:	e1500005 	cmp	r0, r5
  463c3c:	e1a03000 	mov	r3, r0
  463c40:	1afffff1 	bne	463c0c <_ZNK12StoryManager28GetLevelThatUnlockCustomItemEi+0x34>
  463c44:	e3e00000 	mvn	r0, #0	; 0x0
  463c48:	e8bd0030 	pop	{r4, r5}
  463c4c:	e12fff1e 	bx	lr
