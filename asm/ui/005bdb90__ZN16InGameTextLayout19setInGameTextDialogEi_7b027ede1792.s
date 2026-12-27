/* _ZN16InGameTextLayout19setInGameTextDialogEi
 * InGameTextLayout::setInGameTextDialog(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20594
 * Address: 0x005bdb90  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20594
 * Status: analysis listing
 */

005bdb90 <_ZN16InGameTextLayout19setInGameTextDialogEi>:
  5bdb90:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bdb94:	e59f4124 	ldr	r4, [pc, #292]	; 5bdcc0 <_ZN16InGameTextLayout19setInGameTextDialogEi+0x130>
  5bdb98:	e59f8124 	ldr	r8, [pc, #292]	; 5bdcc4 <_ZN16InGameTextLayout19setInGameTextDialogEi+0x134>
  5bdb9c:	e24dd054 	sub	sp, sp, #84	; 0x54
  5bdba0:	e08f4004 	add	r4, pc, r4
  5bdba4:	e3710001 	cmn	r1, #1	; 0x1
  5bdba8:	e1a0a000 	mov	sl, r0
  5bdbac:	e7943008 	ldr	r3, [r4, r8]
  5bdbb0:	e5933000 	ldr	r3, [r3]
  5bdbb4:	e58d304c 	str	r3, [sp, #76]
  5bdbb8:	0a000033 	beq	5bdc8c <_ZN16InGameTextLayout19setInGameTextDialogEi+0xfc>
  5bdbbc:	e59f2104 	ldr	r2, [pc, #260]	; 5bdcc8 <_ZN16InGameTextLayout19setInGameTextDialogEi+0x138>
  5bdbc0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bdbc4:	e3403001 	movt	r3, #1	; 0x1
  5bdbc8:	e7942002 	ldr	r2, [r4, r2]
  5bdbcc:	e5922000 	ldr	r2, [r2]
  5bdbd0:	e7920003 	ldr	r0, [r2, r3]
  5bdbd4:	ebfd9a5b 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bdbd8:	e1a01000 	mov	r1, r0
  5bdbdc:	e28d2024 	add	r2, sp, #36	; 0x24
  5bdbe0:	e28d0020 	add	r0, sp, #32	; 0x20
  5bdbe4:	ebf8dd17 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bdbe8:	e1a0000d 	mov	r0, sp
  5bdbec:	e59d1020 	ldr	r1, [sp, #32]
  5bdbf0:	e3a06000 	mov	r6, #0	; 0x0
  5bdbf4:	e5cd6000 	strb	r6, [sp]
  5bdbf8:	e28d7028 	add	r7, sp, #40	; 0x28
  5bdbfc:	e5cd6001 	strb	r6, [sp, #1]
  5bdc00:	eb116da9 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bdc04:	eeb27b04 	fconstd	d7, #36
  5bdc08:	e59a1004 	ldr	r1, [sl, #4]
  5bdc0c:	e1a00007 	mov	r0, r7
  5bdc10:	e3a0a002 	mov	sl, #2	; 0x2
  5bdc14:	e5cd600d 	strb	r6, [sp, #13]
  5bdc18:	e5cda00c 	strb	sl, [sp, #12]
  5bdc1c:	ed8d7b04 	vstr	d7, [sp, #16]
  5bdc20:	ed8d7b06 	vstr	d7, [sp, #24]
  5bdc24:	eb1181f7 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bdc28:	e59f109c 	ldr	r1, [pc, #156]	; 5bdccc <_ZN16InGameTextLayout19setInGameTextDialogEi+0x13c>
  5bdc2c:	e1a0300a 	mov	r3, sl
  5bdc30:	e1a0200d 	mov	r2, sp
  5bdc34:	e1a00007 	mov	r0, r7
  5bdc38:	e08f1001 	add	r1, pc, r1
  5bdc3c:	eb0f73ba 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bdc40:	e1a00007 	mov	r0, r7
  5bdc44:	eb0f6f67 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bdc48:	e28d000c 	add	r0, sp, #12	; 0xc
  5bdc4c:	eb116b1d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bdc50:	e1a0000d 	mov	r0, sp
  5bdc54:	eb116b1b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bdc58:	e59f3070 	ldr	r3, [pc, #112]	; 5bdcd0 <_ZN16InGameTextLayout19setInGameTextDialogEi+0x140>
  5bdc5c:	e59d5020 	ldr	r5, [sp, #32]
  5bdc60:	e7943003 	ldr	r3, [r4, r3]
  5bdc64:	e245500c 	sub	r5, r5, #12	; 0xc
  5bdc68:	e1550003 	cmp	r5, r3
  5bdc6c:	1a00000a 	bne	5bdc9c <_ZN16InGameTextLayout19setInGameTextDialogEi+0x10c>
  5bdc70:	e7943008 	ldr	r3, [r4, r8]
  5bdc74:	e59d204c 	ldr	r2, [sp, #76]
  5bdc78:	e5933000 	ldr	r3, [r3]
  5bdc7c:	e1520003 	cmp	r2, r3
  5bdc80:	1a000004 	bne	5bdc98 <_ZN16InGameTextLayout19setInGameTextDialogEi+0x108>
  5bdc84:	e28dd054 	add	sp, sp, #84	; 0x54
  5bdc88:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bdc8c:	e59f1040 	ldr	r1, [pc, #64]	; 5bdcd4 <_ZN16InGameTextLayout19setInGameTextDialogEi+0x144>
  5bdc90:	e08f1001 	add	r1, pc, r1
  5bdc94:	eaffffd0 	b	5bdbdc <_ZN16InGameTextLayout19setInGameTextDialogEi+0x4c>
  5bdc98:	ebf6cb63 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bdc9c:	e2850008 	add	r0, r5, #8	; 0x8
  5bdca0:	e3e01000 	mvn	r1, #0	; 0x0
  5bdca4:	eb1b188d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bdca8:	e1500006 	cmp	r0, r6
  5bdcac:	caffffef 	bgt	5bdc70 <_ZN16InGameTextLayout19setInGameTextDialogEi+0xe0>
  5bdcb0:	e1a00005 	mov	r0, r5
  5bdcb4:	e1a01006 	mov	r1, r6
  5bdcb8:	ebf739b0 	bl	38c380 <_Z10CustomFreePvi>
  5bdcbc:	eaffffeb 	b	5bdc70 <_ZN16InGameTextLayout19setInGameTextDialogEi+0xe0>
  5bdcc0:	008c7904 	.word	0x008c7904
  5bdcc4:	00004038 	.word	0x00004038
  5bdcc8:	000047e0 	.word	0x000047e0
  5bdccc:	00793d10 	.word	0x00793d10
  5bdcd0:	000041b8 	.word	0x000041b8
  5bdcd4:	007b6854 	.word	0x007b6854
