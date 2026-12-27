/* _ZN12DebugConsole6draw2DEv
 * DebugConsole::draw2D()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20049
 * Address: 0x0052939c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20049
 * Status: analysis listing
 */

0052939c <_ZN12DebugConsole6draw2DEv>:
  52939c:	e92d4010 	push	{r4, lr}
  5293a0:	ebf9a088 	bl	3915c8 <_Z14GetVideoDriverv>
  5293a4:	e59f2060 	ldr	r2, [pc, #96]	; 52940c <_ZN12DebugConsole6draw2DEv+0x70>
  5293a8:	e3a01000 	mov	r1, #0	; 0x0
  5293ac:	e79f2002 	ldr	r2, [pc, r2]
  5293b0:	e5903000 	ldr	r3, [r0]
  5293b4:	e1a04000 	mov	r4, r0
  5293b8:	e1a0e00f 	mov	lr, pc
  5293bc:	e593f04c 	ldr	pc, [r3, #76]
  5293c0:	e59f3048 	ldr	r3, [pc, #72]	; 529410 <_ZN12DebugConsole6draw2DEv+0x74>
  5293c4:	e79f3003 	ldr	r3, [pc, r3]
  5293c8:	e5933000 	ldr	r3, [r3]
  5293cc:	e3530000 	cmp	r3, #0	; 0x0
  5293d0:	d8bd8010 	pople	{r4, pc}
  5293d4:	e59f2038 	ldr	r2, [pc, #56]	; 529414 <_ZN12DebugConsole6draw2DEv+0x78>
  5293d8:	e79f2002 	ldr	r2, [pc, r2]
  5293dc:	e5921004 	ldr	r1, [r2, #4]
  5293e0:	e5922000 	ldr	r2, [r2]
  5293e4:	e0621001 	rsb	r1, r2, r1
  5293e8:	e1530141 	cmp	r3, r1, asr #2
  5293ec:	28bd8010 	popcs	{r4, pc}
  5293f0:	e7923103 	ldr	r3, [r2, r3, lsl #2]
  5293f4:	e1a01004 	mov	r1, r4
  5293f8:	e1a00003 	mov	r0, r3
  5293fc:	e5933000 	ldr	r3, [r3]
  529400:	e1a0e00f 	mov	lr, pc
  529404:	e593f014 	ldr	pc, [r3, #20]
  529408:	e8bd8010 	pop	{r4, pc}
  52940c:	0095d67c 	.word	0x0095d67c
  529410:	0096067c 	.word	0x0096067c
  529414:	0095eb34 	.word	0x0095eb34
