/* _ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi
 * StoryManager::printHitList(std::vector<LevelObject*, GameAllocator<LevelObject*> > const&, bool, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36200
 * Address: 0x00461e0c  Size: 0x25c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 36200
 * Status: analysis listing
 */

00461e0c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi>:
  461e0c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  461e10:	e24dd024 	sub	sp, sp, #36	; 0x24
  461e14:	e1a05003 	mov	r5, r3
  461e18:	e1a04001 	mov	r4, r1
  461e1c:	e58d2014 	str	r2, [sp, #20]
  461e20:	e5913000 	ldr	r3, [r1]
  461e24:	e5912004 	ldr	r2, [r1, #4]
  461e28:	e1530002 	cmp	r3, r2
  461e2c:	01a08003 	moveq	r8, r3
  461e30:	0a000011 	beq	461e7c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x70>
  461e34:	e59f0208 	ldr	r0, [pc, #520]	; 462044 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x238>
  461e38:	e08f0000 	add	r0, pc, r0
  461e3c:	eb128c31 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  461e40:	e3550000 	cmp	r5, #0	; 0x0
  461e44:	da000007 	ble	461e68 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x5c>
  461e48:	e59f71f8 	ldr	r7, [pc, #504]	; 462048 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x23c>
  461e4c:	e3a06000 	mov	r6, #0	; 0x0
  461e50:	e08f7007 	add	r7, pc, r7
  461e54:	e2866001 	add	r6, r6, #1	; 0x1
  461e58:	e1a00007 	mov	r0, r7
  461e5c:	eb128c29 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  461e60:	e1560005 	cmp	r6, r5
  461e64:	1afffffa 	bne	461e54 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x48>
  461e68:	e59f01dc 	ldr	r0, [pc, #476]	; 46204c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x240>
  461e6c:	e08f0000 	add	r0, pc, r0
  461e70:	eb128c24 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  461e74:	e5948000 	ldr	r8, [r4]
  461e78:	e5943004 	ldr	r3, [r4, #4]
  461e7c:	e59f61cc 	ldr	r6, [pc, #460]	; 462050 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x244>
  461e80:	e1530008 	cmp	r3, r8
  461e84:	e59fb1c8 	ldr	fp, [pc, #456]	; 462054 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x248>
  461e88:	e59f21c8 	ldr	r2, [pc, #456]	; 462058 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x24c>
  461e8c:	e08f6006 	add	r6, pc, r6
  461e90:	e59f91c4 	ldr	r9, [pc, #452]	; 46205c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x250>
  461e94:	e08fb00b 	add	fp, pc, fp
  461e98:	e08f2002 	add	r2, pc, r2
  461e9c:	e58d2004 	str	r2, [sp, #4]
  461ea0:	e08f9009 	add	r9, pc, r9
  461ea4:	0a000036 	beq	461f84 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x178>
  461ea8:	e4987004 	ldr	r7, [r8], #4
  461eac:	e1a00007 	mov	r0, r7
  461eb0:	ebfda8cf 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  461eb4:	e3500000 	cmp	r0, #0	; 0x0
  461eb8:	0a000013 	beq	461f0c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x100>
  461ebc:	e597304c 	ldr	r3, [r7, #76]
  461ec0:	e5d33020 	ldrb	r3, [r3, #32]
  461ec4:	e3530000 	cmp	r3, #0	; 0x0
  461ec8:	0a00002f 	beq	461f8c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x180>
  461ecc:	e5d73791 	ldrb	r3, [r7, #1937]
  461ed0:	e3530000 	cmp	r3, #0	; 0x0
  461ed4:	1a00000c 	bne	461f0c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x100>
  461ed8:	e5973050 	ldr	r3, [r7, #80]
  461edc:	e59f217c 	ldr	r2, [pc, #380]	; 462060 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x254>
  461ee0:	e79f2002 	ldr	r2, [pc, r2]
  461ee4:	e1a01303 	lsl	r1, r3, #6
  461ee8:	e5922010 	ldr	r2, [r2, #16]
  461eec:	e0413183 	sub	r3, r1, r3, lsl #3
  461ef0:	e0823003 	add	r3, r2, r3
  461ef4:	e5933010 	ldr	r3, [r3, #16]
  461ef8:	e3530006 	cmp	r3, #6	; 0x6
  461efc:	0a00003a 	beq	461fec <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x1e0>
  461f00:	e5d734f4 	ldrb	r3, [r7, #1268]
  461f04:	e3530000 	cmp	r3, #0	; 0x0
  461f08:	0a000032 	beq	461fd8 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x1cc>
  461f0c:	e3a0a001 	mov	sl, #1	; 0x1
  461f10:	e3550000 	cmp	r5, #0	; 0x0
  461f14:	da000007 	ble	461f38 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x12c>
  461f18:	e3a03000 	mov	r3, #0	; 0x0
  461f1c:	e1a00006 	mov	r0, r6
  461f20:	e2833001 	add	r3, r3, #1	; 0x1
  461f24:	e58d3000 	str	r3, [sp]
  461f28:	eb128bf6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  461f2c:	e59d3000 	ldr	r3, [sp]
  461f30:	e1530005 	cmp	r3, r5
  461f34:	1afffff8 	bne	461f1c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x110>
  461f38:	e1a01007 	mov	r1, r7
  461f3c:	e28d001c 	add	r0, sp, #28	; 0x1c
  461f40:	ebfdaf36 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  461f44:	e1a0000b 	mov	r0, fp
  461f48:	e59d101c 	ldr	r1, [sp, #28]
  461f4c:	eb128bed 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  461f50:	e59d701c 	ldr	r7, [sp, #28]
  461f54:	e59f3108 	ldr	r3, [pc, #264]	; 462064 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x258>
  461f58:	e247700c 	sub	r7, r7, #12	; 0xc
  461f5c:	e79f3003 	ldr	r3, [pc, r3]
  461f60:	e1570003 	cmp	r7, r3
  461f64:	1a00002e 	bne	462024 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x218>
  461f68:	e35a0000 	cmp	sl, #0	; 0x0
  461f6c:	1a00001b 	bne	461fe0 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x1d4>
  461f70:	e1a00009 	mov	r0, r9
  461f74:	eb128be3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  461f78:	e5943004 	ldr	r3, [r4, #4]
  461f7c:	e1530008 	cmp	r3, r8
  461f80:	1affffc8 	bne	461ea8 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x9c>
  461f84:	e28dd024 	add	sp, sp, #36	; 0x24
  461f88:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  461f8c:	e5973000 	ldr	r3, [r7]
  461f90:	e1a00007 	mov	r0, r7
  461f94:	e1a0e00f 	mov	lr, pc
  461f98:	e593f098 	ldr	pc, [r3, #152]
  461f9c:	e3500000 	cmp	r0, #0	; 0x0
  461fa0:	1affffd9 	bne	461f0c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x100>
  461fa4:	e597304c 	ldr	r3, [r7, #76]
  461fa8:	e1c301d8 	ldrd	r0, [r3, #24]
  461fac:	e1cd00f8 	strd	r0, [sp, #8]
  461fb0:	e3a01000 	mov	r1, #0	; 0x0
  461fb4:	e1cd20d8 	ldrd	r2, [sp, #8]
  461fb8:	e3a00002 	mov	r0, #2	; 0x2
  461fbc:	e0022000 	and	r2, r2, r0
  461fc0:	e0033001 	and	r3, r3, r1
  461fc4:	e1921003 	orrs	r1, r2, r3
  461fc8:	0a000002 	beq	461fd8 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x1cc>
  461fcc:	e59d3014 	ldr	r3, [sp, #20]
  461fd0:	e3530000 	cmp	r3, #0	; 0x0
  461fd4:	0a00000c 	beq	46200c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x200>
  461fd8:	e3a0a000 	mov	sl, #0	; 0x0
  461fdc:	eaffffcb 	b	461f10 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x104>
  461fe0:	e59d0004 	ldr	r0, [sp, #4]
  461fe4:	eb128bc7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  461fe8:	eaffffe0 	b	461f70 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x164>
  461fec:	e5973000 	ldr	r3, [r7]
  461ff0:	e1a00007 	mov	r0, r7
  461ff4:	e3a010a8 	mov	r1, #168	; 0xa8
  461ff8:	e1a0e00f 	mov	lr, pc
  461ffc:	e593f024 	ldr	pc, [r3, #36]
  462000:	e3500000 	cmp	r0, #0	; 0x0
  462004:	1affffc0 	bne	461f0c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x100>
  462008:	eaffffbc 	b	461f00 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0xf4>
  46200c:	e1a00007 	mov	r0, r7
  462010:	eb0446a7 	bl	573ab4 <_ZNK9Character12isKnockedOutEv>
  462014:	e3500000 	cmp	r0, #0	; 0x0
  462018:	1affffbb 	bne	461f0c <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x100>
  46201c:	e3a0a000 	mov	sl, #0	; 0x0
  462020:	eaffffba 	b	461f10 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x104>
  462024:	e2870008 	add	r0, r7, #8	; 0x8
  462028:	e3e01000 	mvn	r1, #0	; 0x0
  46202c:	eb2087ab 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  462030:	e3500000 	cmp	r0, #0	; 0x0
  462034:	caffffcb 	bgt	461f68 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x15c>
  462038:	e1a00007 	mov	r0, r7
  46203c:	ebfca92e 	bl	38c4fc <_Z10GlitchFreePv>
  462040:	eaffffc8 	b	461f68 <_ZNK12StoryManager12printHitListERKSt6vectorIP11LevelObject13GameAllocatorIS2_EEbi+0x15c>
  462044:	00933ecc 	.word	0x00933ecc
  462048:	008cba58 	.word	0x008cba58
  46204c:	008d5c30 	.word	0x008d5c30
  462050:	008cba1c 	.word	0x008cba1c
  462054:	008d5c14 	.word	0x008d5c14
  462058:	008d5c18 	.word	0x008d5c18
  46205c:	00933e64 	.word	0x00933e64
  462060:	00a26bc4 	.word	0x00a26bc4
  462064:	00a25fbc 	.word	0x00a25fbc
