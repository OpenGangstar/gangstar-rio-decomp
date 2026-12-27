/* _ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi
 * PostEffects::PostEffects(glitch::scene::CSceneManager*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35875
 * Address: 0x0050be48  Size: 0x1f0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 35875
 * Status: analysis listing
 */

0050be48 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi>:
  50be48:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50be4c:	e59f71c8 	ldr	r7, [pc, #456]	; 50c01c <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1d4>
  50be50:	e59f31c8 	ldr	r3, [pc, #456]	; 50c020 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1d8>
  50be54:	e24dd044 	sub	sp, sp, #68	; 0x44
  50be58:	e08f7007 	add	r7, pc, r7
  50be5c:	e1a05000 	mov	r5, r0
  50be60:	e5801004 	str	r1, [r0, #4]
  50be64:	e3a06000 	mov	r6, #0	; 0x0
  50be68:	e7973003 	ldr	r3, [r7, r3]
  50be6c:	e28d4020 	add	r4, sp, #32	; 0x20
  50be70:	e59f11ac 	ldr	r1, [pc, #428]	; 50c024 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1dc>
  50be74:	e28d800c 	add	r8, sp, #12	; 0xc
  50be78:	e5802008 	str	r2, [r0, #8]
  50be7c:	e2833008 	add	r3, r3, #8	; 0x8
  50be80:	e08f1001 	add	r1, pc, r1
  50be84:	e5853000 	str	r3, [r5]
  50be88:	e1a02006 	mov	r2, r6
  50be8c:	e1a00004 	mov	r0, r4
  50be90:	e585600c 	str	r6, [r5, #12]
  50be94:	e28da038 	add	sl, sp, #56	; 0x38
  50be98:	eb0a9469 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  50be9c:	e1a00004 	mov	r0, r4
  50bea0:	eb0a95ad 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  50bea4:	e59f117c 	ldr	r1, [pc, #380]	; 50c028 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1e0>
  50bea8:	e1a02006 	mov	r2, r6
  50beac:	e1a00008 	mov	r0, r8
  50beb0:	e08f1001 	add	r1, pc, r1
  50beb4:	eb0a9462 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  50beb8:	e595c004 	ldr	ip, [r5, #4]
  50bebc:	e59f1168 	ldr	r1, [pc, #360]	; 50c02c <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1e4>
  50bec0:	e3a020e5 	mov	r2, #229	; 0xe5
  50bec4:	e3a03001 	mov	r3, #1	; 0x1
  50bec8:	e3a00038 	mov	r0, #56	; 0x38
  50becc:	e08f1001 	add	r1, pc, r1
  50bed0:	e59c9010 	ldr	r9, [ip, #16]
  50bed4:	ebfa00f4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  50bed8:	e59f3150 	ldr	r3, [pc, #336]	; 50c030 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1e8>
  50bedc:	eddf7a4d 	flds	s15, [pc, #308]
  50bee0:	e1a02009 	mov	r2, r9
  50bee4:	e1a01008 	mov	r1, r8
  50bee8:	e28d9034 	add	r9, sp, #52	; 0x34
  50beec:	e7973003 	ldr	r3, [r7, r3]
  50bef0:	e2833008 	add	r3, r3, #8	; 0x8
  50bef4:	edc07a0a 	fsts	s15, [r0, #40]
  50bef8:	edc07a02 	fsts	s15, [r0, #8]
  50befc:	edc07a03 	fsts	s15, [r0, #12]
  50bf00:	edc07a04 	fsts	s15, [r0, #16]
  50bf04:	edc07a05 	fsts	s15, [r0, #20]
  50bf08:	edc07a06 	fsts	s15, [r0, #24]
  50bf0c:	edc07a07 	fsts	s15, [r0, #28]
  50bf10:	edc07a08 	fsts	s15, [r0, #32]
  50bf14:	edc07a09 	fsts	s15, [r0, #36]
  50bf18:	e8800048 	stm	r0, {r3, r6}
  50bf1c:	e1a04000 	mov	r4, r0
  50bf20:	e580602c 	str	r6, [r0, #44]
  50bf24:	e59f3108 	ldr	r3, [pc, #264]	; 50c034 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1ec>
  50bf28:	e5850010 	str	r0, [r5, #16]
  50bf2c:	e590c000 	ldr	ip, [r0]
  50bf30:	e08f3003 	add	r3, pc, r3
  50bf34:	e1a0000a 	mov	r0, sl
  50bf38:	e59cb000 	ldr	fp, [ip]
  50bf3c:	e28dc03c 	add	ip, sp, #60	; 0x3c
  50bf40:	e58d603c 	str	r6, [sp, #60]
  50bf44:	e58dc000 	str	ip, [sp]
  50bf48:	eb0a9d24 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  50bf4c:	e1a02006 	mov	r2, r6
  50bf50:	e1a0100a 	mov	r1, sl
  50bf54:	e1a03006 	mov	r3, r6
  50bf58:	e1a00009 	mov	r0, r9
  50bf5c:	eb08fded 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  50bf60:	e1a00004 	mov	r0, r4
  50bf64:	e1a01009 	mov	r1, r9
  50bf68:	e12fff3b 	blx	fp
  50bf6c:	e59d4034 	ldr	r4, [sp, #52]
  50bf70:	e1540006 	cmp	r4, r6
  50bf74:	0a00000b 	beq	50bfa8 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x160>
  50bf78:	e5943000 	ldr	r3, [r4]
  50bf7c:	e3530002 	cmp	r3, #2	; 0x2
  50bf80:	0a000021 	beq	50c00c <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1c4>
  50bf84:	e1a00004 	mov	r0, r4
  50bf88:	e3a01001 	mov	r1, #1	; 0x1
  50bf8c:	ebf9eb39 	bl	386c78 <__aeabi_uwrite8+0x648>
  50bf90:	e3500000 	cmp	r0, #0	; 0x0
  50bf94:	1a000003 	bne	50bfa8 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x160>
  50bf98:	e1a00004 	mov	r0, r4
  50bf9c:	eb08fd08 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  50bfa0:	e1a00004 	mov	r0, r4
  50bfa4:	ebfa01ae 	bl	38c664 <_ZdlPv>
  50bfa8:	e59d4038 	ldr	r4, [sp, #56]
  50bfac:	e3540000 	cmp	r4, #0	; 0x0
  50bfb0:	0a000004 	beq	50bfc8 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x180>
  50bfb4:	e1a00004 	mov	r0, r4
  50bfb8:	e3a01001 	mov	r1, #1	; 0x1
  50bfbc:	ebf9eb2d 	bl	386c78 <__aeabi_uwrite8+0x648>
  50bfc0:	e3500000 	cmp	r0, #0	; 0x0
  50bfc4:	0a00000b 	beq	50bff8 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x1b0>
  50bfc8:	e59d303c 	ldr	r3, [sp, #60]
  50bfcc:	e3530000 	cmp	r3, #0	; 0x0
  50bfd0:	0a000003 	beq	50bfe4 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x19c>
  50bfd4:	e5932000 	ldr	r2, [r3]
  50bfd8:	e512000c 	ldr	r0, [r2, #-12]
  50bfdc:	e0830000 	add	r0, r3, r0
  50bfe0:	ebf9f57d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  50bfe4:	e1a00008 	mov	r0, r8
  50bfe8:	eb0a955b 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  50bfec:	e1a00005 	mov	r0, r5
  50bff0:	e28dd044 	add	sp, sp, #68	; 0x44
  50bff4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50bff8:	e1a00004 	mov	r0, r4
  50bffc:	eb090749 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  50c000:	e1a00004 	mov	r0, r4
  50c004:	ebfa0196 	bl	38c664 <_ZdlPv>
  50c008:	eaffffee 	b	50bfc8 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x180>
  50c00c:	e1a00004 	mov	r0, r4
  50c010:	eb090376 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  50c014:	eaffffda 	b	50bf84 <_ZN11PostEffectsC2EPN6glitch5scene13CSceneManagerEi+0x13c>
  50c018:	00000000 	.word	0x00000000
  50c01c:	0097964c 	.word	0x0097964c
  50c020:	0000088c 	.word	0x0000088c
  50c024:	00838240 	.word	0x00838240
  50c028:	008381d0 	.word	0x008381d0
  50c02c:	00838208 	.word	0x00838208
  50c030:	0000117c 	.word	0x0000117c
  50c034:	008381f4 	.word	0x008381f4
