/* _ZN13ScriptManager11hideLoadingEv
 * ScriptManager::hideLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22889
 * Address: 0x005569b0  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 22889
 * Status: analysis listing
 */

005569b0 <_ZN13ScriptManager11hideLoadingEv>:
  5569b0:	e59f3058 	ldr	r3, [pc, #88]	; 556a10 <_ZN13ScriptManager11hideLoadingEv+0x60>
  5569b4:	e92d4010 	push	{r4, lr}
  5569b8:	e79f3003 	ldr	r3, [pc, r3]
  5569bc:	e5d33000 	ldrb	r3, [r3]
  5569c0:	e3530000 	cmp	r3, #0	; 0x0
  5569c4:	18bd8010 	popne	{r4, pc}
  5569c8:	e3a0000f 	mov	r0, #15	; 0xf
  5569cc:	ebf86e25 	bl	372268 <_ZN3glf21AndroidSetClearFramesEi>
  5569d0:	ebf8e80d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5569d4:	e5903004 	ldr	r3, [r0, #4]
  5569d8:	e3530000 	cmp	r3, #0	; 0x0
  5569dc:	0a000003 	beq	5569f0 <_ZN13ScriptManager11hideLoadingEv+0x40>
  5569e0:	ebf8e809 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5569e4:	e3e01000 	mvn	r1, #0	; 0x0
  5569e8:	e5900004 	ldr	r0, [r0, #4]
  5569ec:	eb019c15 	bl	5bda48 <_ZN16InGameTextLayout19setLoadingCinematicEi>
  5569f0:	e59f201c 	ldr	r2, [pc, #28]	; 556a14 <_ZN13ScriptManager11hideLoadingEv+0x64>
  5569f4:	e3a03000 	mov	r3, #0	; 0x0
  5569f8:	e79f2002 	ldr	r2, [pc, r2]
  5569fc:	e5c23000 	strb	r3, [r2]
  556a00:	e59f2010 	ldr	r2, [pc, #16]	; 556a18 <_ZN13ScriptManager11hideLoadingEv+0x68>
  556a04:	e79f2002 	ldr	r2, [pc, r2]
  556a08:	e5c23000 	strb	r3, [r2]
  556a0c:	e8bd8010 	pop	{r4, pc}
  556a10:	00933188 	.word	0x00933188
  556a14:	00931270 	.word	0x00931270
  556a18:	00932c9c 	.word	0x00932c9c
