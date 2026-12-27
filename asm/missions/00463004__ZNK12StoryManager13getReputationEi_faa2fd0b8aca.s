/* _ZNK12StoryManager13getReputationEi
 * StoryManager::getReputation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8342
 * Address: 0x00463004  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 8342
 * Status: analysis listing
 */

00463004 <_ZNK12StoryManager13getReputationEi>:
  463004:	e3510000 	cmp	r1, #0	; 0x0
  463008:	e92d4070 	push	{r4, r5, r6, lr}
  46300c:	e1a04000 	mov	r4, r0
  463010:	b3a00000 	movlt	r0, #0	; 0x0
  463014:	b8bd8070 	poplt	{r4, r5, r6, pc}
  463018:	e5943024 	ldr	r3, [r4, #36]
  46301c:	e5942028 	ldr	r2, [r4, #40]
  463020:	e0632002 	rsb	r2, r3, r2
  463024:	e1510142 	cmp	r1, r2, asr #2
  463028:	2a000001 	bcs	463034 <_ZNK12StoryManager13getReputationEi+0x30>
  46302c:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  463030:	e8bd8070 	pop	{r4, r5, r6, pc}
  463034:	e2845024 	add	r5, r4, #36	; 0x24
  463038:	e1a00005 	mov	r0, r5
  46303c:	ebfe4ae0 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  463040:	e5943024 	ldr	r3, [r4, #36]
  463044:	e5942028 	ldr	r2, [r4, #40]
  463048:	e0632002 	rsb	r2, r3, r2
  46304c:	e2401001 	sub	r1, r0, #1	; 0x1
  463050:	e1510142 	cmp	r1, r2, asr #2
  463054:	3afffff4 	bcc	46302c <_ZNK12StoryManager13getReputationEi+0x28>
  463058:	e1a00005 	mov	r0, r5
  46305c:	ebfe4ad8 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  463060:	e5943024 	ldr	r3, [r4, #36]
  463064:	e7930100 	ldr	r0, [r3, r0, lsl #2]
  463068:	e8bd8070 	pop	{r4, r5, r6, pc}
