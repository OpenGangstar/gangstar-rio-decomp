/* _ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi
 * RandomEncounterManager::findRandomEncounterParentMarker(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33986
 * Address: 0x00482100  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 33986
 * Status: analysis listing
 */

00482100 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi>:
  482100:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  482104:	e59f60e0 	ldr	r6, [pc, #224]	; 4821ec <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xec>
  482108:	e59f70e0 	ldr	r7, [pc, #224]	; 4821f0 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xf0>
  48210c:	e1a05001 	mov	r5, r1
  482110:	e08f6006 	add	r6, pc, r6
  482114:	e7963007 	ldr	r3, [r6, r7]
  482118:	e5d33000 	ldrb	r3, [r3]
  48211c:	e3530000 	cmp	r3, #0	; 0x0
  482120:	1a00002d 	bne	4821dc <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xdc>
  482124:	e59f30c8 	ldr	r3, [pc, #200]	; 4821f4 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xf4>
  482128:	e3a01003 	mov	r1, #3	; 0x3
  48212c:	e7960003 	ldr	r0, [r6, r3]
  482130:	eb056eea 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  482134:	e2504000 	subs	r4, r0, #0	; 0x0
  482138:	0a00001e 	beq	4821b8 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xb8>
  48213c:	e7963007 	ldr	r3, [r6, r7]
  482140:	e59f80b0 	ldr	r8, [pc, #176]	; 4821f8 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xf8>
  482144:	e5d30000 	ldrb	r0, [r3]
  482148:	e08f8008 	add	r8, pc, r8
  48214c:	ea000005 	b	482168 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0x68>
  482150:	e5943050 	ldr	r3, [r4, #80]
  482154:	e1550003 	cmp	r5, r3
  482158:	0a00000d 	beq	482194 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0x94>
  48215c:	e5944014 	ldr	r4, [r4, #20]
  482160:	e3540000 	cmp	r4, #0	; 0x0
  482164:	0a000015 	beq	4821c0 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xc0>
  482168:	e3500000 	cmp	r0, #0	; 0x0
  48216c:	0afffff7 	beq	482150 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0x50>
  482170:	e1a00008 	mov	r0, r8
  482174:	e5941050 	ldr	r1, [r4, #80]
  482178:	e5942030 	ldr	r2, [r4, #48]
  48217c:	eb120b61 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  482180:	e7963007 	ldr	r3, [r6, r7]
  482184:	e5d30000 	ldrb	r0, [r3]
  482188:	e5943050 	ldr	r3, [r4, #80]
  48218c:	e1550003 	cmp	r5, r3
  482190:	1afffff1 	bne	48215c <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0x5c>
  482194:	e3500000 	cmp	r0, #0	; 0x0
  482198:	0a000004 	beq	4821b0 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xb0>
  48219c:	e59f0058 	ldr	r0, [pc, #88]	; 4821fc <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0xfc>
  4821a0:	e1a01005 	mov	r1, r5
  4821a4:	e5942030 	ldr	r2, [r4, #48]
  4821a8:	e08f0000 	add	r0, pc, r0
  4821ac:	eb120b55 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4821b0:	e1a00004 	mov	r0, r4
  4821b4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4821b8:	e7963007 	ldr	r3, [r6, r7]
  4821bc:	e5d30000 	ldrb	r0, [r3]
  4821c0:	e3500000 	cmp	r0, #0	; 0x0
  4821c4:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4821c8:	e59f0030 	ldr	r0, [pc, #48]	; 482200 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0x100>
  4821cc:	e08f0000 	add	r0, pc, r0
  4821d0:	eb120b4c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4821d4:	e3a00000 	mov	r0, #0	; 0x0
  4821d8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4821dc:	e59f0020 	ldr	r0, [pc, #32]	; 482204 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0x104>
  4821e0:	e08f0000 	add	r0, pc, r0
  4821e4:	eb120b47 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4821e8:	eaffffcd 	b	482124 <_ZNK22RandomEncounterManager31findRandomEncounterParentMarkerEi+0x24>
  4821ec:	00a03394 	.word	0x00a03394
  4821f0:	00003954 	.word	0x00003954
  4821f4:	00003600 	.word	0x00003600
  4821f8:	008b6adc 	.word	0x008b6adc
  4821fc:	008b6a88 	.word	0x008b6a88
  482200:	008b6a78 	.word	0x008b6a78
  482204:	008b6a20 	.word	0x008b6a20
