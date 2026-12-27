/* _ZN8Teleport6unlockEv
 * Teleport::unlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4714
 * Address: 0x004c7ec0  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4714
 * Status: analysis listing
 */

004c7ec0 <_ZN8Teleport6unlockEv>:
  4c7ec0:	e92d4030 	push	{r4, r5, lr}
  4c7ec4:	e1a04000 	mov	r4, r0
  4c7ec8:	e24dd014 	sub	sp, sp, #20	; 0x14
  4c7ecc:	e1a01004 	mov	r1, r4
  4c7ed0:	e5943000 	ldr	r3, [r4]
  4c7ed4:	e28d0004 	add	r0, sp, #4	; 0x4
  4c7ed8:	e1a0e00f 	mov	lr, pc
  4c7edc:	e593f06c 	ldr	pc, [r3, #108]
  4c7ee0:	eb00e5af 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4c7ee4:	eb00f033 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  4c7ee8:	e5903000 	ldr	r3, [r0]
  4c7eec:	e1a0e00f 	mov	lr, pc
  4c7ef0:	e593f0a4 	ldr	pc, [r3, #164]
  4c7ef4:	ed9d6a02 	flds	s12, [sp, #8]
  4c7ef8:	edd07a01 	flds	s15, [r0, #4]
  4c7efc:	ee767a67 	fsubs	s15, s12, s15
  4c7f00:	edd06a00 	flds	s13, [r0]
  4c7f04:	ed9d6a01 	flds	s12, [sp, #4]
  4c7f08:	ed907a02 	flds	s14, [r0, #8]
  4c7f0c:	ee677aa7 	fmuls	s15, s15, s15
  4c7f10:	ee766a66 	fsubs	s13, s12, s13
  4c7f14:	ee467aa6 	fmacs	s15, s13, s13
  4c7f18:	eddd6a03 	flds	s13, [sp, #12]
  4c7f1c:	ee367ac7 	fsubs	s14, s13, s14
  4c7f20:	ee477a07 	fmacs	s15, s14, s14
  4c7f24:	ed9f7a1c 	flds	s14, [pc, #112]
  4c7f28:	eef47ac7 	fcmpes	s15, s14
  4c7f2c:	eef1fa10 	fmstat
  4c7f30:	da000014 	ble	4c7f88 <_ZN8Teleport6unlockEv+0xc8>
  4c7f34:	e59f2064 	ldr	r2, [pc, #100]	; 4c7fa0 <_ZN8Teleport6unlockEv+0xe0>
  4c7f38:	e1a01004 	mov	r1, r4
  4c7f3c:	e5943008 	ldr	r3, [r4, #8]
  4c7f40:	e79f5002 	ldr	r5, [pc, r2]
  4c7f44:	e3833001 	orr	r3, r3, #1	; 0x1
  4c7f48:	e1a00005 	mov	r0, r5
  4c7f4c:	e5843008 	str	r3, [r4, #8]
  4c7f50:	eb0455ad 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  4c7f54:	e1a00005 	mov	r0, r5
  4c7f58:	e1a01004 	mov	r1, r4
  4c7f5c:	e3a02001 	mov	r2, #1	; 0x1
  4c7f60:	eb04573c 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4c7f64:	ebfb0ae3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4c7f68:	e59000c8 	ldr	r0, [r0, #200]
  4c7f6c:	e3500000 	cmp	r0, #0	; 0x0
  4c7f70:	0a000002 	beq	4c7f80 <_ZN8Teleport6unlockEv+0xc0>
  4c7f74:	e1a01004 	mov	r1, r4
  4c7f78:	e3a02000 	mov	r2, #0	; 0x0
  4c7f7c:	ebfdb27d 	bl	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  4c7f80:	e28dd014 	add	sp, sp, #20	; 0x14
  4c7f84:	e8bd8030 	pop	{r4, r5, pc}
  4c7f88:	e5943000 	ldr	r3, [r4]
  4c7f8c:	e1a00004 	mov	r0, r4
  4c7f90:	e1a0e00f 	mov	lr, pc
  4c7f94:	e593f010 	ldr	pc, [r3, #16]
  4c7f98:	eafffff1 	b	4c7f64 <_ZN8Teleport6unlockEv+0xa4>
  4c7f9c:	4dbebc20 	.word	0x4dbebc20
  4c7fa0:	009c0b64 	.word	0x009c0b64
