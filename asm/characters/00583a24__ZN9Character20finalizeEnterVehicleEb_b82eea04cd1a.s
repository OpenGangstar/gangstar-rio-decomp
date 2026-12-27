/* _ZN9Character20finalizeEnterVehicleEb
 * Character::finalizeEnterVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8182
 * Address: 0x00583a24  Size: 0x1d8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8182
 * Status: analysis listing
 */

00583a24 <_ZN9Character20finalizeEnterVehicleEb>:
  583a24:	e30038b8 	movw	r3, #2232	; 0x8b8
  583a28:	e3a02502 	mov	r2, #8388608	; 0x800000
  583a2c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  583a30:	e1a04000 	mov	r4, r0
  583a34:	e18000d3 	ldrd	r0, [r0, r3]
  583a38:	e3a03000 	mov	r3, #0	; 0x0
  583a3c:	e59f51b0 	ldr	r5, [pc, #432]	; 583bf4 <_ZN9Character20finalizeEnterVehicleEb+0x1d0>
  583a40:	e24dd00c 	sub	sp, sp, #12	; 0xc
  583a44:	e0006002 	and	r6, r0, r2
  583a48:	e0017003 	and	r7, r1, r3
  583a4c:	e3560502 	cmp	r6, #8388608	; 0x800000
  583a50:	e08f5005 	add	r5, pc, r5
  583a54:	0a000051 	beq	583ba0 <_ZN9Character20finalizeEnterVehicleEb+0x17c>
  583a58:	e594c708 	ldr	ip, [r4, #1800]
  583a5c:	e5943884 	ldr	r3, [r4, #2180]
  583a60:	e35c0000 	cmp	ip, #0	; 0x0
  583a64:	ba000043 	blt	583b78 <_ZN9Character20finalizeEnterVehicleEb+0x154>
  583a68:	e59327d0 	ldr	r2, [r3, #2000]
  583a6c:	e15c0002 	cmp	ip, r2
  583a70:	ba00002a 	blt	583b20 <_ZN9Character20finalizeEnterVehicleEb+0xfc>
  583a74:	e35c0000 	cmp	ip, #0	; 0x0
  583a78:	1a00003e 	bne	583b78 <_ZN9Character20finalizeEnterVehicleEb+0x154>
  583a7c:	e58dc004 	str	ip, [sp, #4]
  583a80:	e1a00004 	mov	r0, r4
  583a84:	e59fc16c 	ldr	ip, [pc, #364]	; 583bf8 <_ZN9Character20finalizeEnterVehicleEb+0x1d4>
  583a88:	e3a010b1 	mov	r1, #177	; 0xb1
  583a8c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  583a90:	e3a0307d 	mov	r3, #125	; 0x7d
  583a94:	e795c00c 	ldr	ip, [r5, ip]
  583a98:	e58dc000 	str	ip, [sp]
  583a9c:	ebffcdf7 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  583aa0:	e30058b8 	movw	r5, #2232	; 0x8b8
  583aa4:	e3a01000 	mov	r1, #0	; 0x0
  583aa8:	e1a00004 	mov	r0, r4
  583aac:	e3a06c01 	mov	r6, #256	; 0x100
  583ab0:	ebffc7e6 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  583ab4:	e5941028 	ldr	r1, [r4, #40]
  583ab8:	e184a0d5 	ldrd	sl, [r4, r5]
  583abc:	e3a07000 	mov	r7, #0	; 0x0
  583ac0:	e5943670 	ldr	r3, [r4, #1648]
  583ac4:	e3510000 	cmp	r1, #0	; 0x0
  583ac8:	e18a8006 	orr	r8, sl, r6
  583acc:	e18b9007 	orr	r9, fp, r7
  583ad0:	e3e06000 	mvn	r6, #0	; 0x0
  583ad4:	e3e07004 	mvn	r7, #4	; 0x4
  583ad8:	e3c33002 	bic	r3, r3, #2	; 0x2
  583adc:	e0082006 	and	r2, r8, r6
  583ae0:	e5843670 	str	r3, [r4, #1648]
  583ae4:	e0093007 	and	r3, r9, r7
  583ae8:	e18420f5 	strd	r2, [r4, r5]
  583aec:	0a000003 	beq	583b00 <_ZN9Character20finalizeEnterVehicleEb+0xdc>
  583af0:	e59110f8 	ldr	r1, [r1, #248]
  583af4:	e2011018 	and	r1, r1, #24	; 0x18
  583af8:	e3510018 	cmp	r1, #24	; 0x18
  583afc:	0a000034 	beq	583bd4 <_ZN9Character20finalizeEnterVehicleEb+0x1b0>
  583b00:	e3e07000 	mvn	r7, #0	; 0x0
  583b04:	e3e06102 	mvn	r6, #-2147483648	; 0x80000000
  583b08:	e0031007 	and	r1, r3, r7
  583b0c:	e30038b8 	movw	r3, #2232	; 0x8b8
  583b10:	e0020006 	and	r0, r2, r6
  583b14:	e18400f3 	strd	r0, [r4, r3]
  583b18:	e28dd00c 	add	sp, sp, #12	; 0xc
  583b1c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  583b20:	e59337dc 	ldr	r3, [r3, #2012]
  583b24:	e08c210c 	add	r2, ip, ip, lsl #2
  583b28:	e0833102 	add	r3, r3, r2, lsl #2
  583b2c:	e5d33010 	ldrb	r3, [r3, #16]
  583b30:	e3530000 	cmp	r3, #0	; 0x0
  583b34:	0affffce 	beq	583a74 <_ZN9Character20finalizeEnterVehicleEb+0x50>
  583b38:	e59fc0b8 	ldr	ip, [pc, #184]	; 583bf8 <_ZN9Character20finalizeEnterVehicleEb+0x1d4>
  583b3c:	e3a06000 	mov	r6, #0	; 0x0
  583b40:	e1a03006 	mov	r3, r6
  583b44:	e1a00004 	mov	r0, r4
  583b48:	e3a0104f 	mov	r1, #79	; 0x4f
  583b4c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  583b50:	e795500c 	ldr	r5, [r5, ip]
  583b54:	e88d0060 	stm	sp, {r5, r6}
  583b58:	ebffcdc8 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  583b5c:	e1a03006 	mov	r3, r6
  583b60:	e1a00004 	mov	r0, r4
  583b64:	e3a01059 	mov	r1, #89	; 0x59
  583b68:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  583b6c:	e88d0060 	stm	sp, {r5, r6}
  583b70:	ebffcdc2 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  583b74:	eaffffc9 	b	583aa0 <_ZN9Character20finalizeEnterVehicleEb+0x7c>
  583b78:	e59fc078 	ldr	ip, [pc, #120]	; 583bf8 <_ZN9Character20finalizeEnterVehicleEb+0x1d4>
  583b7c:	e1a00004 	mov	r0, r4
  583b80:	e3a010c7 	mov	r1, #199	; 0xc7
  583b84:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  583b88:	e3a0307d 	mov	r3, #125	; 0x7d
  583b8c:	e3a0e000 	mov	lr, #0	; 0x0
  583b90:	e795c00c 	ldr	ip, [r5, ip]
  583b94:	e88d5000 	stm	sp, {ip, lr}
  583b98:	ebffcdb8 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  583b9c:	eaffffbf 	b	583aa0 <_ZN9Character20finalizeEnterVehicleEb+0x7c>
  583ba0:	e3570000 	cmp	r7, #0	; 0x0
  583ba4:	1affffab 	bne	583a58 <_ZN9Character20finalizeEnterVehicleEb+0x34>
  583ba8:	e5941708 	ldr	r1, [r4, #1800]
  583bac:	e3510000 	cmp	r1, #0	; 0x0
  583bb0:	0a000004 	beq	583bc8 <_ZN9Character20finalizeEnterVehicleEb+0x1a4>
  583bb4:	e1a03007 	mov	r3, r7
  583bb8:	e5940884 	ldr	r0, [r4, #2180]
  583bbc:	e1a02007 	mov	r2, r7
  583bc0:	eb028300 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  583bc4:	eaffffa3 	b	583a58 <_ZN9Character20finalizeEnterVehicleEb+0x34>
  583bc8:	e1a0c001 	mov	ip, r1
  583bcc:	e5943884 	ldr	r3, [r4, #2180]
  583bd0:	eaffffa4 	b	583a68 <_ZN9Character20finalizeEnterVehicleEb+0x44>
  583bd4:	e1d413db 	ldrsb	r1, [r4, #59]
  583bd8:	e5940884 	ldr	r0, [r4, #2180]
  583bdc:	ebf91e87 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  583be0:	e1a00004 	mov	r0, r4
  583be4:	e3a01000 	mov	r1, #0	; 0x0
  583be8:	ebf91f4e 	bl	3cb928 <_ZN11LevelObject19setHighlightVisibleEb>
  583bec:	e18420d5 	ldrd	r2, [r4, r5]
  583bf0:	eaffffc2 	b	583b00 <_ZN9Character20finalizeEnterVehicleEb+0xdc>
  583bf4:	00901a54 	.word	0x00901a54
  583bf8:	00002340 	.word	0x00002340
