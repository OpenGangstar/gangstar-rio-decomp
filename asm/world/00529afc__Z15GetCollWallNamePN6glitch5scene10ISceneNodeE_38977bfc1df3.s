/* _Z15GetCollWallNamePN6glitch5scene10ISceneNodeE
 * GetCollWallName(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24260
 * Address: 0x00529afc  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetCollWallName
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24260
 * Status: analysis listing
 */

00529afc <_Z15GetCollWallNamePN6glitch5scene10ISceneNodeE>:
  529afc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  529b00:	e3065164 	movw	r5, #24932	; 0x6164
  529b04:	e24dd014 	sub	sp, sp, #20	; 0x14
  529b08:	e1a06000 	mov	r6, r0
  529b0c:	e1a04001 	mov	r4, r1
  529b10:	e3465d65 	movt	r5, #28005	; 0x6d65
  529b14:	ea000000 	b	529b1c <_Z15GetCollWallNamePN6glitch5scene10ISceneNodeE+0x20>
  529b18:	e59440d8 	ldr	r4, [r4, #216]
  529b1c:	e5943000 	ldr	r3, [r4]
  529b20:	e1a00004 	mov	r0, r4
  529b24:	e1a0e00f 	mov	lr, pc
  529b28:	e593f0c4 	ldr	pc, [r3, #196]
  529b2c:	e1500005 	cmp	r0, r5
  529b30:	0afffff8 	beq	529b18 <_Z15GetCollWallNamePN6glitch5scene10ISceneNodeE+0x1c>
  529b34:	e59f20d4 	ldr	r2, [pc, #212]	; 529c10 <_Z15GetCollWallNamePN6glitch5scene10ISceneNodeE+0x114>
  529b38:	e1a0300d 	mov	r3, sp
  529b3c:	e08f2002 	add	r2, pc, r2
  529b40:	e8920007 	ldm	r2, {r0, r1, r2}
  529b44:	e8830007 	stm	r3, {r0, r1, r2}
  529b48:	e1a00004 	mov	r0, r4
  529b4c:	e5943000 	ldr	r3, [r4]
  529b50:	e1a0e00f 	mov	lr, pc
  529b54:	e593f068 	ldr	pc, [r3, #104]
  529b58:	e28d200c 	add	r2, sp, #12	; 0xc
  529b5c:	e1a05000 	mov	r5, r0
  529b60:	e1a00006 	mov	r0, r6
  529b64:	e1a01005 	mov	r1, r5
  529b68:	eb1d136b 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  529b6c:	e59d7000 	ldr	r7, [sp]
  529b70:	e1a00005 	mov	r0, r5
  529b74:	e1a01007 	mov	r1, r7
  529b78:	ebf91ddf 	bl	3712fc <strstr@plt>
  529b7c:	e1a04000 	mov	r4, r0
  529b80:	e1a00007 	mov	r0, r7
  529b84:	ebf91a76 	bl	370564 <strlen@plt>
  529b88:	e3540000 	cmp	r4, #0	; 0x0
  529b8c:	e1a07000 	mov	r7, r0
  529b90:	1a000016 	bne	529bf0 <_Z15GetCollWallNamePN6glitch5scene10ISceneNodeE+0xf4>
  529b94:	e59d7004 	ldr	r7, [sp, #4]
  529b98:	e1a00005 	mov	r0, r5
  529b9c:	e1a01007 	mov	r1, r7
  529ba0:	ebf91dd5 	bl	3712fc <strstr@plt>
  529ba4:	e1a04000 	mov	r4, r0
  529ba8:	e1a00007 	mov	r0, r7
  529bac:	ebf91a6c 	bl	370564 <strlen@plt>
  529bb0:	e3540000 	cmp	r4, #0	; 0x0
  529bb4:	e1a07000 	mov	r7, r0
  529bb8:	1a00000c 	bne	529bf0 <_Z15GetCollWallNamePN6glitch5scene10ISceneNodeE+0xf4>
  529bbc:	e59d7008 	ldr	r7, [sp, #8]
  529bc0:	e1a00005 	mov	r0, r5
  529bc4:	e1a01007 	mov	r1, r7
  529bc8:	ebf91dcb 	bl	3712fc <strstr@plt>
  529bcc:	e1a04000 	mov	r4, r0
  529bd0:	e1a00007 	mov	r0, r7
  529bd4:	ebf91a62 	bl	370564 <strlen@plt>
  529bd8:	e3540000 	cmp	r4, #0	; 0x0
  529bdc:	e1a07000 	mov	r7, r0
  529be0:	1a000002 	bne	529bf0 <_Z15GetCollWallNamePN6glitch5scene10ISceneNodeE+0xf4>
  529be4:	e1a00006 	mov	r0, r6
  529be8:	e28dd014 	add	sp, sp, #20	; 0x14
  529bec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  529bf0:	e1a01005 	mov	r1, r5
  529bf4:	e1a00006 	mov	r0, r6
  529bf8:	e0652004 	rsb	r2, r5, r4
  529bfc:	eb1d1861 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  529c00:	e1a00006 	mov	r0, r6
  529c04:	e0841007 	add	r1, r4, r7
  529c08:	eb1d156c 	bl	c6f1c0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37084>
  529c0c:	eafffff4 	b	529be4 <_Z15GetCollWallNamePN6glitch5scene10ISceneNodeE+0xe8>
  529c10:	008ffc8c 	.word	0x008ffc8c
