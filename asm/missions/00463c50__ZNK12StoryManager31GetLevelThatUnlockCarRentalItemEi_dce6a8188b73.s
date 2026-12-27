/* _ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi
 * StoryManager::GetLevelThatUnlockCarRentalItem(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16877
 * Address: 0x00463c50  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 16877
 * Status: analysis listing
 */

00463c50 <_ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi>:
  463c50:	e92d0030 	push	{r4, r5}
  463c54:	e5903058 	ldr	r3, [r0, #88]
  463c58:	e5904054 	ldr	r4, [r0, #84]
  463c5c:	e0643003 	rsb	r3, r4, r3
  463c60:	e1a03143 	asr	r3, r3, #2
  463c64:	e0832103 	add	r2, r3, r3, lsl #2
  463c68:	e0822202 	add	r2, r2, r2, lsl #4
  463c6c:	e0822402 	add	r2, r2, r2, lsl #8
  463c70:	e0822802 	add	r2, r2, r2, lsl #16
  463c74:	e0935082 	adds	r5, r3, r2, lsl #1
  463c78:	0a00000f 	beq	463cbc <_ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi+0x6c>
  463c7c:	e3a03000 	mov	r3, #0	; 0x0
  463c80:	e1a00003 	mov	r0, r3
  463c84:	e0833083 	add	r3, r3, r3, lsl #1
  463c88:	e0842103 	add	r2, r4, r3, lsl #2
  463c8c:	e7943103 	ldr	r3, [r4, r3, lsl #2]
  463c90:	e592c004 	ldr	ip, [r2, #4]
  463c94:	ea000002 	b	463ca4 <_ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi+0x54>
  463c98:	e4932004 	ldr	r2, [r3], #4
  463c9c:	e1520001 	cmp	r2, r1
  463ca0:	0a000006 	beq	463cc0 <_ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi+0x70>
  463ca4:	e15c0003 	cmp	ip, r3
  463ca8:	1afffffa 	bne	463c98 <_ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi+0x48>
  463cac:	e2800001 	add	r0, r0, #1	; 0x1
  463cb0:	e1500005 	cmp	r0, r5
  463cb4:	e1a03000 	mov	r3, r0
  463cb8:	1afffff1 	bne	463c84 <_ZNK12StoryManager31GetLevelThatUnlockCarRentalItemEi+0x34>
  463cbc:	e3e00000 	mvn	r0, #0	; 0x0
  463cc0:	e8bd0030 	pop	{r4, r5}
  463cc4:	e12fff1e 	bx	lr
