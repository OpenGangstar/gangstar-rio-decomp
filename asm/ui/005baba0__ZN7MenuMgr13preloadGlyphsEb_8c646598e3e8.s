/* _ZN7MenuMgr13preloadGlyphsEb
 * MenuMgr::preloadGlyphs(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25919
 * Address: 0x005baba0  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25919
 * Status: analysis listing
 */

005baba0 <_ZN7MenuMgr13preloadGlyphsEb>:
  5baba0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5baba4:	e59f4130 	ldr	r4, [pc, #304]	; 5bacdc <_ZN7MenuMgr13preloadGlyphsEb+0x13c>
  5baba8:	e59f5130 	ldr	r5, [pc, #304]	; 5bace0 <_ZN7MenuMgr13preloadGlyphsEb+0x140>
  5babac:	e1a07001 	mov	r7, r1
  5babb0:	e59f212c 	ldr	r2, [pc, #300]	; 5bace4 <_ZN7MenuMgr13preloadGlyphsEb+0x144>
  5babb4:	e08f4004 	add	r4, pc, r4
  5babb8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5babbc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5babc0:	e7941005 	ldr	r1, [r4, r5]
  5babc4:	e3403001 	movt	r3, #1	; 0x1
  5babc8:	e7942002 	ldr	r2, [r4, r2]
  5babcc:	e1a06000 	mov	r6, r0
  5babd0:	e5911000 	ldr	r1, [r1]
  5babd4:	e5922000 	ldr	r2, [r2]
  5babd8:	e58d1024 	str	r1, [sp, #36]
  5babdc:	e7920003 	ldr	r0, [r2, r3]
  5babe0:	ebfd9ce2 	bl	521f70 <_ZNK13StringManager20getCurrentPackStringEv>
  5babe4:	e3570000 	cmp	r7, #0	; 0x0
  5babe8:	1a000033 	bne	5bacbc <_ZN7MenuMgr13preloadGlyphsEb+0x11c>
  5babec:	e5d630c9 	ldrb	r3, [r6, #201]
  5babf0:	e3530000 	cmp	r3, #0	; 0x0
  5babf4:	0a000006 	beq	5bac14 <_ZN7MenuMgr13preloadGlyphsEb+0x74>
  5babf8:	e7943005 	ldr	r3, [r4, r5]
  5babfc:	e59d2024 	ldr	r2, [sp, #36]
  5bac00:	e5933000 	ldr	r3, [r3]
  5bac04:	e1520003 	cmp	r2, r3
  5bac08:	1a000032 	bne	5bacd8 <_ZN7MenuMgr13preloadGlyphsEb+0x138>
  5bac0c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5bac10:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5bac14:	ebf758b0 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bac18:	e5902010 	ldr	r2, [r0, #16]
  5bac1c:	e5903014 	ldr	r3, [r0, #20]
  5bac20:	e0622003 	rsb	r2, r2, r3
  5bac24:	e1b02122 	lsrs	r2, r2, #2
  5bac28:	0a000013 	beq	5bac7c <_ZN7MenuMgr13preloadGlyphsEb+0xdc>
  5bac2c:	e5136004 	ldr	r6, [r3, #-4]
  5bac30:	e3560000 	cmp	r6, #0	; 0x0
  5bac34:	0a000010 	beq	5bac7c <_ZN7MenuMgr13preloadGlyphsEb+0xdc>
  5bac38:	e5963000 	ldr	r3, [r6]
  5bac3c:	e1a00006 	mov	r0, r6
  5bac40:	e1a0e00f 	mov	lr, pc
  5bac44:	e593f008 	ldr	pc, [r3, #8]
  5bac48:	e3500000 	cmp	r0, #0	; 0x0
  5bac4c:	0a00000a 	beq	5bac7c <_ZN7MenuMgr13preloadGlyphsEb+0xdc>
  5bac50:	e59f2090 	ldr	r2, [pc, #144]	; 5bace8 <_ZN7MenuMgr13preloadGlyphsEb+0x148>
  5bac54:	e7943002 	ldr	r3, [r4, r2]
  5bac58:	e1500003 	cmp	r0, r3
  5bac5c:	1a000003 	bne	5bac70 <_ZN7MenuMgr13preloadGlyphsEb+0xd0>
  5bac60:	ea00001a 	b	5bacd0 <_ZN7MenuMgr13preloadGlyphsEb+0x130>
  5bac64:	e7943002 	ldr	r3, [r4, r2]
  5bac68:	e1500003 	cmp	r0, r3
  5bac6c:	0a000017 	beq	5bacd0 <_ZN7MenuMgr13preloadGlyphsEb+0x130>
  5bac70:	e5900004 	ldr	r0, [r0, #4]
  5bac74:	e3500000 	cmp	r0, #0	; 0x0
  5bac78:	1afffff9 	bne	5bac64 <_ZN7MenuMgr13preloadGlyphsEb+0xc4>
  5bac7c:	e3a03000 	mov	r3, #0	; 0x0
  5bac80:	e59f1064 	ldr	r1, [pc, #100]	; 5bacec <_ZN7MenuMgr13preloadGlyphsEb+0x14c>
  5bac84:	e1a0600d 	mov	r6, sp
  5bac88:	e5930008 	ldr	r0, [r3, #8]
  5bac8c:	e08f1001 	add	r1, pc, r1
  5bac90:	eb000029 	bl	5bad3c <_ZN7MenuMgr8GetFlashEPKc>
  5bac94:	e3a01000 	mov	r1, #0	; 0x0
  5bac98:	e1a07000 	mov	r7, r0
  5bac9c:	e1a0000d 	mov	r0, sp
  5baca0:	eb0f7b28 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5baca4:	e1a00007 	mov	r0, r7
  5baca8:	e1a0100d 	mov	r1, sp
  5bacac:	eb118ec9 	bl	a1e7d8 <_ZN7gameswf8RenderFX13preloadGlyphsENS_15CharacterHandleE>
  5bacb0:	e1a0000d 	mov	r0, sp
  5bacb4:	eb0f7b4b 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bacb8:	eaffffce 	b	5babf8 <_ZN7MenuMgr13preloadGlyphsEb+0x58>
  5bacbc:	e3a00000 	mov	r0, #0	; 0x0
  5bacc0:	eb0f002c 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5bacc4:	e3a00000 	mov	r0, #0	; 0x0
  5bacc8:	eb0f0108 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5baccc:	eaffffc6 	b	5babec <_ZN7MenuMgr13preloadGlyphsEb+0x4c>
  5bacd0:	e1a03006 	mov	r3, r6
  5bacd4:	eaffffe9 	b	5bac80 <_ZN7MenuMgr13preloadGlyphsEb+0xe0>
  5bacd8:	ebf6d753 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bacdc:	008ca8f0 	.word	0x008ca8f0
  5bace0:	00004038 	.word	0x00004038
  5bace4:	000047e0 	.word	0x000047e0
  5bace8:	00003b8c 	.word	0x00003b8c
  5bacec:	007965d8 	.word	0x007965d8
