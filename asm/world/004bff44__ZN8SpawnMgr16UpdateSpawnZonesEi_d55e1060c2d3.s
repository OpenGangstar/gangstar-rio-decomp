/* _ZN8SpawnMgr16UpdateSpawnZonesEi
 * SpawnMgr::UpdateSpawnZones(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21202
 * Address: 0x004bff44  Size: 0x904
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21202
 * Status: analysis listing
 */

004bff44 <_ZN8SpawnMgr16UpdateSpawnZonesEi>:
  4bff44:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4bff48:	e1a04000 	mov	r4, r0
  4bff4c:	e59f08e4 	ldr	r0, [pc, #2276]	; 4c0838 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x8f4>
  4bff50:	e24dd014 	sub	sp, sp, #20	; 0x14
  4bff54:	e30e30d4 	movw	r3, #57556	; 0xe0d4
  4bff58:	e30e20d0 	movw	r2, #57552	; 0xe0d0
  4bff5c:	e2841a0e 	add	r1, r4, #57344	; 0xe000
  4bff60:	e30e90d4 	movw	r9, #57556	; 0xe0d4
  4bff64:	e58d000c 	str	r0, [sp, #12]
  4bff68:	e30ea0d0 	movw	sl, #57552	; 0xe0d0
  4bff6c:	e7942002 	ldr	r2, [r4, r2]
  4bff70:	e28110d0 	add	r1, r1, #208	; 0xd0
  4bff74:	e7940003 	ldr	r0, [r4, r3]
  4bff78:	e59dc00c 	ldr	ip, [sp, #12]
  4bff7c:	e0620000 	rsb	r0, r2, r0
  4bff80:	e1b00120 	lsrs	r0, r0, #2
  4bff84:	e08fc00c 	add	ip, pc, ip
  4bff88:	e1a00004 	mov	r0, r4
  4bff8c:	e58dc00c 	str	ip, [sp, #12]
  4bff90:	17842003 	strne	r2, [r4, r3]
  4bff94:	ebfff791 	bl	4bdde0 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>
  4bff98:	e7947009 	ldr	r7, [r4, r9]
  4bff9c:	e794600a 	ldr	r6, [r4, sl]
  4bffa0:	e0660007 	rsb	r0, r6, r7
  4bffa4:	e1b05140 	asrs	r5, r0, #2
  4bffa8:	0a0001fa 	beq	4c0798 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x854>
  4bffac:	e30e30c8 	movw	r3, #57544	; 0xe0c8
  4bffb0:	e30e20c4 	movw	r2, #57540	; 0xe0c4
  4bffb4:	e1a0b003 	mov	fp, r3
  4bffb8:	e3a08000 	mov	r8, #0	; 0x0
  4bffbc:	e7942002 	ldr	r2, [r4, r2]
  4bffc0:	e794c003 	ldr	ip, [r4, r3]
  4bffc4:	e062100c 	rsb	r1, r2, ip
  4bffc8:	e1a05241 	asr	r5, r1, #4
  4bffcc:	e1a00141 	asr	r0, r1, #2
  4bffd0:	e3550000 	cmp	r5, #0	; 0x0
  4bffd4:	e7963108 	ldr	r3, [r6, r8, lsl #2]
  4bffd8:	d1a05000 	movle	r5, r0
  4bffdc:	e58d0008 	str	r0, [sp, #8]
  4bffe0:	d1a00002 	movle	r0, r2
  4bffe4:	da000023 	ble	4c0078 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x134>
  4bffe8:	e5920000 	ldr	r0, [r2]
  4bffec:	e1530000 	cmp	r3, r0
  4bfff0:	01a00002 	moveq	r0, r2
  4bfff4:	0a000026 	beq	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4bfff8:	e5926004 	ldr	r6, [r2, #4]
  4bfffc:	e2820004 	add	r0, r2, #4	; 0x4
  4c0000:	e1530006 	cmp	r3, r6
  4c0004:	0a000022 	beq	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c0008:	e5906004 	ldr	r6, [r0, #4]
  4c000c:	e2800004 	add	r0, r0, #4	; 0x4
  4c0010:	e1530006 	cmp	r3, r6
  4c0014:	0a00001e 	beq	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c0018:	e5906004 	ldr	r6, [r0, #4]
  4c001c:	e2800004 	add	r0, r0, #4	; 0x4
  4c0020:	e1530006 	cmp	r3, r6
  4c0024:	11a00002 	movne	r0, r2
  4c0028:	1a00000d 	bne	4c0064 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x120>
  4c002c:	ea000018 	b	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c0030:	e5906010 	ldr	r6, [r0, #16]
  4c0034:	e1530006 	cmp	r3, r6
  4c0038:	0a000122 	beq	4c04c8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x584>
  4c003c:	e5906014 	ldr	r6, [r0, #20]
  4c0040:	e1530006 	cmp	r3, r6
  4c0044:	0a000121 	beq	4c04d0 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x58c>
  4c0048:	e5906018 	ldr	r6, [r0, #24]
  4c004c:	e1530006 	cmp	r3, r6
  4c0050:	0a000124 	beq	4c04e8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5a4>
  4c0054:	e2800010 	add	r0, r0, #16	; 0x10
  4c0058:	e590600c 	ldr	r6, [r0, #12]
  4c005c:	e1530006 	cmp	r3, r6
  4c0060:	0a000122 	beq	4c04f0 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5ac>
  4c0064:	e2555001 	subs	r5, r5, #1	; 0x1
  4c0068:	1afffff0 	bne	4c0030 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0xec>
  4c006c:	e2800010 	add	r0, r0, #16	; 0x10
  4c0070:	e060500c 	rsb	r5, r0, ip
  4c0074:	e1a05145 	asr	r5, r5, #2
  4c0078:	e3550002 	cmp	r5, #2	; 0x2
  4c007c:	0a0000fb 	beq	4c0470 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x52c>
  4c0080:	e3550003 	cmp	r5, #3	; 0x3
  4c0084:	0a0000f5 	beq	4c0460 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x51c>
  4c0088:	e3550001 	cmp	r5, #1	; 0x1
  4c008c:	0a0000fb 	beq	4c0480 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x53c>
  4c0090:	e1a0000c 	mov	r0, ip
  4c0094:	e150000c 	cmp	r0, ip
  4c0098:	0a0000fd 	beq	4c0494 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x550>
  4c009c:	e7947009 	ldr	r7, [r4, r9]
  4c00a0:	e2888001 	add	r8, r8, #1	; 0x1
  4c00a4:	e794600a 	ldr	r6, [r4, sl]
  4c00a8:	e0660007 	rsb	r0, r6, r7
  4c00ac:	e1a05140 	asr	r5, r0, #2
  4c00b0:	e1580005 	cmp	r8, r5
  4c00b4:	3affffc3 	bcc	4bffc8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x84>
  4c00b8:	e59d3008 	ldr	r3, [sp, #8]
  4c00bc:	e3530000 	cmp	r3, #0	; 0x0
  4c00c0:	0a000062 	beq	4c0250 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x30c>
  4c00c4:	e3a08000 	mov	r8, #0	; 0x0
  4c00c8:	e30eb0d4 	movw	fp, #57556	; 0xe0d4
  4c00cc:	e30ec0d0 	movw	ip, #57552	; 0xe0d0
  4c00d0:	e30e90c4 	movw	r9, #57540	; 0xe0c4
  4c00d4:	e30ea0c8 	movw	sl, #57544	; 0xe0c8
  4c00d8:	e1a05000 	mov	r5, r0
  4c00dc:	e1a01245 	asr	r1, r5, #4
  4c00e0:	e1a05145 	asr	r5, r5, #2
  4c00e4:	e3510000 	cmp	r1, #0	; 0x0
  4c00e8:	e7923108 	ldr	r3, [r2, r8, lsl #2]
  4c00ec:	d1a01005 	movle	r1, r5
  4c00f0:	d1a02006 	movle	r2, r6
  4c00f4:	da000023 	ble	4c0188 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x244>
  4c00f8:	e5962000 	ldr	r2, [r6]
  4c00fc:	e1530002 	cmp	r3, r2
  4c0100:	01a02006 	moveq	r2, r6
  4c0104:	0a000026 	beq	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c0108:	e5960004 	ldr	r0, [r6, #4]
  4c010c:	e2862004 	add	r2, r6, #4	; 0x4
  4c0110:	e1530000 	cmp	r3, r0
  4c0114:	0a000022 	beq	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c0118:	e5920004 	ldr	r0, [r2, #4]
  4c011c:	e2822004 	add	r2, r2, #4	; 0x4
  4c0120:	e1530000 	cmp	r3, r0
  4c0124:	0a00001e 	beq	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c0128:	e5920004 	ldr	r0, [r2, #4]
  4c012c:	e2822004 	add	r2, r2, #4	; 0x4
  4c0130:	e1530000 	cmp	r3, r0
  4c0134:	11a02006 	movne	r2, r6
  4c0138:	1a00000d 	bne	4c0174 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x230>
  4c013c:	ea000018 	b	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c0140:	e5920010 	ldr	r0, [r2, #16]
  4c0144:	e1530000 	cmp	r3, r0
  4c0148:	0a0000dc 	beq	4c04c0 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x57c>
  4c014c:	e5920014 	ldr	r0, [r2, #20]
  4c0150:	e1530000 	cmp	r3, r0
  4c0154:	0a0000df 	beq	4c04d8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x594>
  4c0158:	e5920018 	ldr	r0, [r2, #24]
  4c015c:	e1530000 	cmp	r3, r0
  4c0160:	0a0000de 	beq	4c04e0 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x59c>
  4c0164:	e2822010 	add	r2, r2, #16	; 0x10
  4c0168:	e592000c 	ldr	r0, [r2, #12]
  4c016c:	e1530000 	cmp	r3, r0
  4c0170:	0a0000e0 	beq	4c04f8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5b4>
  4c0174:	e2511001 	subs	r1, r1, #1	; 0x1
  4c0178:	1afffff0 	bne	4c0140 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x1fc>
  4c017c:	e2822010 	add	r2, r2, #16	; 0x10
  4c0180:	e0621007 	rsb	r1, r2, r7
  4c0184:	e1a01141 	asr	r1, r1, #2
  4c0188:	e3510002 	cmp	r1, #2	; 0x2
  4c018c:	0a000015 	beq	4c01e8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x2a4>
  4c0190:	e3510003 	cmp	r1, #3	; 0x3
  4c0194:	0a00000f 	beq	4c01d8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x294>
  4c0198:	e3510001 	cmp	r1, #1	; 0x1
  4c019c:	0a000015 	beq	4c01f8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x2b4>
  4c01a0:	e1a02007 	mov	r2, r7
  4c01a4:	e1520007 	cmp	r2, r7
  4c01a8:	0a000017 	beq	4c020c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x2c8>
  4c01ac:	e7942009 	ldr	r2, [r4, r9]
  4c01b0:	e2888001 	add	r8, r8, #1	; 0x1
  4c01b4:	e794300a 	ldr	r3, [r4, sl]
  4c01b8:	e0623003 	rsb	r3, r2, r3
  4c01bc:	e1a03143 	asr	r3, r3, #2
  4c01c0:	e1580003 	cmp	r8, r3
  4c01c4:	2a000021 	bcs	4c0250 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x30c>
  4c01c8:	e794600c 	ldr	r6, [r4, ip]
  4c01cc:	e794700b 	ldr	r7, [r4, fp]
  4c01d0:	e0665007 	rsb	r5, r6, r7
  4c01d4:	eaffffc0 	b	4c00dc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x198>
  4c01d8:	e5921000 	ldr	r1, [r2]
  4c01dc:	e1530001 	cmp	r3, r1
  4c01e0:	0affffef 	beq	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c01e4:	e2822004 	add	r2, r2, #4	; 0x4
  4c01e8:	e5921000 	ldr	r1, [r2]
  4c01ec:	e1530001 	cmp	r3, r1
  4c01f0:	0affffeb 	beq	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c01f4:	e2822004 	add	r2, r2, #4	; 0x4
  4c01f8:	e5921000 	ldr	r1, [r2]
  4c01fc:	e1530001 	cmp	r3, r1
  4c0200:	1affffe6 	bne	4c01a0 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x25c>
  4c0204:	e1520007 	cmp	r2, r7
  4c0208:	1affffe7 	bne	4c01ac <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x268>
  4c020c:	e1a00003 	mov	r0, r3
  4c0210:	e5933000 	ldr	r3, [r3]
  4c0214:	e58dc004 	str	ip, [sp, #4]
  4c0218:	e2888001 	add	r8, r8, #1	; 0x1
  4c021c:	e1a0e00f 	mov	lr, pc
  4c0220:	e593f108 	ldr	pc, [r3, #264]
  4c0224:	e59dc004 	ldr	ip, [sp, #4]
  4c0228:	e7942009 	ldr	r2, [r4, r9]
  4c022c:	e794300a 	ldr	r3, [r4, sl]
  4c0230:	e794700b 	ldr	r7, [r4, fp]
  4c0234:	e0623003 	rsb	r3, r2, r3
  4c0238:	e794600c 	ldr	r6, [r4, ip]
  4c023c:	e1a03143 	asr	r3, r3, #2
  4c0240:	e0665007 	rsb	r5, r6, r7
  4c0244:	e1580003 	cmp	r8, r3
  4c0248:	e1a05145 	asr	r5, r5, #2
  4c024c:	3affffdd 	bcc	4c01c8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x284>
  4c0250:	e30e10cc 	movw	r1, #57548	; 0xe0cc
  4c0254:	e7941001 	ldr	r1, [r4, r1]
  4c0258:	e0621001 	rsb	r1, r2, r1
  4c025c:	e1550141 	cmp	r5, r1, asr #2
  4c0260:	9a000129 	bls	4c070c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x7c8>
  4c0264:	e3550000 	cmp	r5, #0	; 0x0
  4c0268:	01a08005 	moveq	r8, r5
  4c026c:	1a000144 	bne	4c0784 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x840>
  4c0270:	e1570006 	cmp	r7, r6
  4c0274:	0a00000b 	beq	4c02a8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x364>
  4c0278:	e2861004 	add	r1, r6, #4	; 0x4
  4c027c:	e3a03000 	mov	r3, #0	; 0x0
  4c0280:	e0611007 	rsb	r1, r1, r7
  4c0284:	e3c11003 	bic	r1, r1, #3	; 0x3
  4c0288:	e2811004 	add	r1, r1, #4	; 0x4
  4c028c:	e0882003 	add	r2, r8, r3
  4c0290:	e3520000 	cmp	r2, #0	; 0x0
  4c0294:	17962003 	ldrne	r2, [r6, r3]
  4c0298:	17882003 	strne	r2, [r8, r3]
  4c029c:	e2833004 	add	r3, r3, #4	; 0x4
  4c02a0:	e1530001 	cmp	r3, r1
  4c02a4:	1afffff8 	bne	4c028c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x348>
  4c02a8:	e30e30c4 	movw	r3, #57540	; 0xe0c4
  4c02ac:	e7940003 	ldr	r0, [r4, r3]
  4c02b0:	e3500000 	cmp	r0, #0	; 0x0
  4c02b4:	0a000001 	beq	4c02c0 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x37c>
  4c02b8:	e3a01000 	mov	r1, #0	; 0x0
  4c02bc:	ebfb302f 	bl	38c380 <_Z10CustomFreePvi>
  4c02c0:	e30e30c4 	movw	r3, #57540	; 0xe0c4
  4c02c4:	e0885005 	add	r5, r8, r5
  4c02c8:	e7848003 	str	r8, [r4, r3]
  4c02cc:	e30e30cc 	movw	r3, #57548	; 0xe0cc
  4c02d0:	e7845003 	str	r5, [r4, r3]
  4c02d4:	e30e30c8 	movw	r3, #57544	; 0xe0c8
  4c02d8:	e7845003 	str	r5, [r4, r3]
  4c02dc:	e59d200c 	ldr	r2, [sp, #12]
  4c02e0:	e59f3554 	ldr	r3, [pc, #1364]	; 4c083c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x8f8>
  4c02e4:	e7925003 	ldr	r5, [r2, r3]
  4c02e8:	e5956000 	ldr	r6, [r5]
  4c02ec:	e3560000 	cmp	r6, #0	; 0x0
  4c02f0:	0a000119 	beq	4c075c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x818>
  4c02f4:	e30e3104 	movw	r3, #57604	; 0xe104
  4c02f8:	e5965004 	ldr	r5, [r6, #4]
  4c02fc:	e7943003 	ldr	r3, [r4, r3]
  4c0300:	e1530005 	cmp	r3, r5
  4c0304:	0a0000e6 	beq	4c06a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x760>
  4c0308:	e59f6530 	ldr	r6, [pc, #1328]	; 4c0840 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x8fc>
  4c030c:	e306adb7 	movw	sl, #28087	; 0x6db7
  4c0310:	e59dc00c 	ldr	ip, [sp, #12]
  4c0314:	e34ba6db 	movt	sl, #46811	; 0xb6db
  4c0318:	e79c3006 	ldr	r3, [ip, r6]
  4c031c:	e5939010 	ldr	r9, [r3, #16]
  4c0320:	e5938014 	ldr	r8, [r3, #20]
  4c0324:	e0693008 	rsb	r3, r9, r8
  4c0328:	e1a031c3 	asr	r3, r3, #3
  4c032c:	e003039a 	mul	r3, sl, r3
  4c0330:	e3530000 	cmp	r3, #0	; 0x0
  4c0334:	0a0000d8 	beq	4c069c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x758>
  4c0338:	e3a03000 	mov	r3, #0	; 0x0
  4c033c:	e1a00009 	mov	r0, r9
  4c0340:	e1a07003 	mov	r7, r3
  4c0344:	e1a0b00c 	mov	fp, ip
  4c0348:	e1a02303 	lsl	r2, r3, #6
  4c034c:	e0423183 	sub	r3, r2, r3, lsl #3
  4c0350:	e0803003 	add	r3, r0, r3
  4c0354:	e5930028 	ldr	r0, [r3, #40]
  4c0358:	e5932024 	ldr	r2, [r3, #36]
  4c035c:	e0621000 	rsb	r1, r2, r0
  4c0360:	e1a03241 	asr	r3, r1, #4
  4c0364:	e1a01141 	asr	r1, r1, #2
  4c0368:	e3530000 	cmp	r3, #0	; 0x0
  4c036c:	da00001f 	ble	4c03f0 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4ac>
  4c0370:	e5921000 	ldr	r1, [r2]
  4c0374:	e1550001 	cmp	r5, r1
  4c0378:	0a00006b 	beq	4c052c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5e8>
  4c037c:	e592c004 	ldr	ip, [r2, #4]
  4c0380:	e2821004 	add	r1, r2, #4	; 0x4
  4c0384:	e155000c 	cmp	r5, ip
  4c0388:	0a00001f 	beq	4c040c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c8>
  4c038c:	e5b1c004 	ldr	ip, [r1, #4]!
  4c0390:	e155000c 	cmp	r5, ip
  4c0394:	0a00001c 	beq	4c040c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c8>
  4c0398:	e5b1c004 	ldr	ip, [r1, #4]!
  4c039c:	e155000c 	cmp	r5, ip
  4c03a0:	1a00000d 	bne	4c03dc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x498>
  4c03a4:	ea000018 	b	4c040c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c8>
  4c03a8:	e5921010 	ldr	r1, [r2, #16]
  4c03ac:	e1550001 	cmp	r5, r1
  4c03b0:	0a00005f 	beq	4c0534 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5f0>
  4c03b4:	e5921014 	ldr	r1, [r2, #20]
  4c03b8:	e1550001 	cmp	r5, r1
  4c03bc:	0a00005e 	beq	4c053c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5f8>
  4c03c0:	e5921018 	ldr	r1, [r2, #24]
  4c03c4:	e1550001 	cmp	r5, r1
  4c03c8:	0a00005d 	beq	4c0544 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x600>
  4c03cc:	e2822010 	add	r2, r2, #16	; 0x10
  4c03d0:	e592100c 	ldr	r1, [r2, #12]
  4c03d4:	e1550001 	cmp	r5, r1
  4c03d8:	0a00005b 	beq	4c054c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x608>
  4c03dc:	e2533001 	subs	r3, r3, #1	; 0x1
  4c03e0:	1afffff0 	bne	4c03a8 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x464>
  4c03e4:	e2822010 	add	r2, r2, #16	; 0x10
  4c03e8:	e0621000 	rsb	r1, r2, r0
  4c03ec:	e1a01141 	asr	r1, r1, #2
  4c03f0:	e3510002 	cmp	r1, #2	; 0x2
  4c03f4:	0a000045 	beq	4c0510 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5cc>
  4c03f8:	e3510003 	cmp	r1, #3	; 0x3
  4c03fc:	0a00003f 	beq	4c0500 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5bc>
  4c0400:	e3510001 	cmp	r1, #1	; 0x1
  4c0404:	0a000045 	beq	4c0520 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5dc>
  4c0408:	e1a01000 	mov	r1, r0
  4c040c:	e1500001 	cmp	r0, r1
  4c0410:	01a00009 	moveq	r0, r9
  4c0414:	0a000008 	beq	4c043c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4f8>
  4c0418:	e1a00307 	lsl	r0, r7, #6
  4c041c:	e3a01000 	mov	r1, #0	; 0x0
  4c0420:	e0400187 	sub	r0, r0, r7, lsl #3
  4c0424:	e28000a0 	add	r0, r0, #160	; 0xa0
  4c0428:	e0840000 	add	r0, r4, r0
  4c042c:	ebffee81 	bl	4bbe38 <_ZN13SpawnMetatype4GrabEP9SpawnZone>
  4c0430:	e79b3006 	ldr	r3, [fp, r6]
  4c0434:	e5930010 	ldr	r0, [r3, #16]
  4c0438:	e5938014 	ldr	r8, [r3, #20]
  4c043c:	e0602008 	rsb	r2, r0, r8
  4c0440:	e2877001 	add	r7, r7, #1	; 0x1
  4c0444:	e1a03007 	mov	r3, r7
  4c0448:	e1a021c2 	asr	r2, r2, #3
  4c044c:	e002029a 	mul	r2, sl, r2
  4c0450:	e1520007 	cmp	r2, r7
  4c0454:	9a00003e 	bls	4c0554 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x610>
  4c0458:	e1a09000 	mov	r9, r0
  4c045c:	eaffffb9 	b	4c0348 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x404>
  4c0460:	e5905000 	ldr	r5, [r0]
  4c0464:	e1530005 	cmp	r3, r5
  4c0468:	0affff09 	beq	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c046c:	e2800004 	add	r0, r0, #4	; 0x4
  4c0470:	e5905000 	ldr	r5, [r0]
  4c0474:	e1530005 	cmp	r3, r5
  4c0478:	0affff05 	beq	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c047c:	e2800004 	add	r0, r0, #4	; 0x4
  4c0480:	e5905000 	ldr	r5, [r0]
  4c0484:	e1530005 	cmp	r3, r5
  4c0488:	1affff00 	bne	4c0090 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x14c>
  4c048c:	e150000c 	cmp	r0, ip
  4c0490:	1affff01 	bne	4c009c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x158>
  4c0494:	e1a00003 	mov	r0, r3
  4c0498:	e5933000 	ldr	r3, [r3]
  4c049c:	e1a0e00f 	mov	lr, pc
  4c04a0:	e593f104 	ldr	pc, [r3, #260]
  4c04a4:	e30e30c4 	movw	r3, #57540	; 0xe0c4
  4c04a8:	e794c00b 	ldr	ip, [r4, fp]
  4c04ac:	e7942003 	ldr	r2, [r4, r3]
  4c04b0:	e062100c 	rsb	r1, r2, ip
  4c04b4:	e1a00141 	asr	r0, r1, #2
  4c04b8:	e58d0008 	str	r0, [sp, #8]
  4c04bc:	eafffef6 	b	4c009c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x158>
  4c04c0:	e2822010 	add	r2, r2, #16	; 0x10
  4c04c4:	eaffff36 	b	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c04c8:	e2800010 	add	r0, r0, #16	; 0x10
  4c04cc:	eafffef0 	b	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c04d0:	e2800014 	add	r0, r0, #20	; 0x14
  4c04d4:	eafffeee 	b	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c04d8:	e2822014 	add	r2, r2, #20	; 0x14
  4c04dc:	eaffff30 	b	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c04e0:	e2822018 	add	r2, r2, #24	; 0x18
  4c04e4:	eaffff2e 	b	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c04e8:	e2800018 	add	r0, r0, #24	; 0x18
  4c04ec:	eafffee8 	b	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c04f0:	e280000c 	add	r0, r0, #12	; 0xc
  4c04f4:	eafffee6 	b	4c0094 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x150>
  4c04f8:	e282200c 	add	r2, r2, #12	; 0xc
  4c04fc:	eaffff28 	b	4c01a4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x260>
  4c0500:	e5923000 	ldr	r3, [r2]
  4c0504:	e1550003 	cmp	r5, r3
  4c0508:	0a000007 	beq	4c052c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5e8>
  4c050c:	e2822004 	add	r2, r2, #4	; 0x4
  4c0510:	e5923000 	ldr	r3, [r2]
  4c0514:	e1550003 	cmp	r5, r3
  4c0518:	0a000003 	beq	4c052c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x5e8>
  4c051c:	e2822004 	add	r2, r2, #4	; 0x4
  4c0520:	e5923000 	ldr	r3, [r2]
  4c0524:	e1550003 	cmp	r5, r3
  4c0528:	1affffb6 	bne	4c0408 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c4>
  4c052c:	e1a01002 	mov	r1, r2
  4c0530:	eaffffb5 	b	4c040c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c8>
  4c0534:	e2821010 	add	r1, r2, #16	; 0x10
  4c0538:	eaffffb3 	b	4c040c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c8>
  4c053c:	e2821014 	add	r1, r2, #20	; 0x14
  4c0540:	eaffffb1 	b	4c040c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c8>
  4c0544:	e2821018 	add	r1, r2, #24	; 0x18
  4c0548:	eaffffaf 	b	4c040c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c8>
  4c054c:	e282100c 	add	r1, r2, #12	; 0xc
  4c0550:	eaffffad 	b	4c040c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x4c8>
  4c0554:	e3520000 	cmp	r2, #0	; 0x0
  4c0558:	0a00004f 	beq	4c069c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x758>
  4c055c:	e3a03000 	mov	r3, #0	; 0x0
  4c0560:	e306bdb7 	movw	fp, #28087	; 0x6db7
  4c0564:	e59d900c 	ldr	r9, [sp, #12]
  4c0568:	e34bb6db 	movt	fp, #46811	; 0xb6db
  4c056c:	e1a07003 	mov	r7, r3
  4c0570:	e58d5008 	str	r5, [sp, #8]
  4c0574:	e1a02303 	lsl	r2, r3, #6
  4c0578:	e0423183 	sub	r3, r2, r3, lsl #3
  4c057c:	e0803003 	add	r3, r0, r3
  4c0580:	e5935028 	ldr	r5, [r3, #40]
  4c0584:	e5931024 	ldr	r1, [r3, #36]
  4c0588:	e0613005 	rsb	r3, r1, r5
  4c058c:	e1a02243 	asr	r2, r3, #4
  4c0590:	e1a03143 	asr	r3, r3, #2
  4c0594:	e3520000 	cmp	r2, #0	; 0x0
  4c0598:	da000021 	ble	4c0624 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x6e0>
  4c059c:	e30ec104 	movw	ip, #57604	; 0xe104
  4c05a0:	e794300c 	ldr	r3, [r4, ip]
  4c05a4:	e591c000 	ldr	ip, [r1]
  4c05a8:	e15c0003 	cmp	ip, r3
  4c05ac:	0a000046 	beq	4c06cc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x788>
  4c05b0:	e591a004 	ldr	sl, [r1, #4]
  4c05b4:	e281c004 	add	ip, r1, #4	; 0x4
  4c05b8:	e153000a 	cmp	r3, sl
  4c05bc:	0a000024 	beq	4c0654 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x710>
  4c05c0:	e5bca004 	ldr	sl, [ip, #4]!
  4c05c4:	e153000a 	cmp	r3, sl
  4c05c8:	0a000021 	beq	4c0654 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x710>
  4c05cc:	e5bca004 	ldr	sl, [ip, #4]!
  4c05d0:	e153000a 	cmp	r3, sl
  4c05d4:	1a00000d 	bne	4c0610 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x6cc>
  4c05d8:	ea00001d 	b	4c0654 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x710>
  4c05dc:	e591c010 	ldr	ip, [r1, #16]
  4c05e0:	e15c0003 	cmp	ip, r3
  4c05e4:	0a000030 	beq	4c06ac <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x768>
  4c05e8:	e591c014 	ldr	ip, [r1, #20]
  4c05ec:	e15c0003 	cmp	ip, r3
  4c05f0:	0a00002f 	beq	4c06b4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x770>
  4c05f4:	e591c018 	ldr	ip, [r1, #24]
  4c05f8:	e15c0003 	cmp	ip, r3
  4c05fc:	0a00002e 	beq	4c06bc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x778>
  4c0600:	e2811010 	add	r1, r1, #16	; 0x10
  4c0604:	e591c00c 	ldr	ip, [r1, #12]
  4c0608:	e15c0003 	cmp	ip, r3
  4c060c:	0a00002c 	beq	4c06c4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x780>
  4c0610:	e2522001 	subs	r2, r2, #1	; 0x1
  4c0614:	1afffff0 	bne	4c05dc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x698>
  4c0618:	e2811010 	add	r1, r1, #16	; 0x10
  4c061c:	e0613005 	rsb	r3, r1, r5
  4c0620:	e1a03143 	asr	r3, r3, #2
  4c0624:	e3530002 	cmp	r3, #2	; 0x2
  4c0628:	0a000034 	beq	4c0700 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x7bc>
  4c062c:	e3530003 	cmp	r3, #3	; 0x3
  4c0630:	0a000027 	beq	4c06d4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x790>
  4c0634:	e3530001 	cmp	r3, #1	; 0x1
  4c0638:	1a000004 	bne	4c0650 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x70c>
  4c063c:	e30ec104 	movw	ip, #57604	; 0xe104
  4c0640:	e794300c 	ldr	r3, [r4, ip]
  4c0644:	e5912000 	ldr	r2, [r1]
  4c0648:	e1530002 	cmp	r3, r2
  4c064c:	0a00001e 	beq	4c06cc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x788>
  4c0650:	e1a0c005 	mov	ip, r5
  4c0654:	e155000c 	cmp	r5, ip
  4c0658:	0a000007 	beq	4c067c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x738>
  4c065c:	e1a00307 	lsl	r0, r7, #6
  4c0660:	e0400187 	sub	r0, r0, r7, lsl #3
  4c0664:	e28000a0 	add	r0, r0, #160	; 0xa0
  4c0668:	e0840000 	add	r0, r4, r0
  4c066c:	ebffeec8 	bl	4bc194 <_ZN13SpawnMetatype4DropEv>
  4c0670:	e7993006 	ldr	r3, [r9, r6]
  4c0674:	e5930010 	ldr	r0, [r3, #16]
  4c0678:	e5938014 	ldr	r8, [r3, #20]
  4c067c:	e0602008 	rsb	r2, r0, r8
  4c0680:	e2877001 	add	r7, r7, #1	; 0x1
  4c0684:	e1a03007 	mov	r3, r7
  4c0688:	e1a021c2 	asr	r2, r2, #3
  4c068c:	e002029b 	mul	r2, fp, r2
  4c0690:	e1520007 	cmp	r2, r7
  4c0694:	8affffb6 	bhi	4c0574 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x630>
  4c0698:	e59d5008 	ldr	r5, [sp, #8]
  4c069c:	e30e3104 	movw	r3, #57604	; 0xe104
  4c06a0:	e7845003 	str	r5, [r4, r3]
  4c06a4:	e28dd014 	add	sp, sp, #20	; 0x14
  4c06a8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c06ac:	e281c010 	add	ip, r1, #16	; 0x10
  4c06b0:	eaffffe7 	b	4c0654 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x710>
  4c06b4:	e281c014 	add	ip, r1, #20	; 0x14
  4c06b8:	eaffffe5 	b	4c0654 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x710>
  4c06bc:	e281c018 	add	ip, r1, #24	; 0x18
  4c06c0:	eaffffe3 	b	4c0654 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x710>
  4c06c4:	e281c00c 	add	ip, r1, #12	; 0xc
  4c06c8:	eaffffe1 	b	4c0654 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x710>
  4c06cc:	e1a0c001 	mov	ip, r1
  4c06d0:	eaffffdf 	b	4c0654 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x710>
  4c06d4:	e30e2104 	movw	r2, #57604	; 0xe104
  4c06d8:	e7943002 	ldr	r3, [r4, r2]
  4c06dc:	e5912000 	ldr	r2, [r1]
  4c06e0:	e1520003 	cmp	r2, r3
  4c06e4:	0afffff8 	beq	4c06cc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x788>
  4c06e8:	e2811004 	add	r1, r1, #4	; 0x4
  4c06ec:	e5912000 	ldr	r2, [r1]
  4c06f0:	e1530002 	cmp	r3, r2
  4c06f4:	0afffff4 	beq	4c06cc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x788>
  4c06f8:	e2811004 	add	r1, r1, #4	; 0x4
  4c06fc:	eaffffd0 	b	4c0644 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x700>
  4c0700:	e30e2104 	movw	r2, #57604	; 0xe104
  4c0704:	e7943002 	ldr	r3, [r4, r2]
  4c0708:	eafffff7 	b	4c06ec <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x7a8>
  4c070c:	e1530005 	cmp	r3, r5
  4c0710:	3a000027 	bcc	4c07b4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x870>
  4c0714:	e1a00006 	mov	r0, r6
  4c0718:	e1a01007 	mov	r1, r7
  4c071c:	eb01671d 	bl	51a398 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP9SpawnZoneEEPT_PKS5_S8_S6_>
  4c0720:	e30e30c8 	movw	r3, #57544	; 0xe0c8
  4c0724:	e7943003 	ldr	r3, [r4, r3]
  4c0728:	e1530000 	cmp	r3, r0
  4c072c:	0a00003d 	beq	4c0828 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x8e4>
  4c0730:	e30e30c4 	movw	r3, #57540	; 0xe0c4
  4c0734:	e7943003 	ldr	r3, [r4, r3]
  4c0738:	e0835105 	add	r5, r3, r5, lsl #2
  4c073c:	e30e30c8 	movw	r3, #57544	; 0xe0c8
  4c0740:	e7845003 	str	r5, [r4, r3]
  4c0744:	e59d200c 	ldr	r2, [sp, #12]
  4c0748:	e59f30ec 	ldr	r3, [pc, #236]	; 4c083c <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x8f8>
  4c074c:	e7925003 	ldr	r5, [r2, r3]
  4c0750:	e5956000 	ldr	r6, [r5]
  4c0754:	e3560000 	cmp	r6, #0	; 0x0
  4c0758:	1afffee5 	bne	4c02f4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x3b0>
  4c075c:	e59f10e0 	ldr	r1, [pc, #224]	; 4c0844 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x900>
  4c0760:	e3a02085 	mov	r2, #133	; 0x85
  4c0764:	e3a03001 	mov	r3, #1	; 0x1
  4c0768:	e3a00080 	mov	r0, #128	; 0x80
  4c076c:	e08f1001 	add	r1, pc, r1
  4c0770:	ebfb2ecd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c0774:	e1a06000 	mov	r6, r0
  4c0778:	ebfe41c4 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4c077c:	e5856000 	str	r6, [r5]
  4c0780:	eafffedb 	b	4c02f4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x3b0>
  4c0784:	e1a05105 	lsl	r5, r5, #2
  4c0788:	e1a00005 	mov	r0, r5
  4c078c:	ebfb2ef5 	bl	38c368 <_Z11CustomAllocj>
  4c0790:	e1a08000 	mov	r8, r0
  4c0794:	eafffeb5 	b	4c0270 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x32c>
  4c0798:	e30e30c4 	movw	r3, #57540	; 0xe0c4
  4c079c:	e7942003 	ldr	r2, [r4, r3]
  4c07a0:	e2833004 	add	r3, r3, #4	; 0x4
  4c07a4:	e7943003 	ldr	r3, [r4, r3]
  4c07a8:	e0623003 	rsb	r3, r2, r3
  4c07ac:	e1a03143 	asr	r3, r3, #2
  4c07b0:	eafffe41 	b	4c00bc <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x178>
  4c07b4:	e0861103 	add	r1, r6, r3, lsl #2
  4c07b8:	e1a00006 	mov	r0, r6
  4c07bc:	eb0166f5 	bl	51a398 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP9SpawnZoneEEPT_PKS5_S8_S6_>
  4c07c0:	e30e30c8 	movw	r3, #57544	; 0xe0c8
  4c07c4:	e30e10d0 	movw	r1, #57552	; 0xe0d0
  4c07c8:	e7942003 	ldr	r2, [r4, r3]
  4c07cc:	e2433004 	sub	r3, r3, #4	; 0x4
  4c07d0:	e794c001 	ldr	ip, [r4, r1]
  4c07d4:	e2811004 	add	r1, r1, #4	; 0x4
  4c07d8:	e7943003 	ldr	r3, [r4, r3]
  4c07dc:	e7941001 	ldr	r1, [r4, r1]
  4c07e0:	e0630002 	rsb	r0, r3, r2
  4c07e4:	e3c00003 	bic	r0, r0, #3	; 0x3
  4c07e8:	e08cc000 	add	ip, ip, r0
  4c07ec:	e15c0001 	cmp	ip, r1
  4c07f0:	0affffd0 	beq	4c0738 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x7f4>
  4c07f4:	e28c0004 	add	r0, ip, #4	; 0x4
  4c07f8:	e3a03000 	mov	r3, #0	; 0x0
  4c07fc:	e0601001 	rsb	r1, r0, r1
  4c0800:	e3c10003 	bic	r0, r1, #3	; 0x3
  4c0804:	e2800004 	add	r0, r0, #4	; 0x4
  4c0808:	e0821003 	add	r1, r2, r3
  4c080c:	e3510000 	cmp	r1, #0	; 0x0
  4c0810:	179c1003 	ldrne	r1, [ip, r3]
  4c0814:	17821003 	strne	r1, [r2, r3]
  4c0818:	e2833004 	add	r3, r3, #4	; 0x4
  4c081c:	e1530000 	cmp	r3, r0
  4c0820:	1afffff8 	bne	4c0808 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x8c4>
  4c0824:	eaffffc1 	b	4c0730 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x7ec>
  4c0828:	e30e30c4 	movw	r3, #57540	; 0xe0c4
  4c082c:	e7943003 	ldr	r3, [r4, r3]
  4c0830:	e0835105 	add	r5, r3, r5, lsl #2
  4c0834:	eafffea6 	b	4c02d4 <_ZN8SpawnMgr16UpdateSpawnZonesEi+0x390>
  4c0838:	009c5520 	.word	0x009c5520
  4c083c:	00002c54 	.word	0x00002c54
  4c0840:	00003600 	.word	0x00003600
  4c0844:	008697f8 	.word	0x008697f8
