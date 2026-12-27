/* _ZN8SpawnMgr21spawnAlliedZombiesForEP9Character
 * SpawnMgr::spawnAlliedZombiesFor(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22411
 * Address: 0x004c5acc  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22411
 * Status: analysis listing
 */

004c5acc <_ZN8SpawnMgr21spawnAlliedZombiesForEP9Character>:
  4c5acc:	e92d4070 	push	{r4, r5, r6, lr}
  4c5ad0:	ed2d8b02 	vstmdb	sp!, {d8}
  4c5ad4:	e1a04001 	mov	r4, r1
  4c5ad8:	ed9f8a56 	flds	s16, [pc, #344]
  4c5adc:	e24dd058 	sub	sp, sp, #88	; 0x58
  4c5ae0:	e1a06000 	mov	r6, r0
  4c5ae4:	e5913000 	ldr	r3, [r1]
  4c5ae8:	e28d0040 	add	r0, sp, #64	; 0x40
  4c5aec:	e1a0e00f 	mov	lr, pc
  4c5af0:	e593f06c 	ldr	pc, [r3, #108]
  4c5af4:	e28d0034 	add	r0, sp, #52	; 0x34
  4c5af8:	e1a01004 	mov	r1, r4
  4c5afc:	e5943000 	ldr	r3, [r4]
  4c5b00:	e1a0e00f 	mov	lr, pc
  4c5b04:	e593f078 	ldr	pc, [r3, #120]
  4c5b08:	ed9d6a0d 	flds	s12, [sp, #52]
  4c5b0c:	eddd6a10 	flds	s13, [sp, #64]
  4c5b10:	ee466a08 	fmacs	s13, s12, s16
  4c5b14:	ed9d7a11 	flds	s14, [sp, #68]
  4c5b18:	ed9d6a0e 	flds	s12, [sp, #56]
  4c5b1c:	eddd7a12 	flds	s15, [sp, #72]
  4c5b20:	e28d504c 	add	r5, sp, #76	; 0x4c
  4c5b24:	e1a02005 	mov	r2, r5
  4c5b28:	e1a00006 	mov	r0, r6
  4c5b2c:	e1a01004 	mov	r1, r4
  4c5b30:	e3e03000 	mvn	r3, #0	; 0x0
  4c5b34:	ee067a08 	fmacs	s14, s12, s16
  4c5b38:	edcd6a13 	fsts	s13, [sp, #76]
  4c5b3c:	eddd6a0f 	flds	s13, [sp, #60]
  4c5b40:	ee467a88 	fmacs	s15, s13, s16
  4c5b44:	ed8d7a14 	fsts	s14, [sp, #80]
  4c5b48:	edcd7a15 	fsts	s15, [sp, #84]
  4c5b4c:	ebffff30 	bl	4c5814 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi>
  4c5b50:	e28d0028 	add	r0, sp, #40	; 0x28
  4c5b54:	e1a01004 	mov	r1, r4
  4c5b58:	e5943000 	ldr	r3, [r4]
  4c5b5c:	e1a0e00f 	mov	lr, pc
  4c5b60:	e593f06c 	ldr	pc, [r3, #108]
  4c5b64:	e28d001c 	add	r0, sp, #28	; 0x1c
  4c5b68:	e1a01004 	mov	r1, r4
  4c5b6c:	e5943000 	ldr	r3, [r4]
  4c5b70:	e1a0e00f 	mov	lr, pc
  4c5b74:	e593f074 	ldr	pc, [r3, #116]
  4c5b78:	ed9d6a07 	flds	s12, [sp, #28]
  4c5b7c:	eddd6a0a 	flds	s13, [sp, #40]
  4c5b80:	ee466a08 	fmacs	s13, s12, s16
  4c5b84:	eddd7a0b 	flds	s15, [sp, #44]
  4c5b88:	ed9d6a09 	flds	s12, [sp, #36]
  4c5b8c:	ed9d7a0c 	flds	s14, [sp, #48]
  4c5b90:	e1a02005 	mov	r2, r5
  4c5b94:	e1a00006 	mov	r0, r6
  4c5b98:	e1a01004 	mov	r1, r4
  4c5b9c:	e3e03000 	mvn	r3, #0	; 0x0
  4c5ba0:	ee067a08 	fmacs	s14, s12, s16
  4c5ba4:	edcd6a13 	fsts	s13, [sp, #76]
  4c5ba8:	eddd6a08 	flds	s13, [sp, #32]
  4c5bac:	ee467a88 	fmacs	s15, s13, s16
  4c5bb0:	ed8d7a15 	fsts	s14, [sp, #84]
  4c5bb4:	edcd7a14 	fsts	s15, [sp, #80]
  4c5bb8:	ebffff15 	bl	4c5814 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi>
  4c5bbc:	e28d0010 	add	r0, sp, #16	; 0x10
  4c5bc0:	e1a01004 	mov	r1, r4
  4c5bc4:	e5943000 	ldr	r3, [r4]
  4c5bc8:	e1a0e00f 	mov	lr, pc
  4c5bcc:	e593f06c 	ldr	pc, [r3, #108]
  4c5bd0:	e28d0004 	add	r0, sp, #4	; 0x4
  4c5bd4:	e1a01004 	mov	r1, r4
  4c5bd8:	e5943000 	ldr	r3, [r4]
  4c5bdc:	e1a0e00f 	mov	lr, pc
  4c5be0:	e593f074 	ldr	pc, [r3, #116]
  4c5be4:	eddf6a14 	flds	s13, [pc, #80]
  4c5be8:	eddd5a01 	flds	s11, [sp, #4]
  4c5bec:	ed9d6a04 	flds	s12, [sp, #16]
  4c5bf0:	ee056aa6 	fmacs	s12, s11, s13
  4c5bf4:	eddd7a05 	flds	s15, [sp, #20]
  4c5bf8:	ed9d7a06 	flds	s14, [sp, #24]
  4c5bfc:	eddd5a03 	flds	s11, [sp, #12]
  4c5c00:	e1a00006 	mov	r0, r6
  4c5c04:	e1a01004 	mov	r1, r4
  4c5c08:	e1a02005 	mov	r2, r5
  4c5c0c:	e3e03000 	mvn	r3, #0	; 0x0
  4c5c10:	ee057aa6 	fmacs	s14, s11, s13
  4c5c14:	ed8d6a13 	fsts	s12, [sp, #76]
  4c5c18:	ed9d6a02 	flds	s12, [sp, #8]
  4c5c1c:	ee467a26 	fmacs	s15, s12, s13
  4c5c20:	ed8d7a15 	fsts	s14, [sp, #84]
  4c5c24:	edcd7a14 	fsts	s15, [sp, #80]
  4c5c28:	ebfffef9 	bl	4c5814 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi>
  4c5c2c:	e28dd058 	add	sp, sp, #88	; 0x58
  4c5c30:	ecbd8b02 	vldmia	sp!, {d8}
  4c5c34:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c5c38:	42f00000 	.word	0x42f00000
  4c5c3c:	c2f00000 	.word	0xc2f00000
