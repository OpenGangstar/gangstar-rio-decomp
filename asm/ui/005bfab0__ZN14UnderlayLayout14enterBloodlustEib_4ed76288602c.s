/* _ZN14UnderlayLayout14enterBloodlustEib
 * UnderlayLayout::enterBloodlust(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23543
 * Address: 0x005bfab0  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:UnderlayLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23543
 * Status: analysis listing
 */

005bfab0 <_ZN14UnderlayLayout14enterBloodlustEib>:
  5bfab0:	ee061a90 	fmsr	s13, r1
  5bfab4:	eeb87be6 	fsitod	d7, s13
  5bfab8:	e59f30a8 	ldr	r3, [pc, #168]	; 5bfb68 <_ZN14UnderlayLayout14enterBloodlustEib+0xb8>
  5bfabc:	e1a0c000 	mov	ip, r0
  5bfac0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5bfac4:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5bfac8:	e79f6003 	ldr	r6, [pc, r3]
  5bfacc:	e28d1018 	add	r1, sp, #24	; 0x18
  5bfad0:	e28d3004 	add	r3, sp, #4	; 0x4
  5bfad4:	e28d5020 	add	r5, sp, #32	; 0x20
  5bfad8:	e596e000 	ldr	lr, [r6]
  5bfadc:	e3a07002 	mov	r7, #2	; 0x2
  5bfae0:	ed8d7b06 	vstr	d7, [sp, #24]
  5bfae4:	e1a0400d 	mov	r4, sp
  5bfae8:	e5cd2010 	strb	r2, [sp, #16]
  5bfaec:	e3a02000 	mov	r2, #0	; 0x0
  5bfaf0:	e5cd200d 	strb	r2, [sp, #13]
  5bfaf4:	e8910003 	ldm	r1, {r0, r1}
  5bfaf8:	e58de044 	str	lr, [sp, #68]
  5bfafc:	e3a0e001 	mov	lr, #1	; 0x1
  5bfb00:	e5cde00c 	strb	lr, [sp, #12]
  5bfb04:	e8830003 	stm	r3, {r0, r1}
  5bfb08:	e1a00005 	mov	r0, r5
  5bfb0c:	e59c1004 	ldr	r1, [ip, #4]
  5bfb10:	e5cd2001 	strb	r2, [sp, #1]
  5bfb14:	e5cd7000 	strb	r7, [sp]
  5bfb18:	eb117a3a 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bfb1c:	e59f1048 	ldr	r1, [pc, #72]	; 5bfb6c <_ZN14UnderlayLayout14enterBloodlustEib+0xbc>
  5bfb20:	e1a03007 	mov	r3, r7
  5bfb24:	e1a0200d 	mov	r2, sp
  5bfb28:	e1a00005 	mov	r0, r5
  5bfb2c:	e08f1001 	add	r1, pc, r1
  5bfb30:	eb0f6bfd 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bfb34:	e1a00005 	mov	r0, r5
  5bfb38:	eb0f67aa 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bfb3c:	e28d000c 	add	r0, sp, #12	; 0xc
  5bfb40:	eb116360 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bfb44:	e1a0000d 	mov	r0, sp
  5bfb48:	eb11635e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bfb4c:	e59d2044 	ldr	r2, [sp, #68]
  5bfb50:	e5963000 	ldr	r3, [r6]
  5bfb54:	e1520003 	cmp	r2, r3
  5bfb58:	1a000001 	bne	5bfb64 <_ZN14UnderlayLayout14enterBloodlustEib+0xb4>
  5bfb5c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5bfb60:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5bfb64:	ebf6c3b0 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bfb68:	008c9a14 	.word	0x008c9a14
  5bfb6c:	00792004 	.word	0x00792004
