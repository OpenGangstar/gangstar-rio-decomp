/* _ZN17GameObjectManager4LoadEv
 * GameObjectManager::Load()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25256
 * Address: 0x005d9f00  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 25256
 * Status: analysis listing
 */

005d9f00 <_ZN17GameObjectManager4LoadEv>:
  5d9f00:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d9f04:	e3a01000 	mov	r1, #0	; 0x0
  5d9f08:	e1a04000 	mov	r4, r0
  5d9f0c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5d9f10:	e280004c 	add	r0, r0, #76	; 0x4c
  5d9f14:	ebf7c05a 	bl	3ca084 <_ZN14GameObjectList20SetObjectFrameActionEi>
  5d9f18:	e284005c 	add	r0, r4, #92	; 0x5c
  5d9f1c:	e3a01001 	mov	r1, #1	; 0x1
  5d9f20:	ebf7c057 	bl	3ca084 <_ZN14GameObjectList20SetObjectFrameActionEi>
  5d9f24:	e284006c 	add	r0, r4, #108	; 0x6c
  5d9f28:	e3a01002 	mov	r1, #2	; 0x2
  5d9f2c:	ebf7c054 	bl	3ca084 <_ZN14GameObjectList20SetObjectFrameActionEi>
  5d9f30:	e284007c 	add	r0, r4, #124	; 0x7c
  5d9f34:	e3a01003 	mov	r1, #3	; 0x3
  5d9f38:	ebf7c051 	bl	3ca084 <_ZN14GameObjectList20SetObjectFrameActionEi>
  5d9f3c:	e3a01004 	mov	r1, #4	; 0x4
  5d9f40:	e284008c 	add	r0, r4, #140	; 0x8c
  5d9f44:	ebf7c04e 	bl	3ca084 <_ZN14GameObjectList20SetObjectFrameActionEi>
  5d9f48:	e1a00004 	mov	r0, r4
  5d9f4c:	eb000614 	bl	5db7a4 <_ZN17GameObjectManager13LoadMetatypesEv>
  5d9f50:	e1a00004 	mov	r0, r4
  5d9f54:	eb000435 	bl	5db030 <_ZN17GameObjectManager11LoadLodDescEv>
  5d9f58:	e284001c 	add	r0, r4, #28	; 0x1c
  5d9f5c:	e3a0102b 	mov	r1, #43	; 0x2b
  5d9f60:	eb00229f 	bl	5e29e4 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_+0xbc>
  5d9f64:	e594201c 	ldr	r2, [r4, #28]
  5d9f68:	e5943020 	ldr	r3, [r4, #32]
  5d9f6c:	e0623003 	rsb	r3, r2, r3
  5d9f70:	e1b03123 	lsrs	r3, r3, #2
  5d9f74:	0a00000a 	beq	5d9fa4 <_ZN17GameObjectManager4LoadEv+0xa4>
  5d9f78:	e3a01000 	mov	r1, #0	; 0x0
  5d9f7c:	e1a03001 	mov	r3, r1
  5d9f80:	e1a0c001 	mov	ip, r1
  5d9f84:	e782c101 	str	ip, [r2, r1, lsl #2]
  5d9f88:	e2833001 	add	r3, r3, #1	; 0x1
  5d9f8c:	e594201c 	ldr	r2, [r4, #28]
  5d9f90:	e1a01003 	mov	r1, r3
  5d9f94:	e5940020 	ldr	r0, [r4, #32]
  5d9f98:	e0620000 	rsb	r0, r2, r0
  5d9f9c:	e1530140 	cmp	r3, r0, asr #2
  5d9fa0:	3afffff7 	bcc	5d9f84 <_ZN17GameObjectManager4LoadEv+0x84>
  5d9fa4:	e594509c 	ldr	r5, [r4, #156]
  5d9fa8:	e59430a4 	ldr	r3, [r4, #164]
  5d9fac:	e0653003 	rsb	r3, r5, r3
  5d9fb0:	e1a031c3 	asr	r3, r3, #3
  5d9fb4:	e353001f 	cmp	r3, #31	; 0x1f
  5d9fb8:	9a000001 	bls	5d9fc4 <_ZN17GameObjectManager4LoadEv+0xc4>
  5d9fbc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5d9fc0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d9fc4:	e3a00c01 	mov	r0, #256	; 0x100
  5d9fc8:	e59470a0 	ldr	r7, [r4, #160]
  5d9fcc:	ebf6c8e5 	bl	38c368 <_Z11CustomAllocj>
  5d9fd0:	e065a007 	rsb	sl, r5, r7
  5d9fd4:	e1550007 	cmp	r5, r7
  5d9fd8:	e1a0a1ca 	asr	sl, sl, #3
  5d9fdc:	e1a08000 	mov	r8, r0
  5d9fe0:	0a00000a 	beq	5da010 <_ZN17GameObjectManager4LoadEv+0x110>
  5d9fe4:	e1a06000 	mov	r6, r0
  5d9fe8:	e2560000 	subs	r0, r6, #0	; 0x0
  5d9fec:	e1a01005 	mov	r1, r5
  5d9ff0:	0a000002 	beq	5da000 <_ZN17GameObjectManager4LoadEv+0x100>
  5d9ff4:	eb1a5570 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  5d9ff8:	e5953004 	ldr	r3, [r5, #4]
  5d9ffc:	e5863004 	str	r3, [r6, #4]
  5da000:	e2855008 	add	r5, r5, #8	; 0x8
  5da004:	e2866008 	add	r6, r6, #8	; 0x8
  5da008:	e1550007 	cmp	r5, r7
  5da00c:	1afffff5 	bne	5d9fe8 <_ZN17GameObjectManager4LoadEv+0xe8>
  5da010:	e594509c 	ldr	r5, [r4, #156]
  5da014:	e59470a0 	ldr	r7, [r4, #160]
  5da018:	e1550007 	cmp	r5, r7
  5da01c:	0a00000a 	beq	5da04c <_ZN17GameObjectManager4LoadEv+0x14c>
  5da020:	e59f3074 	ldr	r3, [pc, #116]	; 5da09c <_ZN17GameObjectManager4LoadEv+0x19c>
  5da024:	e28db004 	add	fp, sp, #4	; 0x4
  5da028:	e79f9003 	ldr	r9, [pc, r3]
  5da02c:	e5956000 	ldr	r6, [r5]
  5da030:	e2855008 	add	r5, r5, #8	; 0x8
  5da034:	e246600c 	sub	r6, r6, #12	; 0xc
  5da038:	e1590006 	cmp	r9, r6
  5da03c:	1a00000d 	bne	5da078 <_ZN17GameObjectManager4LoadEv+0x178>
  5da040:	e1570005 	cmp	r7, r5
  5da044:	1afffff8 	bne	5da02c <_ZN17GameObjectManager4LoadEv+0x12c>
  5da048:	e594709c 	ldr	r7, [r4, #156]
  5da04c:	e3570000 	cmp	r7, #0	; 0x0
  5da050:	0a000002 	beq	5da060 <_ZN17GameObjectManager4LoadEv+0x160>
  5da054:	e1a00007 	mov	r0, r7
  5da058:	e3a01000 	mov	r1, #0	; 0x0
  5da05c:	ebf6c8c7 	bl	38c380 <_Z10CustomFreePvi>
  5da060:	e088a18a 	add	sl, r8, sl, lsl #3
  5da064:	e2883c01 	add	r3, r8, #256	; 0x100
  5da068:	e584a0a0 	str	sl, [r4, #160]
  5da06c:	e58430a4 	str	r3, [r4, #164]
  5da070:	e584809c 	str	r8, [r4, #156]
  5da074:	eaffffd0 	b	5d9fbc <_ZN17GameObjectManager4LoadEv+0xbc>
  5da078:	e3e01000 	mvn	r1, #0	; 0x0
  5da07c:	e2860008 	add	r0, r6, #8	; 0x8
  5da080:	eb1aa796 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da084:	e3500000 	cmp	r0, #0	; 0x0
  5da088:	caffffec 	bgt	5da040 <_ZN17GameObjectManager4LoadEv+0x140>
  5da08c:	e1a00006 	mov	r0, r6
  5da090:	e1a0100b 	mov	r1, fp
  5da094:	eb1a4fb6 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5da098:	eaffffe8 	b	5da040 <_ZN17GameObjectManager4LoadEv+0x140>
  5da09c:	008affc8 	.word	0x008affc8
