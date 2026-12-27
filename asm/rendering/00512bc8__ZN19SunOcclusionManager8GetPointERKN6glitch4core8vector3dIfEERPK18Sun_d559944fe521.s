/* _ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib
 * SunOcclusionManager::GetPoint(glitch::core::vector3d<float> const&, SunOcclusionVolume const*&, float&, bool, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28636
 * Address: 0x00512bc8  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 28636
 * Status: analysis listing
 */

00512bc8 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib>:
  512bc8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  512bcc:	ed2d8b02 	vstmdb	sp!, {d8}
  512bd0:	e59da02c 	ldr	sl, [sp, #44]
  512bd4:	e1a04000 	mov	r4, r0
  512bd8:	e1a06003 	mov	r6, r3
  512bdc:	e37a0001 	cmn	sl, #1	; 0x1
  512be0:	e1a07001 	mov	r7, r1
  512be4:	e1a05002 	mov	r5, r2
  512be8:	e5dd3028 	ldrb	r3, [sp, #40]
  512bec:	0590a00c 	ldreq	sl, [r0, #12]
  512bf0:	e5920000 	ldr	r0, [r2]
  512bf4:	e5dd8030 	ldrb	r8, [sp, #48]
  512bf8:	e3500000 	cmp	r0, #0	; 0x0
  512bfc:	0a000028 	beq	512ca4 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0xdc>
  512c00:	e3530000 	cmp	r3, #0	; 0x0
  512c04:	1a000026 	bne	512ca4 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0xdc>
  512c08:	ed947a01 	flds	s14, [r4, #4]
  512c0c:	eddf6a46 	flds	s13, [pc, #280]
  512c10:	ee776a66 	fsubs	s13, s14, s13
  512c14:	edd67a00 	flds	s15, [r6]
  512c18:	ed948a00 	flds	s16, [r4]
  512c1c:	eef47ac7 	fcmpes	s15, s14
  512c20:	eef1fa10 	fmstat
  512c24:	eef47ae6 	fcmpes	s15, s13
  512c28:	b3a03000 	movlt	r3, #0	; 0x0
  512c2c:	a3a03001 	movge	r3, #1	; 0x1
  512c30:	eef1fa10 	fmstat
  512c34:	d3a02000 	movle	r2, #0	; 0x0
  512c38:	c2232001 	eorgt	r2, r3, #1	; 0x1
  512c3c:	e3500000 	cmp	r0, #0	; 0x0
  512c40:	0a000014 	beq	512c98 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0xd0>
  512c44:	e3530000 	cmp	r3, #0	; 0x0
  512c48:	1a000012 	bne	512c98 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0xd0>
  512c4c:	e3520000 	cmp	r2, #0	; 0x0
  512c50:	1a00001a 	bne	512cc0 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0xf8>
  512c54:	e1a03008 	mov	r3, r8
  512c58:	e1a0200a 	mov	r2, sl
  512c5c:	e1a01007 	mov	r1, r7
  512c60:	eb0002fb 	bl	513854 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib>
  512c64:	e5943014 	ldr	r3, [r4, #20]
  512c68:	e3530000 	cmp	r3, #0	; 0x0
  512c6c:	ee080a10 	fmsr	s16, r0
  512c70:	da000008 	ble	512c98 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0xd0>
  512c74:	e5950000 	ldr	r0, [r5]
  512c78:	e1a01007 	mov	r1, r7
  512c7c:	e1a03008 	mov	r3, r8
  512c80:	e5942010 	ldr	r2, [r4, #16]
  512c84:	eb0002f2 	bl	513854 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib>
  512c88:	edd47a06 	flds	s15, [r4, #24]
  512c8c:	ee060a90 	fmsr	s13, r0
  512c90:	ee367ac8 	fsubs	s14, s13, s16
  512c94:	ee078a27 	fmacs	s16, s14, s15
  512c98:	ee180a10 	fmrs	r0, s16
  512c9c:	ecbd8b02 	vldmia	sp!, {d8}
  512ca0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  512ca4:	e1a03000 	mov	r3, r0
  512ca8:	e1a01007 	mov	r1, r7
  512cac:	e1a00004 	mov	r0, r4
  512cb0:	e1a02006 	mov	r2, r6
  512cb4:	eb000024 	bl	512d4c <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume>
  512cb8:	e5850000 	str	r0, [r5]
  512cbc:	eaffffd1 	b	512c08 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0x40>
  512cc0:	e1a03008 	mov	r3, r8
  512cc4:	e1a0200a 	mov	r2, sl
  512cc8:	e1a01007 	mov	r1, r7
  512ccc:	eb0002e0 	bl	513854 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib>
  512cd0:	e5943014 	ldr	r3, [r4, #20]
  512cd4:	e3530000 	cmp	r3, #0	; 0x0
  512cd8:	ee080a10 	fmsr	s16, r0
  512cdc:	da000008 	ble	512d04 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0x13c>
  512ce0:	e5950000 	ldr	r0, [r5]
  512ce4:	e1a01007 	mov	r1, r7
  512ce8:	e1a03008 	mov	r3, r8
  512cec:	e5942010 	ldr	r2, [r4, #16]
  512cf0:	eb0002d7 	bl	513854 <_ZNK18SunOcclusionVolume14GetLinearPointERKN6glitch4core8vector3dIfEEib>
  512cf4:	edd47a06 	flds	s15, [r4, #24]
  512cf8:	ee060a90 	fmsr	s13, r0
  512cfc:	ee367ac8 	fsubs	s14, s13, s16
  512d00:	ee078a27 	fmacs	s16, s14, s15
  512d04:	eddf7a08 	flds	s15, [pc, #32]
  512d08:	ed947a01 	flds	s14, [r4, #4]
  512d0c:	ee377a67 	fsubs	s14, s14, s15
  512d10:	ed966a00 	flds	s12, [r6]
  512d14:	edd46a00 	flds	s13, [r4]
  512d18:	ee367a47 	fsubs	s14, s12, s14
  512d1c:	ee877a27 	fdivs	s14, s14, s15
  512d20:	ee767ac8 	fsubs	s15, s13, s16
  512d24:	ee078a27 	fmacs	s16, s14, s15
  512d28:	eaffffda 	b	512c98 <_ZN19SunOcclusionManager8GetPointERKN6glitch4core8vector3dIfEERPK18SunOcclusionVolumeRfbib+0xd0>
  512d2c:	42c80000 	.word	0x42c80000
