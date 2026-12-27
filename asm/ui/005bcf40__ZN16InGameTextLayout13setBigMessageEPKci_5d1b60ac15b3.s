/* _ZN16InGameTextLayout13setBigMessageEPKci
 * InGameTextLayout::setBigMessage(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20813
 * Address: 0x005bcf40  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20813
 * Status: analysis listing
 */

005bcf40 <_ZN16InGameTextLayout13setBigMessageEPKci>:
  5bcf40:	e59f30a0 	ldr	r3, [pc, #160]	; 5bcfe8 <_ZN16InGameTextLayout13setBigMessageEPKci+0xa8>
  5bcf44:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bcf48:	e79f6003 	ldr	r6, [pc, r3]
  5bcf4c:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5bcf50:	e3a07000 	mov	r7, #0	; 0x0
  5bcf54:	e1a0a000 	mov	sl, r0
  5bcf58:	e1a0000d 	mov	r0, sp
  5bcf5c:	e5cd7000 	strb	r7, [sp]
  5bcf60:	e28d5020 	add	r5, sp, #32	; 0x20
  5bcf64:	e5963000 	ldr	r3, [r6]
  5bcf68:	e3a08002 	mov	r8, #2	; 0x2
  5bcf6c:	e5cd7001 	strb	r7, [sp, #1]
  5bcf70:	e1a0400d 	mov	r4, sp
  5bcf74:	e58d3044 	str	r3, [sp, #68]
  5bcf78:	eb1170cb 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bcf7c:	eeb77b00 	fconstd	d7, #112
  5bcf80:	e59a1004 	ldr	r1, [sl, #4]
  5bcf84:	e1a00005 	mov	r0, r5
  5bcf88:	e5cd700d 	strb	r7, [sp, #13]
  5bcf8c:	e5cd800c 	strb	r8, [sp, #12]
  5bcf90:	ed8d7b04 	vstr	d7, [sp, #16]
  5bcf94:	ed8d7b06 	vstr	d7, [sp, #24]
  5bcf98:	eb11851a 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bcf9c:	e59f1048 	ldr	r1, [pc, #72]	; 5bcfec <_ZN16InGameTextLayout13setBigMessageEPKci+0xac>
  5bcfa0:	e1a03008 	mov	r3, r8
  5bcfa4:	e1a0200d 	mov	r2, sp
  5bcfa8:	e1a00005 	mov	r0, r5
  5bcfac:	e08f1001 	add	r1, pc, r1
  5bcfb0:	eb0f76dd 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bcfb4:	e1a00005 	mov	r0, r5
  5bcfb8:	eb0f728a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bcfbc:	e28d000c 	add	r0, sp, #12	; 0xc
  5bcfc0:	eb116e40 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcfc4:	e1a0000d 	mov	r0, sp
  5bcfc8:	eb116e3e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcfcc:	e59d2044 	ldr	r2, [sp, #68]
  5bcfd0:	e5963000 	ldr	r3, [r6]
  5bcfd4:	e1520003 	cmp	r2, r3
  5bcfd8:	1a000001 	bne	5bcfe4 <_ZN16InGameTextLayout13setBigMessageEPKci+0xa4>
  5bcfdc:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5bcfe0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bcfe4:	ebf6ce90 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bcfe8:	008cc594 	.word	0x008cc594
  5bcfec:	0079499c 	.word	0x0079499c
