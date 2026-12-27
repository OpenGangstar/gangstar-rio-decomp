/* _ZN18BulletTraceManagerC2Ev
 * BulletTraceManager::BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17069
 * Address: 0x00483d60  Size: 0xa9c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 17069
 * Status: analysis listing
 */

00483d60 <_ZN18BulletTraceManagerC2Ev>:
  483d60:	eef77a00 	fconsts	s15, #112
  483d64:	e3e02000 	mvn	r2, #0	; 0x0
  483d68:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  483d6c:	ed2d8b02 	vstmdb	sp!, {d8}
  483d70:	e1a06001 	mov	r6, r1
  483d74:	ed9f8afd 	flds	s16, [pc, #1012]
  483d78:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  483d7c:	e2811004 	add	r1, r1, #4	; 0x4
  483d80:	e28d3074 	add	r3, sp, #116	; 0x74
  483d84:	e1a05000 	mov	r5, r0
  483d88:	e28dc058 	add	ip, sp, #88	; 0x58
  483d8c:	ed8d8a1d 	fsts	s16, [sp, #116]
  483d90:	e58dc000 	str	ip, [sp]
  483d94:	ed8d8a1e 	fsts	s16, [sp, #120]
  483d98:	e28dc068 	add	ip, sp, #104	; 0x68
  483d9c:	ed8d8a1f 	fsts	s16, [sp, #124]
  483da0:	e58dc004 	str	ip, [sp, #4]
  483da4:	ed8d8a16 	fsts	s16, [sp, #88]
  483da8:	ed8d8a17 	fsts	s16, [sp, #92]
  483dac:	ed8d8a18 	fsts	s16, [sp, #96]
  483db0:	edcd7a1c 	fsts	s15, [sp, #112]
  483db4:	edcd7a19 	fsts	s15, [sp, #100]
  483db8:	edcd7a1a 	fsts	s15, [sp, #104]
  483dbc:	edcd7a1b 	fsts	s15, [sp, #108]
  483dc0:	eb084ce3 	bl	697154 <_ZN6glitch5scene10ISceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  483dc4:	e5963000 	ldr	r3, [r6]
  483dc8:	e2852e31 	add	r2, r5, #784	; 0x310
  483dcc:	e285efc6 	add	lr, r5, #792	; 0x318
  483dd0:	e58d2020 	str	r2, [sp, #32]
  483dd4:	e2852e32 	add	r2, r5, #800	; 0x320
  483dd8:	e58de01c 	str	lr, [sp, #28]
  483ddc:	e285efca 	add	lr, r5, #808	; 0x328
  483de0:	e58d2018 	str	r2, [sp, #24]
  483de4:	e2852e33 	add	r2, r5, #816	; 0x330
  483de8:	e5853000 	str	r3, [r5]
  483dec:	e285ac03 	add	sl, r5, #768	; 0x300
  483df0:	e58de014 	str	lr, [sp, #20]
  483df4:	e2858fc2 	add	r8, r5, #776	; 0x308
  483df8:	e513301c 	ldr	r3, [r3, #-28]
  483dfc:	e3a04000 	mov	r4, #0	; 0x0
  483e00:	e58d2010 	str	r2, [sp, #16]
  483e04:	e285cf6f 	add	ip, r5, #444	; 0x1bc
  483e08:	e5962010 	ldr	r2, [r6, #16]
  483e0c:	e2851f8d 	add	r1, r5, #564	; 0x234
  483e10:	e285ed06 	add	lr, r5, #384	; 0x180
  483e14:	e2850f7e 	add	r0, r5, #504	; 0x1f8
  483e18:	e2857f51 	add	r7, r5, #324	; 0x144
  483e1c:	e7852003 	str	r2, [r5, r3]
  483e20:	e2852e27 	add	r2, r5, #624	; 0x270
  483e24:	e5959000 	ldr	r9, [r5]
  483e28:	e2853fab 	add	r3, r5, #684	; 0x2ac
  483e2c:	e596b014 	ldr	fp, [r6, #20]
  483e30:	e59f62f4 	ldr	r6, [pc, #756]	; 48412c <_ZN18BulletTraceManagerC2Ev+0x3cc>
  483e34:	e519900c 	ldr	r9, [r9, #-12]
  483e38:	e08f6006 	add	r6, pc, r6
  483e3c:	e785b009 	str	fp, [r5, r9]
  483e40:	ed858a43 	fsts	s16, [r5, #268]
  483e44:	ed858a44 	fsts	s16, [r5, #272]
  483e48:	ed858a45 	fsts	s16, [r5, #276]
  483e4c:	ed858a46 	fsts	s16, [r5, #280]
  483e50:	ed858a47 	fsts	s16, [r5, #284]
  483e54:	ed858a48 	fsts	s16, [r5, #288]
  483e58:	ed858a49 	fsts	s16, [r5, #292]
  483e5c:	ed858a4a 	fsts	s16, [r5, #296]
  483e60:	ed858a4b 	fsts	s16, [r5, #300]
  483e64:	ed878a09 	fsts	s16, [r7, #36]
  483e68:	ed878a01 	fsts	s16, [r7, #4]
  483e6c:	ed878a02 	fsts	s16, [r7, #8]
  483e70:	ed878a03 	fsts	s16, [r7, #12]
  483e74:	ed878a04 	fsts	s16, [r7, #16]
  483e78:	ed878a05 	fsts	s16, [r7, #20]
  483e7c:	ed878a06 	fsts	s16, [r7, #24]
  483e80:	ed878a07 	fsts	s16, [r7, #28]
  483e84:	ed878a08 	fsts	s16, [r7, #32]
  483e88:	ed8e8a01 	fsts	s16, [lr, #4]
  483e8c:	ed8e8a02 	fsts	s16, [lr, #8]
  483e90:	ed8e8a03 	fsts	s16, [lr, #12]
  483e94:	ed8e8a04 	fsts	s16, [lr, #16]
  483e98:	ed8e8a05 	fsts	s16, [lr, #20]
  483e9c:	ed8e8a06 	fsts	s16, [lr, #24]
  483ea0:	ed8e8a07 	fsts	s16, [lr, #28]
  483ea4:	ed8e8a09 	fsts	s16, [lr, #36]
  483ea8:	ed8e8a08 	fsts	s16, [lr, #32]
  483eac:	ed8c8a09 	fsts	s16, [ip, #36]
  483eb0:	ed8c8a01 	fsts	s16, [ip, #4]
  483eb4:	ed8c8a02 	fsts	s16, [ip, #8]
  483eb8:	ed8c8a03 	fsts	s16, [ip, #12]
  483ebc:	ed8c8a04 	fsts	s16, [ip, #16]
  483ec0:	ed8c8a05 	fsts	s16, [ip, #20]
  483ec4:	ed8c8a06 	fsts	s16, [ip, #24]
  483ec8:	ed8c8a07 	fsts	s16, [ip, #28]
  483ecc:	ed8c8a08 	fsts	s16, [ip, #32]
  483ed0:	ed808a09 	fsts	s16, [r0, #36]
  483ed4:	ed808a01 	fsts	s16, [r0, #4]
  483ed8:	ed808a02 	fsts	s16, [r0, #8]
  483edc:	ed808a03 	fsts	s16, [r0, #12]
  483ee0:	ed808a04 	fsts	s16, [r0, #16]
  483ee4:	ed808a05 	fsts	s16, [r0, #20]
  483ee8:	ed808a06 	fsts	s16, [r0, #24]
  483eec:	ed808a07 	fsts	s16, [r0, #28]
  483ef0:	ed808a08 	fsts	s16, [r0, #32]
  483ef4:	ed818a09 	fsts	s16, [r1, #36]
  483ef8:	ed818a01 	fsts	s16, [r1, #4]
  483efc:	ed818a02 	fsts	s16, [r1, #8]
  483f00:	ed818a03 	fsts	s16, [r1, #12]
  483f04:	ed818a04 	fsts	s16, [r1, #16]
  483f08:	ed818a05 	fsts	s16, [r1, #20]
  483f0c:	ed818a06 	fsts	s16, [r1, #24]
  483f10:	ed818a07 	fsts	s16, [r1, #28]
  483f14:	ed818a08 	fsts	s16, [r1, #32]
  483f18:	ed828a01 	fsts	s16, [r2, #4]
  483f1c:	ed828a02 	fsts	s16, [r2, #8]
  483f20:	ed828a03 	fsts	s16, [r2, #12]
  483f24:	ed828a04 	fsts	s16, [r2, #16]
  483f28:	ed828a05 	fsts	s16, [r2, #20]
  483f2c:	ed828a09 	fsts	s16, [r2, #36]
  483f30:	ed828a06 	fsts	s16, [r2, #24]
  483f34:	ed828a07 	fsts	s16, [r2, #28]
  483f38:	ed828a08 	fsts	s16, [r2, #32]
  483f3c:	ed838a01 	fsts	s16, [r3, #4]
  483f40:	ed838a09 	fsts	s16, [r3, #36]
  483f44:	ed838a02 	fsts	s16, [r3, #8]
  483f48:	ed838a03 	fsts	s16, [r3, #12]
  483f4c:	ed838a04 	fsts	s16, [r3, #16]
  483f50:	ed838a05 	fsts	s16, [r3, #20]
  483f54:	ed838a06 	fsts	s16, [r3, #24]
  483f58:	ed838a07 	fsts	s16, [r3, #28]
  483f5c:	ed838a08 	fsts	s16, [r3, #32]
  483f60:	e58542e8 	str	r4, [r5, #744]
  483f64:	e58542ec 	str	r4, [r5, #748]
  483f68:	e58542f0 	str	r4, [r5, #752]
  483f6c:	e58542f4 	str	r4, [r5, #756]
  483f70:	e58542f8 	str	r4, [r5, #760]
  483f74:	e58542fc 	str	r4, [r5, #764]
  483f78:	e5854300 	str	r4, [r5, #768]
  483f7c:	e58a4004 	str	r4, [sl, #4]
  483f80:	e5854308 	str	r4, [r5, #776]
  483f84:	e5884004 	str	r4, [r8, #4]
  483f88:	e5854310 	str	r4, [r5, #784]
  483f8c:	e59d3020 	ldr	r3, [sp, #32]
  483f90:	e5834004 	str	r4, [r3, #4]
  483f94:	e5854318 	str	r4, [r5, #792]
  483f98:	e59de01c 	ldr	lr, [sp, #28]
  483f9c:	e58e4004 	str	r4, [lr, #4]
  483fa0:	e5854320 	str	r4, [r5, #800]
  483fa4:	e59d2018 	ldr	r2, [sp, #24]
  483fa8:	e5824004 	str	r4, [r2, #4]
  483fac:	e5854328 	str	r4, [r5, #808]
  483fb0:	e59d3014 	ldr	r3, [sp, #20]
  483fb4:	e5834004 	str	r4, [r3, #4]
  483fb8:	e5854330 	str	r4, [r5, #816]
  483fbc:	e59de010 	ldr	lr, [sp, #16]
  483fc0:	e58e4004 	str	r4, [lr, #4]
  483fc4:	ebfc357f 	bl	3915c8 <_Z14GetVideoDriverv>
  483fc8:	e1a03004 	mov	r3, r4
  483fcc:	e3a02001 	mov	r2, #1	; 0x1
  483fd0:	e59010c4 	ldr	r1, [r0, #196]
  483fd4:	e28d00a4 	add	r0, sp, #164	; 0xa4
  483fd8:	eb0b3fb8 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  483fdc:	e59d40a4 	ldr	r4, [sp, #164]
  483fe0:	e3540000 	cmp	r4, #0	; 0x0
  483fe4:	0a000002 	beq	483ff4 <_ZN18BulletTraceManagerC2Ev+0x294>
  483fe8:	e1a00004 	mov	r0, r4
  483fec:	e3a01001 	mov	r1, #1	; 0x1
  483ff0:	ebfc0b12 	bl	386c40 <__aeabi_uwrite8+0x610>
  483ff4:	e59502ec 	ldr	r0, [r5, #748]
  483ff8:	e58542ec 	str	r4, [r5, #748]
  483ffc:	e3500000 	cmp	r0, #0	; 0x0
  484000:	0a000000 	beq	484008 <_ZN18BulletTraceManagerC2Ev+0x2a8>
  484004:	ebfe6b46 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  484008:	e59d00a4 	ldr	r0, [sp, #164]
  48400c:	e3500000 	cmp	r0, #0	; 0x0
  484010:	0a000000 	beq	484018 <_ZN18BulletTraceManagerC2Ev+0x2b8>
  484014:	ebfe6b42 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  484018:	e59542ec 	ldr	r4, [r5, #748]
  48401c:	e3540000 	cmp	r4, #0	; 0x0
  484020:	0a0001ad 	beq	4846dc <_ZN18BulletTraceManagerC2Ev+0x97c>
  484024:	e5943004 	ldr	r3, [r4, #4]
  484028:	e3530000 	cmp	r3, #0	; 0x0
  48402c:	0a0001b6 	beq	48470c <_ZN18BulletTraceManagerC2Ev+0x9ac>
  484030:	e5933018 	ldr	r3, [r3, #24]
  484034:	e28d70a0 	add	r7, sp, #160	; 0xa0
  484038:	e1a00007 	mov	r0, r7
  48403c:	e5933008 	ldr	r3, [r3, #8]
  484040:	e5932000 	ldr	r2, [r3]
  484044:	e3c210ff 	bic	r1, r2, #255	; 0xff
  484048:	e6ef2072 	uxtb	r2, r2
  48404c:	e3811011 	orr	r1, r1, #17	; 0x11
  484050:	e3520011 	cmp	r2, #17	; 0x11
  484054:	e5831000 	str	r1, [r3]
  484058:	13a02001 	movne	r2, #1	; 0x1
  48405c:	15c32030 	strbne	r2, [r3, #48]
  484060:	e3002001 	movw	r2, #1	; 0x1
  484064:	e3a01000 	mov	r1, #0	; 0x0
  484068:	e3402004 	movt	r2, #4	; 0x4
  48406c:	eb0aec38 	bl	73f154 <_ZN6glitch5video14CVertexStreams8allocateEhj>
  484070:	e59d00a0 	ldr	r0, [sp, #160]
  484074:	e3500000 	cmp	r0, #0	; 0x0
  484078:	e58d0088 	str	r0, [sp, #136]
  48407c:	01a02000 	moveq	r2, r0
  484080:	0a000002 	beq	484090 <_ZN18BulletTraceManagerC2Ev+0x330>
  484084:	e3a01001 	mov	r1, #1	; 0x1
  484088:	ebfc0aec 	bl	386c40 <__aeabi_uwrite8+0x610>
  48408c:	e59d2088 	ldr	r2, [sp, #136]
  484090:	e59532f0 	ldr	r3, [r5, #752]
  484094:	e28d00a8 	add	r0, sp, #168	; 0xa8
  484098:	e58522f0 	str	r2, [r5, #752]
  48409c:	e28d409c 	add	r4, sp, #156	; 0x9c
  4840a0:	e5203020 	str	r3, [r0, #-32]!
  4840a4:	ebfdc286 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  4840a8:	e1a00007 	mov	r0, r7
  4840ac:	ebfdc284 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  4840b0:	e3a07001 	mov	r7, #1	; 0x1
  4840b4:	ebfc3543 	bl	3915c8 <_Z14GetVideoDriverv>
  4840b8:	e3a0e000 	mov	lr, #0	; 0x0
  4840bc:	e1a0200e 	mov	r2, lr
  4840c0:	e1a03007 	mov	r3, r7
  4840c4:	e590c000 	ldr	ip, [r0]
  4840c8:	e1a01000 	mov	r1, r0
  4840cc:	e58de000 	str	lr, [sp]
  4840d0:	e1a00004 	mov	r0, r4
  4840d4:	e58de004 	str	lr, [sp, #4]
  4840d8:	e58d7008 	str	r7, [sp, #8]
  4840dc:	e1a0e00f 	mov	lr, pc
  4840e0:	e59cf058 	ldr	pc, [ip, #88]
  4840e4:	e1a01004 	mov	r1, r4
  4840e8:	e2850fbd 	add	r0, r5, #756	; 0x2f4
  4840ec:	ebfdc209 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  4840f0:	e59d009c 	ldr	r0, [sp, #156]
  4840f4:	e3500000 	cmp	r0, #0	; 0x0
  4840f8:	0a000000 	beq	484100 <_ZN18BulletTraceManagerC2Ev+0x3a0>
  4840fc:	ebfc1536 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  484100:	e59502f4 	ldr	r0, [r5, #756]
  484104:	e3500000 	cmp	r0, #0	; 0x0
  484108:	e58d0098 	str	r0, [sp, #152]
  48410c:	0a000002 	beq	48411c <_ZN18BulletTraceManagerC2Ev+0x3bc>
  484110:	e2800004 	add	r0, r0, #4	; 0x4
  484114:	e3a01001 	mov	r1, #1	; 0x1
  484118:	ebfc0ac8 	bl	386c40 <__aeabi_uwrite8+0x610>
  48411c:	e59572f0 	ldr	r7, [r5, #752]
  484120:	e3570000 	cmp	r7, #0	; 0x0
  484124:	0a000182 	beq	484734 <_ZN18BulletTraceManagerC2Ev+0x9d4>
  484128:	ea000022 	b	4841b8 <_ZN18BulletTraceManagerC2Ev+0x458>
  48412c:	00a0166c 	.word	0x00a0166c
  484130:	008b4b34 	.word	0x008b4b34
  484134:	00001204 	.word	0x00001204
  484138:	000028d0 	.word	0x000028d0
  48413c:	008a59e4 	.word	0x008a59e4
  484140:	008b498c 	.word	0x008b498c
  484144:	008b5140 	.word	0x008b5140
  484148:	000025b4 	.word	0x000025b4
  48414c:	008a59fc 	.word	0x008a59fc
  484150:	008b4a70 	.word	0x008b4a70
  484154:	008b4e54 	.word	0x008b4e54
  484158:	008a59a8 	.word	0x008a59a8
  48415c:	008a5720 	.word	0x008a5720
  484160:	008a56a8 	.word	0x008a56a8
  484164:	008b5044 	.word	0x008b5044
  484168:	008a56dc 	.word	0x008a56dc
  48416c:	008a5678 	.word	0x008a5678
  484170:	00000000 	.word	0x00000000
  484174:	008a55e4 	.word	0x008a55e4
  484178:	008b4e9c 	.word	0x008b4e9c
  48417c:	008a55b0 	.word	0x008a55b0
  484180:	008a560c 	.word	0x008a560c
  484184:	008b4ec4 	.word	0x008b4ec4
  484188:	008a55d8 	.word	0x008a55d8
  48418c:	008a5634 	.word	0x008a5634
  484190:	008b4e94 	.word	0x008b4e94
  484194:	008a5600 	.word	0x008a5600
  484198:	008a565c 	.word	0x008a565c
  48419c:	008b4ebc 	.word	0x008b4ebc
  4841a0:	008a5628 	.word	0x008a5628
  4841a4:	008a5684 	.word	0x008a5684
  4841a8:	008b4ee4 	.word	0x008b4ee4
  4841ac:	008a5650 	.word	0x008a5650
  4841b0:	008a56ac 	.word	0x008a56ac
  4841b4:	008b4e34 	.word	0x008b4e34
  4841b8:	e59d0098 	ldr	r0, [sp, #152]
  4841bc:	e3500000 	cmp	r0, #0	; 0x0
  4841c0:	e58d0048 	str	r0, [sp, #72]
  4841c4:	0a000002 	beq	4841d4 <_ZN18BulletTraceManagerC2Ev+0x474>
  4841c8:	e2800004 	add	r0, r0, #4	; 0x4
  4841cc:	e3a01001 	mov	r1, #1	; 0x1
  4841d0:	ebfc0a9a 	bl	386c40 <__aeabi_uwrite8+0x610>
  4841d4:	e2874014 	add	r4, r7, #20	; 0x14
  4841d8:	e28d1048 	add	r1, sp, #72	; 0x48
  4841dc:	e1a00004 	mov	r0, r4
  4841e0:	e3a02003 	mov	r2, #3	; 0x3
  4841e4:	e3a08000 	mov	r8, #0	; 0x0
  4841e8:	e1cd25b4 	strh	r2, [sp, #84]
  4841ec:	e3a03010 	mov	r3, #16	; 0x10
  4841f0:	e58d804c 	str	r8, [sp, #76]
  4841f4:	e1cd35b6 	strh	r3, [sp, #86]
  4841f8:	e3a03006 	mov	r3, #6	; 0x6
  4841fc:	e58d3050 	str	r3, [sp, #80]
  484200:	ebfdc1c4 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  484204:	e59d304c 	ldr	r3, [sp, #76]
  484208:	e1a00007 	mov	r0, r7
  48420c:	e1a01008 	mov	r1, r8
  484210:	e5843004 	str	r3, [r4, #4]
  484214:	e1dde5b0 	ldrh	lr, [sp, #80]
  484218:	e1c4e0ba 	strh	lr, [r4, #10]
  48421c:	e1dd25b4 	ldrh	r2, [sp, #84]
  484220:	e1c420bc 	strh	r2, [r4, #12]
  484224:	e1dd35b6 	ldrh	r3, [sp, #86]
  484228:	e1c430be 	strh	r3, [r4, #14]
  48422c:	eb0aeea4 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  484230:	e59d0048 	ldr	r0, [sp, #72]
  484234:	e1500008 	cmp	r0, r8
  484238:	0a000000 	beq	484240 <_ZN18BulletTraceManagerC2Ev+0x4e0>
  48423c:	ebfc14e6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  484240:	e59572f0 	ldr	r7, [r5, #752]
  484244:	e3570000 	cmp	r7, #0	; 0x0
  484248:	0a000143 	beq	48475c <_ZN18BulletTraceManagerC2Ev+0x9fc>
  48424c:	e59d0098 	ldr	r0, [sp, #152]
  484250:	e3500000 	cmp	r0, #0	; 0x0
  484254:	e58d0038 	str	r0, [sp, #56]
  484258:	0a000002 	beq	484268 <_ZN18BulletTraceManagerC2Ev+0x508>
  48425c:	e2800004 	add	r0, r0, #4	; 0x4
  484260:	e3a01001 	mov	r1, #1	; 0x1
  484264:	ebfc0a75 	bl	386c40 <__aeabi_uwrite8+0x610>
  484268:	e2874024 	add	r4, r7, #36	; 0x24
  48426c:	e28d1038 	add	r1, sp, #56	; 0x38
  484270:	e1a00004 	mov	r0, r4
  484274:	e3a0e004 	mov	lr, #4	; 0x4
  484278:	e3a02010 	mov	r2, #16	; 0x10
  48427c:	e1cde4b4 	strh	lr, [sp, #68]
  484280:	e1cd24b6 	strh	r2, [sp, #70]
  484284:	e3a0300c 	mov	r3, #12	; 0xc
  484288:	e58d303c 	str	r3, [sp, #60]
  48428c:	e3a03001 	mov	r3, #1	; 0x1
  484290:	e58d3040 	str	r3, [sp, #64]
  484294:	ebfdc19f 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  484298:	e59d303c 	ldr	r3, [sp, #60]
  48429c:	e1a00007 	mov	r0, r7
  4842a0:	e3a01000 	mov	r1, #0	; 0x0
  4842a4:	e5843004 	str	r3, [r4, #4]
  4842a8:	e1dd34b0 	ldrh	r3, [sp, #64]
  4842ac:	e1c430ba 	strh	r3, [r4, #10]
  4842b0:	e1dde4b4 	ldrh	lr, [sp, #68]
  4842b4:	e1c4e0bc 	strh	lr, [r4, #12]
  4842b8:	e1dd24b6 	ldrh	r2, [sp, #70]
  4842bc:	e1c420be 	strh	r2, [r4, #14]
  4842c0:	eb0aee7f 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  4842c4:	e59d0038 	ldr	r0, [sp, #56]
  4842c8:	e3500000 	cmp	r0, #0	; 0x0
  4842cc:	0a000000 	beq	4842d4 <_ZN18BulletTraceManagerC2Ev+0x574>
  4842d0:	ebfc14c1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4842d4:	e59532f0 	ldr	r3, [r5, #752]
  4842d8:	e3530000 	cmp	r3, #0	; 0x0
  4842dc:	0a000128 	beq	484784 <_ZN18BulletTraceManagerC2Ev+0xa24>
  4842e0:	e51f11b8 	ldr	r1, [pc, #-440]	; 484130 <_ZN18BulletTraceManagerC2Ev+0x3d0>
  4842e4:	e3a02018 	mov	r2, #24	; 0x18
  4842e8:	e3a00d06 	mov	r0, #384	; 0x180
  4842ec:	e5832008 	str	r2, [r3, #8]
  4842f0:	e08f1001 	add	r1, pc, r1
  4842f4:	e3a0203e 	mov	r2, #62	; 0x3e
  4842f8:	e3a03002 	mov	r3, #2	; 0x2
  4842fc:	ebfc1fea 	bl	38c2ac <_Z11CustomAllocjPKcii>
  484300:	e59dc098 	ldr	ip, [sp, #152]
  484304:	e35c0000 	cmp	ip, #0	; 0x0
  484308:	e1a04000 	mov	r4, r0
  48430c:	0a000126 	beq	4847ac <_ZN18BulletTraceManagerC2Ev+0xa4c>
  484310:	e1a0000c 	mov	r0, ip
  484314:	e1a02004 	mov	r2, r4
  484318:	e59cc000 	ldr	ip, [ip]
  48431c:	e3a03001 	mov	r3, #1	; 0x1
  484320:	e3a01d06 	mov	r1, #384	; 0x180
  484324:	e28d4080 	add	r4, sp, #128	; 0x80
  484328:	e58d4020 	str	r4, [sp, #32]
  48432c:	e1a0e00f 	mov	lr, pc
  484330:	e59cf00c 	ldr	pc, [ip, #12]
  484334:	e3a02004 	mov	r2, #4	; 0x4
  484338:	e59d0020 	ldr	r0, [sp, #32]
  48433c:	e28d1098 	add	r1, sp, #152	; 0x98
  484340:	ebff4165 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  484344:	e3050556 	movw	r0, #21846	; 0x5556
  484348:	e59d2084 	ldr	r2, [sp, #132]
  48434c:	e3450555 	movt	r0, #21845	; 0x5555
  484350:	e51fe224 	ldr	lr, [pc, #-548]	; 484134 <_ZN18BulletTraceManagerC2Ev+0x3d4>
  484354:	e3a03000 	mov	r3, #0	; 0x0
  484358:	e51fc228 	ldr	ip, [pc, #-552]	; 484138 <_ZN18BulletTraceManagerC2Ev+0x3d8>
  48435c:	ed5f7a7d 	flds	s15, [pc, #-500]
  484360:	e0c14390 	smull	r4, r1, r0, r3
  484364:	edc27a00 	fsts	s15, [r2]
  484368:	edc27a01 	fsts	s15, [r2, #4]
  48436c:	edc27a02 	fsts	s15, [r2, #8]
  484370:	e0411fc3 	sub	r1, r1, r3, asr #31
  484374:	e0811081 	add	r1, r1, r1, lsl #1
  484378:	e0611003 	rsb	r1, r1, r3
  48437c:	e2833001 	add	r3, r3, #1	; 0x1
  484380:	e3510002 	cmp	r1, #2	; 0x2
  484384:	1796100c 	ldrne	r1, [r6, ip]
  484388:	0796100e 	ldreq	r1, [r6, lr]
  48438c:	e3530018 	cmp	r3, #24	; 0x18
  484390:	e5911000 	ldr	r1, [r1]
  484394:	e582100c 	str	r1, [r2, #12]
  484398:	e2822010 	add	r2, r2, #16	; 0x10
  48439c:	1affffef 	bne	484360 <_ZN18BulletTraceManagerC2Ev+0x600>
  4843a0:	e51f326c 	ldr	r3, [pc, #-620]	; 48413c <_ZN18BulletTraceManagerC2Ev+0x3dc>
  4843a4:	e1a04005 	mov	r4, r5
  4843a8:	e51fe270 	ldr	lr, [pc, #-624]	; 484140 <_ZN18BulletTraceManagerC2Ev+0x3e0>
  4843ac:	e3a07000 	mov	r7, #0	; 0x0
  4843b0:	e08f3003 	add	r3, pc, r3
  4843b4:	e58d3024 	str	r3, [sp, #36]
  4843b8:	e51f327c 	ldr	r3, [pc, #-636]	; 484144 <_ZN18BulletTraceManagerC2Ev+0x3e4>
  4843bc:	e51f227c 	ldr	r2, [pc, #-636]	; 484148 <_ZN18BulletTraceManagerC2Ev+0x3e8>
  4843c0:	e08f3003 	add	r3, pc, r3
  4843c4:	e58d3028 	str	r3, [sp, #40]
  4843c8:	e51f3284 	ldr	r3, [pc, #-644]	; 48414c <_ZN18BulletTraceManagerC2Ev+0x3ec>
  4843cc:	e58de01c 	str	lr, [sp, #28]
  4843d0:	e51f8288 	ldr	r8, [pc, #-648]	; 484150 <_ZN18BulletTraceManagerC2Ev+0x3f0>
  4843d4:	e08f3003 	add	r3, pc, r3
  4843d8:	e51fe28c 	ldr	lr, [pc, #-652]	; 484154 <_ZN18BulletTraceManagerC2Ev+0x3f4>
  4843dc:	e58d302c 	str	r3, [sp, #44]
  4843e0:	e51f3290 	ldr	r3, [pc, #-656]	; 484158 <_ZN18BulletTraceManagerC2Ev+0x3f8>
  4843e4:	e58d2010 	str	r2, [sp, #16]
  4843e8:	e28d2090 	add	r2, sp, #144	; 0x90
  4843ec:	e08f3003 	add	r3, pc, r3
  4843f0:	e58de034 	str	lr, [sp, #52]
  4843f4:	e58d3030 	str	r3, [sp, #48]
  4843f8:	e28d3094 	add	r3, sp, #148	; 0x94
  4843fc:	e58d2014 	str	r2, [sp, #20]
  484400:	e58d3018 	str	r3, [sp, #24]
  484404:	e59d0018 	ldr	r0, [sp, #24]
  484408:	e08f1008 	add	r1, pc, r8
  48440c:	e3a02001 	mov	r2, #1	; 0x1
  484410:	e3a03000 	mov	r3, #0	; 0x0
  484414:	ebfc3359 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  484418:	e59d9094 	ldr	r9, [sp, #148]
  48441c:	e3590000 	cmp	r9, #0	; 0x0
  484420:	0a000005 	beq	48443c <_ZN18BulletTraceManagerC2Ev+0x6dc>
  484424:	e5993000 	ldr	r3, [r9]
  484428:	e3a01001 	mov	r1, #1	; 0x1
  48442c:	e513000c 	ldr	r0, [r3, #-12]
  484430:	e2800004 	add	r0, r0, #4	; 0x4
  484434:	e0890000 	add	r0, r9, r0
  484438:	ebfc0a00 	bl	386c40 <__aeabi_uwrite8+0x610>
  48443c:	e594a2f8 	ldr	sl, [r4, #760]
  484440:	e58492f8 	str	r9, [r4, #760]
  484444:	e35a0000 	cmp	sl, #0	; 0x0
  484448:	0a00000f 	beq	48448c <_ZN18BulletTraceManagerC2Ev+0x72c>
  48444c:	e59a3000 	ldr	r3, [sl]
  484450:	e3a01001 	mov	r1, #1	; 0x1
  484454:	e513b00c 	ldr	fp, [r3, #-12]
  484458:	e08a900b 	add	r9, sl, fp
  48445c:	e2890004 	add	r0, r9, #4	; 0x4
  484460:	ebfc0a04 	bl	386c78 <__aeabi_uwrite8+0x648>
  484464:	e3500000 	cmp	r0, #0	; 0x0
  484468:	1a000007 	bne	48448c <_ZN18BulletTraceManagerC2Ev+0x72c>
  48446c:	e1a00009 	mov	r0, r9
  484470:	e79a300b 	ldr	r3, [sl, fp]
  484474:	e1a0e00f 	mov	lr, pc
  484478:	e593f008 	ldr	pc, [r3, #8]
  48447c:	e79a300b 	ldr	r3, [sl, fp]
  484480:	e1a00009 	mov	r0, r9
  484484:	e1a0e00f 	mov	lr, pc
  484488:	e593f004 	ldr	pc, [r3, #4]
  48448c:	e59da094 	ldr	sl, [sp, #148]
  484490:	e35a0000 	cmp	sl, #0	; 0x0
  484494:	0a00000f 	beq	4844d8 <_ZN18BulletTraceManagerC2Ev+0x778>
  484498:	e59a3000 	ldr	r3, [sl]
  48449c:	e3a01001 	mov	r1, #1	; 0x1
  4844a0:	e513b00c 	ldr	fp, [r3, #-12]
  4844a4:	e08a900b 	add	r9, sl, fp
  4844a8:	e2890004 	add	r0, r9, #4	; 0x4
  4844ac:	ebfc09f1 	bl	386c78 <__aeabi_uwrite8+0x648>
  4844b0:	e3500000 	cmp	r0, #0	; 0x0
  4844b4:	1a000007 	bne	4844d8 <_ZN18BulletTraceManagerC2Ev+0x778>
  4844b8:	e1a00009 	mov	r0, r9
  4844bc:	e79a300b 	ldr	r3, [sl, fp]
  4844c0:	e1a0e00f 	mov	lr, pc
  4844c4:	e593f008 	ldr	pc, [r3, #8]
  4844c8:	e79a300b 	ldr	r3, [sl, fp]
  4844cc:	e1a00009 	mov	r0, r9
  4844d0:	e1a0e00f 	mov	lr, pc
  4844d4:	e593f004 	ldr	pc, [r3, #4]
  4844d8:	e59432f8 	ldr	r3, [r4, #760]
  4844dc:	e3530000 	cmp	r3, #0	; 0x0
  4844e0:	0a000076 	beq	4846c0 <_ZN18BulletTraceManagerC2Ev+0x960>
  4844e4:	e1a00003 	mov	r0, r3
  4844e8:	e3a01000 	mov	r1, #0	; 0x0
  4844ec:	e5933000 	ldr	r3, [r3]
  4844f0:	e1a0e00f 	mov	lr, pc
  4844f4:	e593f054 	ldr	pc, [r3, #84]
  4844f8:	e59d301c 	ldr	r3, [sp, #28]
  4844fc:	e59d0014 	ldr	r0, [sp, #20]
  484500:	e3a02001 	mov	r2, #1	; 0x1
  484504:	e08f1003 	add	r1, pc, r3
  484508:	e3a03000 	mov	r3, #0	; 0x0
  48450c:	ebfc331b 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  484510:	e59d9090 	ldr	r9, [sp, #144]
  484514:	e3590000 	cmp	r9, #0	; 0x0
  484518:	0a000005 	beq	484534 <_ZN18BulletTraceManagerC2Ev+0x7d4>
  48451c:	e5993000 	ldr	r3, [r9]
  484520:	e3a01001 	mov	r1, #1	; 0x1
  484524:	e513000c 	ldr	r0, [r3, #-12]
  484528:	e2800004 	add	r0, r0, #4	; 0x4
  48452c:	e0890000 	add	r0, r9, r0
  484530:	ebfc09c2 	bl	386c40 <__aeabi_uwrite8+0x610>
  484534:	e594a2fc 	ldr	sl, [r4, #764]
  484538:	e58492fc 	str	r9, [r4, #764]
  48453c:	e35a0000 	cmp	sl, #0	; 0x0
  484540:	0a00000f 	beq	484584 <_ZN18BulletTraceManagerC2Ev+0x824>
  484544:	e59a3000 	ldr	r3, [sl]
  484548:	e3a01001 	mov	r1, #1	; 0x1
  48454c:	e513b00c 	ldr	fp, [r3, #-12]
  484550:	e08a900b 	add	r9, sl, fp
  484554:	e2890004 	add	r0, r9, #4	; 0x4
  484558:	ebfc09c6 	bl	386c78 <__aeabi_uwrite8+0x648>
  48455c:	e3500000 	cmp	r0, #0	; 0x0
  484560:	1a000007 	bne	484584 <_ZN18BulletTraceManagerC2Ev+0x824>
  484564:	e1a00009 	mov	r0, r9
  484568:	e79a300b 	ldr	r3, [sl, fp]
  48456c:	e1a0e00f 	mov	lr, pc
  484570:	e593f008 	ldr	pc, [r3, #8]
  484574:	e79a300b 	ldr	r3, [sl, fp]
  484578:	e1a00009 	mov	r0, r9
  48457c:	e1a0e00f 	mov	lr, pc
  484580:	e593f004 	ldr	pc, [r3, #4]
  484584:	e59da090 	ldr	sl, [sp, #144]
  484588:	e35a0000 	cmp	sl, #0	; 0x0
  48458c:	0a00000f 	beq	4845d0 <_ZN18BulletTraceManagerC2Ev+0x870>
  484590:	e59a3000 	ldr	r3, [sl]
  484594:	e3a01001 	mov	r1, #1	; 0x1
  484598:	e513b00c 	ldr	fp, [r3, #-12]
  48459c:	e08a900b 	add	r9, sl, fp
  4845a0:	e2890004 	add	r0, r9, #4	; 0x4
  4845a4:	ebfc09b3 	bl	386c78 <__aeabi_uwrite8+0x648>
  4845a8:	e3500000 	cmp	r0, #0	; 0x0
  4845ac:	1a000007 	bne	4845d0 <_ZN18BulletTraceManagerC2Ev+0x870>
  4845b0:	e1a00009 	mov	r0, r9
  4845b4:	e79a300b 	ldr	r3, [sl, fp]
  4845b8:	e1a0e00f 	mov	lr, pc
  4845bc:	e593f008 	ldr	pc, [r3, #8]
  4845c0:	e79a300b 	ldr	r3, [sl, fp]
  4845c4:	e1a00009 	mov	r0, r9
  4845c8:	e1a0e00f 	mov	lr, pc
  4845cc:	e593f004 	ldr	pc, [r3, #4]
  4845d0:	e59432fc 	ldr	r3, [r4, #764]
  4845d4:	e3530000 	cmp	r3, #0	; 0x0
  4845d8:	0a00002f 	beq	48469c <_ZN18BulletTraceManagerC2Ev+0x93c>
  4845dc:	e1a00003 	mov	r0, r3
  4845e0:	e3a01000 	mov	r1, #0	; 0x0
  4845e4:	e5933000 	ldr	r3, [r3]
  4845e8:	e287a05f 	add	sl, r7, #95	; 0x5f
  4845ec:	e1a0e00f 	mov	lr, pc
  4845f0:	e593f054 	ldr	pc, [r3, #84]
  4845f4:	e59d2010 	ldr	r2, [sp, #16]
  4845f8:	e085a18a 	add	sl, r5, sl, lsl #3
  4845fc:	e2877001 	add	r7, r7, #1	; 0x1
  484600:	e2844008 	add	r4, r4, #8	; 0x8
  484604:	e7969002 	ldr	r9, [r6, r2]
  484608:	e1a00009 	mov	r0, r9
  48460c:	ebfda6f9 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  484610:	e1a0100a 	mov	r1, sl
  484614:	e5903000 	ldr	r3, [r0]
  484618:	e1a0e00f 	mov	lr, pc
  48461c:	e593f070 	ldr	pc, [r3, #112]
  484620:	e1a00009 	mov	r0, r9
  484624:	ebfda6f3 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  484628:	e28a1004 	add	r1, sl, #4	; 0x4
  48462c:	e5903000 	ldr	r3, [r0]
  484630:	e1a0e00f 	mov	lr, pc
  484634:	e593f070 	ldr	pc, [r3, #112]
  484638:	e3570008 	cmp	r7, #8	; 0x8
  48463c:	1affff70 	bne	484404 <_ZN18BulletTraceManagerC2Ev+0x6a4>
  484640:	e28d10a8 	add	r1, sp, #168	; 0xa8
  484644:	e59d0020 	ldr	r0, [sp, #32]
  484648:	e3a03000 	mov	r3, #0	; 0x0
  48464c:	e521301c 	str	r3, [r1, #-28]!
  484650:	eb006dad 	bl	49fd0c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x226c>
  484654:	e59d008c 	ldr	r0, [sp, #140]
  484658:	e3500000 	cmp	r0, #0	; 0x0
  48465c:	0a000000 	beq	484664 <_ZN18BulletTraceManagerC2Ev+0x904>
  484660:	ebfc13dd 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  484664:	e59d0098 	ldr	r0, [sp, #152]
  484668:	e3500000 	cmp	r0, #0	; 0x0
  48466c:	0a000058 	beq	4847d4 <_ZN18BulletTraceManagerC2Ev+0xa74>
  484670:	eb0068ca 	bl	49e9a0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xf00>
  484674:	e59d0020 	ldr	r0, [sp, #32]
  484678:	ebff41c9 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  48467c:	e59d0098 	ldr	r0, [sp, #152]
  484680:	e3500000 	cmp	r0, #0	; 0x0
  484684:	0a000000 	beq	48468c <_ZN18BulletTraceManagerC2Ev+0x92c>
  484688:	ebfc13d3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  48468c:	e1a00005 	mov	r0, r5
  484690:	e28dd0ac 	add	sp, sp, #172	; 0xac
  484694:	ecbd8b02 	vldmia	sp!, {d8}
  484698:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  48469c:	e59de034 	ldr	lr, [sp, #52]
  4846a0:	e3a010a6 	mov	r1, #166	; 0xa6
  4846a4:	e51f3550 	ldr	r3, [pc, #-1360]	; 48415c <_ZN18BulletTraceManagerC2Ev+0x3fc>
  4846a8:	e59d0030 	ldr	r0, [sp, #48]
  4846ac:	e08f200e 	add	r2, pc, lr
  4846b0:	e08f3003 	add	r3, pc, r3
  4846b4:	ebfbb331 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4846b8:	e59432fc 	ldr	r3, [r4, #764]
  4846bc:	eaffffc6 	b	4845dc <_ZN18BulletTraceManagerC2Ev+0x87c>
  4846c0:	e59d302c 	ldr	r3, [sp, #44]
  4846c4:	e3a010a6 	mov	r1, #166	; 0xa6
  4846c8:	e59d0024 	ldr	r0, [sp, #36]
  4846cc:	e59d2028 	ldr	r2, [sp, #40]
  4846d0:	ebfbb32a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4846d4:	e59432f8 	ldr	r3, [r4, #760]
  4846d8:	eaffff81 	b	4844e4 <_ZN18BulletTraceManagerC2Ev+0x784>
  4846dc:	e51f0584 	ldr	r0, [pc, #-1412]	; 484160 <_ZN18BulletTraceManagerC2Ev+0x400>
  4846e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4846e4:	e51f2588 	ldr	r2, [pc, #-1416]	; 484164 <_ZN18BulletTraceManagerC2Ev+0x404>
  4846e8:	e51f3588 	ldr	r3, [pc, #-1416]	; 484168 <_ZN18BulletTraceManagerC2Ev+0x408>
  4846ec:	e08f0000 	add	r0, pc, r0
  4846f0:	e08f2002 	add	r2, pc, r2
  4846f4:	e08f3003 	add	r3, pc, r3
  4846f8:	ebfbb320 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4846fc:	e59542ec 	ldr	r4, [r5, #748]
  484700:	e5943004 	ldr	r3, [r4, #4]
  484704:	e3530000 	cmp	r3, #0	; 0x0
  484708:	1afffe48 	bne	484030 <_ZN18BulletTraceManagerC2Ev+0x2d0>
  48470c:	e51f05a8 	ldr	r0, [pc, #-1448]	; 48416c <_ZN18BulletTraceManagerC2Ev+0x40c>
  484710:	e3a010a6 	mov	r1, #166	; 0xa6
  484714:	e51f2568 	ldr	r2, [pc, #-1384]	; 4841b4 <_ZN18BulletTraceManagerC2Ev+0x454>
  484718:	e51f3570 	ldr	r3, [pc, #-1392]	; 4841b0 <_ZN18BulletTraceManagerC2Ev+0x450>
  48471c:	e08f0000 	add	r0, pc, r0
  484720:	e08f2002 	add	r2, pc, r2
  484724:	e08f3003 	add	r3, pc, r3
  484728:	ebfbb314 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  48472c:	e5943004 	ldr	r3, [r4, #4]
  484730:	eafffe3e 	b	484030 <_ZN18BulletTraceManagerC2Ev+0x2d0>
  484734:	e51f0590 	ldr	r0, [pc, #-1424]	; 4841ac <_ZN18BulletTraceManagerC2Ev+0x44c>
  484738:	e3a010a6 	mov	r1, #166	; 0xa6
  48473c:	e51f259c 	ldr	r2, [pc, #-1436]	; 4841a8 <_ZN18BulletTraceManagerC2Ev+0x448>
  484740:	e51f35a4 	ldr	r3, [pc, #-1444]	; 4841a4 <_ZN18BulletTraceManagerC2Ev+0x444>
  484744:	e08f0000 	add	r0, pc, r0
  484748:	e08f2002 	add	r2, pc, r2
  48474c:	e08f3003 	add	r3, pc, r3
  484750:	ebfbb30a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  484754:	e59572f0 	ldr	r7, [r5, #752]
  484758:	eafffe96 	b	4841b8 <_ZN18BulletTraceManagerC2Ev+0x458>
  48475c:	e51f05c4 	ldr	r0, [pc, #-1476]	; 4841a0 <_ZN18BulletTraceManagerC2Ev+0x440>
  484760:	e3a010a6 	mov	r1, #166	; 0xa6
  484764:	e51f25d0 	ldr	r2, [pc, #-1488]	; 48419c <_ZN18BulletTraceManagerC2Ev+0x43c>
  484768:	e51f35d8 	ldr	r3, [pc, #-1496]	; 484198 <_ZN18BulletTraceManagerC2Ev+0x438>
  48476c:	e08f0000 	add	r0, pc, r0
  484770:	e08f2002 	add	r2, pc, r2
  484774:	e08f3003 	add	r3, pc, r3
  484778:	ebfbb300 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  48477c:	e59572f0 	ldr	r7, [r5, #752]
  484780:	eafffeb1 	b	48424c <_ZN18BulletTraceManagerC2Ev+0x4ec>
  484784:	e51f05f8 	ldr	r0, [pc, #-1528]	; 484194 <_ZN18BulletTraceManagerC2Ev+0x434>
  484788:	e3a010a6 	mov	r1, #166	; 0xa6
  48478c:	e51f2604 	ldr	r2, [pc, #-1540]	; 484190 <_ZN18BulletTraceManagerC2Ev+0x430>
  484790:	e51f360c 	ldr	r3, [pc, #-1548]	; 48418c <_ZN18BulletTraceManagerC2Ev+0x42c>
  484794:	e08f0000 	add	r0, pc, r0
  484798:	e08f2002 	add	r2, pc, r2
  48479c:	e08f3003 	add	r3, pc, r3
  4847a0:	ebfbb2f6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4847a4:	e59532f0 	ldr	r3, [r5, #752]
  4847a8:	eafffecc 	b	4842e0 <_ZN18BulletTraceManagerC2Ev+0x580>
  4847ac:	e51f062c 	ldr	r0, [pc, #-1580]	; 484188 <_ZN18BulletTraceManagerC2Ev+0x428>
  4847b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4847b4:	e51f2638 	ldr	r2, [pc, #-1592]	; 484184 <_ZN18BulletTraceManagerC2Ev+0x424>
  4847b8:	e51f3640 	ldr	r3, [pc, #-1600]	; 484180 <_ZN18BulletTraceManagerC2Ev+0x420>
  4847bc:	e08f0000 	add	r0, pc, r0
  4847c0:	e08f2002 	add	r2, pc, r2
  4847c4:	e08f3003 	add	r3, pc, r3
  4847c8:	ebfbb2ec 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4847cc:	e59dc098 	ldr	ip, [sp, #152]
  4847d0:	eafffece 	b	484310 <_ZN18BulletTraceManagerC2Ev+0x5b0>
  4847d4:	e51f0660 	ldr	r0, [pc, #-1632]	; 48417c <_ZN18BulletTraceManagerC2Ev+0x41c>
  4847d8:	e3a010a6 	mov	r1, #166	; 0xa6
  4847dc:	e51f266c 	ldr	r2, [pc, #-1644]	; 484178 <_ZN18BulletTraceManagerC2Ev+0x418>
  4847e0:	e51f3674 	ldr	r3, [pc, #-1652]	; 484174 <_ZN18BulletTraceManagerC2Ev+0x414>
  4847e4:	e08f0000 	add	r0, pc, r0
  4847e8:	e08f2002 	add	r2, pc, r2
  4847ec:	e08f3003 	add	r3, pc, r3
  4847f0:	ebfbb2e2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4847f4:	e59d0098 	ldr	r0, [sp, #152]
  4847f8:	eaffff9c 	b	484670 <_ZN18BulletTraceManagerC2Ev+0x910>
