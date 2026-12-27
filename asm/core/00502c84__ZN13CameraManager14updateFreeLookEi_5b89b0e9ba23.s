/* _ZN13CameraManager14updateFreeLookEi
 * CameraManager::updateFreeLook(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24309
 * Address: 0x00502c84  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 24309
 * Status: analysis listing
 */

00502c84 <_ZN13CameraManager14updateFreeLookEi>:
  502c84:	e92d4030 	push	{r4, r5, lr}
  502c88:	ed2d8b02 	vstmdb	sp!, {d8}
  502c8c:	e590301c 	ldr	r3, [r0, #28]
  502c90:	e5902028 	ldr	r2, [r0, #40]
  502c94:	e24dd034 	sub	sp, sp, #52	; 0x34
  502c98:	e1a04000 	mov	r4, r0
  502c9c:	e1530002 	cmp	r3, r2
  502ca0:	0a000032 	beq	502d70 <_ZN13CameraManager14updateFreeLookEi+0xec>
  502ca4:	e590202c 	ldr	r2, [r0, #44]
  502ca8:	e1530002 	cmp	r3, r2
  502cac:	0a00002f 	beq	502d70 <_ZN13CameraManager14updateFreeLookEi+0xec>
  502cb0:	ebfa1f90 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  502cb4:	e59030bc 	ldr	r3, [r0, #188]
  502cb8:	e5d3306a 	ldrb	r3, [r3, #106]
  502cbc:	e3530000 	cmp	r3, #0	; 0x0
  502cc0:	0a00002d 	beq	502d7c <_ZN13CameraManager14updateFreeLookEi+0xf8>
  502cc4:	e594301c 	ldr	r3, [r4, #28]
  502cc8:	e28d0018 	add	r0, sp, #24	; 0x18
  502ccc:	e28d5024 	add	r5, sp, #36	; 0x24
  502cd0:	ed9f8a2d 	flds	s16, [pc, #180]
  502cd4:	e1a01003 	mov	r1, r3
  502cd8:	e5933000 	ldr	r3, [r3]
  502cdc:	e1a0e00f 	mov	lr, pc
  502ce0:	e593f00c 	ldr	pc, [r3, #12]
  502ce4:	e594301c 	ldr	r3, [r4, #28]
  502ce8:	e1a00003 	mov	r0, r3
  502cec:	e5933000 	ldr	r3, [r3]
  502cf0:	e1a0e00f 	mov	lr, pc
  502cf4:	e593f008 	ldr	pc, [r3, #8]
  502cf8:	ed9d7a06 	flds	s14, [sp, #24]
  502cfc:	eddd7a07 	flds	s15, [sp, #28]
  502d00:	ed8d7a09 	fsts	s14, [sp, #36]
  502d04:	edcd7a0a 	fsts	s15, [sp, #40]
  502d08:	eddd6a08 	flds	s13, [sp, #32]
  502d0c:	edcd6a0b 	fsts	s13, [sp, #44]
  502d10:	e1a03000 	mov	r3, r0
  502d14:	edd36a00 	flds	s13, [r3]
  502d18:	ee377a66 	fsubs	s14, s14, s13
  502d1c:	e1a00005 	mov	r0, r5
  502d20:	ed8d7a09 	fsts	s14, [sp, #36]
  502d24:	ed937a01 	flds	s14, [r3, #4]
  502d28:	ee777ac7 	fsubs	s15, s15, s14
  502d2c:	ed8d8a0b 	fsts	s16, [sp, #44]
  502d30:	edcd7a0a 	fsts	s15, [sp, #40]
  502d34:	ebfbc6a7 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  502d38:	e3083000 	movw	r3, #32768	; 0x8000
  502d3c:	e3a02000 	mov	r2, #0	; 0x0
  502d40:	e34c3056 	movt	r3, #49238	; 0xc056
  502d44:	e1a00005 	mov	r0, r5
  502d48:	e28d100c 	add	r1, sp, #12	; 0xc
  502d4c:	ed8d8a05 	fsts	s16, [sp, #20]
  502d50:	e58d1000 	str	r1, [sp]
  502d54:	ed8d8a03 	fsts	s16, [sp, #12]
  502d58:	ed8d8a04 	fsts	s16, [sp, #16]
  502d5c:	eb0047bf 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  502d60:	e1a00005 	mov	r0, r5
  502d64:	ebfbc69b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  502d68:	e3a03000 	mov	r3, #0	; 0x0
  502d6c:	e5c43034 	strb	r3, [r4, #52]
  502d70:	e28dd034 	add	sp, sp, #52	; 0x34
  502d74:	ecbd8b02 	vldmia	sp!, {d8}
  502d78:	e8bd8030 	pop	{r4, r5, pc}
  502d7c:	e5d43034 	ldrb	r3, [r4, #52]
  502d80:	e3530000 	cmp	r3, #0	; 0x0
  502d84:	0afffff9 	beq	502d70 <_ZN13CameraManager14updateFreeLookEi+0xec>
  502d88:	eaffffcd 	b	502cc4 <_ZN13CameraManager14updateFreeLookEi+0x40>
  502d8c:	00000000 	.word	0x00000000
