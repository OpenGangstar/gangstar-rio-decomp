/* _ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE
 * SpawnMgr::GetVisibleSpawnZones(std::vector<SpawnZone*, GameAllocator<SpawnZone*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33082
 * Address: 0x004bdde0  Size: 0x1e0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33082
 * Status: analysis listing
 */

004bdde0 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>:
  4bdde0:	e30e30a4 	movw	r3, #57508	; 0xe0a4
  4bdde4:	e30e20a0 	movw	r2, #57504	; 0xe0a0
  4bdde8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4bddec:	e59f81c8 	ldr	r8, [pc, #456]	; 4bdfbc <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x1dc>
  4bddf0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4bddf4:	e1a05001 	mov	r5, r1
  4bddf8:	e7904002 	ldr	r4, [r0, r2]
  4bddfc:	e1a06000 	mov	r6, r0
  4bde00:	e7901003 	ldr	r1, [r0, r3]
  4bde04:	e1a07003 	mov	r7, r3
  4bde08:	e08f8008 	add	r8, pc, r8
  4bde0c:	e28da014 	add	sl, sp, #20	; 0x14
  4bde10:	e28d9010 	add	r9, sp, #16	; 0x10
  4bde14:	e1540001 	cmp	r4, r1
  4bde18:	0a000016 	beq	4bde78 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x98>
  4bde1c:	e4943004 	ldr	r3, [r4], #4
  4bde20:	e5d320e4 	ldrb	r2, [r3, #228]
  4bde24:	e3520000 	cmp	r2, #0	; 0x0
  4bde28:	0afffff9 	beq	4bde14 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x34>
  4bde2c:	e1a00003 	mov	r0, r3
  4bde30:	e5933000 	ldr	r3, [r3]
  4bde34:	e1a0e00f 	mov	lr, pc
  4bde38:	e593f068 	ldr	pc, [r3, #104]
  4bde3c:	e3500000 	cmp	r0, #0	; 0x0
  4bde40:	0a000053 	beq	4bdf94 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x1b4>
  4bde44:	e5953004 	ldr	r3, [r5, #4]
  4bde48:	e5952008 	ldr	r2, [r5, #8]
  4bde4c:	e1530002 	cmp	r3, r2
  4bde50:	0a00000a 	beq	4bde80 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0xa0>
  4bde54:	e3530000 	cmp	r3, #0	; 0x0
  4bde58:	15142004 	ldrne	r2, [r4, #-4]
  4bde5c:	15832000 	strne	r2, [r3]
  4bde60:	15953004 	ldrne	r3, [r5, #4]
  4bde64:	e2833004 	add	r3, r3, #4	; 0x4
  4bde68:	e5853004 	str	r3, [r5, #4]
  4bde6c:	e7961007 	ldr	r1, [r6, r7]
  4bde70:	e1540001 	cmp	r4, r1
  4bde74:	1affffe8 	bne	4bde1c <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x3c>
  4bde78:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4bde7c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4bde80:	e3a01001 	mov	r1, #1	; 0x1
  4bde84:	e1a02008 	mov	r2, r8
  4bde88:	e1a00005 	mov	r0, r5
  4bde8c:	e58d3014 	str	r3, [sp, #20]
  4bde90:	eb016b47 	bl	518bb4 <_ZNKSt6vectorIP9SpawnZone13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4bde94:	e5953000 	ldr	r3, [r5]
  4bde98:	e1a01009 	mov	r1, r9
  4bde9c:	e58d3010 	str	r3, [sp, #16]
  4bdea0:	e1a0b000 	mov	fp, r0
  4bdea4:	e1a0000a 	mov	r0, sl
  4bdea8:	eb0162da 	bl	516a18 <_ZN9__gnu_cxxmiIPP9SpawnZoneSt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  4bdeac:	e35b0000 	cmp	fp, #0	; 0x0
  4bdeb0:	058db00c 	streq	fp, [sp, #12]
  4bdeb4:	e1a03000 	mov	r3, r0
  4bdeb8:	1a000037 	bne	4bdf9c <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x1bc>
  4bdebc:	e08b2103 	add	r2, fp, r3, lsl #2
  4bdec0:	e3520000 	cmp	r2, #0	; 0x0
  4bdec4:	15142004 	ldrne	r2, [r4, #-4]
  4bdec8:	178b2103 	strne	r2, [fp, r3, lsl #2]
  4bdecc:	e5951000 	ldr	r1, [r5]
  4bded0:	e59dc014 	ldr	ip, [sp, #20]
  4bded4:	e151000c 	cmp	r1, ip
  4bded8:	01a0300b 	moveq	r3, fp
  4bdedc:	0a00000d 	beq	4bdf18 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x138>
  4bdee0:	e2812004 	add	r2, r1, #4	; 0x4
  4bdee4:	e3a03000 	mov	r3, #0	; 0x0
  4bdee8:	e062200c 	rsb	r2, r2, ip
  4bdeec:	e3c20003 	bic	r0, r2, #3	; 0x3
  4bdef0:	e2800004 	add	r0, r0, #4	; 0x4
  4bdef4:	e08b2003 	add	r2, fp, r3
  4bdef8:	e3520000 	cmp	r2, #0	; 0x0
  4bdefc:	17912003 	ldrne	r2, [r1, r3]
  4bdf00:	178b2003 	strne	r2, [fp, r3]
  4bdf04:	e2833004 	add	r3, r3, #4	; 0x4
  4bdf08:	e1530000 	cmp	r3, r0
  4bdf0c:	1afffff8 	bne	4bdef4 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x114>
  4bdf10:	e59dc014 	ldr	ip, [sp, #20]
  4bdf14:	e08b3003 	add	r3, fp, r3
  4bdf18:	e5950004 	ldr	r0, [r5, #4]
  4bdf1c:	e2833004 	add	r3, r3, #4	; 0x4
  4bdf20:	e58d3008 	str	r3, [sp, #8]
  4bdf24:	e15c0000 	cmp	ip, r0
  4bdf28:	0a00000e 	beq	4bdf68 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x188>
  4bdf2c:	e1a0200c 	mov	r2, ip
  4bdf30:	e3530000 	cmp	r3, #0	; 0x0
  4bdf34:	15921000 	ldrne	r1, [r2]
  4bdf38:	e2822004 	add	r2, r2, #4	; 0x4
  4bdf3c:	15831000 	strne	r1, [r3]
  4bdf40:	e1500002 	cmp	r0, r2
  4bdf44:	e2833004 	add	r3, r3, #4	; 0x4
  4bdf48:	1afffff8 	bne	4bdf30 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x150>
  4bdf4c:	e28c3004 	add	r3, ip, #4	; 0x4
  4bdf50:	e59d2008 	ldr	r2, [sp, #8]
  4bdf54:	e0633000 	rsb	r3, r3, r0
  4bdf58:	e3c33003 	bic	r3, r3, #3	; 0x3
  4bdf5c:	e2833004 	add	r3, r3, #4	; 0x4
  4bdf60:	e0822003 	add	r2, r2, r3
  4bdf64:	e58d2008 	str	r2, [sp, #8]
  4bdf68:	e5950000 	ldr	r0, [r5]
  4bdf6c:	e3500000 	cmp	r0, #0	; 0x0
  4bdf70:	0a000001 	beq	4bdf7c <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x19c>
  4bdf74:	e3a01000 	mov	r1, #0	; 0x0
  4bdf78:	ebfb3900 	bl	38c380 <_Z10CustomFreePvi>
  4bdf7c:	e59d3008 	ldr	r3, [sp, #8]
  4bdf80:	e5853004 	str	r3, [r5, #4]
  4bdf84:	e59d200c 	ldr	r2, [sp, #12]
  4bdf88:	e585b000 	str	fp, [r5]
  4bdf8c:	e08b3002 	add	r3, fp, r2
  4bdf90:	e5853008 	str	r3, [r5, #8]
  4bdf94:	e7961007 	ldr	r1, [r6, r7]
  4bdf98:	eaffff9d 	b	4bde14 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0x34>
  4bdf9c:	e1a0b10b 	lsl	fp, fp, #2
  4bdfa0:	e58d3004 	str	r3, [sp, #4]
  4bdfa4:	e1a0000b 	mov	r0, fp
  4bdfa8:	e58db00c 	str	fp, [sp, #12]
  4bdfac:	ebfb38ed 	bl	38c368 <_Z11CustomAllocj>
  4bdfb0:	e59d3004 	ldr	r3, [sp, #4]
  4bdfb4:	e1a0b000 	mov	fp, r0
  4bdfb8:	eaffffbf 	b	4bdebc <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE+0xdc>
  4bdfbc:	0086c094 	.word	0x0086c094
