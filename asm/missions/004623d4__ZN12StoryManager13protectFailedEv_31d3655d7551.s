/* _ZN12StoryManager13protectFailedEv
 * StoryManager::protectFailed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18455
 * Address: 0x004623d4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 18455
 * Status: analysis listing
 */

004623d4 <_ZN12StoryManager13protectFailedEv>:
  4623d4:	e92d4070 	push	{r4, r5, r6, lr}
  4623d8:	e1a05000 	mov	r5, r0
  4623dc:	e5904018 	ldr	r4, [r0, #24]
  4623e0:	ea000006 	b	462400 <_ZN12StoryManager13protectFailedEv+0x2c>
  4623e4:	e4943008 	ldr	r3, [r4], #8
  4623e8:	e1a00003 	mov	r0, r3
  4623ec:	e5933000 	ldr	r3, [r3]
  4623f0:	e1a0e00f 	mov	lr, pc
  4623f4:	e593f09c 	ldr	pc, [r3, #156]
  4623f8:	e3500000 	cmp	r0, #0	; 0x0
  4623fc:	0a000005 	beq	462418 <_ZN12StoryManager13protectFailedEv+0x44>
  462400:	e595301c 	ldr	r3, [r5, #28]
  462404:	e1a06004 	mov	r6, r4
  462408:	e1530004 	cmp	r3, r4
  46240c:	1afffff4 	bne	4623e4 <_ZN12StoryManager13protectFailedEv+0x10>
  462410:	e3a00000 	mov	r0, #0	; 0x0
  462414:	e8bd8070 	pop	{r4, r5, r6, pc}
  462418:	e1a00005 	mov	r0, r5
  46241c:	e5961004 	ldr	r1, [r6, #4]
  462420:	eb00000c 	bl	462458 <_ZN12StoryManager18setFailureStringIDEi>
  462424:	e3a00001 	mov	r0, #1	; 0x1
  462428:	e8bd8070 	pop	{r4, r5, r6, pc}
