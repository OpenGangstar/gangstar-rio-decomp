/* _ZN12StoryManager5setupEv
 * StoryManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4928
 * Address: 0x00460eb0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 4928
 * Status: analysis listing
 */

00460eb0 <_ZN12StoryManager5setupEv>:
  460eb0:	e59f3038 	ldr	r3, [pc, #56]	; 460ef0 <_ZN12StoryManager5setupEv+0x40>
  460eb4:	e92d4070 	push	{r4, r5, r6, lr}
  460eb8:	e79f4003 	ldr	r4, [pc, r3]
  460ebc:	e5943000 	ldr	r3, [r4]
  460ec0:	e3530000 	cmp	r3, #0	; 0x0
  460ec4:	18bd8070 	popne	{r4, r5, r6, pc}
  460ec8:	e59f1024 	ldr	r1, [pc, #36]	; 460ef4 <_ZN12StoryManager5setupEv+0x44>
  460ecc:	e3a02059 	mov	r2, #89	; 0x59
  460ed0:	e3a03001 	mov	r3, #1	; 0x1
  460ed4:	e3a00090 	mov	r0, #144	; 0x90
  460ed8:	e08f1001 	add	r1, pc, r1
  460edc:	ebfcacf2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  460ee0:	e1a05000 	mov	r5, r0
  460ee4:	ebfffed9 	bl	460a50 <_ZN12StoryManagerC1Ev>
  460ee8:	e5845000 	str	r5, [r4]
  460eec:	e8bd8070 	pop	{r4, r5, r6, pc}
  460ef0:	00a27e54 	.word	0x00a27e54
  460ef4:	008d6b74 	.word	0x008d6b74
