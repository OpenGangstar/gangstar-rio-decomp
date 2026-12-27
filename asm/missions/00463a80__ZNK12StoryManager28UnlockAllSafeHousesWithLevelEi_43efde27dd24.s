/* _ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi
 * StoryManager::UnlockAllSafeHousesWithLevel(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1554
 * Address: 0x00463a80  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 1554
 * Status: analysis listing
 */

00463a80 <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi>:
  463a80:	e3510000 	cmp	r1, #0	; 0x0
  463a84:	e92d4070 	push	{r4, r5, r6, lr}
  463a88:	e1a05000 	mov	r5, r0
  463a8c:	b8bd8070 	poplt	{r4, r5, r6, pc}
  463a90:	e5903060 	ldr	r3, [r0, #96]
  463a94:	e5902064 	ldr	r2, [r0, #100]
  463a98:	e0632002 	rsb	r2, r3, r2
  463a9c:	e1a02142 	asr	r2, r2, #2
  463aa0:	e0820102 	add	r0, r2, r2, lsl #2
  463aa4:	e0800200 	add	r0, r0, r0, lsl #4
  463aa8:	e0800400 	add	r0, r0, r0, lsl #8
  463aac:	e0800800 	add	r0, r0, r0, lsl #16
  463ab0:	e0822080 	add	r2, r2, r0, lsl #1
  463ab4:	e1510002 	cmp	r1, r2
  463ab8:	28bd8070 	popcs	{r4, r5, r6, pc}
  463abc:	e0811081 	add	r1, r1, r1, lsl #1
  463ac0:	e7934101 	ldr	r4, [r3, r1, lsl #2]
  463ac4:	e1a06101 	lsl	r6, r1, #2
  463ac8:	ea000002 	b	463ad8 <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi+0x58>
  463acc:	e4941004 	ldr	r1, [r4], #4
  463ad0:	eb00007c 	bl	463cc8 <_ZNK12StoryManager15UnlockSafeHouseEPKc>
  463ad4:	e5953060 	ldr	r3, [r5, #96]
  463ad8:	e0833006 	add	r3, r3, r6
  463adc:	e1a00005 	mov	r0, r5
  463ae0:	e5933004 	ldr	r3, [r3, #4]
  463ae4:	e1530004 	cmp	r3, r4
  463ae8:	1afffff7 	bne	463acc <_ZNK12StoryManager28UnlockAllSafeHousesWithLevelEi+0x4c>
  463aec:	e8bd8070 	pop	{r4, r5, r6, pc}
