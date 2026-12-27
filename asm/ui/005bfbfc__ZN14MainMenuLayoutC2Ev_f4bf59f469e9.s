/* _ZN14MainMenuLayoutC2Ev
 * MainMenuLayout::MainMenuLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24557
 * Address: 0x005bfbfc  Size: 0x244
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24557
 * Status: analysis listing
 */

005bfbfc <_ZN14MainMenuLayoutC2Ev>:
  5bfbfc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5bfc00:	e59f4204 	ldr	r4, [pc, #516]	; 5bfe0c <_ZN14MainMenuLayoutC2Ev+0x210>
  5bfc04:	e59f1204 	ldr	r1, [pc, #516]	; 5bfe10 <_ZN14MainMenuLayoutC2Ev+0x214>
  5bfc08:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  5bfc0c:	e08f4004 	add	r4, pc, r4
  5bfc10:	e1a05000 	mov	r5, r0
  5bfc14:	e3a03001 	mov	r3, #1	; 0x1
  5bfc18:	e30026a8 	movw	r2, #1704	; 0x6a8
  5bfc1c:	e794c001 	ldr	ip, [r4, r1]
  5bfc20:	e3a00f46 	mov	r0, #280	; 0x118
  5bfc24:	e58d1004 	str	r1, [sp, #4]
  5bfc28:	e3a06000 	mov	r6, #0	; 0x0
  5bfc2c:	e59f11e0 	ldr	r1, [pc, #480]	; 5bfe14 <_ZN14MainMenuLayoutC2Ev+0x218>
  5bfc30:	e28d7080 	add	r7, sp, #128	; 0x80
  5bfc34:	e59cc000 	ldr	ip, [ip]
  5bfc38:	e08f1001 	add	r1, pc, r1
  5bfc3c:	e58dc0a4 	str	ip, [sp, #164]
  5bfc40:	ebf73199 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bfc44:	e59f31cc 	ldr	r3, [pc, #460]	; 5bfe18 <_ZN14MainMenuLayoutC2Ev+0x21c>
  5bfc48:	e59f11cc 	ldr	r1, [pc, #460]	; 5bfe1c <_ZN14MainMenuLayoutC2Ev+0x220>
  5bfc4c:	e7948003 	ldr	r8, [r4, r3]
  5bfc50:	e08f1001 	add	r1, pc, r1
  5bfc54:	e5982000 	ldr	r2, [r8]
  5bfc58:	e1a0a000 	mov	sl, r0
  5bfc5c:	ebffe66b 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5bfc60:	e59f31b8 	ldr	r3, [pc, #440]	; 5bfe20 <_ZN14MainMenuLayoutC2Ev+0x224>
  5bfc64:	e3a02001 	mov	r2, #1	; 0x1
  5bfc68:	e1a00006 	mov	r0, r6
  5bfc6c:	e5c52008 	strb	r2, [r5, #8]
  5bfc70:	e5c56009 	strb	r6, [r5, #9]
  5bfc74:	e7943003 	ldr	r3, [r4, r3]
  5bfc78:	e585a004 	str	sl, [r5, #4]
  5bfc7c:	e2833008 	add	r3, r3, #8	; 0x8
  5bfc80:	e5853000 	str	r3, [r5]
  5bfc84:	eb0eec3b 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5bfc88:	e1a00006 	mov	r0, r6
  5bfc8c:	eb0eed17 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5bfc90:	e1a01006 	mov	r1, r6
  5bfc94:	e5956004 	ldr	r6, [r5, #4]
  5bfc98:	e1a00007 	mov	r0, r7
  5bfc9c:	eb0f6729 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5bfca0:	e1a01007 	mov	r1, r7
  5bfca4:	e1a00006 	mov	r0, r6
  5bfca8:	eb117aca 	bl	a1e7d8 <_ZN7gameswf8RenderFX13preloadGlyphsENS_15CharacterHandleE>
  5bfcac:	e1a00007 	mov	r0, r7
  5bfcb0:	eb0f674c 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bfcb4:	e59f3168 	ldr	r3, [pc, #360]	; 5bfe24 <_ZN14MainMenuLayoutC2Ev+0x228>
  5bfcb8:	e7943003 	ldr	r3, [r4, r3]
  5bfcbc:	e5d33000 	ldrb	r3, [r3]
  5bfcc0:	e3530000 	cmp	r3, #0	; 0x0
  5bfcc4:	0a00000b 	beq	5bfcf8 <_ZN14MainMenuLayoutC2Ev+0xfc>
  5bfcc8:	e28d602c 	add	r6, sp, #44	; 0x2c
  5bfccc:	e5981000 	ldr	r1, [r8]
  5bfcd0:	e28d2034 	add	r2, sp, #52	; 0x34
  5bfcd4:	e1a00006 	mov	r0, r6
  5bfcd8:	eb1abb0f 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bfcdc:	e1a00006 	mov	r0, r6
  5bfce0:	e5951004 	ldr	r1, [r5, #4]
  5bfce4:	ebffe041 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5bfce8:	e59d002c 	ldr	r0, [sp, #44]
  5bfcec:	e28d1030 	add	r1, sp, #48	; 0x30
  5bfcf0:	e240000c 	sub	r0, r0, #12	; 0xc
  5bfcf4:	eb1ab89f 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5bfcf8:	e28d805c 	add	r8, sp, #92	; 0x5c
  5bfcfc:	e3a01000 	mov	r1, #0	; 0x0
  5bfd00:	e1a00008 	mov	r0, r8
  5bfd04:	e595a004 	ldr	sl, [r5, #4]
  5bfd08:	eb0f670e 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5bfd0c:	e59f2114 	ldr	r2, [pc, #276]	; 5bfe28 <_ZN14MainMenuLayoutC2Ev+0x22c>
  5bfd10:	e28d6038 	add	r6, sp, #56	; 0x38
  5bfd14:	e59f7110 	ldr	r7, [pc, #272]	; 5bfe2c <_ZN14MainMenuLayoutC2Ev+0x230>
  5bfd18:	e1a03008 	mov	r3, r8
  5bfd1c:	e08f2002 	add	r2, pc, r2
  5bfd20:	e1a0100a 	mov	r1, sl
  5bfd24:	e1a00006 	mov	r0, r6
  5bfd28:	eb117b58 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5bfd2c:	e28da020 	add	sl, sp, #32	; 0x20
  5bfd30:	e1a00008 	mov	r0, r8
  5bfd34:	e08f7007 	add	r7, pc, r7
  5bfd38:	eb0f672a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bfd3c:	e1a0000a 	mov	r0, sl
  5bfd40:	e1a01007 	mov	r1, r7
  5bfd44:	e3a08000 	mov	r8, #0	; 0x0
  5bfd48:	e5cd8020 	strb	r8, [sp, #32]
  5bfd4c:	e28d9014 	add	r9, sp, #20	; 0x14
  5bfd50:	e5cd8021 	strb	r8, [sp, #33]
  5bfd54:	eb116554 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bfd58:	e59f10d0 	ldr	r1, [pc, #208]	; 5bfe30 <_ZN14MainMenuLayoutC2Ev+0x234>
  5bfd5c:	e1a0200a 	mov	r2, sl
  5bfd60:	e1a00006 	mov	r0, r6
  5bfd64:	e28db008 	add	fp, sp, #8	; 0x8
  5bfd68:	e08f1001 	add	r1, pc, r1
  5bfd6c:	eb0f6a26 	bl	99a60c <_ZN7gameswf15CharacterHandle9setMemberEPKcRKNS_7ASValueE>
  5bfd70:	e1a0000a 	mov	r0, sl
  5bfd74:	eb1162d3 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bfd78:	e1a01007 	mov	r1, r7
  5bfd7c:	e1a00009 	mov	r0, r9
  5bfd80:	e5cd8014 	strb	r8, [sp, #20]
  5bfd84:	e5cd8015 	strb	r8, [sp, #21]
  5bfd88:	eb116547 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bfd8c:	e59f10a0 	ldr	r1, [pc, #160]	; 5bfe34 <_ZN14MainMenuLayoutC2Ev+0x238>
  5bfd90:	e1a02009 	mov	r2, r9
  5bfd94:	e1a00006 	mov	r0, r6
  5bfd98:	e08f1001 	add	r1, pc, r1
  5bfd9c:	eb0f6a1a 	bl	99a60c <_ZN7gameswf15CharacterHandle9setMemberEPKcRKNS_7ASValueE>
  5bfda0:	e1a00009 	mov	r0, r9
  5bfda4:	eb1162c7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bfda8:	e59f1088 	ldr	r1, [pc, #136]	; 5bfe38 <_ZN14MainMenuLayoutC2Ev+0x23c>
  5bfdac:	e1a0000b 	mov	r0, fp
  5bfdb0:	e5cd8009 	strb	r8, [sp, #9]
  5bfdb4:	e08f1001 	add	r1, pc, r1
  5bfdb8:	e5cd8008 	strb	r8, [sp, #8]
  5bfdbc:	eb11653a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bfdc0:	e59f1074 	ldr	r1, [pc, #116]	; 5bfe3c <_ZN14MainMenuLayoutC2Ev+0x240>
  5bfdc4:	e1a0200b 	mov	r2, fp
  5bfdc8:	e1a00006 	mov	r0, r6
  5bfdcc:	e08f1001 	add	r1, pc, r1
  5bfdd0:	eb0f6a0d 	bl	99a60c <_ZN7gameswf15CharacterHandle9setMemberEPKcRKNS_7ASValueE>
  5bfdd4:	e1a0000b 	mov	r0, fp
  5bfdd8:	eb1162ba 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bfddc:	e1a00006 	mov	r0, r6
  5bfde0:	eb0f6700 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bfde4:	e59d2004 	ldr	r2, [sp, #4]
  5bfde8:	e1a00005 	mov	r0, r5
  5bfdec:	e7943002 	ldr	r3, [r4, r2]
  5bfdf0:	e59d20a4 	ldr	r2, [sp, #164]
  5bfdf4:	e5933000 	ldr	r3, [r3]
  5bfdf8:	e1520003 	cmp	r2, r3
  5bfdfc:	1a000001 	bne	5bfe08 <_ZN14MainMenuLayoutC2Ev+0x20c>
  5bfe00:	e28dd0ac 	add	sp, sp, #172	; 0xac
  5bfe04:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5bfe08:	ebf6c307 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bfe0c:	008c5898 	.word	0x008c5898
  5bfe10:	00004038 	.word	0x00004038
  5bfe14:	00791b80 	.word	0x00791b80
  5bfe18:	00000f9c 	.word	0x00000f9c
  5bfe1c:	00791614 	.word	0x00791614
  5bfe20:	000007fc 	.word	0x000007fc
  5bfe24:	00000794 	.word	0x00000794
  5bfe28:	00791e34 	.word	0x00791e34
  5bfe2c:	0078add0 	.word	0x0078add0
  5bfe30:	00791a20 	.word	0x00791a20
  5bfe34:	007919f8 	.word	0x007919f8
  5bfe38:	00789964 	.word	0x00789964
  5bfe3c:	007919b8 	.word	0x007919b8
