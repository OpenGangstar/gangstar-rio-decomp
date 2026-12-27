/* _ZN10SpawnPoint12spawnAtPlaceEi
 * SpawnPoint::spawnAtPlace(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17869
 * Address: 0x004c0afc  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 17869
 * Status: analysis listing
 */

004c0afc <_ZN10SpawnPoint12spawnAtPlaceEi>:
  4c0afc:	e59f3134 	ldr	r3, [pc, #308]	; 4c0c38 <_ZN10SpawnPoint12spawnAtPlaceEi+0x13c>
  4c0b00:	e92d4070 	push	{r4, r5, r6, lr}
  4c0b04:	e1a05000 	mov	r5, r0
  4c0b08:	e24dd010 	sub	sp, sp, #16	; 0x10
  4c0b0c:	e79f0003 	ldr	r0, [pc, r3]
  4c0b10:	eb04729a 	bl	5dd580 <_ZN17GameObjectManager15SpawnGameObjectEi>
  4c0b14:	e2504000 	subs	r4, r0, #0	; 0x0
  4c0b18:	0a00003a 	beq	4c0c08 <_ZN10SpawnPoint12spawnAtPlaceEi+0x10c>
  4c0b1c:	e594204c 	ldr	r2, [r4, #76]
  4c0b20:	e5943000 	ldr	r3, [r4]
  4c0b24:	e5921010 	ldr	r1, [r2, #16]
  4c0b28:	e1a0e00f 	mov	lr, pc
  4c0b2c:	e593f048 	ldr	pc, [r3, #72]
  4c0b30:	e1a00004 	mov	r0, r4
  4c0b34:	e5943000 	ldr	r3, [r4]
  4c0b38:	e1a0e00f 	mov	lr, pc
  4c0b3c:	e593f040 	ldr	pc, [r3, #64]
  4c0b40:	e2851078 	add	r1, r5, #120	; 0x78
  4c0b44:	e1a00004 	mov	r0, r4
  4c0b48:	e5943000 	ldr	r3, [r4]
  4c0b4c:	e1a0e00f 	mov	lr, pc
  4c0b50:	e593f084 	ldr	pc, [r3, #132]
  4c0b54:	e285106c 	add	r1, r5, #108	; 0x6c
  4c0b58:	e5943000 	ldr	r3, [r4]
  4c0b5c:	e1a00004 	mov	r0, r4
  4c0b60:	e1a0e00f 	mov	lr, pc
  4c0b64:	e593f07c 	ldr	pc, [r3, #124]
  4c0b68:	e594502c 	ldr	r5, [r4, #44]
  4c0b6c:	e3550000 	cmp	r5, #0	; 0x0
  4c0b70:	0a000011 	beq	4c0bbc <_ZN10SpawnPoint12spawnAtPlaceEi+0xc0>
  4c0b74:	e28d6004 	add	r6, sp, #4	; 0x4
  4c0b78:	e1a01004 	mov	r1, r4
  4c0b7c:	e1a00006 	mov	r0, r6
  4c0b80:	e5943000 	ldr	r3, [r4]
  4c0b84:	e1a0e00f 	mov	lr, pc
  4c0b88:	e593f06c 	ldr	pc, [r3, #108]
  4c0b8c:	e5943000 	ldr	r3, [r4]
  4c0b90:	e1a00004 	mov	r0, r4
  4c0b94:	e1a0e00f 	mov	lr, pc
  4c0b98:	e593f0bc 	ldr	pc, [r3, #188]
  4c0b9c:	e1a01006 	mov	r1, r6
  4c0ba0:	e1a03000 	mov	r3, r0
  4c0ba4:	edd07a02 	flds	s15, [r0, #8]
  4c0ba8:	ed937a05 	flds	s14, [r3, #20]
  4c0bac:	ee777a67 	fsubs	s15, s14, s15
  4c0bb0:	e1a00005 	mov	r0, r5
  4c0bb4:	ee172a90 	fmrs	r2, s15
  4c0bb8:	ebfc58f4 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  4c0bbc:	e59f3078 	ldr	r3, [pc, #120]	; 4c0c3c <_ZN10SpawnPoint12spawnAtPlaceEi+0x140>
  4c0bc0:	e79f3003 	ldr	r3, [pc, r3]
  4c0bc4:	e283200c 	add	r2, r3, #12	; 0xc
  4c0bc8:	e5931008 	ldr	r1, [r3, #8]
  4c0bcc:	e3510000 	cmp	r1, #0	; 0x0
  4c0bd0:	b3a01000 	movlt	r1, #0	; 0x0
  4c0bd4:	b5831008 	strlt	r1, [r3, #8]
  4c0bd8:	e5945030 	ldr	r5, [r4, #48]
  4c0bdc:	e245500c 	sub	r5, r5, #12	; 0xc
  4c0be0:	e5953008 	ldr	r3, [r5, #8]
  4c0be4:	e3530000 	cmp	r3, #0	; 0x0
  4c0be8:	b3a03000 	movlt	r3, #0	; 0x0
  4c0bec:	b5853008 	strlt	r3, [r5, #8]
  4c0bf0:	b5945030 	ldrlt	r5, [r4, #48]
  4c0bf4:	e242300c 	sub	r3, r2, #12	; 0xc
  4c0bf8:	e5842030 	str	r2, [r4, #48]
  4c0bfc:	b245500c 	sublt	r5, r5, #12	; 0xc
  4c0c00:	e1550003 	cmp	r5, r3
  4c0c04:	1a000002 	bne	4c0c14 <_ZN10SpawnPoint12spawnAtPlaceEi+0x118>
  4c0c08:	e1a00004 	mov	r0, r4
  4c0c0c:	e28dd010 	add	sp, sp, #16	; 0x10
  4c0c10:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c0c14:	e2850008 	add	r0, r5, #8	; 0x8
  4c0c18:	e3e01000 	mvn	r1, #0	; 0x0
  4c0c1c:	eb1f0caf 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c0c20:	e3500000 	cmp	r0, #0	; 0x0
  4c0c24:	cafffff7 	bgt	4c0c08 <_ZN10SpawnPoint12spawnAtPlaceEi+0x10c>
  4c0c28:	e1a00005 	mov	r0, r5
  4c0c2c:	e3a01000 	mov	r1, #0	; 0x0
  4c0c30:	ebfb2dd2 	bl	38c380 <_Z10CustomFreePvi>
  4c0c34:	eafffff3 	b	4c0c08 <_ZN10SpawnPoint12spawnAtPlaceEi+0x10c>
  4c0c38:	009c7f98 	.word	0x009c7f98
  4c0c3c:	009c8a9c 	.word	0x009c8a9c
