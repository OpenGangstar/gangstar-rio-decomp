/* _ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE
 * SpawnMgr::GetAllSpawnZones(std::vector<SpawnZone*, GameAllocator<SpawnZone*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8399
 * Address: 0x004bdfc0  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8399
 * Status: analysis listing
 */

004bdfc0 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>:
  4bdfc0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4bdfc4:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bdfc8:	e1a08000 	mov	r8, r0
  4bdfcc:	e30ea0a4 	movw	sl, #57508	; 0xe0a4
  4bdfd0:	e7905003 	ldr	r5, [r0, r3]
  4bdfd4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4bdfd8:	e798300a 	ldr	r3, [r8, sl]
  4bdfdc:	e1a04001 	mov	r4, r1
  4bdfe0:	e59f9160 	ldr	r9, [pc, #352]	; 4be148 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x188>
  4bdfe4:	e1530005 	cmp	r3, r5
  4bdfe8:	e08f9009 	add	r9, pc, r9
  4bdfec:	0a00000c 	beq	4be024 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x64>
  4bdff0:	e99400c0 	ldmib	r4, {r6, r7}
  4bdff4:	e1560007 	cmp	r6, r7
  4bdff8:	0a00000b 	beq	4be02c <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x6c>
  4bdffc:	e3560000 	cmp	r6, #0	; 0x0
  4be000:	15953000 	ldrne	r3, [r5]
  4be004:	e2855004 	add	r5, r5, #4	; 0x4
  4be008:	15863000 	strne	r3, [r6]
  4be00c:	15946004 	ldrne	r6, [r4, #4]
  4be010:	e2866004 	add	r6, r6, #4	; 0x4
  4be014:	e5846004 	str	r6, [r4, #4]
  4be018:	e798300a 	ldr	r3, [r8, sl]
  4be01c:	e1530005 	cmp	r3, r5
  4be020:	1afffff2 	bne	4bdff0 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x30>
  4be024:	e28dd00c 	add	sp, sp, #12	; 0xc
  4be028:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4be02c:	e1a00004 	mov	r0, r4
  4be030:	e3a01001 	mov	r1, #1	; 0x1
  4be034:	e1a02009 	mov	r2, r9
  4be038:	eb016add 	bl	518bb4 <_ZNKSt6vectorIP9SpawnZone13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4be03c:	e5943000 	ldr	r3, [r4]
  4be040:	e0633006 	rsb	r3, r3, r6
  4be044:	e1a03143 	asr	r3, r3, #2
  4be048:	e3500000 	cmp	r0, #0	; 0x0
  4be04c:	01a0c000 	moveq	ip, r0
  4be050:	01a0b00c 	moveq	fp, ip
  4be054:	1a000032 	bne	4be124 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x164>
  4be058:	e08b2103 	add	r2, fp, r3, lsl #2
  4be05c:	e3520000 	cmp	r2, #0	; 0x0
  4be060:	15952000 	ldrne	r2, [r5]
  4be064:	178b2103 	strne	r2, [fp, r3, lsl #2]
  4be068:	e5941000 	ldr	r1, [r4]
  4be06c:	e1560001 	cmp	r6, r1
  4be070:	01a0300b 	moveq	r3, fp
  4be074:	0a00000c 	beq	4be0ac <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0xec>
  4be078:	e2810004 	add	r0, r1, #4	; 0x4
  4be07c:	e3a03000 	mov	r3, #0	; 0x0
  4be080:	e0600007 	rsb	r0, r0, r7
  4be084:	e3c00003 	bic	r0, r0, #3	; 0x3
  4be088:	e2800004 	add	r0, r0, #4	; 0x4
  4be08c:	e08b2003 	add	r2, fp, r3
  4be090:	e3520000 	cmp	r2, #0	; 0x0
  4be094:	17912003 	ldrne	r2, [r1, r3]
  4be098:	178b2003 	strne	r2, [fp, r3]
  4be09c:	e2833004 	add	r3, r3, #4	; 0x4
  4be0a0:	e1530000 	cmp	r3, r0
  4be0a4:	1afffff8 	bne	4be08c <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0xcc>
  4be0a8:	e08b3003 	add	r3, fp, r3
  4be0ac:	e5940004 	ldr	r0, [r4, #4]
  4be0b0:	e2837004 	add	r7, r3, #4	; 0x4
  4be0b4:	e1560000 	cmp	r6, r0
  4be0b8:	0a00000d 	beq	4be0f4 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x134>
  4be0bc:	e1a02006 	mov	r2, r6
  4be0c0:	e1a03007 	mov	r3, r7
  4be0c4:	e3530000 	cmp	r3, #0	; 0x0
  4be0c8:	15921000 	ldrne	r1, [r2]
  4be0cc:	e2822004 	add	r2, r2, #4	; 0x4
  4be0d0:	15831000 	strne	r1, [r3]
  4be0d4:	e1500002 	cmp	r0, r2
  4be0d8:	e2833004 	add	r3, r3, #4	; 0x4
  4be0dc:	1afffff8 	bne	4be0c4 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x104>
  4be0e0:	e2863004 	add	r3, r6, #4	; 0x4
  4be0e4:	e0633000 	rsb	r3, r3, r0
  4be0e8:	e3c33003 	bic	r3, r3, #3	; 0x3
  4be0ec:	e2833004 	add	r3, r3, #4	; 0x4
  4be0f0:	e0877003 	add	r7, r7, r3
  4be0f4:	e5940000 	ldr	r0, [r4]
  4be0f8:	e3500000 	cmp	r0, #0	; 0x0
  4be0fc:	0a000003 	beq	4be110 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x150>
  4be100:	e3a01000 	mov	r1, #0	; 0x0
  4be104:	e58dc000 	str	ip, [sp]
  4be108:	ebfb389c 	bl	38c380 <_Z10CustomFreePvi>
  4be10c:	e59dc000 	ldr	ip, [sp]
  4be110:	e08bc00c 	add	ip, fp, ip
  4be114:	e9841080 	stmib	r4, {r7, ip}
  4be118:	e2855004 	add	r5, r5, #4	; 0x4
  4be11c:	e584b000 	str	fp, [r4]
  4be120:	eaffffbc 	b	4be018 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x58>
  4be124:	e1a0c100 	lsl	ip, r0, #2
  4be128:	e58d3004 	str	r3, [sp, #4]
  4be12c:	e1a0000c 	mov	r0, ip
  4be130:	e58dc000 	str	ip, [sp]
  4be134:	ebfb388b 	bl	38c368 <_Z11CustomAllocj>
  4be138:	e59dc000 	ldr	ip, [sp]
  4be13c:	e59d3004 	ldr	r3, [sp, #4]
  4be140:	e1a0b000 	mov	fp, r0
  4be144:	eaffffc3 	b	4be058 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x98>
  4be148:	0086beb4 	.word	0x0086beb4
