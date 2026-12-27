/* _ZN6Player23updateSafehouseVehiclesEv
 * Player::updateSafehouseVehicles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27507
 * Address: 0x004b1eac  Size: 0x3b4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 27507
 * Status: analysis listing
 */

004b1eac <_ZN6Player23updateSafehouseVehiclesEv>:
  4b1eac:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b1eb0:	ed2d8b02 	vstmdb	sp!, {d8}
  4b1eb4:	e5903cfc 	ldr	r3, [r0, #3324]
  4b1eb8:	e59f5394 	ldr	r5, [pc, #916]	; 4b2254 <_ZN6Player23updateSafehouseVehiclesEv+0x3a8>
  4b1ebc:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  4b1ec0:	e3530000 	cmp	r3, #0	; 0x0
  4b1ec4:	e1a04000 	mov	r4, r0
  4b1ec8:	e08f5005 	add	r5, pc, r5
  4b1ecc:	0a000050 	beq	4b2014 <_ZN6Player23updateSafehouseVehiclesEv+0x168>
  4b1ed0:	e5943d00 	ldr	r3, [r4, #3328]
  4b1ed4:	e3530000 	cmp	r3, #0	; 0x0
  4b1ed8:	0a000095 	beq	4b2134 <_ZN6Player23updateSafehouseVehiclesEv+0x288>
  4b1edc:	e5943d04 	ldr	r3, [r4, #3332]
  4b1ee0:	e3530000 	cmp	r3, #0	; 0x0
  4b1ee4:	0a000002 	beq	4b1ef4 <_ZN6Player23updateSafehouseVehiclesEv+0x48>
  4b1ee8:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4b1eec:	ecbd8b02 	vldmia	sp!, {d8}
  4b1ef0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b1ef4:	e5943ce8 	ldr	r3, [r4, #3304]
  4b1ef8:	e3730001 	cmn	r3, #1	; 0x1
  4b1efc:	0afffff9 	beq	4b1ee8 <_ZN6Player23updateSafehouseVehiclesEv+0x3c>
  4b1f00:	e28d6024 	add	r6, sp, #36	; 0x24
  4b1f04:	e1a01004 	mov	r1, r4
  4b1f08:	e1a00006 	mov	r0, r6
  4b1f0c:	e5943000 	ldr	r3, [r4]
  4b1f10:	e1a0e00f 	mov	lr, pc
  4b1f14:	e593f06c 	ldr	pc, [r3, #108]
  4b1f18:	e59f3338 	ldr	r3, [pc, #824]	; 4b2258 <_ZN6Player23updateSafehouseVehiclesEv+0x3ac>
  4b1f1c:	e1a01006 	mov	r1, r6
  4b1f20:	e7950003 	ldr	r0, [r5, r3]
  4b1f24:	eb004df4 	bl	4c56fc <_ZN8SpawnMgr27GetClosestSafehouseSpawnAirERKN6glitch4core8vector3dIfEE>
  4b1f28:	e3500000 	cmp	r0, #0	; 0x0
  4b1f2c:	e1a03000 	mov	r3, r0
  4b1f30:	e5840cf4 	str	r0, [r4, #3316]
  4b1f34:	0affffeb 	beq	4b1ee8 <_ZN6Player23updateSafehouseVehiclesEv+0x3c>
  4b1f38:	e28d7018 	add	r7, sp, #24	; 0x18
  4b1f3c:	e1a01000 	mov	r1, r0
  4b1f40:	e5933000 	ldr	r3, [r3]
  4b1f44:	e1a00007 	mov	r0, r7
  4b1f48:	e1a0e00f 	mov	lr, pc
  4b1f4c:	e593f06c 	ldr	pc, [r3, #108]
  4b1f50:	e5940cf4 	ldr	r0, [r4, #3316]
  4b1f54:	eb0040f1 	bl	4c2320 <_ZNK10SpawnPoint21GetOuterRadiusSQSpawnEv>
  4b1f58:	e28d600c 	add	r6, sp, #12	; 0xc
  4b1f5c:	e5943000 	ldr	r3, [r4]
  4b1f60:	e1a01004 	mov	r1, r4
  4b1f64:	ee080a10 	fmsr	s16, r0
  4b1f68:	e1a00006 	mov	r0, r6
  4b1f6c:	e1a0e00f 	mov	lr, pc
  4b1f70:	e593f06c 	ldr	pc, [r3, #108]
  4b1f74:	e1a02006 	mov	r2, r6
  4b1f78:	e1a01007 	mov	r1, r7
  4b1f7c:	e1a0000d 	mov	r0, sp
  4b1f80:	ebfd0a3a 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4b1f84:	eddd7a01 	flds	s15, [sp, #4]
  4b1f88:	ee677aa7 	fmuls	s15, s15, s15
  4b1f8c:	eddd6a00 	flds	s13, [sp]
  4b1f90:	ed9d7a02 	flds	s14, [sp, #8]
  4b1f94:	e5942cf8 	ldr	r2, [r4, #3320]
  4b1f98:	ee467aa6 	fmacs	s15, s13, s13
  4b1f9c:	ee477a07 	fmacs	s15, s14, s14
  4b1fa0:	eeb48ae7 	fcmpes	s16, s15
  4b1fa4:	eef1fa10 	fmstat
  4b1fa8:	d3a03000 	movle	r3, #0	; 0x0
  4b1fac:	c3a03001 	movgt	r3, #1	; 0x1
  4b1fb0:	e3520000 	cmp	r2, #0	; 0x0
  4b1fb4:	0a000004 	beq	4b1fcc <_ZN6Player23updateSafehouseVehiclesEv+0x120>
  4b1fb8:	e5921050 	ldr	r1, [r2, #80]
  4b1fbc:	e5942ce8 	ldr	r2, [r4, #3304]
  4b1fc0:	e1510002 	cmp	r1, r2
  4b1fc4:	03a03000 	moveq	r3, #0	; 0x0
  4b1fc8:	12033001 	andne	r3, r3, #1	; 0x1
  4b1fcc:	e3530000 	cmp	r3, #0	; 0x0
  4b1fd0:	0affffc4 	beq	4b1ee8 <_ZN6Player23updateSafehouseVehiclesEv+0x3c>
  4b1fd4:	e59f2280 	ldr	r2, [pc, #640]	; 4b225c <_ZN6Player23updateSafehouseVehiclesEv+0x3b0>
  4b1fd8:	e3073aec 	movw	r3, #31468	; 0x7aec
  4b1fdc:	e3403001 	movt	r3, #1	; 0x1
  4b1fe0:	e1a00004 	mov	r0, r4
  4b1fe4:	e5941cf4 	ldr	r1, [r4, #3316]
  4b1fe8:	e795c002 	ldr	ip, [r5, r2]
  4b1fec:	e5942ce8 	ldr	r2, [r4, #3304]
  4b1ff0:	e59cc000 	ldr	ip, [ip]
  4b1ff4:	e79c3003 	ldr	r3, [ip, r3]
  4b1ff8:	e2833048 	add	r3, r3, #72	; 0x48
  4b1ffc:	ebffff3a 	bl	4b1cec <_ZN6Player17parkRentedVehicleEP10SpawnPointiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4b2000:	e5840d04 	str	r0, [r4, #3332]
  4b2004:	e5903000 	ldr	r3, [r0]
  4b2008:	e1a0e00f 	mov	lr, pc
  4b200c:	e593f0c4 	ldr	pc, [r3, #196]
  4b2010:	eaffffb4 	b	4b1ee8 <_ZN6Player23updateSafehouseVehiclesEv+0x3c>
  4b2014:	e5903ce0 	ldr	r3, [r0, #3296]
  4b2018:	e3730001 	cmn	r3, #1	; 0x1
  4b201c:	0affffab 	beq	4b1ed0 <_ZN6Player23updateSafehouseVehiclesEv+0x24>
  4b2020:	e28d606c 	add	r6, sp, #108	; 0x6c
  4b2024:	e1a01000 	mov	r1, r0
  4b2028:	e5943000 	ldr	r3, [r4]
  4b202c:	e1a00006 	mov	r0, r6
  4b2030:	e1a0e00f 	mov	lr, pc
  4b2034:	e593f06c 	ldr	pc, [r3, #108]
  4b2038:	e59f3218 	ldr	r3, [pc, #536]	; 4b2258 <_ZN6Player23updateSafehouseVehiclesEv+0x3ac>
  4b203c:	e1a01006 	mov	r1, r6
  4b2040:	e7950003 	ldr	r0, [r5, r3]
  4b2044:	eb004d20 	bl	4c54cc <_ZN8SpawnMgr27GetClosestSafehouseSpawnCarERKN6glitch4core8vector3dIfEE>
  4b2048:	e3500000 	cmp	r0, #0	; 0x0
  4b204c:	e1a03000 	mov	r3, r0
  4b2050:	e5840cec 	str	r0, [r4, #3308]
  4b2054:	0affff9d 	beq	4b1ed0 <_ZN6Player23updateSafehouseVehiclesEv+0x24>
  4b2058:	e28d7018 	add	r7, sp, #24	; 0x18
  4b205c:	e1a01000 	mov	r1, r0
  4b2060:	e5933000 	ldr	r3, [r3]
  4b2064:	e1a00007 	mov	r0, r7
  4b2068:	e1a0e00f 	mov	lr, pc
  4b206c:	e593f06c 	ldr	pc, [r3, #108]
  4b2070:	e5940cec 	ldr	r0, [r4, #3308]
  4b2074:	eb0040a9 	bl	4c2320 <_ZNK10SpawnPoint21GetOuterRadiusSQSpawnEv>
  4b2078:	e28d6060 	add	r6, sp, #96	; 0x60
  4b207c:	e5943000 	ldr	r3, [r4]
  4b2080:	e1a01004 	mov	r1, r4
  4b2084:	ee080a10 	fmsr	s16, r0
  4b2088:	e1a00006 	mov	r0, r6
  4b208c:	e1a0e00f 	mov	lr, pc
  4b2090:	e593f06c 	ldr	pc, [r3, #108]
  4b2094:	e1a02006 	mov	r2, r6
  4b2098:	e1a01007 	mov	r1, r7
  4b209c:	e28d0054 	add	r0, sp, #84	; 0x54
  4b20a0:	ebfd09f2 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4b20a4:	eddd7a16 	flds	s15, [sp, #88]
  4b20a8:	ee677aa7 	fmuls	s15, s15, s15
  4b20ac:	eddd6a15 	flds	s13, [sp, #84]
  4b20b0:	ed9d7a17 	flds	s14, [sp, #92]
  4b20b4:	e5942cf8 	ldr	r2, [r4, #3320]
  4b20b8:	ee467aa6 	fmacs	s15, s13, s13
  4b20bc:	ee477a07 	fmacs	s15, s14, s14
  4b20c0:	eeb48ae7 	fcmpes	s16, s15
  4b20c4:	eef1fa10 	fmstat
  4b20c8:	d3a03000 	movle	r3, #0	; 0x0
  4b20cc:	c3a03001 	movgt	r3, #1	; 0x1
  4b20d0:	e3520000 	cmp	r2, #0	; 0x0
  4b20d4:	0a000004 	beq	4b20ec <_ZN6Player23updateSafehouseVehiclesEv+0x240>
  4b20d8:	e5921050 	ldr	r1, [r2, #80]
  4b20dc:	e5942ce0 	ldr	r2, [r4, #3296]
  4b20e0:	e1510002 	cmp	r1, r2
  4b20e4:	03a03000 	moveq	r3, #0	; 0x0
  4b20e8:	12033001 	andne	r3, r3, #1	; 0x1
  4b20ec:	e3530000 	cmp	r3, #0	; 0x0
  4b20f0:	0affff76 	beq	4b1ed0 <_ZN6Player23updateSafehouseVehiclesEv+0x24>
  4b20f4:	e59f2160 	ldr	r2, [pc, #352]	; 4b225c <_ZN6Player23updateSafehouseVehiclesEv+0x3b0>
  4b20f8:	e3073aec 	movw	r3, #31468	; 0x7aec
  4b20fc:	e3403001 	movt	r3, #1	; 0x1
  4b2100:	e1a00004 	mov	r0, r4
  4b2104:	e5941cec 	ldr	r1, [r4, #3308]
  4b2108:	e795c002 	ldr	ip, [r5, r2]
  4b210c:	e5942ce0 	ldr	r2, [r4, #3296]
  4b2110:	e59cc000 	ldr	ip, [ip]
  4b2114:	e79c3003 	ldr	r3, [ip, r3]
  4b2118:	e2833050 	add	r3, r3, #80	; 0x50
  4b211c:	ebfffef2 	bl	4b1cec <_ZN6Player17parkRentedVehicleEP10SpawnPointiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4b2120:	e5840cfc 	str	r0, [r4, #3324]
  4b2124:	e5903000 	ldr	r3, [r0]
  4b2128:	e1a0e00f 	mov	lr, pc
  4b212c:	e593f0c4 	ldr	pc, [r3, #196]
  4b2130:	eaffff66 	b	4b1ed0 <_ZN6Player23updateSafehouseVehiclesEv+0x24>
  4b2134:	e5943ce4 	ldr	r3, [r4, #3300]
  4b2138:	e3730001 	cmn	r3, #1	; 0x1
  4b213c:	0affff66 	beq	4b1edc <_ZN6Player23updateSafehouseVehiclesEv+0x30>
  4b2140:	e28d6048 	add	r6, sp, #72	; 0x48
  4b2144:	e1a01004 	mov	r1, r4
  4b2148:	e1a00006 	mov	r0, r6
  4b214c:	e5943000 	ldr	r3, [r4]
  4b2150:	e1a0e00f 	mov	lr, pc
  4b2154:	e593f06c 	ldr	pc, [r3, #108]
  4b2158:	e59f30f8 	ldr	r3, [pc, #248]	; 4b2258 <_ZN6Player23updateSafehouseVehiclesEv+0x3ac>
  4b215c:	e1a01006 	mov	r1, r6
  4b2160:	e7950003 	ldr	r0, [r5, r3]
  4b2164:	eb004d1e 	bl	4c55e4 <_ZN8SpawnMgr28GetClosestSafehouseSpawnBoatERKN6glitch4core8vector3dIfEE>
  4b2168:	e3500000 	cmp	r0, #0	; 0x0
  4b216c:	e1a03000 	mov	r3, r0
  4b2170:	e5840cf0 	str	r0, [r4, #3312]
  4b2174:	0affff58 	beq	4b1edc <_ZN6Player23updateSafehouseVehiclesEv+0x30>
  4b2178:	e28d7018 	add	r7, sp, #24	; 0x18
  4b217c:	e1a01000 	mov	r1, r0
  4b2180:	e5933000 	ldr	r3, [r3]
  4b2184:	e1a00007 	mov	r0, r7
  4b2188:	e1a0e00f 	mov	lr, pc
  4b218c:	e593f06c 	ldr	pc, [r3, #108]
  4b2190:	e5940cf0 	ldr	r0, [r4, #3312]
  4b2194:	eb004061 	bl	4c2320 <_ZNK10SpawnPoint21GetOuterRadiusSQSpawnEv>
  4b2198:	e28d603c 	add	r6, sp, #60	; 0x3c
  4b219c:	e5943000 	ldr	r3, [r4]
  4b21a0:	e1a01004 	mov	r1, r4
  4b21a4:	ee080a10 	fmsr	s16, r0
  4b21a8:	e1a00006 	mov	r0, r6
  4b21ac:	e1a0e00f 	mov	lr, pc
  4b21b0:	e593f06c 	ldr	pc, [r3, #108]
  4b21b4:	e1a02006 	mov	r2, r6
  4b21b8:	e1a01007 	mov	r1, r7
  4b21bc:	e28d0030 	add	r0, sp, #48	; 0x30
  4b21c0:	ebfd09aa 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4b21c4:	eddd7a0d 	flds	s15, [sp, #52]
  4b21c8:	ee677aa7 	fmuls	s15, s15, s15
  4b21cc:	eddd6a0c 	flds	s13, [sp, #48]
  4b21d0:	ed9d7a0e 	flds	s14, [sp, #56]
  4b21d4:	e5942cf8 	ldr	r2, [r4, #3320]
  4b21d8:	ee467aa6 	fmacs	s15, s13, s13
  4b21dc:	ee477a07 	fmacs	s15, s14, s14
  4b21e0:	eeb48ae7 	fcmpes	s16, s15
  4b21e4:	eef1fa10 	fmstat
  4b21e8:	d3a03000 	movle	r3, #0	; 0x0
  4b21ec:	c3a03001 	movgt	r3, #1	; 0x1
  4b21f0:	e3520000 	cmp	r2, #0	; 0x0
  4b21f4:	0a000004 	beq	4b220c <_ZN6Player23updateSafehouseVehiclesEv+0x360>
  4b21f8:	e5921050 	ldr	r1, [r2, #80]
  4b21fc:	e5942ce4 	ldr	r2, [r4, #3300]
  4b2200:	e1510002 	cmp	r1, r2
  4b2204:	03a03000 	moveq	r3, #0	; 0x0
  4b2208:	12033001 	andne	r3, r3, #1	; 0x1
  4b220c:	e3530000 	cmp	r3, #0	; 0x0
  4b2210:	0affff31 	beq	4b1edc <_ZN6Player23updateSafehouseVehiclesEv+0x30>
  4b2214:	e59f2040 	ldr	r2, [pc, #64]	; 4b225c <_ZN6Player23updateSafehouseVehiclesEv+0x3b0>
  4b2218:	e3073aec 	movw	r3, #31468	; 0x7aec
  4b221c:	e3403001 	movt	r3, #1	; 0x1
  4b2220:	e1a00004 	mov	r0, r4
  4b2224:	e5941cf0 	ldr	r1, [r4, #3312]
  4b2228:	e795c002 	ldr	ip, [r5, r2]
  4b222c:	e5942ce4 	ldr	r2, [r4, #3300]
  4b2230:	e59cc000 	ldr	ip, [ip]
  4b2234:	e79c3003 	ldr	r3, [ip, r3]
  4b2238:	e283304c 	add	r3, r3, #76	; 0x4c
  4b223c:	ebfffeaa 	bl	4b1cec <_ZN6Player17parkRentedVehicleEP10SpawnPointiRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4b2240:	e5840d00 	str	r0, [r4, #3328]
  4b2244:	e5903000 	ldr	r3, [r0]
  4b2248:	e1a0e00f 	mov	lr, pc
  4b224c:	e593f0c4 	ldr	pc, [r3, #196]
  4b2250:	eaffff21 	b	4b1edc <_ZN6Player23updateSafehouseVehiclesEv+0x30>
  4b2254:	009d35dc 	.word	0x009d35dc
  4b2258:	000029f4 	.word	0x000029f4
  4b225c:	000047e0 	.word	0x000047e0
