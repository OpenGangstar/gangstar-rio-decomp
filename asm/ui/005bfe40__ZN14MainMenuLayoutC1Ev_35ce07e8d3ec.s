/* _ZN14MainMenuLayoutC1Ev
 * MainMenuLayout::MainMenuLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23459
 * Address: 0x005bfe40  Size: 0x244
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23459
 * Status: analysis listing
 */

005bfe40 <_ZN14MainMenuLayoutC1Ev>:
  5bfe40:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5bfe44:	e59f4204 	ldr	r4, [pc, #516]	; 5c0050 <_ZN14MainMenuLayoutC1Ev+0x210>
  5bfe48:	e59f1204 	ldr	r1, [pc, #516]	; 5c0054 <_ZN14MainMenuLayoutC1Ev+0x214>
  5bfe4c:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  5bfe50:	e08f4004 	add	r4, pc, r4
  5bfe54:	e1a05000 	mov	r5, r0
  5bfe58:	e3a03001 	mov	r3, #1	; 0x1
  5bfe5c:	e30026a8 	movw	r2, #1704	; 0x6a8
  5bfe60:	e794c001 	ldr	ip, [r4, r1]
  5bfe64:	e3a00f46 	mov	r0, #280	; 0x118
  5bfe68:	e58d1004 	str	r1, [sp, #4]
  5bfe6c:	e3a06000 	mov	r6, #0	; 0x0
  5bfe70:	e59f11e0 	ldr	r1, [pc, #480]	; 5c0058 <_ZN14MainMenuLayoutC1Ev+0x218>
  5bfe74:	e28d7080 	add	r7, sp, #128	; 0x80
  5bfe78:	e59cc000 	ldr	ip, [ip]
  5bfe7c:	e08f1001 	add	r1, pc, r1
  5bfe80:	e58dc0a4 	str	ip, [sp, #164]
  5bfe84:	ebf73108 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bfe88:	e59f31cc 	ldr	r3, [pc, #460]	; 5c005c <_ZN14MainMenuLayoutC1Ev+0x21c>
  5bfe8c:	e59f11cc 	ldr	r1, [pc, #460]	; 5c0060 <_ZN14MainMenuLayoutC1Ev+0x220>
  5bfe90:	e7948003 	ldr	r8, [r4, r3]
  5bfe94:	e08f1001 	add	r1, pc, r1
  5bfe98:	e5982000 	ldr	r2, [r8]
  5bfe9c:	e1a0a000 	mov	sl, r0
  5bfea0:	ebffe5da 	bl	5b9610 <_ZN9MenuFlashC1EPKcS1_>
  5bfea4:	e59f31b8 	ldr	r3, [pc, #440]	; 5c0064 <_ZN14MainMenuLayoutC1Ev+0x224>
  5bfea8:	e3a02001 	mov	r2, #1	; 0x1
  5bfeac:	e1a00006 	mov	r0, r6
  5bfeb0:	e5c52008 	strb	r2, [r5, #8]
  5bfeb4:	e5c56009 	strb	r6, [r5, #9]
  5bfeb8:	e7943003 	ldr	r3, [r4, r3]
  5bfebc:	e585a004 	str	sl, [r5, #4]
  5bfec0:	e2833008 	add	r3, r3, #8	; 0x8
  5bfec4:	e5853000 	str	r3, [r5]
  5bfec8:	eb0eebaa 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5bfecc:	e1a00006 	mov	r0, r6
  5bfed0:	eb0eec86 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5bfed4:	e1a01006 	mov	r1, r6
  5bfed8:	e5956004 	ldr	r6, [r5, #4]
  5bfedc:	e1a00007 	mov	r0, r7
  5bfee0:	eb0f6698 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5bfee4:	e1a01007 	mov	r1, r7
  5bfee8:	e1a00006 	mov	r0, r6
  5bfeec:	eb117a39 	bl	a1e7d8 <_ZN7gameswf8RenderFX13preloadGlyphsENS_15CharacterHandleE>
  5bfef0:	e1a00007 	mov	r0, r7
  5bfef4:	eb0f66bb 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bfef8:	e59f3168 	ldr	r3, [pc, #360]	; 5c0068 <_ZN14MainMenuLayoutC1Ev+0x228>
  5bfefc:	e7943003 	ldr	r3, [r4, r3]
  5bff00:	e5d33000 	ldrb	r3, [r3]
  5bff04:	e3530000 	cmp	r3, #0	; 0x0
  5bff08:	0a00000b 	beq	5bff3c <_ZN14MainMenuLayoutC1Ev+0xfc>
  5bff0c:	e28d602c 	add	r6, sp, #44	; 0x2c
  5bff10:	e5981000 	ldr	r1, [r8]
  5bff14:	e28d2034 	add	r2, sp, #52	; 0x34
  5bff18:	e1a00006 	mov	r0, r6
  5bff1c:	eb1aba7e 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5bff20:	e1a00006 	mov	r0, r6
  5bff24:	e5951004 	ldr	r1, [r5, #4]
  5bff28:	ebffdfb0 	bl	5b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>
  5bff2c:	e59d002c 	ldr	r0, [sp, #44]
  5bff30:	e28d1030 	add	r1, sp, #48	; 0x30
  5bff34:	e240000c 	sub	r0, r0, #12	; 0xc
  5bff38:	eb1ab80e 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5bff3c:	e28d805c 	add	r8, sp, #92	; 0x5c
  5bff40:	e3a01000 	mov	r1, #0	; 0x0
  5bff44:	e1a00008 	mov	r0, r8
  5bff48:	e595a004 	ldr	sl, [r5, #4]
  5bff4c:	eb0f667d 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5bff50:	e59f2114 	ldr	r2, [pc, #276]	; 5c006c <_ZN14MainMenuLayoutC1Ev+0x22c>
  5bff54:	e28d6038 	add	r6, sp, #56	; 0x38
  5bff58:	e59f7110 	ldr	r7, [pc, #272]	; 5c0070 <_ZN14MainMenuLayoutC1Ev+0x230>
  5bff5c:	e1a03008 	mov	r3, r8
  5bff60:	e08f2002 	add	r2, pc, r2
  5bff64:	e1a0100a 	mov	r1, sl
  5bff68:	e1a00006 	mov	r0, r6
  5bff6c:	eb117ac7 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5bff70:	e28da020 	add	sl, sp, #32	; 0x20
  5bff74:	e1a00008 	mov	r0, r8
  5bff78:	e08f7007 	add	r7, pc, r7
  5bff7c:	eb0f6699 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bff80:	e1a0000a 	mov	r0, sl
  5bff84:	e1a01007 	mov	r1, r7
  5bff88:	e3a08000 	mov	r8, #0	; 0x0
  5bff8c:	e5cd8020 	strb	r8, [sp, #32]
  5bff90:	e28d9014 	add	r9, sp, #20	; 0x14
  5bff94:	e5cd8021 	strb	r8, [sp, #33]
  5bff98:	eb1164c3 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bff9c:	e59f10d0 	ldr	r1, [pc, #208]	; 5c0074 <_ZN14MainMenuLayoutC1Ev+0x234>
  5bffa0:	e1a0200a 	mov	r2, sl
  5bffa4:	e1a00006 	mov	r0, r6
  5bffa8:	e28db008 	add	fp, sp, #8	; 0x8
  5bffac:	e08f1001 	add	r1, pc, r1
  5bffb0:	eb0f6995 	bl	99a60c <_ZN7gameswf15CharacterHandle9setMemberEPKcRKNS_7ASValueE>
  5bffb4:	e1a0000a 	mov	r0, sl
  5bffb8:	eb116242 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bffbc:	e1a01007 	mov	r1, r7
  5bffc0:	e1a00009 	mov	r0, r9
  5bffc4:	e5cd8014 	strb	r8, [sp, #20]
  5bffc8:	e5cd8015 	strb	r8, [sp, #21]
  5bffcc:	eb1164b6 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bffd0:	e59f10a0 	ldr	r1, [pc, #160]	; 5c0078 <_ZN14MainMenuLayoutC1Ev+0x238>
  5bffd4:	e1a02009 	mov	r2, r9
  5bffd8:	e1a00006 	mov	r0, r6
  5bffdc:	e08f1001 	add	r1, pc, r1
  5bffe0:	eb0f6989 	bl	99a60c <_ZN7gameswf15CharacterHandle9setMemberEPKcRKNS_7ASValueE>
  5bffe4:	e1a00009 	mov	r0, r9
  5bffe8:	eb116236 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bffec:	e59f1088 	ldr	r1, [pc, #136]	; 5c007c <_ZN14MainMenuLayoutC1Ev+0x23c>
  5bfff0:	e1a0000b 	mov	r0, fp
  5bfff4:	e5cd8009 	strb	r8, [sp, #9]
  5bfff8:	e08f1001 	add	r1, pc, r1
  5bfffc:	e5cd8008 	strb	r8, [sp, #8]
  5c0000:	eb1164a9 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5c0004:	e59f1074 	ldr	r1, [pc, #116]	; 5c0080 <_ZN14MainMenuLayoutC1Ev+0x240>
  5c0008:	e1a0200b 	mov	r2, fp
  5c000c:	e1a00006 	mov	r0, r6
  5c0010:	e08f1001 	add	r1, pc, r1
  5c0014:	eb0f697c 	bl	99a60c <_ZN7gameswf15CharacterHandle9setMemberEPKcRKNS_7ASValueE>
  5c0018:	e1a0000b 	mov	r0, fp
  5c001c:	eb116229 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c0020:	e1a00006 	mov	r0, r6
  5c0024:	eb0f666f 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c0028:	e59d2004 	ldr	r2, [sp, #4]
  5c002c:	e1a00005 	mov	r0, r5
  5c0030:	e7943002 	ldr	r3, [r4, r2]
  5c0034:	e59d20a4 	ldr	r2, [sp, #164]
  5c0038:	e5933000 	ldr	r3, [r3]
  5c003c:	e1520003 	cmp	r2, r3
  5c0040:	1a000001 	bne	5c004c <_ZN14MainMenuLayoutC1Ev+0x20c>
  5c0044:	e28dd0ac 	add	sp, sp, #172	; 0xac
  5c0048:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c004c:	ebf6c276 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c0050:	008c5654 	.word	0x008c5654
  5c0054:	00004038 	.word	0x00004038
  5c0058:	0079193c 	.word	0x0079193c
  5c005c:	00000f9c 	.word	0x00000f9c
  5c0060:	007913d0 	.word	0x007913d0
  5c0064:	000007fc 	.word	0x000007fc
  5c0068:	00000794 	.word	0x00000794
  5c006c:	00791bf0 	.word	0x00791bf0
  5c0070:	0078ab8c 	.word	0x0078ab8c
  5c0074:	007917dc 	.word	0x007917dc
  5c0078:	007917b4 	.word	0x007917b4
  5c007c:	00789720 	.word	0x00789720
  5c0080:	00791774 	.word	0x00791774
