/* _ZNK12StoryManager26LockAllSafeHousesWithLevelEi
 * StoryManager::LockAllSafeHousesWithLevel(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13282
 * Address: 0x00463af0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 13282
 * Status: analysis listing
 */

00463af0 <_ZNK12StoryManager26LockAllSafeHousesWithLevelEi>:
  463af0:	e3510000 	cmp	r1, #0	; 0x0
  463af4:	e92d4070 	push	{r4, r5, r6, lr}
  463af8:	e1a05000 	mov	r5, r0
  463afc:	b8bd8070 	poplt	{r4, r5, r6, pc}
  463b00:	e5903060 	ldr	r3, [r0, #96]
  463b04:	e5902064 	ldr	r2, [r0, #100]
  463b08:	e0632002 	rsb	r2, r3, r2
  463b0c:	e1a02142 	asr	r2, r2, #2
  463b10:	e0820102 	add	r0, r2, r2, lsl #2
  463b14:	e0800200 	add	r0, r0, r0, lsl #4
  463b18:	e0800400 	add	r0, r0, r0, lsl #8
  463b1c:	e0800800 	add	r0, r0, r0, lsl #16
  463b20:	e0822080 	add	r2, r2, r0, lsl #1
  463b24:	e1510002 	cmp	r1, r2
  463b28:	28bd8070 	popcs	{r4, r5, r6, pc}
  463b2c:	e0811081 	add	r1, r1, r1, lsl #1
  463b30:	e7934101 	ldr	r4, [r3, r1, lsl #2]
  463b34:	e1a06101 	lsl	r6, r1, #2
  463b38:	ea000002 	b	463b48 <_ZNK12StoryManager26LockAllSafeHousesWithLevelEi+0x58>
  463b3c:	e4941004 	ldr	r1, [r4], #4
  463b40:	eb00007c 	bl	463d38 <_ZNK12StoryManager13LockSafeHouseEPKc>
  463b44:	e5953060 	ldr	r3, [r5, #96]
  463b48:	e0833006 	add	r3, r3, r6
  463b4c:	e1a00005 	mov	r0, r5
  463b50:	e5933004 	ldr	r3, [r3, #4]
  463b54:	e1530004 	cmp	r3, r4
  463b58:	1afffff7 	bne	463b3c <_ZNK12StoryManager26LockAllSafeHousesWithLevelEi+0x4c>
  463b5c:	e8bd8070 	pop	{r4, r5, r6, pc}
