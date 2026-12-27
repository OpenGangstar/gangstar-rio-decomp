/* _ZN4Boat21loadExtraNodeElementsEv
 * Boat::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29598
 * Address: 0x004d8ea8  Size: 0x754
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 29598
 * Status: analysis listing
 */

004d8ea8 <_ZN4Boat21loadExtraNodeElementsEv>:
  4d8ea8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4d8eac:	e5901024 	ldr	r1, [r0, #36]
  4d8eb0:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4d8eb4:	e1a04000 	mov	r4, r0
  4d8eb8:	e3510000 	cmp	r1, #0	; 0x0
  4d8ebc:	e59052e0 	ldr	r5, [r0, #736]
  4d8ec0:	0a00015b 	beq	4d9434 <_ZN4Boat21loadExtraNodeElementsEv+0x58c>
  4d8ec4:	e59f2680 	ldr	r2, [pc, #1664]	; 4d954c <_ZN4Boat21loadExtraNodeElementsEv+0x6a4>
  4d8ec8:	e28d0034 	add	r0, sp, #52	; 0x34
  4d8ecc:	e08f2002 	add	r2, pc, r2
  4d8ed0:	eb06feba 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8ed4:	e59d3034 	ldr	r3, [sp, #52]
  4d8ed8:	e5853000 	str	r3, [r5]
  4d8edc:	e59d3034 	ldr	r3, [sp, #52]
  4d8ee0:	e3530000 	cmp	r3, #0	; 0x0
  4d8ee4:	0a000003 	beq	4d8ef8 <_ZN4Boat21loadExtraNodeElementsEv+0x50>
  4d8ee8:	e5932000 	ldr	r2, [r3]
  4d8eec:	e512000c 	ldr	r0, [r2, #-12]
  4d8ef0:	e0830000 	add	r0, r3, r0
  4d8ef4:	ebfac1b8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8ef8:	e5941024 	ldr	r1, [r4, #36]
  4d8efc:	e59452e0 	ldr	r5, [r4, #736]
  4d8f00:	e3510000 	cmp	r1, #0	; 0x0
  4d8f04:	0a000154 	beq	4d945c <_ZN4Boat21loadExtraNodeElementsEv+0x5b4>
  4d8f08:	e59f2640 	ldr	r2, [pc, #1600]	; 4d9550 <_ZN4Boat21loadExtraNodeElementsEv+0x6a8>
  4d8f0c:	e28d0030 	add	r0, sp, #48	; 0x30
  4d8f10:	e08f2002 	add	r2, pc, r2
  4d8f14:	eb06fea9 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8f18:	e59d3030 	ldr	r3, [sp, #48]
  4d8f1c:	e58530a0 	str	r3, [r5, #160]
  4d8f20:	e59d3030 	ldr	r3, [sp, #48]
  4d8f24:	e3530000 	cmp	r3, #0	; 0x0
  4d8f28:	0a000003 	beq	4d8f3c <_ZN4Boat21loadExtraNodeElementsEv+0x94>
  4d8f2c:	e5932000 	ldr	r2, [r3]
  4d8f30:	e512000c 	ldr	r0, [r2, #-12]
  4d8f34:	e0830000 	add	r0, r3, r0
  4d8f38:	ebfac1a7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8f3c:	e5941024 	ldr	r1, [r4, #36]
  4d8f40:	e3510000 	cmp	r1, #0	; 0x0
  4d8f44:	0a000112 	beq	4d9394 <_ZN4Boat21loadExtraNodeElementsEv+0x4ec>
  4d8f48:	e59f2604 	ldr	r2, [pc, #1540]	; 4d9554 <_ZN4Boat21loadExtraNodeElementsEv+0x6ac>
  4d8f4c:	e28d002c 	add	r0, sp, #44	; 0x2c
  4d8f50:	e08f2002 	add	r2, pc, r2
  4d8f54:	eb06fe99 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8f58:	e59d302c 	ldr	r3, [sp, #44]
  4d8f5c:	e3530000 	cmp	r3, #0	; 0x0
  4d8f60:	e58430dc 	str	r3, [r4, #220]
  4d8f64:	0a000003 	beq	4d8f78 <_ZN4Boat21loadExtraNodeElementsEv+0xd0>
  4d8f68:	e5932000 	ldr	r2, [r3]
  4d8f6c:	e512000c 	ldr	r0, [r2, #-12]
  4d8f70:	e0830000 	add	r0, r3, r0
  4d8f74:	ebfac198 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8f78:	e5941024 	ldr	r1, [r4, #36]
  4d8f7c:	e3510000 	cmp	r1, #0	; 0x0
  4d8f80:	0a00010d 	beq	4d93bc <_ZN4Boat21loadExtraNodeElementsEv+0x514>
  4d8f84:	e59f25cc 	ldr	r2, [pc, #1484]	; 4d9558 <_ZN4Boat21loadExtraNodeElementsEv+0x6b0>
  4d8f88:	e28d0028 	add	r0, sp, #40	; 0x28
  4d8f8c:	e08f2002 	add	r2, pc, r2
  4d8f90:	eb06fe8a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8f94:	e59d3028 	ldr	r3, [sp, #40]
  4d8f98:	e3530000 	cmp	r3, #0	; 0x0
  4d8f9c:	e584381c 	str	r3, [r4, #2076]
  4d8fa0:	0a000003 	beq	4d8fb4 <_ZN4Boat21loadExtraNodeElementsEv+0x10c>
  4d8fa4:	e5932000 	ldr	r2, [r3]
  4d8fa8:	e512000c 	ldr	r0, [r2, #-12]
  4d8fac:	e0830000 	add	r0, r3, r0
  4d8fb0:	ebfac189 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8fb4:	e5941024 	ldr	r1, [r4, #36]
  4d8fb8:	e3510000 	cmp	r1, #0	; 0x0
  4d8fbc:	0a000108 	beq	4d93e4 <_ZN4Boat21loadExtraNodeElementsEv+0x53c>
  4d8fc0:	e59f2594 	ldr	r2, [pc, #1428]	; 4d955c <_ZN4Boat21loadExtraNodeElementsEv+0x6b4>
  4d8fc4:	e28d0024 	add	r0, sp, #36	; 0x24
  4d8fc8:	e08f2002 	add	r2, pc, r2
  4d8fcc:	eb06fe7b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d8fd0:	e59d3024 	ldr	r3, [sp, #36]
  4d8fd4:	e3530000 	cmp	r3, #0	; 0x0
  4d8fd8:	e5843824 	str	r3, [r4, #2084]
  4d8fdc:	0a000003 	beq	4d8ff0 <_ZN4Boat21loadExtraNodeElementsEv+0x148>
  4d8fe0:	e5932000 	ldr	r2, [r3]
  4d8fe4:	e512000c 	ldr	r0, [r2, #-12]
  4d8fe8:	e0830000 	add	r0, r3, r0
  4d8fec:	ebfac17a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8ff0:	e5941024 	ldr	r1, [r4, #36]
  4d8ff4:	e3510000 	cmp	r1, #0	; 0x0
  4d8ff8:	0a000103 	beq	4d940c <_ZN4Boat21loadExtraNodeElementsEv+0x564>
  4d8ffc:	e59f255c 	ldr	r2, [pc, #1372]	; 4d9560 <_ZN4Boat21loadExtraNodeElementsEv+0x6b8>
  4d9000:	e28d0020 	add	r0, sp, #32	; 0x20
  4d9004:	e08f2002 	add	r2, pc, r2
  4d9008:	eb06fe6c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d900c:	e59d3020 	ldr	r3, [sp, #32]
  4d9010:	e3530000 	cmp	r3, #0	; 0x0
  4d9014:	e5843820 	str	r3, [r4, #2080]
  4d9018:	0a000003 	beq	4d902c <_ZN4Boat21loadExtraNodeElementsEv+0x184>
  4d901c:	e5932000 	ldr	r2, [r3]
  4d9020:	e512000c 	ldr	r0, [r2, #-12]
  4d9024:	e0830000 	add	r0, r3, r0
  4d9028:	ebfac16b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d902c:	e5941024 	ldr	r1, [r4, #36]
  4d9030:	e3510000 	cmp	r1, #0	; 0x0
  4d9034:	0a00011c 	beq	4d94ac <_ZN4Boat21loadExtraNodeElementsEv+0x604>
  4d9038:	e59f2524 	ldr	r2, [pc, #1316]	; 4d9564 <_ZN4Boat21loadExtraNodeElementsEv+0x6bc>
  4d903c:	e28d001c 	add	r0, sp, #28	; 0x1c
  4d9040:	e08f2002 	add	r2, pc, r2
  4d9044:	eb06fe5d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d9048:	e59d301c 	ldr	r3, [sp, #28]
  4d904c:	e3530000 	cmp	r3, #0	; 0x0
  4d9050:	e5843828 	str	r3, [r4, #2088]
  4d9054:	0a000003 	beq	4d9068 <_ZN4Boat21loadExtraNodeElementsEv+0x1c0>
  4d9058:	e5932000 	ldr	r2, [r3]
  4d905c:	e512000c 	ldr	r0, [r2, #-12]
  4d9060:	e0830000 	add	r0, r3, r0
  4d9064:	ebfac15c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d9068:	e5941024 	ldr	r1, [r4, #36]
  4d906c:	e3510000 	cmp	r1, #0	; 0x0
  4d9070:	0a000117 	beq	4d94d4 <_ZN4Boat21loadExtraNodeElementsEv+0x62c>
  4d9074:	e59f24ec 	ldr	r2, [pc, #1260]	; 4d9568 <_ZN4Boat21loadExtraNodeElementsEv+0x6c0>
  4d9078:	e28d0018 	add	r0, sp, #24	; 0x18
  4d907c:	e08f2002 	add	r2, pc, r2
  4d9080:	eb06fe4e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4d9084:	e59d3018 	ldr	r3, [sp, #24]
  4d9088:	e3530000 	cmp	r3, #0	; 0x0
  4d908c:	e584382c 	str	r3, [r4, #2092]
  4d9090:	0a000003 	beq	4d90a4 <_ZN4Boat21loadExtraNodeElementsEv+0x1fc>
  4d9094:	e5932000 	ldr	r2, [r3]
  4d9098:	e512000c 	ldr	r0, [r2, #-12]
  4d909c:	e0830000 	add	r0, r3, r0
  4d90a0:	ebfac14d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d90a4:	ebfc31cf 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4d90a8:	e5943828 	ldr	r3, [r4, #2088]
  4d90ac:	e3530000 	cmp	r3, #0	; 0x0
  4d90b0:	e1a06000 	mov	r6, r0
  4d90b4:	0a0000b2 	beq	4d9384 <_ZN4Boat21loadExtraNodeElementsEv+0x4dc>
  4d90b8:	e59f34ac 	ldr	r3, [pc, #1196]	; 4d956c <_ZN4Boat21loadExtraNodeElementsEv+0x6c4>
  4d90bc:	e79f3003 	ldr	r3, [pc, r3]
  4d90c0:	e5933000 	ldr	r3, [r3]
  4d90c4:	e5932098 	ldr	r2, [r3, #152]
  4d90c8:	e5935094 	ldr	r5, [r3, #148]
  4d90cc:	e593308c 	ldr	r3, [r3, #140]
  4d90d0:	e0855002 	add	r5, r5, r2
  4d90d4:	e1550003 	cmp	r5, r3
  4d90d8:	a1a05003 	movge	r5, r3
  4d90dc:	ebfc31c1 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4d90e0:	e59f1488 	ldr	r1, [pc, #1160]	; 4d9570 <_ZN4Boat21loadExtraNodeElementsEv+0x6c8>
  4d90e4:	e3a03000 	mov	r3, #0	; 0x0
  4d90e8:	e1a02005 	mov	r2, r5
  4d90ec:	e08f1001 	add	r1, pc, r1
  4d90f0:	ebfc32b1 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4d90f4:	e5943828 	ldr	r3, [r4, #2088]
  4d90f8:	e3530000 	cmp	r3, #0	; 0x0
  4d90fc:	e5840838 	str	r0, [r4, #2104]
  4d9100:	0a000035 	beq	4d91dc <_ZN4Boat21loadExtraNodeElementsEv+0x334>
  4d9104:	e3a05000 	mov	r5, #0	; 0x0
  4d9108:	e1a01000 	mov	r1, r0
  4d910c:	e1a02005 	mov	r2, r5
  4d9110:	e1a03005 	mov	r3, r5
  4d9114:	e1a00006 	mov	r0, r6
  4d9118:	e3a0c001 	mov	ip, #1	; 0x1
  4d911c:	e88d1020 	stm	sp, {r5, ip}
  4d9120:	ebfc34b9 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4d9124:	e1a01005 	mov	r1, r5
  4d9128:	e5840830 	str	r0, [r4, #2096]
  4d912c:	e5903000 	ldr	r3, [r0]
  4d9130:	e1a0e00f 	mov	lr, pc
  4d9134:	e593f054 	ldr	pc, [r3, #84]
  4d9138:	e5940830 	ldr	r0, [r4, #2096]
  4d913c:	eb06fd52 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4d9140:	e5905000 	ldr	r5, [r0]
  4d9144:	e5953008 	ldr	r3, [r5, #8]
  4d9148:	e3530000 	cmp	r3, #0	; 0x0
  4d914c:	0a0000f4 	beq	4d9524 <_ZN4Boat21loadExtraNodeElementsEv+0x67c>
  4d9150:	e1a00003 	mov	r0, r3
  4d9154:	e5933000 	ldr	r3, [r3]
  4d9158:	e1a0e00f 	mov	lr, pc
  4d915c:	e593f044 	ldr	pc, [r3, #68]
  4d9160:	e5903000 	ldr	r3, [r0]
  4d9164:	e3530000 	cmp	r3, #0	; 0x0
  4d9168:	0a000004 	beq	4d9180 <_ZN4Boat21loadExtraNodeElementsEv+0x2d8>
  4d916c:	e1a00003 	mov	r0, r3
  4d9170:	e3a01000 	mov	r1, #0	; 0x0
  4d9174:	e5933000 	ldr	r3, [r3]
  4d9178:	e1a0e00f 	mov	lr, pc
  4d917c:	e593f044 	ldr	pc, [r3, #68]
  4d9180:	e5945828 	ldr	r5, [r4, #2088]
  4d9184:	e5943830 	ldr	r3, [r4, #2096]
  4d9188:	e5952000 	ldr	r2, [r5]
  4d918c:	e3530000 	cmp	r3, #0	; 0x0
  4d9190:	e5927070 	ldr	r7, [r2, #112]
  4d9194:	e58d3014 	str	r3, [sp, #20]
  4d9198:	0a000005 	beq	4d91b4 <_ZN4Boat21loadExtraNodeElementsEv+0x30c>
  4d919c:	e5932000 	ldr	r2, [r3]
  4d91a0:	e3a01001 	mov	r1, #1	; 0x1
  4d91a4:	e512000c 	ldr	r0, [r2, #-12]
  4d91a8:	e2800004 	add	r0, r0, #4	; 0x4
  4d91ac:	e0830000 	add	r0, r3, r0
  4d91b0:	ebfab6a2 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d91b4:	e1a00005 	mov	r0, r5
  4d91b8:	e28d1014 	add	r1, sp, #20	; 0x14
  4d91bc:	e12fff37 	blx	r7
  4d91c0:	e59d3014 	ldr	r3, [sp, #20]
  4d91c4:	e3530000 	cmp	r3, #0	; 0x0
  4d91c8:	0a000003 	beq	4d91dc <_ZN4Boat21loadExtraNodeElementsEv+0x334>
  4d91cc:	e5932000 	ldr	r2, [r3]
  4d91d0:	e512000c 	ldr	r0, [r2, #-12]
  4d91d4:	e0830000 	add	r0, r3, r0
  4d91d8:	ebfac0ff 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d91dc:	e594382c 	ldr	r3, [r4, #2092]
  4d91e0:	e3530000 	cmp	r3, #0	; 0x0
  4d91e4:	0a000035 	beq	4d92c0 <_ZN4Boat21loadExtraNodeElementsEv+0x418>
  4d91e8:	e3a05000 	mov	r5, #0	; 0x0
  4d91ec:	e5941838 	ldr	r1, [r4, #2104]
  4d91f0:	e1a02005 	mov	r2, r5
  4d91f4:	e1a03005 	mov	r3, r5
  4d91f8:	e1a00006 	mov	r0, r6
  4d91fc:	e3a0c001 	mov	ip, #1	; 0x1
  4d9200:	e88d1020 	stm	sp, {r5, ip}
  4d9204:	ebfc3480 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4d9208:	e1a01005 	mov	r1, r5
  4d920c:	e5840834 	str	r0, [r4, #2100]
  4d9210:	e5903000 	ldr	r3, [r0]
  4d9214:	e1a0e00f 	mov	lr, pc
  4d9218:	e593f054 	ldr	pc, [r3, #84]
  4d921c:	e5940834 	ldr	r0, [r4, #2100]
  4d9220:	eb06fd19 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4d9224:	e5905000 	ldr	r5, [r0]
  4d9228:	e5953008 	ldr	r3, [r5, #8]
  4d922c:	e3530000 	cmp	r3, #0	; 0x0
  4d9230:	0a0000b1 	beq	4d94fc <_ZN4Boat21loadExtraNodeElementsEv+0x654>
  4d9234:	e1a00003 	mov	r0, r3
  4d9238:	e5933000 	ldr	r3, [r3]
  4d923c:	e1a0e00f 	mov	lr, pc
  4d9240:	e593f044 	ldr	pc, [r3, #68]
  4d9244:	e5903000 	ldr	r3, [r0]
  4d9248:	e3530000 	cmp	r3, #0	; 0x0
  4d924c:	0a000004 	beq	4d9264 <_ZN4Boat21loadExtraNodeElementsEv+0x3bc>
  4d9250:	e1a00003 	mov	r0, r3
  4d9254:	e3a01000 	mov	r1, #0	; 0x0
  4d9258:	e5933000 	ldr	r3, [r3]
  4d925c:	e1a0e00f 	mov	lr, pc
  4d9260:	e593f044 	ldr	pc, [r3, #68]
  4d9264:	e594582c 	ldr	r5, [r4, #2092]
  4d9268:	e5943834 	ldr	r3, [r4, #2100]
  4d926c:	e5952000 	ldr	r2, [r5]
  4d9270:	e3530000 	cmp	r3, #0	; 0x0
  4d9274:	e5926070 	ldr	r6, [r2, #112]
  4d9278:	e58d3010 	str	r3, [sp, #16]
  4d927c:	0a000005 	beq	4d9298 <_ZN4Boat21loadExtraNodeElementsEv+0x3f0>
  4d9280:	e5932000 	ldr	r2, [r3]
  4d9284:	e3a01001 	mov	r1, #1	; 0x1
  4d9288:	e512000c 	ldr	r0, [r2, #-12]
  4d928c:	e2800004 	add	r0, r0, #4	; 0x4
  4d9290:	e0830000 	add	r0, r3, r0
  4d9294:	ebfab669 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d9298:	e1a00005 	mov	r0, r5
  4d929c:	e28d1010 	add	r1, sp, #16	; 0x10
  4d92a0:	e12fff36 	blx	r6
  4d92a4:	e59d3010 	ldr	r3, [sp, #16]
  4d92a8:	e3530000 	cmp	r3, #0	; 0x0
  4d92ac:	0a000003 	beq	4d92c0 <_ZN4Boat21loadExtraNodeElementsEv+0x418>
  4d92b0:	e5932000 	ldr	r2, [r3]
  4d92b4:	e512000c 	ldr	r0, [r2, #-12]
  4d92b8:	e0830000 	add	r0, r3, r0
  4d92bc:	ebfac0c6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d92c0:	e5943820 	ldr	r3, [r4, #2080]
  4d92c4:	e28d000c 	add	r0, sp, #12	; 0xc
  4d92c8:	e1a01003 	mov	r1, r3
  4d92cc:	e5933000 	ldr	r3, [r3]
  4d92d0:	e1a0e00f 	mov	lr, pc
  4d92d4:	e593f0f8 	ldr	pc, [r3, #248]
  4d92d8:	e59d000c 	ldr	r0, [sp, #12]
  4d92dc:	e3500000 	cmp	r0, #0	; 0x0
  4d92e0:	0a000067 	beq	4d9484 <_ZN4Boat21loadExtraNodeElementsEv+0x5dc>
  4d92e4:	e5902000 	ldr	r2, [r0]
  4d92e8:	e28d3038 	add	r3, sp, #56	; 0x38
  4d92ec:	e3a0e000 	mov	lr, #0	; 0x0
  4d92f0:	e1a0100e 	mov	r1, lr
  4d92f4:	e592c020 	ldr	ip, [r2, #32]
  4d92f8:	e59f2274 	ldr	r2, [pc, #628]	; 4d9574 <_ZN4Boat21loadExtraNodeElementsEv+0x6cc>
  4d92fc:	e523e030 	str	lr, [r3, #-48]!
  4d9300:	e79f2002 	ldr	r2, [pc, r2]
  4d9304:	e12fff3c 	blx	ip
  4d9308:	e59d5008 	ldr	r5, [sp, #8]
  4d930c:	e3550000 	cmp	r5, #0	; 0x0
  4d9310:	0a000004 	beq	4d9328 <_ZN4Boat21loadExtraNodeElementsEv+0x480>
  4d9314:	e1a00005 	mov	r0, r5
  4d9318:	e3a01001 	mov	r1, #1	; 0x1
  4d931c:	ebfab655 	bl	386c78 <__aeabi_uwrite8+0x648>
  4d9320:	e3500000 	cmp	r0, #0	; 0x0
  4d9324:	0a000011 	beq	4d9370 <_ZN4Boat21loadExtraNodeElementsEv+0x4c8>
  4d9328:	e59d000c 	ldr	r0, [sp, #12]
  4d932c:	e3500000 	cmp	r0, #0	; 0x0
  4d9330:	0a000000 	beq	4d9338 <_ZN4Boat21loadExtraNodeElementsEv+0x490>
  4d9334:	ebfac0a8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d9338:	e5943820 	ldr	r3, [r4, #2080]
  4d933c:	e3a01091 	mov	r1, #145	; 0x91
  4d9340:	e1a00003 	mov	r0, r3
  4d9344:	e5933000 	ldr	r3, [r3]
  4d9348:	e1a0e00f 	mov	lr, pc
  4d934c:	e593f0d4 	ldr	pc, [r3, #212]
  4d9350:	e59430dc 	ldr	r3, [r4, #220]
  4d9354:	e3a010c8 	mov	r1, #200	; 0xc8
  4d9358:	e1a00003 	mov	r0, r3
  4d935c:	e5933000 	ldr	r3, [r3]
  4d9360:	e1a0e00f 	mov	lr, pc
  4d9364:	e593f0d4 	ldr	pc, [r3, #212]
  4d9368:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4d936c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4d9370:	e1a00005 	mov	r0, r5
  4d9374:	eb09efd6 	bl	7552d4 <_ZN6glitch5video27CMaterialVertexAttributeMapD1Ev>
  4d9378:	e1a00005 	mov	r0, r5
  4d937c:	ebfaccb8 	bl	38c664 <_ZdlPv>
  4d9380:	eaffffe8 	b	4d9328 <_ZN4Boat21loadExtraNodeElementsEv+0x480>
  4d9384:	e594382c 	ldr	r3, [r4, #2092]
  4d9388:	e3530000 	cmp	r3, #0	; 0x0
  4d938c:	1affff49 	bne	4d90b8 <_ZN4Boat21loadExtraNodeElementsEv+0x210>
  4d9390:	eaffffca 	b	4d92c0 <_ZN4Boat21loadExtraNodeElementsEv+0x418>
  4d9394:	e59f01dc 	ldr	r0, [pc, #476]	; 4d9578 <_ZN4Boat21loadExtraNodeElementsEv+0x6d0>
  4d9398:	e3a010a6 	mov	r1, #166	; 0xa6
  4d939c:	e59f21d8 	ldr	r2, [pc, #472]	; 4d957c <_ZN4Boat21loadExtraNodeElementsEv+0x6d4>
  4d93a0:	e59f31d8 	ldr	r3, [pc, #472]	; 4d9580 <_ZN4Boat21loadExtraNodeElementsEv+0x6d8>
  4d93a4:	e08f0000 	add	r0, pc, r0
  4d93a8:	e08f2002 	add	r2, pc, r2
  4d93ac:	e08f3003 	add	r3, pc, r3
  4d93b0:	ebfa5ff2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d93b4:	e5941024 	ldr	r1, [r4, #36]
  4d93b8:	eafffee2 	b	4d8f48 <_ZN4Boat21loadExtraNodeElementsEv+0xa0>
  4d93bc:	e59f01c0 	ldr	r0, [pc, #448]	; 4d9584 <_ZN4Boat21loadExtraNodeElementsEv+0x6dc>
  4d93c0:	e3a010a6 	mov	r1, #166	; 0xa6
  4d93c4:	e59f21bc 	ldr	r2, [pc, #444]	; 4d9588 <_ZN4Boat21loadExtraNodeElementsEv+0x6e0>
  4d93c8:	e59f31bc 	ldr	r3, [pc, #444]	; 4d958c <_ZN4Boat21loadExtraNodeElementsEv+0x6e4>
  4d93cc:	e08f0000 	add	r0, pc, r0
  4d93d0:	e08f2002 	add	r2, pc, r2
  4d93d4:	e08f3003 	add	r3, pc, r3
  4d93d8:	ebfa5fe8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d93dc:	e5941024 	ldr	r1, [r4, #36]
  4d93e0:	eafffee7 	b	4d8f84 <_ZN4Boat21loadExtraNodeElementsEv+0xdc>
  4d93e4:	e59f01a4 	ldr	r0, [pc, #420]	; 4d9590 <_ZN4Boat21loadExtraNodeElementsEv+0x6e8>
  4d93e8:	e3a010a6 	mov	r1, #166	; 0xa6
  4d93ec:	e59f21a0 	ldr	r2, [pc, #416]	; 4d9594 <_ZN4Boat21loadExtraNodeElementsEv+0x6ec>
  4d93f0:	e59f31a0 	ldr	r3, [pc, #416]	; 4d9598 <_ZN4Boat21loadExtraNodeElementsEv+0x6f0>
  4d93f4:	e08f0000 	add	r0, pc, r0
  4d93f8:	e08f2002 	add	r2, pc, r2
  4d93fc:	e08f3003 	add	r3, pc, r3
  4d9400:	ebfa5fde 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d9404:	e5941024 	ldr	r1, [r4, #36]
  4d9408:	eafffeec 	b	4d8fc0 <_ZN4Boat21loadExtraNodeElementsEv+0x118>
  4d940c:	e59f0188 	ldr	r0, [pc, #392]	; 4d959c <_ZN4Boat21loadExtraNodeElementsEv+0x6f4>
  4d9410:	e3a010a6 	mov	r1, #166	; 0xa6
  4d9414:	e59f2184 	ldr	r2, [pc, #388]	; 4d95a0 <_ZN4Boat21loadExtraNodeElementsEv+0x6f8>
  4d9418:	e59f3184 	ldr	r3, [pc, #388]	; 4d95a4 <_ZN4Boat21loadExtraNodeElementsEv+0x6fc>
  4d941c:	e08f0000 	add	r0, pc, r0
  4d9420:	e08f2002 	add	r2, pc, r2
  4d9424:	e08f3003 	add	r3, pc, r3
  4d9428:	ebfa5fd4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d942c:	e5941024 	ldr	r1, [r4, #36]
  4d9430:	eafffef1 	b	4d8ffc <_ZN4Boat21loadExtraNodeElementsEv+0x154>
  4d9434:	e59f016c 	ldr	r0, [pc, #364]	; 4d95a8 <_ZN4Boat21loadExtraNodeElementsEv+0x700>
  4d9438:	e3a010a6 	mov	r1, #166	; 0xa6
  4d943c:	e59f2168 	ldr	r2, [pc, #360]	; 4d95ac <_ZN4Boat21loadExtraNodeElementsEv+0x704>
  4d9440:	e59f3168 	ldr	r3, [pc, #360]	; 4d95b0 <_ZN4Boat21loadExtraNodeElementsEv+0x708>
  4d9444:	e08f0000 	add	r0, pc, r0
  4d9448:	e08f2002 	add	r2, pc, r2
  4d944c:	e08f3003 	add	r3, pc, r3
  4d9450:	ebfa5fca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d9454:	e5941024 	ldr	r1, [r4, #36]
  4d9458:	eafffe99 	b	4d8ec4 <_ZN4Boat21loadExtraNodeElementsEv+0x1c>
  4d945c:	e59f0150 	ldr	r0, [pc, #336]	; 4d95b4 <_ZN4Boat21loadExtraNodeElementsEv+0x70c>
  4d9460:	e3a010a6 	mov	r1, #166	; 0xa6
  4d9464:	e59f214c 	ldr	r2, [pc, #332]	; 4d95b8 <_ZN4Boat21loadExtraNodeElementsEv+0x710>
  4d9468:	e59f314c 	ldr	r3, [pc, #332]	; 4d95bc <_ZN4Boat21loadExtraNodeElementsEv+0x714>
  4d946c:	e08f0000 	add	r0, pc, r0
  4d9470:	e08f2002 	add	r2, pc, r2
  4d9474:	e08f3003 	add	r3, pc, r3
  4d9478:	ebfa5fc0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d947c:	e5941024 	ldr	r1, [r4, #36]
  4d9480:	eafffea0 	b	4d8f08 <_ZN4Boat21loadExtraNodeElementsEv+0x60>
  4d9484:	e59f0134 	ldr	r0, [pc, #308]	; 4d95c0 <_ZN4Boat21loadExtraNodeElementsEv+0x718>
  4d9488:	e3a010a6 	mov	r1, #166	; 0xa6
  4d948c:	e59f2130 	ldr	r2, [pc, #304]	; 4d95c4 <_ZN4Boat21loadExtraNodeElementsEv+0x71c>
  4d9490:	e59f3130 	ldr	r3, [pc, #304]	; 4d95c8 <_ZN4Boat21loadExtraNodeElementsEv+0x720>
  4d9494:	e08f0000 	add	r0, pc, r0
  4d9498:	e08f2002 	add	r2, pc, r2
  4d949c:	e08f3003 	add	r3, pc, r3
  4d94a0:	ebfa5fb6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d94a4:	e59d000c 	ldr	r0, [sp, #12]
  4d94a8:	eaffff8d 	b	4d92e4 <_ZN4Boat21loadExtraNodeElementsEv+0x43c>
  4d94ac:	e59f0118 	ldr	r0, [pc, #280]	; 4d95cc <_ZN4Boat21loadExtraNodeElementsEv+0x724>
  4d94b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4d94b4:	e59f2114 	ldr	r2, [pc, #276]	; 4d95d0 <_ZN4Boat21loadExtraNodeElementsEv+0x728>
  4d94b8:	e59f3114 	ldr	r3, [pc, #276]	; 4d95d4 <_ZN4Boat21loadExtraNodeElementsEv+0x72c>
  4d94bc:	e08f0000 	add	r0, pc, r0
  4d94c0:	e08f2002 	add	r2, pc, r2
  4d94c4:	e08f3003 	add	r3, pc, r3
  4d94c8:	ebfa5fac 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d94cc:	e5941024 	ldr	r1, [r4, #36]
  4d94d0:	eafffed8 	b	4d9038 <_ZN4Boat21loadExtraNodeElementsEv+0x190>
  4d94d4:	e59f00fc 	ldr	r0, [pc, #252]	; 4d95d8 <_ZN4Boat21loadExtraNodeElementsEv+0x730>
  4d94d8:	e3a010a6 	mov	r1, #166	; 0xa6
  4d94dc:	e59f20f8 	ldr	r2, [pc, #248]	; 4d95dc <_ZN4Boat21loadExtraNodeElementsEv+0x734>
  4d94e0:	e59f30f8 	ldr	r3, [pc, #248]	; 4d95e0 <_ZN4Boat21loadExtraNodeElementsEv+0x738>
  4d94e4:	e08f0000 	add	r0, pc, r0
  4d94e8:	e08f2002 	add	r2, pc, r2
  4d94ec:	e08f3003 	add	r3, pc, r3
  4d94f0:	ebfa5fa2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d94f4:	e5941024 	ldr	r1, [r4, #36]
  4d94f8:	eafffedd 	b	4d9074 <_ZN4Boat21loadExtraNodeElementsEv+0x1cc>
  4d94fc:	e59f00e0 	ldr	r0, [pc, #224]	; 4d95e4 <_ZN4Boat21loadExtraNodeElementsEv+0x73c>
  4d9500:	e3a010a6 	mov	r1, #166	; 0xa6
  4d9504:	e59f20dc 	ldr	r2, [pc, #220]	; 4d95e8 <_ZN4Boat21loadExtraNodeElementsEv+0x740>
  4d9508:	e59f30dc 	ldr	r3, [pc, #220]	; 4d95ec <_ZN4Boat21loadExtraNodeElementsEv+0x744>
  4d950c:	e08f0000 	add	r0, pc, r0
  4d9510:	e08f2002 	add	r2, pc, r2
  4d9514:	e08f3003 	add	r3, pc, r3
  4d9518:	ebfa5f98 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d951c:	e5953008 	ldr	r3, [r5, #8]
  4d9520:	eaffff43 	b	4d9234 <_ZN4Boat21loadExtraNodeElementsEv+0x38c>
  4d9524:	e59f00c4 	ldr	r0, [pc, #196]	; 4d95f0 <_ZN4Boat21loadExtraNodeElementsEv+0x748>
  4d9528:	e3a010a6 	mov	r1, #166	; 0xa6
  4d952c:	e59f20c0 	ldr	r2, [pc, #192]	; 4d95f4 <_ZN4Boat21loadExtraNodeElementsEv+0x74c>
  4d9530:	e59f30c0 	ldr	r3, [pc, #192]	; 4d95f8 <_ZN4Boat21loadExtraNodeElementsEv+0x750>
  4d9534:	e08f0000 	add	r0, pc, r0
  4d9538:	e08f2002 	add	r2, pc, r2
  4d953c:	e08f3003 	add	r3, pc, r3
  4d9540:	ebfa5f8e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d9544:	e5953008 	ldr	r3, [r5, #8]
  4d9548:	eaffff00 	b	4d9150 <_ZN4Boat21loadExtraNodeElementsEv+0x2a8>
  4d954c:	0086a820 	.word	0x0086a820
  4d9550:	0086a7f0 	.word	0x0086a7f0
  4d9554:	0086a7c0 	.word	0x0086a7c0
  4d9558:	0086a510 	.word	0x0086a510
  4d955c:	0086a760 	.word	0x0086a760
  4d9560:	0086a734 	.word	0x0086a734
  4d9564:	0086a70c 	.word	0x0086a70c
  4d9568:	0086a6ec 	.word	0x0086a6ec
  4d956c:	009adde0 	.word	0x009adde0
  4d9570:	0086a698 	.word	0x0086a698
  4d9574:	009ae7e4 	.word	0x009ae7e4
  4d9578:	008509f0 	.word	0x008509f0
  4d957c:	0086b6d8 	.word	0x0086b6d8
  4d9580:	00850a24 	.word	0x00850a24
  4d9584:	008509c8 	.word	0x008509c8
  4d9588:	0086b6b0 	.word	0x0086b6b0
  4d958c:	008509fc 	.word	0x008509fc
  4d9590:	008509a0 	.word	0x008509a0
  4d9594:	0086b688 	.word	0x0086b688
  4d9598:	008509d4 	.word	0x008509d4
  4d959c:	00850978 	.word	0x00850978
  4d95a0:	0086b660 	.word	0x0086b660
  4d95a4:	008509ac 	.word	0x008509ac
  4d95a8:	00850950 	.word	0x00850950
  4d95ac:	0086b638 	.word	0x0086b638
  4d95b0:	00850984 	.word	0x00850984
  4d95b4:	00850928 	.word	0x00850928
  4d95b8:	0086b610 	.word	0x0086b610
  4d95bc:	0085095c 	.word	0x0085095c
  4d95c0:	00850900 	.word	0x00850900
  4d95c4:	0086b8a4 	.word	0x0086b8a4
  4d95c8:	00850934 	.word	0x00850934
  4d95cc:	008508d8 	.word	0x008508d8
  4d95d0:	0086b5c0 	.word	0x0086b5c0
  4d95d4:	0085090c 	.word	0x0085090c
  4d95d8:	008508b0 	.word	0x008508b0
  4d95dc:	0086b598 	.word	0x0086b598
  4d95e0:	008508e4 	.word	0x008508e4
  4d95e4:	00850888 	.word	0x00850888
  4d95e8:	0086b770 	.word	0x0086b770
  4d95ec:	008508bc 	.word	0x008508bc
  4d95f0:	00850860 	.word	0x00850860
  4d95f4:	0086b748 	.word	0x0086b748
  4d95f8:	00850894 	.word	0x00850894
