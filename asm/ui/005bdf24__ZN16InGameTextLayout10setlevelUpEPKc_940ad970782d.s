/* _ZN16InGameTextLayout10setlevelUpEPKc
 * InGameTextLayout::setlevelUp(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10102
 * Address: 0x005bdf24  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10102
 * Status: analysis listing
 */

005bdf24 <_ZN16InGameTextLayout10setlevelUpEPKc>:
  5bdf24:	e59f30a0 	ldr	r3, [pc, #160]	; 5bdfcc <_ZN16InGameTextLayout10setlevelUpEPKc+0xa8>
  5bdf28:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bdf2c:	e79f6003 	ldr	r6, [pc, r3]
  5bdf30:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5bdf34:	e3a07000 	mov	r7, #0	; 0x0
  5bdf38:	e1a0a000 	mov	sl, r0
  5bdf3c:	e1a0000d 	mov	r0, sp
  5bdf40:	e5cd7000 	strb	r7, [sp]
  5bdf44:	e28d5020 	add	r5, sp, #32	; 0x20
  5bdf48:	e5963000 	ldr	r3, [r6]
  5bdf4c:	e3a08002 	mov	r8, #2	; 0x2
  5bdf50:	e5cd7001 	strb	r7, [sp, #1]
  5bdf54:	e1a0400d 	mov	r4, sp
  5bdf58:	e58d3044 	str	r3, [sp, #68]
  5bdf5c:	eb116cd2 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bdf60:	eeb17b08 	fconstd	d7, #24
  5bdf64:	e59a1004 	ldr	r1, [sl, #4]
  5bdf68:	e1a00005 	mov	r0, r5
  5bdf6c:	e5cd700d 	strb	r7, [sp, #13]
  5bdf70:	e5cd800c 	strb	r8, [sp, #12]
  5bdf74:	ed8d7b04 	vstr	d7, [sp, #16]
  5bdf78:	ed8d7b06 	vstr	d7, [sp, #24]
  5bdf7c:	eb118121 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bdf80:	e59f1048 	ldr	r1, [pc, #72]	; 5bdfd0 <_ZN16InGameTextLayout10setlevelUpEPKc+0xac>
  5bdf84:	e1a03008 	mov	r3, r8
  5bdf88:	e1a0200d 	mov	r2, sp
  5bdf8c:	e1a00005 	mov	r0, r5
  5bdf90:	e08f1001 	add	r1, pc, r1
  5bdf94:	eb0f72e4 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bdf98:	e1a00005 	mov	r0, r5
  5bdf9c:	eb0f6e91 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bdfa0:	e28d000c 	add	r0, sp, #12	; 0xc
  5bdfa4:	eb116a47 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bdfa8:	e1a0000d 	mov	r0, sp
  5bdfac:	eb116a45 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bdfb0:	e59d2044 	ldr	r2, [sp, #68]
  5bdfb4:	e5963000 	ldr	r3, [r6]
  5bdfb8:	e1520003 	cmp	r2, r3
  5bdfbc:	1a000001 	bne	5bdfc8 <_ZN16InGameTextLayout10setlevelUpEPKc+0xa4>
  5bdfc0:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5bdfc4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bdfc8:	ebf6ca97 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bdfcc:	008cb5b0 	.word	0x008cb5b0
  5bdfd0:	007939b8 	.word	0x007939b8
