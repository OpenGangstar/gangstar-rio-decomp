/* _ZNK12ToggleButton6draw2dEv
 * ToggleButton::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23364
 * Address: 0x0043c0c4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23364
 * Status: analysis listing
 */

0043c0c4 <_ZNK12ToggleButton6draw2dEv>:
  43c0c4:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  43c0c8:	e5902024 	ldr	r2, [r0, #36]
  43c0cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43c0d0:	e3120001 	tst	r2, #1	; 0x1
  43c0d4:	0a000008 	beq	43c0fc <_ZNK12ToggleButton6draw2dEv+0x38>
  43c0d8:	e5d0c080 	ldrb	ip, [r0, #128]
  43c0dc:	e35c0000 	cmp	ip, #0	; 0x0
  43c0e0:	1a000007 	bne	43c104 <_ZNK12ToggleButton6draw2dEv+0x40>
  43c0e4:	e590107c 	ldr	r1, [r0, #124]
  43c0e8:	e1a0200c 	mov	r2, ip
  43c0ec:	e590002c 	ldr	r0, [r0, #44]
  43c0f0:	e1a0300c 	mov	r3, ip
  43c0f4:	e58dc000 	str	ip, [sp]
  43c0f8:	eb06be41 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43c0fc:	e28dd00c 	add	sp, sp, #12	; 0xc
  43c100:	e8bd8000 	pop	{pc}
  43c104:	e28dd00c 	add	sp, sp, #12	; 0xc
  43c108:	e49de004 	pop	{lr}		; (ldr lr, [sp], #4)
  43c10c:	ea000133 	b	43c5e0 <_ZNK13VirtualButton6draw2dEv>
