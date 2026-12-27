/* _ZN4BoatC1Eb
 * Boat::Boat(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6462
 * Address: 0x004d7f38  Size: 0x39c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 6462
 * Status: analysis listing
 */

004d7f38 <_ZN4BoatC1Eb>:
  4d7f38:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4d7f3c:	e59f5370 	ldr	r5, [pc, #880]	; 4d82b4 <_ZN4BoatC1Eb+0x37c>
  4d7f40:	e24dd028 	sub	sp, sp, #40	; 0x28
  4d7f44:	e1a04000 	mov	r4, r0
  4d7f48:	eb05079f 	bl	619dcc <_ZN7VehicleC2Eb>
  4d7f4c:	e59f2364 	ldr	r2, [pc, #868]	; 4d82b8 <_ZN4BoatC1Eb+0x380>
  4d7f50:	e08f5005 	add	r5, pc, r5
  4d7f54:	e59f6360 	ldr	r6, [pc, #864]	; 4d82bc <_ZN4BoatC1Eb+0x384>
  4d7f58:	e59f1360 	ldr	r1, [pc, #864]	; 4d82c0 <_ZN4BoatC1Eb+0x388>
  4d7f5c:	eddf7ad2 	flds	s15, [pc, #840]
  4d7f60:	e7952002 	ldr	r2, [r5, r2]
  4d7f64:	ee17ca90 	fmrs	ip, s15
  4d7f68:	e7950006 	ldr	r0, [r5, r6]
  4d7f6c:	e3a03000 	mov	r3, #0	; 0x0
  4d7f70:	e584c844 	str	ip, [r4, #2116]
  4d7f74:	e282cf79 	add	ip, r2, #484	; 0x1e4
  4d7f78:	e7951001 	ldr	r1, [r5, r1]
  4d7f7c:	e2822008 	add	r2, r2, #8	; 0x8
  4d7f80:	e584c004 	str	ip, [r4, #4]
  4d7f84:	e300c858 	movw	ip, #2136	; 0x858
  4d7f88:	e5843870 	str	r3, [r4, #2160]
  4d7f8c:	eddf7ac7 	flds	s15, [pc, #796]
  4d7f90:	e2811008 	add	r1, r1, #8	; 0x8
  4d7f94:	ee17ea90 	fmrs	lr, s15
  4d7f98:	e3e08000 	mvn	r8, #0	; 0x0
  4d7f9c:	e584e84c 	str	lr, [r4, #2124]
  4d7fa0:	e3e09000 	mvn	r9, #0	; 0x0
  4d7fa4:	e18480fc 	strd	r8, [r4, ip]
  4d7fa8:	e5842000 	str	r2, [r4]
  4d7fac:	e5841850 	str	r1, [r4, #2128]
  4d7fb0:	e5843848 	str	r3, [r4, #2120]
  4d7fb4:	e5843860 	str	r3, [r4, #2144]
  4d7fb8:	e5843864 	str	r3, [r4, #2148]
  4d7fbc:	e5843868 	str	r3, [r4, #2152]
  4d7fc0:	e584386c 	str	r3, [r4, #2156]
  4d7fc4:	e5902000 	ldr	r2, [r0]
  4d7fc8:	e1520003 	cmp	r2, r3
  4d7fcc:	0a000083 	beq	4d81e0 <_ZN4BoatC1Eb+0x2a8>
  4d7fd0:	e59f12ec 	ldr	r1, [pc, #748]	; 4d82c4 <_ZN4BoatC1Eb+0x38c>
  4d7fd4:	e3a03004 	mov	r3, #4	; 0x4
  4d7fd8:	e3a02042 	mov	r2, #66	; 0x42
  4d7fdc:	e58432dc 	str	r3, [r4, #732]
  4d7fe0:	e08f1001 	add	r1, pc, r1
  4d7fe4:	e3a03002 	mov	r3, #2	; 0x2
  4d7fe8:	e3a00d05 	mov	r0, #320	; 0x140
  4d7fec:	ebfad0ae 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d7ff0:	eddf7aae 	flds	s15, [pc, #696]
  4d7ff4:	e3a01000 	mov	r1, #0	; 0x0
  4d7ff8:	e28030f0 	add	r3, r0, #240	; 0xf0
  4d7ffc:	e280c050 	add	ip, r0, #80	; 0x50
  4d8000:	e28020a0 	add	r2, r0, #160	; 0xa0
  4d8004:	edc07a03 	fsts	s15, [r0, #12]
  4d8008:	edc07a04 	fsts	s15, [r0, #16]
  4d800c:	edc07a05 	fsts	s15, [r0, #20]
  4d8010:	edc07a06 	fsts	s15, [r0, #24]
  4d8014:	edc07a07 	fsts	s15, [r0, #28]
  4d8018:	edc07a08 	fsts	s15, [r0, #32]
  4d801c:	edc07a09 	fsts	s15, [r0, #36]
  4d8020:	edc07a0a 	fsts	s15, [r0, #40]
  4d8024:	edc07a0b 	fsts	s15, [r0, #44]
  4d8028:	edc07a0c 	fsts	s15, [r0, #48]
  4d802c:	edc07a0e 	fsts	s15, [r0, #56]
  4d8030:	edc07a0f 	fsts	s15, [r0, #60]
  4d8034:	edc07a10 	fsts	s15, [r0, #64]
  4d8038:	edc07a13 	fsts	s15, [r0, #76]
  4d803c:	e5801000 	str	r1, [r0]
  4d8040:	e5801004 	str	r1, [r0, #4]
  4d8044:	e5c01008 	strb	r1, [r0, #8]
  4d8048:	e5c01034 	strb	r1, [r0, #52]
  4d804c:	e5801044 	str	r1, [r0, #68]
  4d8050:	e5c01048 	strb	r1, [r0, #72]
  4d8054:	e5801050 	str	r1, [r0, #80]
  4d8058:	edcc7a03 	fsts	s15, [ip, #12]
  4d805c:	e58c1004 	str	r1, [ip, #4]
  4d8060:	edcc7a04 	fsts	s15, [ip, #16]
  4d8064:	e5cc1008 	strb	r1, [ip, #8]
  4d8068:	edcc7a05 	fsts	s15, [ip, #20]
  4d806c:	edcc7a06 	fsts	s15, [ip, #24]
  4d8070:	edcc7a07 	fsts	s15, [ip, #28]
  4d8074:	edcc7a08 	fsts	s15, [ip, #32]
  4d8078:	edcc7a09 	fsts	s15, [ip, #36]
  4d807c:	edcc7a0a 	fsts	s15, [ip, #40]
  4d8080:	edcc7a0b 	fsts	s15, [ip, #44]
  4d8084:	edcc7a0c 	fsts	s15, [ip, #48]
  4d8088:	e5cc1034 	strb	r1, [ip, #52]
  4d808c:	edcc7a13 	fsts	s15, [ip, #76]
  4d8090:	edcc7a0e 	fsts	s15, [ip, #56]
  4d8094:	edcc7a0f 	fsts	s15, [ip, #60]
  4d8098:	edcc7a10 	fsts	s15, [ip, #64]
  4d809c:	e58c1044 	str	r1, [ip, #68]
  4d80a0:	e5cc1048 	strb	r1, [ip, #72]
  4d80a4:	e58010a0 	str	r1, [r0, #160]
  4d80a8:	edc27a13 	fsts	s15, [r2, #76]
  4d80ac:	e5821004 	str	r1, [r2, #4]
  4d80b0:	edc27a03 	fsts	s15, [r2, #12]
  4d80b4:	e5c21008 	strb	r1, [r2, #8]
  4d80b8:	edc27a04 	fsts	s15, [r2, #16]
  4d80bc:	edc27a05 	fsts	s15, [r2, #20]
  4d80c0:	edc27a06 	fsts	s15, [r2, #24]
  4d80c4:	edc27a07 	fsts	s15, [r2, #28]
  4d80c8:	edc27a08 	fsts	s15, [r2, #32]
  4d80cc:	edc27a09 	fsts	s15, [r2, #36]
  4d80d0:	edc27a0a 	fsts	s15, [r2, #40]
  4d80d4:	edc27a0b 	fsts	s15, [r2, #44]
  4d80d8:	edc27a0c 	fsts	s15, [r2, #48]
  4d80dc:	e5c21034 	strb	r1, [r2, #52]
  4d80e0:	edc27a0e 	fsts	s15, [r2, #56]
  4d80e4:	edc27a0f 	fsts	s15, [r2, #60]
  4d80e8:	edc27a10 	fsts	s15, [r2, #64]
  4d80ec:	e5821044 	str	r1, [r2, #68]
  4d80f0:	e5c21048 	strb	r1, [r2, #72]
  4d80f4:	e58010f0 	str	r1, [r0, #240]
  4d80f8:	edc37a03 	fsts	s15, [r3, #12]
  4d80fc:	e5831004 	str	r1, [r3, #4]
  4d8100:	edc37a04 	fsts	s15, [r3, #16]
  4d8104:	e5c31008 	strb	r1, [r3, #8]
  4d8108:	edc37a05 	fsts	s15, [r3, #20]
  4d810c:	edc37a06 	fsts	s15, [r3, #24]
  4d8110:	edc37a07 	fsts	s15, [r3, #28]
  4d8114:	edc37a13 	fsts	s15, [r3, #76]
  4d8118:	edc37a08 	fsts	s15, [r3, #32]
  4d811c:	edc37a09 	fsts	s15, [r3, #36]
  4d8120:	edc37a0a 	fsts	s15, [r3, #40]
  4d8124:	edc37a0b 	fsts	s15, [r3, #44]
  4d8128:	edc37a0c 	fsts	s15, [r3, #48]
  4d812c:	e5c31034 	strb	r1, [r3, #52]
  4d8130:	edc37a0e 	fsts	s15, [r3, #56]
  4d8134:	edc37a0f 	fsts	s15, [r3, #60]
  4d8138:	edc37a10 	fsts	s15, [r3, #64]
  4d813c:	e5831044 	str	r1, [r3, #68]
  4d8140:	e5c31048 	strb	r1, [r3, #72]
  4d8144:	e59432dc 	ldr	r3, [r4, #732]
  4d8148:	e58402e0 	str	r0, [r4, #736]
  4d814c:	e1530001 	cmp	r3, r1
  4d8150:	da00001d 	ble	4d81cc <_ZN4BoatC1Eb+0x294>
  4d8154:	e1a0c001 	mov	ip, r1
  4d8158:	e1a02001 	mov	r2, r1
  4d815c:	ea000000 	b	4d8164 <_ZN4BoatC1Eb+0x22c>
  4d8160:	e59402e0 	ldr	r0, [r4, #736]
  4d8164:	e0803001 	add	r3, r0, r1
  4d8168:	e7802001 	str	r2, [r0, r1]
  4d816c:	edc37a13 	fsts	s15, [r3, #76]
  4d8170:	edc37a03 	fsts	s15, [r3, #12]
  4d8174:	e5832004 	str	r2, [r3, #4]
  4d8178:	edc37a04 	fsts	s15, [r3, #16]
  4d817c:	e5c32008 	strb	r2, [r3, #8]
  4d8180:	edc37a05 	fsts	s15, [r3, #20]
  4d8184:	edc37a06 	fsts	s15, [r3, #24]
  4d8188:	edc37a07 	fsts	s15, [r3, #28]
  4d818c:	edc37a08 	fsts	s15, [r3, #32]
  4d8190:	edc37a09 	fsts	s15, [r3, #36]
  4d8194:	edc37a0a 	fsts	s15, [r3, #40]
  4d8198:	edc37a0b 	fsts	s15, [r3, #44]
  4d819c:	edc37a0c 	fsts	s15, [r3, #48]
  4d81a0:	e5c32034 	strb	r2, [r3, #52]
  4d81a4:	edc37a10 	fsts	s15, [r3, #64]
  4d81a8:	edc37a0f 	fsts	s15, [r3, #60]
  4d81ac:	edc37a0e 	fsts	s15, [r3, #56]
  4d81b0:	e5832044 	str	r2, [r3, #68]
  4d81b4:	e5c32048 	strb	r2, [r3, #72]
  4d81b8:	e28cc001 	add	ip, ip, #1	; 0x1
  4d81bc:	e59432dc 	ldr	r3, [r4, #732]
  4d81c0:	e2811050 	add	r1, r1, #80	; 0x50
  4d81c4:	e153000c 	cmp	r3, ip
  4d81c8:	caffffe4 	bgt	4d8160 <_ZN4BoatC1Eb+0x228>
  4d81cc:	e3a03001 	mov	r3, #1	; 0x1
  4d81d0:	e1a00004 	mov	r0, r4
  4d81d4:	e5c43795 	strb	r3, [r4, #1941]
  4d81d8:	e28dd028 	add	sp, sp, #40	; 0x28
  4d81dc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4d81e0:	e59f10e0 	ldr	r1, [pc, #224]	; 4d82c8 <_ZN4BoatC1Eb+0x390>
  4d81e4:	e28da008 	add	sl, sp, #8	; 0x8
  4d81e8:	e1a0000a 	mov	r0, sl
  4d81ec:	e28d8024 	add	r8, sp, #36	; 0x24
  4d81f0:	e08f1001 	add	r1, pc, r1
  4d81f4:	e28d7020 	add	r7, sp, #32	; 0x20
  4d81f8:	eb0b6391 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  4d81fc:	ebfae4f1 	bl	3915c8 <_Z14GetVideoDriverv>
  4d8200:	e1a09000 	mov	r9, r0
  4d8204:	e1a00008 	mov	r0, r8
  4d8208:	eb01144e 	bl	51d348 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x248c>
  4d820c:	e59f30b8 	ldr	r3, [pc, #184]	; 4d82cc <_ZN4BoatC1Eb+0x394>
  4d8210:	e1a02009 	mov	r2, r9
  4d8214:	e1a00007 	mov	r0, r7
  4d8218:	e08f3003 	add	r3, pc, r3
  4d821c:	e1a0100a 	mov	r1, sl
  4d8220:	e58d8000 	str	r8, [sp]
  4d8224:	eb0b6c6d 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  4d8228:	e59d3024 	ldr	r3, [sp, #36]
  4d822c:	e3530000 	cmp	r3, #0	; 0x0
  4d8230:	0a000003 	beq	4d8244 <_ZN4BoatC1Eb+0x30c>
  4d8234:	e5932000 	ldr	r2, [r3]
  4d8238:	e512000c 	ldr	r0, [r2, #-12]
  4d823c:	e0830000 	add	r0, r3, r0
  4d8240:	ebfac4e5 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8244:	e3a02000 	mov	r2, #0	; 0x0
  4d8248:	e28d801c 	add	r8, sp, #28	; 0x1c
  4d824c:	e1a03002 	mov	r3, r2
  4d8250:	e1a00008 	mov	r0, r8
  4d8254:	e1a01007 	mov	r1, r7
  4d8258:	eb09cd2e 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  4d825c:	e7955006 	ldr	r5, [r5, r6]
  4d8260:	e1a01008 	mov	r1, r8
  4d8264:	e1a00005 	mov	r0, r5
  4d8268:	ebfc724b 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  4d826c:	e1a00008 	mov	r0, r8
  4d8270:	ebfc71eb 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4d8274:	e1a00005 	mov	r0, r5
  4d8278:	ebfc71ff 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4d827c:	e1a05000 	mov	r5, r0
  4d8280:	e1a00007 	mov	r0, r7
  4d8284:	ebfed05f 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  4d8288:	e59f1040 	ldr	r1, [pc, #64]	; 4d82d0 <_ZN4BoatC1Eb+0x398>
  4d828c:	e08f1001 	add	r1, pc, r1
  4d8290:	eb09d78d 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4d8294:	e5c50008 	strb	r0, [r5, #8]
  4d8298:	e1a00007 	mov	r0, r7
  4d829c:	ebfc7251 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  4d82a0:	e1a0000a 	mov	r0, sl
  4d82a4:	eb0b64ac 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4d82a8:	eaffff48 	b	4d7fd0 <_ZN4BoatC1Eb+0x98>
  4d82ac:	3cf5c28f 	.word	0x3cf5c28f
  4d82b0:	00000000 	.word	0x00000000
  4d82b4:	009ad554 	.word	0x009ad554
  4d82b8:	00004788 	.word	0x00004788
  4d82bc:	00002640 	.word	0x00002640
  4d82c0:	00002e28 	.word	0x00002e28
  4d82c4:	0086b6c0 	.word	0x0086b6c0
  4d82c8:	008547e4 	.word	0x008547e4
  4d82cc:	0086b464 	.word	0x0086b464
  4d82d0:	008ecc4c 	.word	0x008ecc4c
