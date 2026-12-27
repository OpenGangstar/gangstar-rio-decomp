/* _ZN16InGameTextLayout11showFailBoxEPKc
 * InGameTextLayout::showFailBox(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23832
 * Address: 0x005bf018  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23832
 * Status: analysis listing
 */

005bf018 <_ZN16InGameTextLayout11showFailBoxEPKc>:
  5bf018:	e59f30a0 	ldr	r3, [pc, #160]	; 5bf0c0 <_ZN16InGameTextLayout11showFailBoxEPKc+0xa8>
  5bf01c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bf020:	e79f6003 	ldr	r6, [pc, r3]
  5bf024:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5bf028:	e3a07000 	mov	r7, #0	; 0x0
  5bf02c:	e1a0a000 	mov	sl, r0
  5bf030:	e1a0000d 	mov	r0, sp
  5bf034:	e5cd7000 	strb	r7, [sp]
  5bf038:	e28d5020 	add	r5, sp, #32	; 0x20
  5bf03c:	e5963000 	ldr	r3, [r6]
  5bf040:	e3a08002 	mov	r8, #2	; 0x2
  5bf044:	e5cd7001 	strb	r7, [sp, #1]
  5bf048:	e1a0400d 	mov	r4, sp
  5bf04c:	e58d3044 	str	r3, [sp, #68]
  5bf050:	eb116895 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bf054:	eeb27b0c 	fconstd	d7, #44
  5bf058:	e59a1004 	ldr	r1, [sl, #4]
  5bf05c:	e1a00005 	mov	r0, r5
  5bf060:	e5cd700d 	strb	r7, [sp, #13]
  5bf064:	e5cd800c 	strb	r8, [sp, #12]
  5bf068:	ed8d7b04 	vstr	d7, [sp, #16]
  5bf06c:	ed8d7b06 	vstr	d7, [sp, #24]
  5bf070:	eb117ce4 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bf074:	e59f1048 	ldr	r1, [pc, #72]	; 5bf0c4 <_ZN16InGameTextLayout11showFailBoxEPKc+0xac>
  5bf078:	e1a03008 	mov	r3, r8
  5bf07c:	e1a0200d 	mov	r2, sp
  5bf080:	e1a00005 	mov	r0, r5
  5bf084:	e08f1001 	add	r1, pc, r1
  5bf088:	eb0f6ea7 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bf08c:	e1a00005 	mov	r0, r5
  5bf090:	eb0f6a54 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bf094:	e28d000c 	add	r0, sp, #12	; 0xc
  5bf098:	eb11660a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bf09c:	e1a0000d 	mov	r0, sp
  5bf0a0:	eb116608 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bf0a4:	e59d2044 	ldr	r2, [sp, #68]
  5bf0a8:	e5963000 	ldr	r3, [r6]
  5bf0ac:	e1520003 	cmp	r2, r3
  5bf0b0:	1a000001 	bne	5bf0bc <_ZN16InGameTextLayout11showFailBoxEPKc+0xa4>
  5bf0b4:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5bf0b8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bf0bc:	ebf6c65a 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bf0c0:	008ca4bc 	.word	0x008ca4bc
  5bf0c4:	007928c4 	.word	0x007928c4
