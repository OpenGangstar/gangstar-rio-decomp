/* _ZN16InGameTextLayout19setLoadingCinematicEi
 * InGameTextLayout::setLoadingCinematic(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8225
 * Address: 0x005bda48  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8225
 * Status: analysis listing
 */

005bda48 <_ZN16InGameTextLayout19setLoadingCinematicEi>:
  5bda48:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bda4c:	e59f4124 	ldr	r4, [pc, #292]	; 5bdb78 <_ZN16InGameTextLayout19setLoadingCinematicEi+0x130>
  5bda50:	e59f8124 	ldr	r8, [pc, #292]	; 5bdb7c <_ZN16InGameTextLayout19setLoadingCinematicEi+0x134>
  5bda54:	e24dd054 	sub	sp, sp, #84	; 0x54
  5bda58:	e08f4004 	add	r4, pc, r4
  5bda5c:	e3710001 	cmn	r1, #1	; 0x1
  5bda60:	e1a0a000 	mov	sl, r0
  5bda64:	e7943008 	ldr	r3, [r4, r8]
  5bda68:	e5933000 	ldr	r3, [r3]
  5bda6c:	e58d304c 	str	r3, [sp, #76]
  5bda70:	0a000033 	beq	5bdb44 <_ZN16InGameTextLayout19setLoadingCinematicEi+0xfc>
  5bda74:	e59f2104 	ldr	r2, [pc, #260]	; 5bdb80 <_ZN16InGameTextLayout19setLoadingCinematicEi+0x138>
  5bda78:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bda7c:	e3403001 	movt	r3, #1	; 0x1
  5bda80:	e7942002 	ldr	r2, [r4, r2]
  5bda84:	e5922000 	ldr	r2, [r2]
  5bda88:	e7920003 	ldr	r0, [r2, r3]
  5bda8c:	ebfd9aad 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bda90:	e1a01000 	mov	r1, r0
  5bda94:	e28d2024 	add	r2, sp, #36	; 0x24
  5bda98:	e28d0020 	add	r0, sp, #32	; 0x20
  5bda9c:	ebf8dd69 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bdaa0:	e1a0000d 	mov	r0, sp
  5bdaa4:	e59d1020 	ldr	r1, [sp, #32]
  5bdaa8:	e3a06000 	mov	r6, #0	; 0x0
  5bdaac:	e5cd6000 	strb	r6, [sp]
  5bdab0:	e28d7028 	add	r7, sp, #40	; 0x28
  5bdab4:	e5cd6001 	strb	r6, [sp, #1]
  5bdab8:	eb116dfb 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bdabc:	eeb27b02 	fconstd	d7, #34
  5bdac0:	e59a1004 	ldr	r1, [sl, #4]
  5bdac4:	e1a00007 	mov	r0, r7
  5bdac8:	e3a0a002 	mov	sl, #2	; 0x2
  5bdacc:	e5cd600d 	strb	r6, [sp, #13]
  5bdad0:	e5cda00c 	strb	sl, [sp, #12]
  5bdad4:	ed8d7b04 	vstr	d7, [sp, #16]
  5bdad8:	ed8d7b06 	vstr	d7, [sp, #24]
  5bdadc:	eb118249 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bdae0:	e59f109c 	ldr	r1, [pc, #156]	; 5bdb84 <_ZN16InGameTextLayout19setLoadingCinematicEi+0x13c>
  5bdae4:	e1a0300a 	mov	r3, sl
  5bdae8:	e1a0200d 	mov	r2, sp
  5bdaec:	e1a00007 	mov	r0, r7
  5bdaf0:	e08f1001 	add	r1, pc, r1
  5bdaf4:	eb0f740c 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bdaf8:	e1a00007 	mov	r0, r7
  5bdafc:	eb0f6fb9 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bdb00:	e28d000c 	add	r0, sp, #12	; 0xc
  5bdb04:	eb116b6f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bdb08:	e1a0000d 	mov	r0, sp
  5bdb0c:	eb116b6d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bdb10:	e59f3070 	ldr	r3, [pc, #112]	; 5bdb88 <_ZN16InGameTextLayout19setLoadingCinematicEi+0x140>
  5bdb14:	e59d5020 	ldr	r5, [sp, #32]
  5bdb18:	e7943003 	ldr	r3, [r4, r3]
  5bdb1c:	e245500c 	sub	r5, r5, #12	; 0xc
  5bdb20:	e1550003 	cmp	r5, r3
  5bdb24:	1a00000a 	bne	5bdb54 <_ZN16InGameTextLayout19setLoadingCinematicEi+0x10c>
  5bdb28:	e7943008 	ldr	r3, [r4, r8]
  5bdb2c:	e59d204c 	ldr	r2, [sp, #76]
  5bdb30:	e5933000 	ldr	r3, [r3]
  5bdb34:	e1520003 	cmp	r2, r3
  5bdb38:	1a000004 	bne	5bdb50 <_ZN16InGameTextLayout19setLoadingCinematicEi+0x108>
  5bdb3c:	e28dd054 	add	sp, sp, #84	; 0x54
  5bdb40:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bdb44:	e59f1040 	ldr	r1, [pc, #64]	; 5bdb8c <_ZN16InGameTextLayout19setLoadingCinematicEi+0x144>
  5bdb48:	e08f1001 	add	r1, pc, r1
  5bdb4c:	eaffffd0 	b	5bda94 <_ZN16InGameTextLayout19setLoadingCinematicEi+0x4c>
  5bdb50:	ebf6cbb5 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bdb54:	e2850008 	add	r0, r5, #8	; 0x8
  5bdb58:	e3e01000 	mvn	r1, #0	; 0x0
  5bdb5c:	eb1b18df 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bdb60:	e1500006 	cmp	r0, r6
  5bdb64:	caffffef 	bgt	5bdb28 <_ZN16InGameTextLayout19setLoadingCinematicEi+0xe0>
  5bdb68:	e1a00005 	mov	r0, r5
  5bdb6c:	e1a01006 	mov	r1, r6
  5bdb70:	ebf73a02 	bl	38c380 <_Z10CustomFreePvi>
  5bdb74:	eaffffeb 	b	5bdb28 <_ZN16InGameTextLayout19setLoadingCinematicEi+0xe0>
  5bdb78:	008c7a4c 	.word	0x008c7a4c
  5bdb7c:	00004038 	.word	0x00004038
  5bdb80:	000047e0 	.word	0x000047e0
  5bdb84:	00793e58 	.word	0x00793e58
  5bdb88:	000041b8 	.word	0x000041b8
  5bdb8c:	007b699c 	.word	0x007b699c
