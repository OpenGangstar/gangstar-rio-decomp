/* _ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi
 * PostEffects::PostEffects(glitch::scene::CSceneManager*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21681
 * Address: 0x0050c038  Size: 0x1f0
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 21681
 * Status: analysis listing
 */

0050c038 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi>:
  50c038:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50c03c:	e59f71c8 	ldr	r7, [pc, #456]	; 50c20c <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1d4>
  50c040:	e59f31c8 	ldr	r3, [pc, #456]	; 50c210 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1d8>
  50c044:	e24dd044 	sub	sp, sp, #68	; 0x44
  50c048:	e08f7007 	add	r7, pc, r7
  50c04c:	e1a05000 	mov	r5, r0
  50c050:	e5801004 	str	r1, [r0, #4]
  50c054:	e3a06000 	mov	r6, #0	; 0x0
  50c058:	e7973003 	ldr	r3, [r7, r3]
  50c05c:	e28d4020 	add	r4, sp, #32	; 0x20
  50c060:	e59f11ac 	ldr	r1, [pc, #428]	; 50c214 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1dc>
  50c064:	e28d800c 	add	r8, sp, #12	; 0xc
  50c068:	e5802008 	str	r2, [r0, #8]
  50c06c:	e2833008 	add	r3, r3, #8	; 0x8
  50c070:	e08f1001 	add	r1, pc, r1
  50c074:	e5853000 	str	r3, [r5]
  50c078:	e1a02006 	mov	r2, r6
  50c07c:	e1a00004 	mov	r0, r4
  50c080:	e585600c 	str	r6, [r5, #12]
  50c084:	e28da038 	add	sl, sp, #56	; 0x38
  50c088:	eb0a93ed 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  50c08c:	e1a00004 	mov	r0, r4
  50c090:	eb0a9531 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  50c094:	e59f117c 	ldr	r1, [pc, #380]	; 50c218 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1e0>
  50c098:	e1a02006 	mov	r2, r6
  50c09c:	e1a00008 	mov	r0, r8
  50c0a0:	e08f1001 	add	r1, pc, r1
  50c0a4:	eb0a93e6 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  50c0a8:	e595c004 	ldr	ip, [r5, #4]
  50c0ac:	e59f1168 	ldr	r1, [pc, #360]	; 50c21c <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1e4>
  50c0b0:	e3a020e5 	mov	r2, #229	; 0xe5
  50c0b4:	e3a03001 	mov	r3, #1	; 0x1
  50c0b8:	e3a00038 	mov	r0, #56	; 0x38
  50c0bc:	e08f1001 	add	r1, pc, r1
  50c0c0:	e59c9010 	ldr	r9, [ip, #16]
  50c0c4:	ebfa0078 	bl	38c2ac <_Z11CustomAllocjPKcii>
  50c0c8:	e59f3150 	ldr	r3, [pc, #336]	; 50c220 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1e8>
  50c0cc:	eddf7a4d 	flds	s15, [pc, #308]
  50c0d0:	e1a02009 	mov	r2, r9
  50c0d4:	e1a01008 	mov	r1, r8
  50c0d8:	e28d9034 	add	r9, sp, #52	; 0x34
  50c0dc:	e7973003 	ldr	r3, [r7, r3]
  50c0e0:	e2833008 	add	r3, r3, #8	; 0x8
  50c0e4:	edc07a0a 	fsts	s15, [r0, #40]
  50c0e8:	edc07a02 	fsts	s15, [r0, #8]
  50c0ec:	edc07a03 	fsts	s15, [r0, #12]
  50c0f0:	edc07a04 	fsts	s15, [r0, #16]
  50c0f4:	edc07a05 	fsts	s15, [r0, #20]
  50c0f8:	edc07a06 	fsts	s15, [r0, #24]
  50c0fc:	edc07a07 	fsts	s15, [r0, #28]
  50c100:	edc07a08 	fsts	s15, [r0, #32]
  50c104:	edc07a09 	fsts	s15, [r0, #36]
  50c108:	e8800048 	stm	r0, {r3, r6}
  50c10c:	e1a04000 	mov	r4, r0
  50c110:	e580602c 	str	r6, [r0, #44]
  50c114:	e59f3108 	ldr	r3, [pc, #264]	; 50c224 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1ec>
  50c118:	e5850010 	str	r0, [r5, #16]
  50c11c:	e590c000 	ldr	ip, [r0]
  50c120:	e08f3003 	add	r3, pc, r3
  50c124:	e1a0000a 	mov	r0, sl
  50c128:	e59cb000 	ldr	fp, [ip]
  50c12c:	e28dc03c 	add	ip, sp, #60	; 0x3c
  50c130:	e58d603c 	str	r6, [sp, #60]
  50c134:	e58dc000 	str	ip, [sp]
  50c138:	eb0a9ca8 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  50c13c:	e1a02006 	mov	r2, r6
  50c140:	e1a0100a 	mov	r1, sl
  50c144:	e1a03006 	mov	r3, r6
  50c148:	e1a00009 	mov	r0, r9
  50c14c:	eb08fd71 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  50c150:	e1a00004 	mov	r0, r4
  50c154:	e1a01009 	mov	r1, r9
  50c158:	e12fff3b 	blx	fp
  50c15c:	e59d4034 	ldr	r4, [sp, #52]
  50c160:	e1540006 	cmp	r4, r6
  50c164:	0a00000b 	beq	50c198 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x160>
  50c168:	e5943000 	ldr	r3, [r4]
  50c16c:	e3530002 	cmp	r3, #2	; 0x2
  50c170:	0a000021 	beq	50c1fc <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1c4>
  50c174:	e1a00004 	mov	r0, r4
  50c178:	e3a01001 	mov	r1, #1	; 0x1
  50c17c:	ebf9eabd 	bl	386c78 <__aeabi_uwrite8+0x648>
  50c180:	e3500000 	cmp	r0, #0	; 0x0
  50c184:	1a000003 	bne	50c198 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x160>
  50c188:	e1a00004 	mov	r0, r4
  50c18c:	eb08fc8c 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  50c190:	e1a00004 	mov	r0, r4
  50c194:	ebfa0132 	bl	38c664 <_ZdlPv>
  50c198:	e59d4038 	ldr	r4, [sp, #56]
  50c19c:	e3540000 	cmp	r4, #0	; 0x0
  50c1a0:	0a000004 	beq	50c1b8 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x180>
  50c1a4:	e1a00004 	mov	r0, r4
  50c1a8:	e3a01001 	mov	r1, #1	; 0x1
  50c1ac:	ebf9eab1 	bl	386c78 <__aeabi_uwrite8+0x648>
  50c1b0:	e3500000 	cmp	r0, #0	; 0x0
  50c1b4:	0a00000b 	beq	50c1e8 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x1b0>
  50c1b8:	e59d303c 	ldr	r3, [sp, #60]
  50c1bc:	e3530000 	cmp	r3, #0	; 0x0
  50c1c0:	0a000003 	beq	50c1d4 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x19c>
  50c1c4:	e5932000 	ldr	r2, [r3]
  50c1c8:	e512000c 	ldr	r0, [r2, #-12]
  50c1cc:	e0830000 	add	r0, r3, r0
  50c1d0:	ebf9f501 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  50c1d4:	e1a00008 	mov	r0, r8
  50c1d8:	eb0a94df 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  50c1dc:	e1a00005 	mov	r0, r5
  50c1e0:	e28dd044 	add	sp, sp, #68	; 0x44
  50c1e4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50c1e8:	e1a00004 	mov	r0, r4
  50c1ec:	eb0906cd 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  50c1f0:	e1a00004 	mov	r0, r4
  50c1f4:	ebfa011a 	bl	38c664 <_ZdlPv>
  50c1f8:	eaffffee 	b	50c1b8 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x180>
  50c1fc:	e1a00004 	mov	r0, r4
  50c200:	eb0902fa 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  50c204:	eaffffda 	b	50c174 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi+0x13c>
  50c208:	00000000 	.word	0x00000000
  50c20c:	0097945c 	.word	0x0097945c
  50c210:	0000088c 	.word	0x0000088c
  50c214:	00838050 	.word	0x00838050
  50c218:	00837fe0 	.word	0x00837fe0
  50c21c:	00838018 	.word	0x00838018
  50c220:	0000117c 	.word	0x0000117c
  50c224:	00838004 	.word	0x00838004
