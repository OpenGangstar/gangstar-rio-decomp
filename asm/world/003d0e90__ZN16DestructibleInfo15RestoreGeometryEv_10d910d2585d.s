/* _ZN16DestructibleInfo15RestoreGeometryEv
 * DestructibleInfo::RestoreGeometry()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16175
 * Address: 0x003d0e90  Size: 0x58c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16175
 * Status: analysis listing
 */

003d0e90 <_ZN16DestructibleInfo15RestoreGeometryEv>:
  3d0e90:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d0e94:	e24dd094 	sub	sp, sp, #148	; 0x94
  3d0e98:	e58d0004 	str	r0, [sp, #4]
  3d0e9c:	e5901020 	ldr	r1, [r0, #32]
  3d0ea0:	e3510000 	cmp	r1, #0	; 0x0
  3d0ea4:	0a0000ef 	beq	3d1268 <_ZN16DestructibleInfo15RestoreGeometryEv+0x3d8>
  3d0ea8:	e28d208c 	add	r2, sp, #140	; 0x8c
  3d0eac:	e58d2020 	str	r2, [sp, #32]
  3d0eb0:	e1a00002 	mov	r0, r2
  3d0eb4:	eb0575b3 	bl	52e588 <_ZN15AutoLockSegmentC1EPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE>
  3d0eb8:	e59d1004 	ldr	r1, [sp, #4]
  3d0ebc:	e5913024 	ldr	r3, [r1, #36]
  3d0ec0:	e3530000 	cmp	r3, #0	; 0x0
  3d0ec4:	0a0000e5 	beq	3d1260 <_ZN16DestructibleInfo15RestoreGeometryEv+0x3d0>
  3d0ec8:	e59f3510 	ldr	r3, [pc, #1296]	; 3d13e0 <_ZN16DestructibleInfo15RestoreGeometryEv+0x550>
  3d0ecc:	e3a02000 	mov	r2, #0	; 0x0
  3d0ed0:	e1a0a001 	mov	sl, r1
  3d0ed4:	e58d2008 	str	r2, [sp, #8]
  3d0ed8:	e08f3003 	add	r3, pc, r3
  3d0edc:	e58d302c 	str	r3, [sp, #44]
  3d0ee0:	e59f34fc 	ldr	r3, [pc, #1276]	; 3d13e4 <_ZN16DestructibleInfo15RestoreGeometryEv+0x554>
  3d0ee4:	e59d2004 	ldr	r2, [sp, #4]
  3d0ee8:	e08f3003 	add	r3, pc, r3
  3d0eec:	e58d3030 	str	r3, [sp, #48]
  3d0ef0:	e28d3080 	add	r3, sp, #128	; 0x80
  3d0ef4:	e58d301c 	str	r3, [sp, #28]
  3d0ef8:	e59f34e8 	ldr	r3, [pc, #1256]	; 3d13e8 <_ZN16DestructibleInfo15RestoreGeometryEv+0x558>
  3d0efc:	e08f3003 	add	r3, pc, r3
  3d0f00:	e58d3034 	str	r3, [sp, #52]
  3d0f04:	ea00000c 	b	3d0f3c <_ZN16DestructibleInfo15RestoreGeometryEv+0xac>
  3d0f08:	e3550000 	cmp	r5, #0	; 0x0
  3d0f0c:	1a000038 	bne	3d0ff4 <_ZN16DestructibleInfo15RestoreGeometryEv+0x164>
  3d0f10:	e59d1008 	ldr	r1, [sp, #8]
  3d0f14:	e1a00008 	mov	r0, r8
  3d0f18:	e28aa028 	add	sl, sl, #40	; 0x28
  3d0f1c:	e2811001 	add	r1, r1, #1	; 0x1
  3d0f20:	e58d1008 	str	r1, [sp, #8]
  3d0f24:	ebfee1ac 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3d0f28:	e59d2004 	ldr	r2, [sp, #4]
  3d0f2c:	e59d1008 	ldr	r1, [sp, #8]
  3d0f30:	e5923024 	ldr	r3, [r2, #36]
  3d0f34:	e1530001 	cmp	r3, r1
  3d0f38:	9a0000c8 	bls	3d1260 <_ZN16DestructibleInfo15RestoreGeometryEv+0x3d0>
  3d0f3c:	e3a03000 	mov	r3, #0	; 0x0
  3d0f40:	e59d001c 	ldr	r0, [sp, #28]
  3d0f44:	e58d303c 	str	r3, [sp, #60]
  3d0f48:	e58d3038 	str	r3, [sp, #56]
  3d0f4c:	e5921020 	ldr	r1, [r2, #32]
  3d0f50:	e59a2028 	ldr	r2, [sl, #40]
  3d0f54:	eb057517 	bl	52e3b8 <_ZN13SegmentHandleC1EPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEEj>
  3d0f58:	e59d3004 	ldr	r3, [sp, #4]
  3d0f5c:	e5938020 	ldr	r8, [r3, #32]
  3d0f60:	e3580000 	cmp	r8, #0	; 0x0
  3d0f64:	03a04004 	moveq	r4, #4	; 0x4
  3d0f68:	0a000003 	beq	3d0f7c <_ZN16DestructibleInfo15RestoreGeometryEv+0xec>
  3d0f6c:	e2884004 	add	r4, r8, #4	; 0x4
  3d0f70:	e3a01001 	mov	r1, #1	; 0x1
  3d0f74:	e1a00004 	mov	r0, r4
  3d0f78:	ebfed730 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d0f7c:	e59a1028 	ldr	r1, [sl, #40]
  3d0f80:	e3580000 	cmp	r8, #0	; 0x0
  3d0f84:	e58d100c 	str	r1, [sp, #12]
  3d0f88:	0a0000e6 	beq	3d1328 <_ZN16DestructibleInfo15RestoreGeometryEv+0x498>
  3d0f8c:	e1a00004 	mov	r0, r4
  3d0f90:	e3a01001 	mov	r1, #1	; 0x1
  3d0f94:	ebfed729 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d0f98:	e59d100c 	ldr	r1, [sp, #12]
  3d0f9c:	e3a02001 	mov	r2, #1	; 0x1
  3d0fa0:	e3a03000 	mov	r3, #0	; 0x0
  3d0fa4:	e598c000 	ldr	ip, [r8]
  3d0fa8:	e1a00008 	mov	r0, r8
  3d0fac:	e1a0e00f 	mov	lr, pc
  3d0fb0:	e59cf068 	ldr	pc, [ip, #104]
  3d0fb4:	e3a01001 	mov	r1, #1	; 0x1
  3d0fb8:	e1a05000 	mov	r5, r0
  3d0fbc:	e1a00004 	mov	r0, r4
  3d0fc0:	ebfed72c 	bl	386c78 <__aeabi_uwrite8+0x648>
  3d0fc4:	e3500000 	cmp	r0, #0	; 0x0
  3d0fc8:	1affffce 	bne	3d0f08 <_ZN16DestructibleInfo15RestoreGeometryEv+0x78>
  3d0fcc:	e1a00008 	mov	r0, r8
  3d0fd0:	e5983000 	ldr	r3, [r8]
  3d0fd4:	e1a0e00f 	mov	lr, pc
  3d0fd8:	e593f008 	ldr	pc, [r3, #8]
  3d0fdc:	e5983000 	ldr	r3, [r8]
  3d0fe0:	e1a00008 	mov	r0, r8
  3d0fe4:	e1a0e00f 	mov	lr, pc
  3d0fe8:	e593f004 	ldr	pc, [r3, #4]
  3d0fec:	e3550000 	cmp	r5, #0	; 0x0
  3d0ff0:	0affffc6 	beq	3d0f10 <_ZN16DestructibleInfo15RestoreGeometryEv+0x80>
  3d0ff4:	e59d001c 	ldr	r0, [sp, #28]
  3d0ff8:	e28d1038 	add	r1, sp, #56	; 0x38
  3d0ffc:	eb057531 	bl	52e4c8 <_ZN13SegmentHandle14GetSegmentInfoERN6glitch5scene12SSegmentInfoE>
  3d1000:	e59d3050 	ldr	r3, [sp, #80]
  3d1004:	e59d2054 	ldr	r2, [sp, #84]
  3d1008:	e1520003 	cmp	r2, r3
  3d100c:	0a000077 	beq	3d11f0 <_ZN16DestructibleInfo15RestoreGeometryEv+0x360>
  3d1010:	e59d2004 	ldr	r2, [sp, #4]
  3d1014:	e28d9088 	add	r9, sp, #136	; 0x88
  3d1018:	e59a1028 	ldr	r1, [sl, #40]
  3d101c:	e28d0078 	add	r0, sp, #120	; 0x78
  3d1020:	e59d3008 	ldr	r3, [sp, #8]
  3d1024:	e5925020 	ldr	r5, [r2, #32]
  3d1028:	e58d1010 	str	r1, [sp, #16]
  3d102c:	e0836103 	add	r6, r3, r3, lsl #2
  3d1030:	e59d3010 	ldr	r3, [sp, #16]
  3d1034:	e2851064 	add	r1, r5, #100	; 0x64
  3d1038:	e0826186 	add	r6, r2, r6, lsl #3
  3d103c:	e1a02009 	mov	r2, r9
  3d1040:	e58d3088 	str	r3, [sp, #136]
  3d1044:	eb00ee13 	bl	40c898 <_ZNK5boost16unordered_detail22hash_table_unique_keysISt4pairIKjPN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEEjNS_4hashIjEESt8equal_toIjENS4_4core10SAllocatorISA_LNS4_6memory13E_MEMORY_HINTE0EEEE4findERS3_>
  3d1048:	e595207c 	ldr	r2, [r5, #124]
  3d104c:	e2866044 	add	r6, r6, #68	; 0x44
  3d1050:	e5953078 	ldr	r3, [r5, #120]
  3d1054:	e59d407c 	ldr	r4, [sp, #124]
  3d1058:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d105c:	e1540003 	cmp	r4, r3
  3d1060:	0a000062 	beq	3d11f0 <_ZN16DestructibleInfo15RestoreGeometryEv+0x360>
  3d1064:	e3540000 	cmp	r4, #0	; 0x0
  3d1068:	12444008 	subne	r4, r4, #8	; 0x8
  3d106c:	0a0000c9 	beq	3d1398 <_ZN16DestructibleInfo15RestoreGeometryEv+0x508>
  3d1070:	e5947004 	ldr	r7, [r4, #4]
  3d1074:	e3570000 	cmp	r7, #0	; 0x0
  3d1078:	0a00005c 	beq	3d11f0 <_ZN16DestructibleInfo15RestoreGeometryEv+0x360>
  3d107c:	e1d732bc 	ldrh	r3, [r7, #44]
  3d1080:	e1a02009 	mov	r2, r9
  3d1084:	e28d0070 	add	r0, sp, #112	; 0x70
  3d1088:	e2851040 	add	r1, r5, #64	; 0x40
  3d108c:	e58d3088 	str	r3, [sp, #136]
  3d1090:	eb00f4e0 	bl	40e418 <_ZNK5boost16unordered_detail22hash_table_unique_keysISt4pairIKjPN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS5_25SProactiveMemoryAllocatorEE6SBatchEEjNS_4hashIjEESt8equal_toIjENS4_4core10SAllocatorISD_LNS4_6memory13E_MEMORY_HINTE0EEEE4findERS3_>
  3d1094:	e5952058 	ldr	r2, [r5, #88]
  3d1098:	e5953054 	ldr	r3, [r5, #84]
  3d109c:	e59d4074 	ldr	r4, [sp, #116]
  3d10a0:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d10a4:	e1540003 	cmp	r4, r3
  3d10a8:	03a00000 	moveq	r0, #0	; 0x0
  3d10ac:	0a000003 	beq	3d10c0 <_ZN16DestructibleInfo15RestoreGeometryEv+0x230>
  3d10b0:	e3540000 	cmp	r4, #0	; 0x0
  3d10b4:	12444008 	subne	r4, r4, #8	; 0x8
  3d10b8:	0a0000ad 	beq	3d1374 <_ZN16DestructibleInfo15RestoreGeometryEv+0x4e4>
  3d10bc:	e5940004 	ldr	r0, [r4, #4]
  3d10c0:	eb00c761 	bl	402e4c <_ZNK6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE6SBatch15getVertexStrideEv>
  3d10c4:	e595c200 	ldr	ip, [r5, #512]
  3d10c8:	e5977018 	ldr	r7, [r7, #24]
  3d10cc:	e35c0000 	cmp	ip, #0	; 0x0
  3d10d0:	e1a04000 	mov	r4, r0
  3d10d4:	0a000004 	beq	3d10ec <_ZN16DestructibleInfo15RestoreGeometryEv+0x25c>
  3d10d8:	e28c0004 	add	r0, ip, #4	; 0x4
  3d10dc:	e3a01001 	mov	r1, #1	; 0x1
  3d10e0:	e58dc000 	str	ip, [sp]
  3d10e4:	ebfed6d5 	bl	386c40 <__aeabi_uwrite8+0x610>
  3d10e8:	e59dc000 	ldr	ip, [sp]
  3d10ec:	e3570000 	cmp	r7, #0	; 0x0
  3d10f0:	0a00003a 	beq	3d11e0 <_ZN16DestructibleInfo15RestoreGeometryEv+0x350>
  3d10f4:	e2853fa2 	add	r3, r5, #648	; 0x288
  3d10f8:	e2851e26 	add	r1, r5, #608	; 0x260
  3d10fc:	e1a0900c 	mov	r9, ip
  3d1100:	e3a05000 	mov	r5, #0	; 0x0
  3d1104:	e1a0b003 	mov	fp, r3
  3d1108:	e28d2060 	add	r2, sp, #96	; 0x60
  3d110c:	e58d1014 	str	r1, [sp, #20]
  3d1110:	e58d2018 	str	r2, [sp, #24]
  3d1114:	e58d8024 	str	r8, [sp, #36]
  3d1118:	e58da028 	str	sl, [sp, #40]
  3d111c:	e1d730b8 	ldrh	r3, [r7, #8]
  3d1120:	e3590000 	cmp	r9, #0	; 0x0
  3d1124:	e1d780ba 	ldrh	r8, [r7, #10]
  3d1128:	e597a000 	ldr	sl, [r7]
  3d112c:	e5972004 	ldr	r2, [r7, #4]
  3d1130:	e0888003 	add	r8, r8, r3
  3d1134:	e083a00a 	add	sl, r3, sl
  3d1138:	e0688002 	rsb	r8, r8, r2
  3d113c:	0a000082 	beq	3d134c <_ZN16DestructibleInfo15RestoreGeometryEv+0x4bc>
  3d1140:	e5993008 	ldr	r3, [r9, #8]
  3d1144:	e1a0000b 	mov	r0, fp
  3d1148:	e58da064 	str	sl, [sp, #100]
  3d114c:	e083a00a 	add	sl, r3, sl
  3d1150:	e59d3010 	ldr	r3, [sp, #16]
  3d1154:	e58d8068 	str	r8, [sp, #104]
  3d1158:	e58da06c 	str	sl, [sp, #108]
  3d115c:	e58d3060 	str	r3, [sp, #96]
  3d1160:	eb14a84d 	bl	8fb29c <_ZN3glf8SpinLock4LockEv>
  3d1164:	e59d0014 	ldr	r0, [sp, #20]
  3d1168:	e59d1018 	ldr	r1, [sp, #24]
  3d116c:	eb00ed63 	bl	40c700 <_ZNSt5dequeIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEE11SSubDataJobESaIS7_EE9push_backERKS7_>
  3d1170:	e1a0000b 	mov	r0, fp
  3d1174:	eb14a862 	bl	8fb304 <_ZN3glf8SpinLock6UnlockEv>
  3d1178:	e3580000 	cmp	r8, #0	; 0x0
  3d117c:	0a000011 	beq	3d11c8 <_ZN16DestructibleInfo15RestoreGeometryEv+0x338>
  3d1180:	e0853085 	add	r3, r5, r5, lsl #1
  3d1184:	e0648008 	rsb	r8, r4, r8
  3d1188:	e1a03103 	lsl	r3, r3, #2
  3d118c:	e0648008 	rsb	r8, r4, r8
  3d1190:	e5961000 	ldr	r1, [r6]
  3d1194:	e0882004 	add	r2, r8, r4
  3d1198:	e2855001 	add	r5, r5, #1	; 0x1
  3d119c:	e3520000 	cmp	r2, #0	; 0x0
  3d11a0:	e0812003 	add	r2, r1, r3
  3d11a4:	e283300c 	add	r3, r3, #12	; 0xc
  3d11a8:	edd27a00 	flds	s15, [r2]
  3d11ac:	edca7a00 	fsts	s15, [sl]
  3d11b0:	edd27a01 	flds	s15, [r2, #4]
  3d11b4:	edca7a01 	fsts	s15, [sl, #4]
  3d11b8:	edd27a02 	flds	s15, [r2, #8]
  3d11bc:	edca7a02 	fsts	s15, [sl, #8]
  3d11c0:	e08aa004 	add	sl, sl, r4
  3d11c4:	1afffff0 	bne	3d118c <_ZN16DestructibleInfo15RestoreGeometryEv+0x2fc>
  3d11c8:	e597700c 	ldr	r7, [r7, #12]
  3d11cc:	e3570000 	cmp	r7, #0	; 0x0
  3d11d0:	1affffd1 	bne	3d111c <_ZN16DestructibleInfo15RestoreGeometryEv+0x28c>
  3d11d4:	e59d8024 	ldr	r8, [sp, #36]
  3d11d8:	e1a0c009 	mov	ip, r9
  3d11dc:	e59da028 	ldr	sl, [sp, #40]
  3d11e0:	e35c0000 	cmp	ip, #0	; 0x0
  3d11e4:	0a000001 	beq	3d11f0 <_ZN16DestructibleInfo15RestoreGeometryEv+0x360>
  3d11e8:	e1a0000c 	mov	r0, ip
  3d11ec:	ebfee0fa 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3d11f0:	e59a0044 	ldr	r0, [sl, #68]
  3d11f4:	e3a01000 	mov	r1, #0	; 0x0
  3d11f8:	e58a1044 	str	r1, [sl, #68]
  3d11fc:	e1500001 	cmp	r0, r1
  3d1200:	e58a1048 	str	r1, [sl, #72]
  3d1204:	e58a104c 	str	r1, [sl, #76]
  3d1208:	0a000000 	beq	3d1210 <_ZN16DestructibleInfo15RestoreGeometryEv+0x380>
  3d120c:	ebfeec5b 	bl	38c380 <_Z10CustomFreePvi>
  3d1210:	e59d303c 	ldr	r3, [sp, #60]
  3d1214:	edda7a0b 	flds	s15, [sl, #44]
  3d1218:	e59d100c 	ldr	r1, [sp, #12]
  3d121c:	e1a00008 	mov	r0, r8
  3d1220:	edc37a00 	fsts	s15, [r3]
  3d1224:	e3a02001 	mov	r2, #1	; 0x1
  3d1228:	edda7a0c 	flds	s15, [sl, #48]
  3d122c:	edc37a01 	fsts	s15, [r3, #4]
  3d1230:	edda7a0d 	flds	s15, [sl, #52]
  3d1234:	edc37a02 	fsts	s15, [r3, #8]
  3d1238:	edda7a0e 	flds	s15, [sl, #56]
  3d123c:	edc37a03 	fsts	s15, [r3, #12]
  3d1240:	edda7a0f 	flds	s15, [sl, #60]
  3d1244:	edc37a04 	fsts	s15, [r3, #16]
  3d1248:	edda7a10 	flds	s15, [sl, #64]
  3d124c:	edc37a05 	fsts	s15, [r3, #20]
  3d1250:	e5983000 	ldr	r3, [r8]
  3d1254:	e1a0e00f 	mov	lr, pc
  3d1258:	e593f06c 	ldr	pc, [r3, #108]
  3d125c:	eaffff2b 	b	3d0f10 <_ZN16DestructibleInfo15RestoreGeometryEv+0x80>
  3d1260:	e59d0020 	ldr	r0, [sp, #32]
  3d1264:	eb0574d0 	bl	52e5ac <_ZN15AutoLockSegmentD1Ev>
  3d1268:	e59d2004 	ldr	r2, [sp, #4]
  3d126c:	e59d1004 	ldr	r1, [sp, #4]
  3d1270:	e592301c 	ldr	r3, [r2, #28]
  3d1274:	e3a02000 	mov	r2, #0	; 0x0
  3d1278:	e5812024 	str	r2, [r1, #36]
  3d127c:	e1530002 	cmp	r3, r2
  3d1280:	0a000026 	beq	3d1320 <_ZN16DestructibleInfo15RestoreGeometryEv+0x490>
  3d1284:	e5936010 	ldr	r6, [r3, #16]
  3d1288:	e1560002 	cmp	r6, r2
  3d128c:	0a000023 	beq	3d1320 <_ZN16DestructibleInfo15RestoreGeometryEv+0x490>
  3d1290:	e5b650bc 	ldr	r5, [r6, #188]!
  3d1294:	e1550006 	cmp	r5, r6
  3d1298:	0a000033 	beq	3d136c <_ZN16DestructibleInfo15RestoreGeometryEv+0x4dc>
  3d129c:	e3047f44 	movw	r7, #20292	; 0x4f44
  3d12a0:	e344734c 	movt	r7, #17228	; 0x434c
  3d12a4:	ea000002 	b	3d12b4 <_ZN16DestructibleInfo15RestoreGeometryEv+0x424>
  3d12a8:	e5955000 	ldr	r5, [r5]
  3d12ac:	e1560005 	cmp	r6, r5
  3d12b0:	0a00002b 	beq	3d1364 <_ZN16DestructibleInfo15RestoreGeometryEv+0x4d4>
  3d12b4:	e5954008 	ldr	r4, [r5, #8]
  3d12b8:	e1a00004 	mov	r0, r4
  3d12bc:	e5943000 	ldr	r3, [r4]
  3d12c0:	e1a0e00f 	mov	lr, pc
  3d12c4:	e593f014 	ldr	pc, [r3, #20]
  3d12c8:	e1500007 	cmp	r0, r7
  3d12cc:	1afffff5 	bne	3d12a8 <_ZN16DestructibleInfo15RestoreGeometryEv+0x418>
  3d12d0:	e59d2004 	ldr	r2, [sp, #4]
  3d12d4:	e592301c 	ldr	r3, [r2, #28]
  3d12d8:	e5933024 	ldr	r3, [r3, #36]
  3d12dc:	e284102c 	add	r1, r4, #44	; 0x2c
  3d12e0:	e28d2088 	add	r2, sp, #136	; 0x88
  3d12e4:	e28d0080 	add	r0, sp, #128	; 0x80
  3d12e8:	e58d3088 	str	r3, [sp, #136]
  3d12ec:	eb00d2aa 	bl	405d9c <_ZN5boost13unordered_mapIjPN6glitch5scene13CLODStreamingINS2_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEES5_S5_28GroupExtraDataHandlingPolicy26LodExtraDataHandlingPolicyE9SLODStateENS_4hashIjEESt8equal_toIjENS1_4core10SAllocatorISt4pairIKjSD_ELNS1_6memory13E_MEMORY_HINTE0EEEE4findERSL_>
  3d12f0:	e5943040 	ldr	r3, [r4, #64]
  3d12f4:	e5942044 	ldr	r2, [r4, #68]
  3d12f8:	e59d4084 	ldr	r4, [sp, #132]
  3d12fc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d1300:	e1540003 	cmp	r4, r3
  3d1304:	0a000005 	beq	3d1320 <_ZN16DestructibleInfo15RestoreGeometryEv+0x490>
  3d1308:	e3540000 	cmp	r4, #0	; 0x0
  3d130c:	12444008 	subne	r4, r4, #8	; 0x8
  3d1310:	0a000029 	beq	3d13bc <_ZN16DestructibleInfo15RestoreGeometryEv+0x52c>
  3d1314:	e5943004 	ldr	r3, [r4, #4]
  3d1318:	e3e02000 	mvn	r2, #0	; 0x0
  3d131c:	e5c320d0 	strb	r2, [r3, #208]
  3d1320:	e28dd094 	add	sp, sp, #148	; 0x94
  3d1324:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d1328:	e59f00bc 	ldr	r0, [pc, #188]	; 3d13ec <_ZN16DestructibleInfo15RestoreGeometryEv+0x55c>
  3d132c:	e3a010a6 	mov	r1, #166	; 0xa6
  3d1330:	e59f20b8 	ldr	r2, [pc, #184]	; 3d13f0 <_ZN16DestructibleInfo15RestoreGeometryEv+0x560>
  3d1334:	e59f30b8 	ldr	r3, [pc, #184]	; 3d13f4 <_ZN16DestructibleInfo15RestoreGeometryEv+0x564>
  3d1338:	e08f0000 	add	r0, pc, r0
  3d133c:	e08f2002 	add	r2, pc, r2
  3d1340:	e08f3003 	add	r3, pc, r3
  3d1344:	ebfe800d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1348:	eaffff12 	b	3d0f98 <_ZN16DestructibleInfo15RestoreGeometryEv+0x108>
  3d134c:	e59d002c 	ldr	r0, [sp, #44]
  3d1350:	e3a010a6 	mov	r1, #166	; 0xa6
  3d1354:	e59d2030 	ldr	r2, [sp, #48]
  3d1358:	e59d3034 	ldr	r3, [sp, #52]
  3d135c:	ebfe8007 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1360:	eaffff76 	b	3d1140 <_ZN16DestructibleInfo15RestoreGeometryEv+0x2b0>
  3d1364:	e59d1004 	ldr	r1, [sp, #4]
  3d1368:	e591301c 	ldr	r3, [r1, #28]
  3d136c:	e3a04000 	mov	r4, #0	; 0x0
  3d1370:	eaffffd8 	b	3d12d8 <_ZN16DestructibleInfo15RestoreGeometryEv+0x448>
  3d1374:	e59f007c 	ldr	r0, [pc, #124]	; 3d13f8 <_ZN16DestructibleInfo15RestoreGeometryEv+0x568>
  3d1378:	e3001141 	movw	r1, #321	; 0x141
  3d137c:	e59f2078 	ldr	r2, [pc, #120]	; 3d13fc <_ZN16DestructibleInfo15RestoreGeometryEv+0x56c>
  3d1380:	e59f3078 	ldr	r3, [pc, #120]	; 3d1400 <_ZN16DestructibleInfo15RestoreGeometryEv+0x570>
  3d1384:	e08f0000 	add	r0, pc, r0
  3d1388:	e08f2002 	add	r2, pc, r2
  3d138c:	e08f3003 	add	r3, pc, r3
  3d1390:	ebfe7ffa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d1394:	eaffff48 	b	3d10bc <_ZN16DestructibleInfo15RestoreGeometryEv+0x22c>
  3d1398:	e59f0064 	ldr	r0, [pc, #100]	; 3d1404 <_ZN16DestructibleInfo15RestoreGeometryEv+0x574>
  3d139c:	e3001141 	movw	r1, #321	; 0x141
  3d13a0:	e59f2060 	ldr	r2, [pc, #96]	; 3d1408 <_ZN16DestructibleInfo15RestoreGeometryEv+0x578>
  3d13a4:	e59f3060 	ldr	r3, [pc, #96]	; 3d140c <_ZN16DestructibleInfo15RestoreGeometryEv+0x57c>
  3d13a8:	e08f0000 	add	r0, pc, r0
  3d13ac:	e08f2002 	add	r2, pc, r2
  3d13b0:	e08f3003 	add	r3, pc, r3
  3d13b4:	ebfe7ff1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d13b8:	eaffff2c 	b	3d1070 <_ZN16DestructibleInfo15RestoreGeometryEv+0x1e0>
  3d13bc:	e59f004c 	ldr	r0, [pc, #76]	; 3d1410 <_ZN16DestructibleInfo15RestoreGeometryEv+0x580>
  3d13c0:	e3001141 	movw	r1, #321	; 0x141
  3d13c4:	e59f2048 	ldr	r2, [pc, #72]	; 3d1414 <_ZN16DestructibleInfo15RestoreGeometryEv+0x584>
  3d13c8:	e59f3048 	ldr	r3, [pc, #72]	; 3d1418 <_ZN16DestructibleInfo15RestoreGeometryEv+0x588>
  3d13cc:	e08f0000 	add	r0, pc, r0
  3d13d0:	e08f2002 	add	r2, pc, r2
  3d13d4:	e08f3003 	add	r3, pc, r3
  3d13d8:	ebfe7fe8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3d13dc:	eaffffcc 	b	3d1314 <_ZN16DestructibleInfo15RestoreGeometryEv+0x484>
  3d13e0:	00958ebc 	.word	0x00958ebc
  3d13e4:	0095e130 	.word	0x0095e130
  3d13e8:	00958ed4 	.word	0x00958ed4
  3d13ec:	00958a5c 	.word	0x00958a5c
  3d13f0:	00961878 	.word	0x00961878
  3d13f4:	00958a90 	.word	0x00958a90
  3d13f8:	0095c758 	.word	0x0095c758
  3d13fc:	0095ea90 	.word	0x0095ea90
  3d1400:	009bf418 	.word	0x009bf418
  3d1404:	0095c734 	.word	0x0095c734
  3d1408:	0095df88 	.word	0x0095df88
  3d140c:	009bf3f4 	.word	0x009bf3f4
  3d1410:	0095c710 	.word	0x0095c710
  3d1414:	00961370 	.word	0x00961370
  3d1418:	009bf3d0 	.word	0x009bf3d0
