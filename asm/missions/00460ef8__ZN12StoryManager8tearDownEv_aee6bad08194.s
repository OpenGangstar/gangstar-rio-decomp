/* _ZN12StoryManager8tearDownEv
 * StoryManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32793
 * Address: 0x00460ef8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 32793
 * Status: analysis listing
 */

00460ef8 <_ZN12StoryManager8tearDownEv>:
  460ef8:	e92d4070 	push	{r4, r5, r6, lr}
  460efc:	e59f4034 	ldr	r4, [pc, #52]	; 460f38 <_ZN12StoryManager8tearDownEv+0x40>
  460f00:	e59f6034 	ldr	r6, [pc, #52]	; 460f3c <_ZN12StoryManager8tearDownEv+0x44>
  460f04:	e08f4004 	add	r4, pc, r4
  460f08:	e7943006 	ldr	r3, [r4, r6]
  460f0c:	e5935000 	ldr	r5, [r3]
  460f10:	e3550000 	cmp	r5, #0	; 0x0
  460f14:	0a000004 	beq	460f2c <_ZN12StoryManager8tearDownEv+0x34>
  460f18:	e1a00005 	mov	r0, r5
  460f1c:	ebffff73 	bl	460cf0 <_ZN12StoryManagerD1Ev>
  460f20:	e1a00005 	mov	r0, r5
  460f24:	ebfcadce 	bl	38c664 <_ZdlPv>
  460f28:	e7943006 	ldr	r3, [r4, r6]
  460f2c:	e3a02000 	mov	r2, #0	; 0x0
  460f30:	e5832000 	str	r2, [r3]
  460f34:	e8bd8070 	pop	{r4, r5, r6, pc}
  460f38:	00a245a0 	.word	0x00a245a0
  460f3c:	00003868 	.word	0x00003868
