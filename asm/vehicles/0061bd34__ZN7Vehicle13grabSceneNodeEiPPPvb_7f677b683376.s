/* _ZN7Vehicle13grabSceneNodeEiPPPvb
 * Vehicle::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4735
 * Address: 0x0061bd34  Size: 0x3e8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 4735
 * Status: analysis listing
 */

0061bd34 <_ZN7Vehicle13grabSceneNodeEiPPPvb>:
  61bd34:	e3510000 	cmp	r1, #0	; 0x0
  61bd38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61bd3c:	03a01018 	moveq	r1, #24	; 0x18
  61bd40:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  61bd44:	e1a04000 	mov	r4, r0
  61bd48:	e1a05002 	mov	r5, r2
  61bd4c:	ebf6c248 	bl	3cc674 <_ZN11LevelObject13grabSceneNodeEiPPPvb>
  61bd50:	e58d0004 	str	r0, [sp, #4]
  61bd54:	e1a00004 	mov	r0, r4
  61bd58:	eb003d4b 	bl	62b28c <_ZN7Vehicle11getLodNodesEv>
  61bd5c:	e5943130 	ldr	r3, [r4, #304]
  61bd60:	e3530000 	cmp	r3, #0	; 0x0
  61bd64:	0a000004 	beq	61bd7c <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x48>
  61bd68:	e1a00003 	mov	r0, r3
  61bd6c:	e3a01000 	mov	r1, #0	; 0x0
  61bd70:	e5933000 	ldr	r3, [r3]
  61bd74:	e1a0e00f 	mov	lr, pc
  61bd78:	e593f054 	ldr	pc, [r3, #84]
  61bd7c:	e5955000 	ldr	r5, [r5]
  61bd80:	e59427d4 	ldr	r2, [r4, #2004]
  61bd84:	e5953044 	ldr	r3, [r5, #68]
  61bd88:	e3520000 	cmp	r2, #0	; 0x0
  61bd8c:	e58430dc 	str	r3, [r4, #220]
  61bd90:	e5953000 	ldr	r3, [r5]
  61bd94:	e58435cc 	str	r3, [r4, #1484]
  61bd98:	da000027 	ble	61be3c <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x108>
  61bd9c:	e59f9358 	ldr	r9, [pc, #856]	; 61c0fc <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3c8>
  61bda0:	e3a06000 	mov	r6, #0	; 0x0
  61bda4:	e59fb354 	ldr	fp, [pc, #852]	; 61c100 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3cc>
  61bda8:	e1a08005 	mov	r8, r5
  61bdac:	e08f9009 	add	r9, pc, r9
  61bdb0:	e1a07006 	mov	r7, r6
  61bdb4:	e08fb00b 	add	fp, pc, fp
  61bdb8:	e59437e8 	ldr	r3, [r4, #2024]
  61bdbc:	e1a01009 	mov	r1, r9
  61bdc0:	e5982014 	ldr	r2, [r8, #20]
  61bdc4:	e2877001 	add	r7, r7, #1	; 0x1
  61bdc8:	e0833006 	add	r3, r3, r6
  61bdcc:	e583201c 	str	r2, [r3, #28]
  61bdd0:	e5b83004 	ldr	r3, [r8, #4]!
  61bdd4:	e3530000 	cmp	r3, #0	; 0x0
  61bdd8:	0a000013 	beq	61be2c <_ZN7Vehicle13grabSceneNodeEiPPPvb+0xf8>
  61bddc:	e59427e8 	ldr	r2, [r4, #2024]
  61bde0:	e0822006 	add	r2, r2, r6
  61bde4:	e5823020 	str	r3, [r2, #32]
  61bde8:	e594a7e8 	ldr	sl, [r4, #2024]
  61bdec:	e08aa006 	add	sl, sl, r6
  61bdf0:	e59a3020 	ldr	r3, [sl, #32]
  61bdf4:	e1a00003 	mov	r0, r3
  61bdf8:	e5933000 	ldr	r3, [r3]
  61bdfc:	e1a0e00f 	mov	lr, pc
  61be00:	e593f03c 	ldr	pc, [r3, #60]
  61be04:	e1a0100b 	mov	r1, fp
  61be08:	e58a000c 	str	r0, [sl, #12]
  61be0c:	e594a7e8 	ldr	sl, [r4, #2024]
  61be10:	e08aa006 	add	sl, sl, r6
  61be14:	e59a3020 	ldr	r3, [sl, #32]
  61be18:	e1a00003 	mov	r0, r3
  61be1c:	e5933000 	ldr	r3, [r3]
  61be20:	e1a0e00f 	mov	lr, pc
  61be24:	e593f03c 	ldr	pc, [r3, #60]
  61be28:	e58a0010 	str	r0, [sl, #16]
  61be2c:	e59437d4 	ldr	r3, [r4, #2004]
  61be30:	e286602c 	add	r6, r6, #44	; 0x2c
  61be34:	e1530007 	cmp	r3, r7
  61be38:	caffffde 	bgt	61bdb8 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x84>
  61be3c:	e59437d0 	ldr	r3, [r4, #2000]
  61be40:	e3530000 	cmp	r3, #0	; 0x0
  61be44:	da00000b 	ble	61be78 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x144>
  61be48:	e3a03000 	mov	r3, #0	; 0x0
  61be4c:	e2851020 	add	r1, r5, #32	; 0x20
  61be50:	e1a02003 	mov	r2, r3
  61be54:	e59407dc 	ldr	r0, [r4, #2012]
  61be58:	e2822001 	add	r2, r2, #1	; 0x1
  61be5c:	e5b1c004 	ldr	ip, [r1, #4]!
  61be60:	e0800003 	add	r0, r0, r3
  61be64:	e2833014 	add	r3, r3, #20	; 0x14
  61be68:	e580c004 	str	ip, [r0, #4]
  61be6c:	e59407d0 	ldr	r0, [r4, #2000]
  61be70:	e1500002 	cmp	r0, r2
  61be74:	cafffff6 	bgt	61be54 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x120>
  61be78:	e595605c 	ldr	r6, [r5, #92]
  61be7c:	e3560000 	cmp	r6, #0	; 0x0
  61be80:	0a00002d 	beq	61bf3c <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x208>
  61be84:	e5943364 	ldr	r3, [r4, #868]
  61be88:	e3530000 	cmp	r3, #0	; 0x0
  61be8c:	0a00002a 	beq	61bf3c <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x208>
  61be90:	e5933024 	ldr	r3, [r3, #36]
  61be94:	e5962000 	ldr	r2, [r6]
  61be98:	e3530000 	cmp	r3, #0	; 0x0
  61be9c:	e5927070 	ldr	r7, [r2, #112]
  61bea0:	e58d3014 	str	r3, [sp, #20]
  61bea4:	0a000005 	beq	61bec0 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x18c>
  61bea8:	e5932000 	ldr	r2, [r3]
  61beac:	e3a01001 	mov	r1, #1	; 0x1
  61beb0:	e512000c 	ldr	r0, [r2, #-12]
  61beb4:	e2800004 	add	r0, r0, #4	; 0x4
  61beb8:	e0830000 	add	r0, r3, r0
  61bebc:	ebf5ab5f 	bl	386c40 <__aeabi_uwrite8+0x610>
  61bec0:	e1a00006 	mov	r0, r6
  61bec4:	e28d1014 	add	r1, sp, #20	; 0x14
  61bec8:	e12fff37 	blx	r7
  61becc:	e59d3014 	ldr	r3, [sp, #20]
  61bed0:	e3530000 	cmp	r3, #0	; 0x0
  61bed4:	0a000003 	beq	61bee8 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x1b4>
  61bed8:	e5932000 	ldr	r2, [r3]
  61bedc:	e512000c 	ldr	r0, [r2, #-12]
  61bee0:	e0830000 	add	r0, r3, r0
  61bee4:	ebf5b5bc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  61bee8:	e5943364 	ldr	r3, [r4, #868]
  61beec:	e3a01001 	mov	r1, #1	; 0x1
  61bef0:	e5933024 	ldr	r3, [r3, #36]
  61bef4:	e1a00003 	mov	r0, r3
  61bef8:	e5933000 	ldr	r3, [r3]
  61befc:	e1a0e00f 	mov	lr, pc
  61bf00:	e593f054 	ldr	pc, [r3, #84]
  61bf04:	e5943364 	ldr	r3, [r4, #868]
  61bf08:	e59f21f4 	ldr	r2, [pc, #500]	; 61c104 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3d0>
  61bf0c:	e28d0010 	add	r0, sp, #16	; 0x10
  61bf10:	e5931024 	ldr	r1, [r3, #36]
  61bf14:	e08f2002 	add	r2, pc, r2
  61bf18:	eb01f2a8 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61bf1c:	e59d3010 	ldr	r3, [sp, #16]
  61bf20:	e3530000 	cmp	r3, #0	; 0x0
  61bf24:	e5843158 	str	r3, [r4, #344]
  61bf28:	0a000003 	beq	61bf3c <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x208>
  61bf2c:	e5932000 	ldr	r2, [r3]
  61bf30:	e512000c 	ldr	r0, [r2, #-12]
  61bf34:	e0830000 	add	r0, r3, r0
  61bf38:	ebf5b5a7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  61bf3c:	e5953034 	ldr	r3, [r5, #52]
  61bf40:	e5941024 	ldr	r1, [r4, #36]
  61bf44:	e5843560 	str	r3, [r4, #1376]
  61bf48:	e3510000 	cmp	r1, #0	; 0x0
  61bf4c:	e5953038 	ldr	r3, [r5, #56]
  61bf50:	e5843564 	str	r3, [r4, #1380]
  61bf54:	e595303c 	ldr	r3, [r5, #60]
  61bf58:	e5843568 	str	r3, [r4, #1384]
  61bf5c:	e5953040 	ldr	r3, [r5, #64]
  61bf60:	e58430e0 	str	r3, [r4, #224]
  61bf64:	0a00005a 	beq	61c0d4 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3a0>
  61bf68:	e59f2198 	ldr	r2, [pc, #408]	; 61c108 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3d4>
  61bf6c:	e28d000c 	add	r0, sp, #12	; 0xc
  61bf70:	e08f2002 	add	r2, pc, r2
  61bf74:	eb01f291 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  61bf78:	e59d600c 	ldr	r6, [sp, #12]
  61bf7c:	e3560000 	cmp	r6, #0	; 0x0
  61bf80:	0a00000f 	beq	61bfc4 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x290>
  61bf84:	e5963000 	ldr	r3, [r6]
  61bf88:	e3a01001 	mov	r1, #1	; 0x1
  61bf8c:	e513800c 	ldr	r8, [r3, #-12]
  61bf90:	e0867008 	add	r7, r6, r8
  61bf94:	e2870004 	add	r0, r7, #4	; 0x4
  61bf98:	ebf5ab36 	bl	386c78 <__aeabi_uwrite8+0x648>
  61bf9c:	e3500000 	cmp	r0, #0	; 0x0
  61bfa0:	0a00003e 	beq	61c0a0 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x36c>
  61bfa4:	e59630dc 	ldr	r3, [r6, #220]
  61bfa8:	e3a01001 	mov	r1, #1	; 0x1
  61bfac:	e3530000 	cmp	r3, #0	; 0x0
  61bfb0:	12433004 	subne	r3, r3, #4	; 0x4
  61bfb4:	e1a00003 	mov	r0, r3
  61bfb8:	e5933000 	ldr	r3, [r3]
  61bfbc:	e1a0e00f 	mov	lr, pc
  61bfc0:	e593f0d4 	ldr	pc, [r3, #212]
  61bfc4:	eb0b7bab 	bl	8fae78 <_ZN3glf6Thread7sIsMainEv>
  61bfc8:	e3500000 	cmp	r0, #0	; 0x0
  61bfcc:	1a00003c 	bne	61c0c4 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x390>
  61bfd0:	e3a03001 	mov	r3, #1	; 0x1
  61bfd4:	e5c436c8 	strb	r3, [r4, #1736]
  61bfd8:	e5953048 	ldr	r3, [r5, #72]
  61bfdc:	e3530000 	cmp	r3, #0	; 0x0
  61bfe0:	158431ec 	strne	r3, [r4, #492]
  61bfe4:	e59f3120 	ldr	r3, [pc, #288]	; 61c10c <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3d8>
  61bfe8:	e79f5003 	ldr	r5, [pc, r3]
  61bfec:	e5953008 	ldr	r3, [r5, #8]
  61bff0:	e58431fc 	str	r3, [r4, #508]
  61bff4:	e595300c 	ldr	r3, [r5, #12]
  61bff8:	e5843208 	str	r3, [r4, #520]
  61bffc:	ebf725f9 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61c000:	e3a02000 	mov	r2, #0	; 0x0
  61c004:	e1a03002 	mov	r3, r2
  61c008:	e5951000 	ldr	r1, [r5]
  61c00c:	ebf726ea 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  61c010:	e1a03004 	mov	r3, r4
  61c014:	e5a301f4 	str	r0, [r3, #500]!
  61c018:	e1a00003 	mov	r0, r3
  61c01c:	e5941024 	ldr	r1, [r4, #36]
  61c020:	ebfff603 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61c024:	e5953018 	ldr	r3, [r5, #24]
  61c028:	e584322c 	str	r3, [r4, #556]
  61c02c:	e595301c 	ldr	r3, [r5, #28]
  61c030:	e5843238 	str	r3, [r4, #568]
  61c034:	ebf725eb 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61c038:	e3a02000 	mov	r2, #0	; 0x0
  61c03c:	e1a03002 	mov	r3, r2
  61c040:	e5951010 	ldr	r1, [r5, #16]
  61c044:	ebf726dc 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  61c048:	e1a03004 	mov	r3, r4
  61c04c:	e5a30224 	str	r0, [r3, #548]!
  61c050:	e1a00003 	mov	r0, r3
  61c054:	e5941024 	ldr	r1, [r4, #36]
  61c058:	ebfff5f5 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61c05c:	e5953028 	ldr	r3, [r5, #40]
  61c060:	e584325c 	str	r3, [r4, #604]
  61c064:	e595302c 	ldr	r3, [r5, #44]
  61c068:	e5843268 	str	r3, [r4, #616]
  61c06c:	ebf725dd 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  61c070:	e3a02000 	mov	r2, #0	; 0x0
  61c074:	e1a03002 	mov	r3, r2
  61c078:	e5951020 	ldr	r1, [r5, #32]
  61c07c:	ebf726ce 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  61c080:	e1a03004 	mov	r3, r4
  61c084:	e5a30254 	str	r0, [r3, #596]!
  61c088:	e1a00003 	mov	r0, r3
  61c08c:	e5941024 	ldr	r1, [r4, #36]
  61c090:	ebfff5e7 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  61c094:	e59d0004 	ldr	r0, [sp, #4]
  61c098:	e28dd01c 	add	sp, sp, #28	; 0x1c
  61c09c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  61c0a0:	e1a00007 	mov	r0, r7
  61c0a4:	e7963008 	ldr	r3, [r6, r8]
  61c0a8:	e1a0e00f 	mov	lr, pc
  61c0ac:	e593f008 	ldr	pc, [r3, #8]
  61c0b0:	e7963008 	ldr	r3, [r6, r8]
  61c0b4:	e1a00007 	mov	r0, r7
  61c0b8:	e1a0e00f 	mov	lr, pc
  61c0bc:	e593f004 	ldr	pc, [r3, #4]
  61c0c0:	eaffffb7 	b	61bfa4 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x270>
  61c0c4:	e1a00004 	mov	r0, r4
  61c0c8:	e3a01000 	mov	r1, #0	; 0x0
  61c0cc:	eb000012 	bl	61c11c <_ZN7Vehicle8PostLoadEb>
  61c0d0:	eaffffbe 	b	61bfd0 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x29c>
  61c0d4:	e59f0034 	ldr	r0, [pc, #52]	; 61c110 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3dc>
  61c0d8:	e3a010a6 	mov	r1, #166	; 0xa6
  61c0dc:	e59f2030 	ldr	r2, [pc, #48]	; 61c114 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3e0>
  61c0e0:	e59f3030 	ldr	r3, [pc, #48]	; 61c118 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x3e4>
  61c0e4:	e08f0000 	add	r0, pc, r0
  61c0e8:	e08f2002 	add	r2, pc, r2
  61c0ec:	e08f3003 	add	r3, pc, r3
  61c0f0:	ebf554a2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61c0f4:	e5941024 	ldr	r1, [r4, #36]
  61c0f8:	eaffff9a 	b	61bf68 <_ZN7Vehicle13grabSceneNodeEiPPPvb+0x234>
  61c0fc:	007394e4 	.word	0x007394e4
  61c100:	007394ec 	.word	0x007394ec
  61c104:	0073939c 	.word	0x0073939c
  61c108:	00732674 	.word	0x00732674
  61c10c:	0086b3a0 	.word	0x0086b3a0
  61c110:	0070dcb0 	.word	0x0070dcb0
  61c114:	00739be8 	.word	0x00739be8
  61c118:	0070dce4 	.word	0x0070dce4
