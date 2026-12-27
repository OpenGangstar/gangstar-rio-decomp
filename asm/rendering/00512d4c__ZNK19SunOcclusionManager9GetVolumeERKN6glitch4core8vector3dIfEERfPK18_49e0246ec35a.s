/* _ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume
 * SunOcclusionManager::GetVolume(glitch::core::vector3d<float> const&, float&, SunOcclusionVolume const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19412
 * Address: 0x00512d4c  Size: 0x280
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 19412
 * Status: analysis listing
 */

00512d4c <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume>:
  512d4c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  512d50:	e3530000 	cmp	r3, #0	; 0x0
  512d54:	e24dd034 	sub	sp, sp, #52	; 0x34
  512d58:	e58d2004 	str	r2, [sp, #4]
  512d5c:	0a000004 	beq	512d74 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x28>
  512d60:	edd17a00 	flds	s15, [r1]
  512d64:	ed937a01 	flds	s14, [r3, #4]
  512d68:	eef47ac7 	fcmpes	s15, s14
  512d6c:	eef1fa10 	fmstat
  512d70:	aa00007c 	bge	512f68 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x21c>
  512d74:	e3a04000 	mov	r4, #0	; 0x0
  512d78:	e28d8010 	add	r8, sp, #16	; 0x10
  512d7c:	e28d7014 	add	r7, sp, #20	; 0x14
  512d80:	e28d600c 	add	r6, sp, #12	; 0xc
  512d84:	e28d901c 	add	r9, sp, #28	; 0x1c
  512d88:	e28da020 	add	sl, sp, #32	; 0x20
  512d8c:	e28d5018 	add	r5, sp, #24	; 0x18
  512d90:	e28db028 	add	fp, sp, #40	; 0x28
  512d94:	e590c020 	ldr	ip, [r0, #32]
  512d98:	e28d302c 	add	r3, sp, #44	; 0x2c
  512d9c:	e590001c 	ldr	r0, [r0, #28]
  512da0:	eddf4a87 	flds	s9, [pc, #540]
  512da4:	eddf5a87 	flds	s11, [pc, #540]
  512da8:	e58d3000 	str	r3, [sp]
  512dac:	e15c0000 	cmp	ip, r0
  512db0:	0a00004f 	beq	512ef4 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x1a8>
  512db4:	e4903004 	ldr	r3, [r0], #4
  512db8:	edd17a00 	flds	s15, [r1]
  512dbc:	ed937a01 	flds	s14, [r3, #4]
  512dc0:	eef47ac7 	fcmpes	s15, s14
  512dc4:	eef1fa10 	fmstat
  512dc8:	ba000057 	blt	512f2c <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x1e0>
  512dcc:	ed937a04 	flds	s14, [r3, #16]
  512dd0:	eef47ac7 	fcmpes	s15, s14
  512dd4:	eef1fa10 	fmstat
  512dd8:	8a000053 	bhi	512f2c <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x1e0>
  512ddc:	edd16a01 	flds	s13, [r1, #4]
  512de0:	ed937a02 	flds	s14, [r3, #8]
  512de4:	eef46ac7 	fcmpes	s13, s14
  512de8:	eef1fa10 	fmstat
  512dec:	ba000003 	blt	512e00 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0xb4>
  512df0:	ed937a05 	flds	s14, [r3, #20]
  512df4:	eef46ac7 	fcmpes	s13, s14
  512df8:	eef1fa10 	fmstat
  512dfc:	9a00004d 	bls	512f38 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x1ec>
  512e00:	ed916a02 	flds	s12, [r1, #8]
  512e04:	edcd5a03 	fsts	s11, [sp, #12]
  512e08:	ed937a01 	flds	s14, [r3, #4]
  512e0c:	ee377a67 	fsubs	s14, s14, s15
  512e10:	ed8d7a04 	fsts	s14, [sp, #16]
  512e14:	ed935a04 	flds	s10, [r3, #16]
  512e18:	ee777ac5 	fsubs	s15, s15, s10
  512e1c:	eeb47ae7 	fcmpes	s14, s15
  512e20:	edcd7a05 	fsts	s15, [sp, #20]
  512e24:	eef1fa10 	fmstat
  512e28:	51a02008 	movpl	r2, r8
  512e2c:	4eb07a67 	fcpysmi	s14, s15
  512e30:	41a02007 	movmi	r2, r7
  512e34:	eeb57ac0 	fcmpezs	s14
  512e38:	eef1fa10 	fmstat
  512e3c:	d1a02006 	movle	r2, r6
  512e40:	ed925a00 	flds	s10, [r2]
  512e44:	edcd5a06 	fsts	s11, [sp, #24]
  512e48:	edd37a02 	flds	s15, [r3, #8]
  512e4c:	ee777ae6 	fsubs	s15, s15, s13
  512e50:	edcd7a07 	fsts	s15, [sp, #28]
  512e54:	ed937a05 	flds	s14, [r3, #20]
  512e58:	ee766ac7 	fsubs	s13, s13, s14
  512e5c:	eef47ae6 	fcmpes	s15, s13
  512e60:	edcd6a08 	fsts	s13, [sp, #32]
  512e64:	eef1fa10 	fmstat
  512e68:	4ef07a66 	fcpysmi	s15, s13
  512e6c:	41a0200a 	movmi	r2, sl
  512e70:	51a02009 	movpl	r2, r9
  512e74:	eef57ac0 	fcmpezs	s15
  512e78:	eef1fa10 	fmstat
  512e7c:	d1a02005 	movle	r2, r5
  512e80:	edd26a00 	flds	s13, [r2]
  512e84:	edcd5a09 	fsts	s11, [sp, #36]
  512e88:	edd37a03 	flds	s15, [r3, #12]
  512e8c:	ee777ac6 	fsubs	s15, s15, s12
  512e90:	edcd7a0a 	fsts	s15, [sp, #40]
  512e94:	ed937a06 	flds	s14, [r3, #24]
  512e98:	ee367a47 	fsubs	s14, s12, s14
  512e9c:	eef47ac7 	fcmpes	s15, s14
  512ea0:	ed8d7a0b 	fsts	s14, [sp, #44]
  512ea4:	eef1fa10 	fmstat
  512ea8:	4ef07a47 	fcpysmi	s15, s14
  512eac:	459d2000 	ldrmi	r2, [sp]
  512eb0:	51a0200b 	movpl	r2, fp
  512eb4:	eef57ac0 	fcmpezs	s15
  512eb8:	ee667aa6 	fmuls	s15, s13, s13
  512ebc:	eef1fa10 	fmstat
  512ec0:	d28d2024 	addle	r2, sp, #36	; 0x24
  512ec4:	e3540000 	cmp	r4, #0	; 0x0
  512ec8:	ed927a00 	flds	s14, [r2]
  512ecc:	ee457a05 	fmacs	s15, s10, s10
  512ed0:	ee477a07 	fmacs	s15, s14, s14
  512ed4:	0a000002 	beq	512ee4 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x198>
  512ed8:	eef44ae7 	fcmpes	s9, s15
  512edc:	eef1fa10 	fmstat
  512ee0:	daffffb1 	ble	512dac <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x60>
  512ee4:	e15c0000 	cmp	ip, r0
  512ee8:	e1a04003 	mov	r4, r3
  512eec:	eef04a67 	fcpys	s9, s15
  512ef0:	1affffaf 	bne	512db4 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x68>
  512ef4:	eeb76ae4 	fcvtds	d6, s9
  512ef8:	eeb17bc6 	fsqrtd	d7, d6
  512efc:	eeb47b47 	fcmpd	d7, d7
  512f00:	eef1fa10 	fmstat
  512f04:	0a000002 	beq	512f14 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x1c8>
  512f08:	ec510b16 	vmov	r0, r1, d6
  512f0c:	ebf97675 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  512f10:	ec410b17 	vmov	d7, r0, r1
  512f14:	eeb77bc7 	fcvtsd	s14, d7
  512f18:	e59d3004 	ldr	r3, [sp, #4]
  512f1c:	e1a00004 	mov	r0, r4
  512f20:	ed837a00 	fsts	s14, [r3]
  512f24:	e28dd034 	add	sp, sp, #52	; 0x34
  512f28:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  512f2c:	edd16a01 	flds	s13, [r1, #4]
  512f30:	ed916a02 	flds	s12, [r1, #8]
  512f34:	eaffffb2 	b	512e04 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0xb8>
  512f38:	ed916a02 	flds	s12, [r1, #8]
  512f3c:	ed937a03 	flds	s14, [r3, #12]
  512f40:	eeb46ac7 	fcmpes	s12, s14
  512f44:	eef1fa10 	fmstat
  512f48:	baffffad 	blt	512e04 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0xb8>
  512f4c:	ed937a06 	flds	s14, [r3, #24]
  512f50:	eeb46ac7 	fcmpes	s12, s14
  512f54:	eef1fa10 	fmstat
  512f58:	8affffa9 	bhi	512e04 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0xb8>
  512f5c:	e1a04003 	mov	r4, r3
  512f60:	eddf4a18 	flds	s9, [pc, #96]
  512f64:	eaffffe2 	b	512ef4 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x1a8>
  512f68:	ed937a04 	flds	s14, [r3, #16]
  512f6c:	eef47ac7 	fcmpes	s15, s14
  512f70:	eef1fa10 	fmstat
  512f74:	8affff7e 	bhi	512d74 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x28>
  512f78:	edd17a01 	flds	s15, [r1, #4]
  512f7c:	ed937a02 	flds	s14, [r3, #8]
  512f80:	eef47ac7 	fcmpes	s15, s14
  512f84:	eef1fa10 	fmstat
  512f88:	baffff79 	blt	512d74 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x28>
  512f8c:	ed937a05 	flds	s14, [r3, #20]
  512f90:	eef47ac7 	fcmpes	s15, s14
  512f94:	eef1fa10 	fmstat
  512f98:	8affff75 	bhi	512d74 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x28>
  512f9c:	edd17a02 	flds	s15, [r1, #8]
  512fa0:	ed937a03 	flds	s14, [r3, #12]
  512fa4:	eef47ac7 	fcmpes	s15, s14
  512fa8:	eef1fa10 	fmstat
  512fac:	baffff70 	blt	512d74 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x28>
  512fb0:	ed937a06 	flds	s14, [r3, #24]
  512fb4:	eef47ac7 	fcmpes	s15, s14
  512fb8:	eef1fa10 	fmstat
  512fbc:	8affff6c 	bhi	512d74 <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x28>
  512fc0:	eaffffe5 	b	512f5c <_ZNK19SunOcclusionManager9GetVolumeERKN6glitch4core8vector3dIfEERfPK18SunOcclusionVolume+0x210>
  512fc4:	501502f9 	.word	0x501502f9
  512fc8:	00000000 	.word	0x00000000
