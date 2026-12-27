/* _ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi
 * SpawnPoint::SpawnCop(SpawnPointInfo const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29895
 * Address: 0x004c1f40  Size: 0x3d4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 29895
 * Status: analysis listing
 */

004c1f40 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi>:
  4c1f40:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c1f44:	e24dd044 	sub	sp, sp, #68	; 0x44
  4c1f48:	e3520000 	cmp	r2, #0	; 0x0
  4c1f4c:	e58d2010 	str	r2, [sp, #16]
  4c1f50:	e59f23a8 	ldr	r2, [pc, #936]	; 4c2300 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x3c0>
  4c1f54:	e58d0014 	str	r0, [sp, #20]
  4c1f58:	e58d100c 	str	r1, [sp, #12]
  4c1f5c:	e08f2002 	add	r2, pc, r2
  4c1f60:	e58d2008 	str	r2, [sp, #8]
  4c1f64:	ba00008a 	blt	4c2194 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x254>
  4c1f68:	e59d3010 	ldr	r3, [sp, #16]
  4c1f6c:	e28d1034 	add	r1, sp, #52	; 0x34
  4c1f70:	e59f038c 	ldr	r0, [pc, #908]	; 4c2304 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x3c4>
  4c1f74:	e58d1024 	str	r1, [sp, #36]
  4c1f78:	e58d3004 	str	r3, [sp, #4]
  4c1f7c:	e59f3384 	ldr	r3, [pc, #900]	; 4c2308 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x3c8>
  4c1f80:	e58d0018 	str	r0, [sp, #24]
  4c1f84:	e7923003 	ldr	r3, [r2, r3]
  4c1f88:	e59f237c 	ldr	r2, [pc, #892]	; 4c230c <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x3cc>
  4c1f8c:	e58d301c 	str	r3, [sp, #28]
  4c1f90:	e59f3378 	ldr	r3, [pc, #888]	; 4c2310 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x3d0>
  4c1f94:	e58d2020 	str	r2, [sp, #32]
  4c1f98:	e08f3003 	add	r3, pc, r3
  4c1f9c:	e58d3028 	str	r3, [sp, #40]
  4c1fa0:	e59d3014 	ldr	r3, [sp, #20]
  4c1fa4:	e59d2010 	ldr	r2, [sp, #16]
  4c1fa8:	e59d001c 	ldr	r0, [sp, #28]
  4c1fac:	e5931088 	ldr	r1, [r3, #136]
  4c1fb0:	ebffed4b 	bl	4bd4e4 <_ZNK8SpawnMgr19GetCopMetatypeArrayEN9SpawnType4EnumEi>
  4c1fb4:	e59d1018 	ldr	r1, [sp, #24]
  4c1fb8:	e1a07000 	mov	r7, r0
  4c1fbc:	e59d000c 	ldr	r0, [sp, #12]
  4c1fc0:	e5978004 	ldr	r8, [r7, #4]
  4c1fc4:	e1d032b6 	ldrh	r3, [r0, #38]
  4c1fc8:	e59d0008 	ldr	r0, [sp, #8]
  4c1fcc:	e1a031a3 	lsr	r3, r3, #3
  4c1fd0:	e7902001 	ldr	r2, [r0, r1]
  4c1fd4:	e59d100c 	ldr	r1, [sp, #12]
  4c1fd8:	e0833183 	add	r3, r3, r3, lsl #3
  4c1fdc:	e5d19026 	ldrb	r9, [r1, #38]
  4c1fe0:	e592100c 	ldr	r1, [r2, #12]
  4c1fe4:	e5972000 	ldr	r2, [r7]
  4c1fe8:	e2099007 	and	r9, r9, #7	; 0x7
  4c1fec:	e0813103 	add	r3, r1, r3, lsl #2
  4c1ff0:	e0628008 	rsb	r8, r2, r8
  4c1ff4:	e5d31006 	ldrb	r1, [r3, #6]
  4c1ff8:	e1a08148 	asr	r8, r8, #2
  4c1ffc:	e1590001 	cmp	r9, r1
  4c2000:	03a09001 	moveq	r9, #1	; 0x1
  4c2004:	0a000003 	beq	4c2018 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0xd8>
  4c2008:	e5d33007 	ldrb	r3, [r3, #7]
  4c200c:	e1590003 	cmp	r9, r3
  4c2010:	13a09000 	movne	r9, #0	; 0x0
  4c2014:	03a09001 	moveq	r9, #1	; 0x1
  4c2018:	e3580000 	cmp	r8, #0	; 0x0
  4c201c:	e3a02000 	mov	r2, #0	; 0x0
  4c2020:	e58d2034 	str	r2, [sp, #52]
  4c2024:	e58d2038 	str	r2, [sp, #56]
  4c2028:	e58d203c 	str	r2, [sp, #60]
  4c202c:	da0000a9 	ble	4c22d8 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x398>
  4c2030:	e59d0008 	ldr	r0, [sp, #8]
  4c2034:	e1a04002 	mov	r4, r2
  4c2038:	e59d3020 	ldr	r3, [sp, #32]
  4c203c:	e7906003 	ldr	r6, [r0, r3]
  4c2040:	e5972000 	ldr	r2, [r7]
  4c2044:	e5963010 	ldr	r3, [r6, #16]
  4c2048:	e7925104 	ldr	r5, [r2, r4, lsl #2]
  4c204c:	e1a0a305 	lsl	sl, r5, #6
  4c2050:	e04aa185 	sub	sl, sl, r5, lsl #3
  4c2054:	e083300a 	add	r3, r3, sl
  4c2058:	e5933010 	ldr	r3, [r3, #16]
  4c205c:	e3530007 	cmp	r3, #7	; 0x7
  4c2060:	0a000013 	beq	4c20b4 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x174>
  4c2064:	e1a00005 	mov	r0, r5
  4c2068:	eb046259 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  4c206c:	e3500000 	cmp	r0, #0	; 0x0
  4c2070:	1a00000f 	bne	4c20b4 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x174>
  4c2074:	e5963010 	ldr	r3, [r6, #16]
  4c2078:	e083a00a 	add	sl, r3, sl
  4c207c:	e59a3010 	ldr	r3, [sl, #16]
  4c2080:	e3530006 	cmp	r3, #6	; 0x6
  4c2084:	0a00004f 	beq	4c21c8 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x288>
  4c2088:	e3590000 	cmp	r9, #0	; 0x0
  4c208c:	1a000008 	bne	4c20b4 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x174>
  4c2090:	e59da038 	ldr	sl, [sp, #56]
  4c2094:	e59db03c 	ldr	fp, [sp, #60]
  4c2098:	e15a000b 	cmp	sl, fp
  4c209c:	0a00004f 	beq	4c21e0 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x2a0>
  4c20a0:	e35a0000 	cmp	sl, #0	; 0x0
  4c20a4:	158a5000 	strne	r5, [sl]
  4c20a8:	159da038 	ldrne	sl, [sp, #56]
  4c20ac:	e28aa004 	add	sl, sl, #4	; 0x4
  4c20b0:	e58da038 	str	sl, [sp, #56]
  4c20b4:	e2844001 	add	r4, r4, #1	; 0x1
  4c20b8:	e1540008 	cmp	r4, r8
  4c20bc:	1affffdf 	bne	4c2040 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x100>
  4c20c0:	e59d7038 	ldr	r7, [sp, #56]
  4c20c4:	e59d6034 	ldr	r6, [sp, #52]
  4c20c8:	e0663007 	rsb	r3, r6, r7
  4c20cc:	e1b03123 	lsrs	r3, r3, #2
  4c20d0:	0a000081 	beq	4c22dc <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x39c>
  4c20d4:	e1570006 	cmp	r7, r6
  4c20d8:	0a000023 	beq	4c216c <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x22c>
  4c20dc:	e2864004 	add	r4, r6, #4	; 0x4
  4c20e0:	e1540007 	cmp	r4, r7
  4c20e4:	0a000011 	beq	4c2130 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x1f0>
  4c20e8:	e3a05004 	mov	r5, #4	; 0x4
  4c20ec:	ebfabcfd 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c20f0:	e1a01145 	asr	r1, r5, #2
  4c20f4:	e2811001 	add	r1, r1, #1	; 0x1
  4c20f8:	e2855004 	add	r5, r5, #4	; 0x4
  4c20fc:	ebfafd42 	bl	38160c <__aeabi_idivmod>
  4c2100:	e5943000 	ldr	r3, [r4]
  4c2104:	e7962101 	ldr	r2, [r6, r1, lsl #2]
  4c2108:	e4842004 	str	r2, [r4], #4
  4c210c:	e1570004 	cmp	r7, r4
  4c2110:	e7863101 	str	r3, [r6, r1, lsl #2]
  4c2114:	1afffff4 	bne	4c20ec <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x1ac>
  4c2118:	e59d7034 	ldr	r7, [sp, #52]
  4c211c:	e59d3038 	ldr	r3, [sp, #56]
  4c2120:	e0673003 	rsb	r3, r7, r3
  4c2124:	e1b03123 	lsrs	r3, r3, #2
  4c2128:	11a06007 	movne	r6, r7
  4c212c:	0a00000e 	beq	4c216c <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x22c>
  4c2130:	e3a03000 	mov	r3, #0	; 0x0
  4c2134:	e1a07006 	mov	r7, r6
  4c2138:	e1a05003 	mov	r5, r3
  4c213c:	e7970103 	ldr	r0, [r7, r3, lsl #2]
  4c2140:	e2855001 	add	r5, r5, #1	; 0x1
  4c2144:	eb000078 	bl	4c232c <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE>
  4c2148:	e59d7034 	ldr	r7, [sp, #52]
  4c214c:	e59d2038 	ldr	r2, [sp, #56]
  4c2150:	e1a03005 	mov	r3, r5
  4c2154:	e0672002 	rsb	r2, r7, r2
  4c2158:	e1550142 	cmp	r5, r2, asr #2
  4c215c:	e1a04000 	mov	r4, r0
  4c2160:	3a00000d 	bcc	4c219c <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x25c>
  4c2164:	e3500000 	cmp	r0, #0	; 0x0
  4c2168:	1a00000d 	bne	4c21a4 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x264>
  4c216c:	e3570000 	cmp	r7, #0	; 0x0
  4c2170:	0a000002 	beq	4c2180 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x240>
  4c2174:	e1a00007 	mov	r0, r7
  4c2178:	e3a01000 	mov	r1, #0	; 0x0
  4c217c:	ebfb287f 	bl	38c380 <_Z10CustomFreePvi>
  4c2180:	e59d2004 	ldr	r2, [sp, #4]
  4c2184:	e2422001 	sub	r2, r2, #1	; 0x1
  4c2188:	e58d2004 	str	r2, [sp, #4]
  4c218c:	e3720001 	cmn	r2, #1	; 0x1
  4c2190:	1affff82 	bne	4c1fa0 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x60>
  4c2194:	e3a04000 	mov	r4, #0	; 0x0
  4c2198:	ea000007 	b	4c21bc <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x27c>
  4c219c:	e3540000 	cmp	r4, #0	; 0x0
  4c21a0:	0affffe5 	beq	4c213c <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x1fc>
  4c21a4:	e1a06007 	mov	r6, r7
  4c21a8:	e3560000 	cmp	r6, #0	; 0x0
  4c21ac:	0a000002 	beq	4c21bc <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x27c>
  4c21b0:	e1a00006 	mov	r0, r6
  4c21b4:	e3a01000 	mov	r1, #0	; 0x0
  4c21b8:	ebfb2870 	bl	38c380 <_Z10CustomFreePvi>
  4c21bc:	e1a00004 	mov	r0, r4
  4c21c0:	e28dd044 	add	sp, sp, #68	; 0x44
  4c21c4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c21c8:	e3590000 	cmp	r9, #0	; 0x0
  4c21cc:	0affffb8 	beq	4c20b4 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x174>
  4c21d0:	e59da038 	ldr	sl, [sp, #56]
  4c21d4:	e59db03c 	ldr	fp, [sp, #60]
  4c21d8:	e15a000b 	cmp	sl, fp
  4c21dc:	1affffaf 	bne	4c20a0 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x160>
  4c21e0:	e59d2028 	ldr	r2, [sp, #40]
  4c21e4:	e3a01001 	mov	r1, #1	; 0x1
  4c21e8:	e59d0024 	ldr	r0, [sp, #36]
  4c21ec:	eb015a8f 	bl	518c30 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4c21f0:	e59d2034 	ldr	r2, [sp, #52]
  4c21f4:	e062200a 	rsb	r2, r2, sl
  4c21f8:	e1a02142 	asr	r2, r2, #2
  4c21fc:	e3500000 	cmp	r0, #0	; 0x0
  4c2200:	01a03000 	moveq	r3, r0
  4c2204:	058d302c 	streq	r3, [sp, #44]
  4c2208:	1a000035 	bne	4c22e4 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x3a4>
  4c220c:	e0831102 	add	r1, r3, r2, lsl #2
  4c2210:	e3510000 	cmp	r1, #0	; 0x0
  4c2214:	17835102 	strne	r5, [r3, r2, lsl #2]
  4c2218:	e59dc034 	ldr	ip, [sp, #52]
  4c221c:	e15a000c 	cmp	sl, ip
  4c2220:	01a02003 	moveq	r2, r3
  4c2224:	0a00000c 	beq	4c225c <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x31c>
  4c2228:	e28c0004 	add	r0, ip, #4	; 0x4
  4c222c:	e3a02000 	mov	r2, #0	; 0x0
  4c2230:	e060000a 	rsb	r0, r0, sl
  4c2234:	e3c00003 	bic	r0, r0, #3	; 0x3
  4c2238:	e2800004 	add	r0, r0, #4	; 0x4
  4c223c:	e0831002 	add	r1, r3, r2
  4c2240:	e3510000 	cmp	r1, #0	; 0x0
  4c2244:	179c1002 	ldrne	r1, [ip, r2]
  4c2248:	17831002 	strne	r1, [r3, r2]
  4c224c:	e2822004 	add	r2, r2, #4	; 0x4
  4c2250:	e1520000 	cmp	r2, r0
  4c2254:	1afffff8 	bne	4c223c <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x2fc>
  4c2258:	e0832002 	add	r2, r3, r2
  4c225c:	e59d0038 	ldr	r0, [sp, #56]
  4c2260:	e2825004 	add	r5, r2, #4	; 0x4
  4c2264:	e15b0000 	cmp	fp, r0
  4c2268:	0a00000d 	beq	4c22a4 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x364>
  4c226c:	e1a0100a 	mov	r1, sl
  4c2270:	e1a02005 	mov	r2, r5
  4c2274:	e3520000 	cmp	r2, #0	; 0x0
  4c2278:	1591c000 	ldrne	ip, [r1]
  4c227c:	e2811004 	add	r1, r1, #4	; 0x4
  4c2280:	1582c000 	strne	ip, [r2]
  4c2284:	e1500001 	cmp	r0, r1
  4c2288:	e2822004 	add	r2, r2, #4	; 0x4
  4c228c:	1afffff8 	bne	4c2274 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x334>
  4c2290:	e28aa004 	add	sl, sl, #4	; 0x4
  4c2294:	e06a2000 	rsb	r2, sl, r0
  4c2298:	e3c22003 	bic	r2, r2, #3	; 0x3
  4c229c:	e2822004 	add	r2, r2, #4	; 0x4
  4c22a0:	e0855002 	add	r5, r5, r2
  4c22a4:	e59d0034 	ldr	r0, [sp, #52]
  4c22a8:	e3500000 	cmp	r0, #0	; 0x0
  4c22ac:	0a000003 	beq	4c22c0 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x380>
  4c22b0:	e3a01000 	mov	r1, #0	; 0x0
  4c22b4:	e58d3000 	str	r3, [sp]
  4c22b8:	ebfb2830 	bl	38c380 <_Z10CustomFreePvi>
  4c22bc:	e59d3000 	ldr	r3, [sp]
  4c22c0:	e59d102c 	ldr	r1, [sp, #44]
  4c22c4:	e58d5038 	str	r5, [sp, #56]
  4c22c8:	e0832001 	add	r2, r3, r1
  4c22cc:	e58d3034 	str	r3, [sp, #52]
  4c22d0:	e58d203c 	str	r2, [sp, #60]
  4c22d4:	eaffff76 	b	4c20b4 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x174>
  4c22d8:	e3a06000 	mov	r6, #0	; 0x0
  4c22dc:	e3a04000 	mov	r4, #0	; 0x0
  4c22e0:	eaffffb0 	b	4c21a8 <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x268>
  4c22e4:	e1a00100 	lsl	r0, r0, #2
  4c22e8:	e58d2000 	str	r2, [sp]
  4c22ec:	e58d002c 	str	r0, [sp, #44]
  4c22f0:	ebfb281c 	bl	38c368 <_Z11CustomAllocj>
  4c22f4:	e59d2000 	ldr	r2, [sp]
  4c22f8:	e1a03000 	mov	r3, r0
  4c22fc:	eaffffc2 	b	4c220c <_ZN10SpawnPoint8SpawnCopERK14SpawnPointInfoi+0x2cc>
  4c2300:	009c3548 	.word	0x009c3548
  4c2304:	00004680 	.word	0x00004680
  4c2308:	000029f4 	.word	0x000029f4
  4c230c:	00003600 	.word	0x00003600
  4c2310:	00867f04 	.word	0x00867f04
