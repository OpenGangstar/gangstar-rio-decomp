/* _ZN9Character9OnDespawnEv
 * Character::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5412
 * Address: 0x00573c44  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 5412
 * Status: analysis listing
 */

00573c44 <_ZN9Character9OnDespawnEv>:
  573c44:	e92d4070 	push	{r4, r5, r6, lr}
  573c48:	e1a04000 	mov	r4, r0
  573c4c:	ebf95e3e 	bl	3cb54c <_ZN11LevelObject9OnDespawnEv>
  573c50:	e594002c 	ldr	r0, [r4, #44]
  573c54:	e3500000 	cmp	r0, #0	; 0x0
  573c58:	0a000000 	beq	573c60 <_ZN9Character9OnDespawnEv+0x1c>
  573c5c:	ebf98e76 	bl	3d763c <_ZN16PhysicAttributes15ResetPhysicInfoEv>
  573c60:	e5943000 	ldr	r3, [r4]
  573c64:	e1a00004 	mov	r0, r4
  573c68:	e1a0e00f 	mov	lr, pc
  573c6c:	e593f140 	ldr	pc, [r3, #320]
  573c70:	e3500000 	cmp	r0, #0	; 0x0
  573c74:	0a00000a 	beq	573ca4 <_ZN9Character9OnDespawnEv+0x60>
  573c78:	e5943000 	ldr	r3, [r4]
  573c7c:	e1a00004 	mov	r0, r4
  573c80:	e1a0e00f 	mov	lr, pc
  573c84:	e593f140 	ldr	pc, [r3, #320]
  573c88:	e59037d0 	ldr	r3, [r0, #2000]
  573c8c:	e3530000 	cmp	r3, #0	; 0x0
  573c90:	d3a03000 	movle	r3, #0	; 0x0
  573c94:	c59037dc 	ldrgt	r3, [r0, #2012]
  573c98:	c5933000 	ldrgt	r3, [r3]
  573c9c:	e1540003 	cmp	r4, r3
  573ca0:	0a000014 	beq	573cf8 <_ZN9Character9OnDespawnEv+0xb4>
  573ca4:	e3a01000 	mov	r1, #0	; 0x0
  573ca8:	e1a00004 	mov	r0, r4
  573cac:	e5943000 	ldr	r3, [r4]
  573cb0:	e1a0e00f 	mov	lr, pc
  573cb4:	e593f13c 	ldr	pc, [r3, #316]
  573cb8:	e5942008 	ldr	r2, [r4, #8]
  573cbc:	e5943000 	ldr	r3, [r4]
  573cc0:	e1a00004 	mov	r0, r4
  573cc4:	e3c22002 	bic	r2, r2, #2	; 0x2
  573cc8:	e5842008 	str	r2, [r4, #8]
  573ccc:	e1a0e00f 	mov	lr, pc
  573cd0:	e593f0cc 	ldr	pc, [r3, #204]
  573cd4:	e1a00004 	mov	r0, r4
  573cd8:	ebf95f35 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  573cdc:	e3500000 	cmp	r0, #0	; 0x0
  573ce0:	08bd8070 	popeq	{r4, r5, r6, pc}
  573ce4:	e1a00004 	mov	r0, r4
  573ce8:	e5943000 	ldr	r3, [r4]
  573cec:	e1a0e00f 	mov	lr, pc
  573cf0:	e593f008 	ldr	pc, [r3, #8]
  573cf4:	e8bd8070 	pop	{r4, r5, r6, pc}
  573cf8:	e5943000 	ldr	r3, [r4]
  573cfc:	e1a00004 	mov	r0, r4
  573d00:	e1a0e00f 	mov	lr, pc
  573d04:	e593f140 	ldr	pc, [r3, #320]
  573d08:	e59037d0 	ldr	r3, [r0, #2000]
  573d0c:	e1a05000 	mov	r5, r0
  573d10:	e3530000 	cmp	r3, #0	; 0x0
  573d14:	daffffe2 	ble	573ca4 <_ZN9Character9OnDespawnEv+0x60>
  573d18:	e59037dc 	ldr	r3, [r0, #2012]
  573d1c:	e5932000 	ldr	r2, [r3]
  573d20:	e1d223db 	ldrsb	r2, [r2, #59]
  573d24:	e3720001 	cmn	r2, #1	; 0x1
  573d28:	0a000002 	beq	573d38 <_ZN9Character9OnDespawnEv+0xf4>
  573d2c:	e1d013db 	ldrsb	r1, [r0, #59]
  573d30:	e1510002 	cmp	r1, r2
  573d34:	0a000002 	beq	573d44 <_ZN9Character9OnDespawnEv+0x100>
  573d38:	e3a02000 	mov	r2, #0	; 0x0
  573d3c:	e5832000 	str	r2, [r3]
  573d40:	eaffffd7 	b	573ca4 <_ZN9Character9OnDespawnEv+0x60>
  573d44:	e3e01000 	mvn	r1, #0	; 0x0
  573d48:	ebf95e2c 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  573d4c:	e59537dc 	ldr	r3, [r5, #2012]
  573d50:	eafffff8 	b	573d38 <_ZN9Character9OnDespawnEv+0xf4>
