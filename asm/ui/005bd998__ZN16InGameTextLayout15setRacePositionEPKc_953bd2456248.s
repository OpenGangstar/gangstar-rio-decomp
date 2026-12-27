/* _ZN16InGameTextLayout15setRacePositionEPKc
 * InGameTextLayout::setRacePosition(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27155
 * Address: 0x005bd998  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27155
 * Status: analysis listing
 */

005bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>:
  5bd998:	e59f30a0 	ldr	r3, [pc, #160]	; 5bda40 <_ZN16InGameTextLayout15setRacePositionEPKc+0xa8>
  5bd99c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bd9a0:	e79f6003 	ldr	r6, [pc, r3]
  5bd9a4:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5bd9a8:	e3a07000 	mov	r7, #0	; 0x0
  5bd9ac:	e1a0a000 	mov	sl, r0
  5bd9b0:	e1a0000d 	mov	r0, sp
  5bd9b4:	e5cd7000 	strb	r7, [sp]
  5bd9b8:	e28d5020 	add	r5, sp, #32	; 0x20
  5bd9bc:	e5963000 	ldr	r3, [r6]
  5bd9c0:	e3a08002 	mov	r8, #2	; 0x2
  5bd9c4:	e5cd7001 	strb	r7, [sp, #1]
  5bd9c8:	e1a0400d 	mov	r4, sp
  5bd9cc:	e58d3044 	str	r3, [sp, #68]
  5bd9d0:	eb116e35 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd9d4:	eeb27b00 	fconstd	d7, #32
  5bd9d8:	e59a1004 	ldr	r1, [sl, #4]
  5bd9dc:	e1a00005 	mov	r0, r5
  5bd9e0:	e5cd700d 	strb	r7, [sp, #13]
  5bd9e4:	e5cd800c 	strb	r8, [sp, #12]
  5bd9e8:	ed8d7b04 	vstr	d7, [sp, #16]
  5bd9ec:	ed8d7b06 	vstr	d7, [sp, #24]
  5bd9f0:	eb118284 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd9f4:	e59f1048 	ldr	r1, [pc, #72]	; 5bda44 <_ZN16InGameTextLayout15setRacePositionEPKc+0xac>
  5bd9f8:	e1a03008 	mov	r3, r8
  5bd9fc:	e1a0200d 	mov	r2, sp
  5bda00:	e1a00005 	mov	r0, r5
  5bda04:	e08f1001 	add	r1, pc, r1
  5bda08:	eb0f7447 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bda0c:	e1a00005 	mov	r0, r5
  5bda10:	eb0f6ff4 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bda14:	e28d000c 	add	r0, sp, #12	; 0xc
  5bda18:	eb116baa 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bda1c:	e1a0000d 	mov	r0, sp
  5bda20:	eb116ba8 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bda24:	e59d2044 	ldr	r2, [sp, #68]
  5bda28:	e5963000 	ldr	r3, [r6]
  5bda2c:	e1520003 	cmp	r2, r3
  5bda30:	1a000001 	bne	5bda3c <_ZN16InGameTextLayout15setRacePositionEPKc+0xa4>
  5bda34:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5bda38:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bda3c:	ebf6cbfa 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bda40:	008cbb3c 	.word	0x008cbb3c
  5bda44:	00793f44 	.word	0x00793f44
