/* _ZN13ScriptManager4drawEv
 * ScriptManager::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19175
 * Address: 0x005567c4  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 19175
 * Status: analysis listing
 */

005567c4 <_ZN13ScriptManager4drawEv>:
  5567c4:	e92d4010 	push	{r4, lr}
  5567c8:	e5d03020 	ldrb	r3, [r0, #32]
  5567cc:	e1a04000 	mov	r4, r0
  5567d0:	e3530000 	cmp	r3, #0	; 0x0
  5567d4:	18bd8010 	popne	{r4, pc}
  5567d8:	eb00004b 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5567dc:	e3500000 	cmp	r0, #0	; 0x0
  5567e0:	1a000022 	bne	556870 <_ZN13ScriptManager4drawEv+0xac>
  5567e4:	e59f20b0 	ldr	r2, [pc, #176]	; 55689c <_ZN13ScriptManager4drawEv+0xd8>
  5567e8:	e30f3c19 	movw	r3, #64537	; 0xfc19
  5567ec:	e34f3fff 	movt	r3, #65535	; 0xffff
  5567f0:	e79f1002 	ldr	r1, [pc, r2]
  5567f4:	e5912000 	ldr	r2, [r1]
  5567f8:	e1520003 	cmp	r2, r3
  5567fc:	0a000008 	beq	556824 <_ZN13ScriptManager4drawEv+0x60>
  556800:	e35200ff 	cmp	r2, #255	; 0xff
  556804:	c3a030ff 	movgt	r3, #255	; 0xff
  556808:	c5813000 	strgt	r3, [r1]
  55680c:	ca000010 	bgt	556854 <_ZN13ScriptManager4drawEv+0x90>
  556810:	e3520000 	cmp	r2, #0	; 0x0
  556814:	b3a03000 	movlt	r3, #0	; 0x0
  556818:	b5813000 	strlt	r3, [r1]
  55681c:	ba000000 	blt	556824 <_ZN13ScriptManager4drawEv+0x60>
  556820:	1a00000b 	bne	556854 <_ZN13ScriptManager4drawEv+0x90>
  556824:	e594001c 	ldr	r0, [r4, #28]
  556828:	e5903010 	ldr	r3, [r0, #16]
  55682c:	e3730001 	cmn	r3, #1	; 0x1
  556830:	0a000000 	beq	556838 <_ZN13ScriptManager4drawEv+0x74>
  556834:	eb024337 	bl	5e7518 <_ZN10AnimObject4DrawEv>
  556838:	ebfc2997 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  55683c:	e3500000 	cmp	r0, #0	; 0x0
  556840:	08bd8010 	popeq	{r4, pc}
  556844:	ebfc2994 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  556848:	e5900004 	ldr	r0, [r0, #4]
  55684c:	e8bd4010 	pop	{r4, lr}
  556850:	ea01d92a 	b	5ccd00 <_ZN7Mission4drawEv>
  556854:	e1a00004 	mov	r0, r4
  556858:	eb000185 	bl	556e74 <_ZNK13ScriptManager8drawFadeEv>
  55685c:	e594001c 	ldr	r0, [r4, #28]
  556860:	e5903010 	ldr	r3, [r0, #16]
  556864:	e3730001 	cmn	r3, #1	; 0x1
  556868:	1afffff1 	bne	556834 <_ZN13ScriptManager4drawEv+0x70>
  55686c:	eafffff1 	b	556838 <_ZN13ScriptManager4drawEv+0x74>
  556870:	ebf8e865 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556874:	e5903008 	ldr	r3, [r0, #8]
  556878:	e3530000 	cmp	r3, #0	; 0x0
  55687c:	0affffd8 	beq	5567e4 <_ZN13ScriptManager4drawEv+0x20>
  556880:	ebf8e861 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556884:	e5903008 	ldr	r3, [r0, #8]
  556888:	e1a00003 	mov	r0, r3
  55688c:	e5933000 	ldr	r3, [r3]
  556890:	e1a0e00f 	mov	lr, pc
  556894:	e593f00c 	ldr	pc, [r3, #12]
  556898:	eaffffd1 	b	5567e4 <_ZN13ScriptManager4drawEv+0x20>
  55689c:	00930258 	.word	0x00930258
