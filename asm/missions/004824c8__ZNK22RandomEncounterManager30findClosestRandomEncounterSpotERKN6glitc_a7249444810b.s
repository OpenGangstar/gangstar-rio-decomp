/* _ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE
 * RandomEncounterManager::findClosestRandomEncounterSpot(glitch::core::vector3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9899
 * Address: 0x004824c8  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncounterManager; source candidate from embedded path
 * Source file candidate: RandomEncounterManager.cpp
 * Section: .text
 * Alias symbol indices: 9899
 * Status: analysis listing
 */

004824c8 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE>:
  4824c8:	e59f2118 	ldr	r2, [pc, #280]	; 4825e8 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0x120>
  4824cc:	e3a01003 	mov	r1, #3	; 0x3
  4824d0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4824d4:	e24dd024 	sub	sp, sp, #36	; 0x24
  4824d8:	e1a04000 	mov	r4, r0
  4824dc:	e79f0002 	ldr	r0, [pc, r2]
  4824e0:	e3a03000 	mov	r3, #0	; 0x0
  4824e4:	e58d3018 	str	r3, [sp, #24]
  4824e8:	e58d3010 	str	r3, [sp, #16]
  4824ec:	e58d3014 	str	r3, [sp, #20]
  4824f0:	eb056dfa 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4824f4:	e3500000 	cmp	r0, #0	; 0x0
  4824f8:	e1a03000 	mov	r3, r0
  4824fc:	e58d001c 	str	r0, [sp, #28]
  482500:	0a00001f 	beq	482584 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0xbc>
  482504:	e28d5004 	add	r5, sp, #4	; 0x4
  482508:	e28d7010 	add	r7, sp, #16	; 0x10
  48250c:	e28d601c 	add	r6, sp, #28	; 0x1c
  482510:	ea000003 	b	482524 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0x5c>
  482514:	e5923014 	ldr	r3, [r2, #20]
  482518:	e3530000 	cmp	r3, #0	; 0x0
  48251c:	e58d301c 	str	r3, [sp, #28]
  482520:	0a000017 	beq	482584 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0xbc>
  482524:	e593104c 	ldr	r1, [r3, #76]
  482528:	e1a02003 	mov	r2, r3
  48252c:	e5911010 	ldr	r1, [r1, #16]
  482530:	e351001d 	cmp	r1, #29	; 0x1d
  482534:	1afffff6 	bne	482514 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0x4c>
  482538:	e593c050 	ldr	ip, [r3, #80]
  48253c:	e1a01003 	mov	r1, r3
  482540:	e594300c 	ldr	r3, [r4, #12]
  482544:	e1a00005 	mov	r0, r5
  482548:	e15c0003 	cmp	ip, r3
  48254c:	0a000007 	beq	482570 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0xa8>
  482550:	e5923000 	ldr	r3, [r2]
  482554:	e1a0e00f 	mov	lr, pc
  482558:	e593f06c 	ldr	pc, [r3, #108]
  48255c:	e1a00004 	mov	r0, r4
  482560:	e1a01005 	mov	r1, r5
  482564:	eb000090 	bl	4827ac <_ZNK22RandomEncounterManager8canSpawnEN6glitch4core8vector3dIfEE>
  482568:	e3500000 	cmp	r0, #0	; 0x0
  48256c:	1a000018 	bne	4825d4 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0x10c>
  482570:	e59d201c 	ldr	r2, [sp, #28]
  482574:	e5923014 	ldr	r3, [r2, #20]
  482578:	e3530000 	cmp	r3, #0	; 0x0
  48257c:	e58d301c 	str	r3, [sp, #28]
  482580:	1affffe7 	bne	482524 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0x5c>
  482584:	e59d4010 	ldr	r4, [sp, #16]
  482588:	e59d5014 	ldr	r5, [sp, #20]
  48258c:	e0645005 	rsb	r5, r4, r5
  482590:	e1b05145 	asrs	r5, r5, #2
  482594:	0a000006 	beq	4825b4 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0xec>
  482598:	ebfbbbd2 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  48259c:	e59d4010 	ldr	r4, [sp, #16]
  4825a0:	e59d1014 	ldr	r1, [sp, #20]
  4825a4:	e0641001 	rsb	r1, r4, r1
  4825a8:	e1a01141 	asr	r1, r1, #2
  4825ac:	ebfbfbd9 	bl	381518 <__aeabi_uidivmod>
  4825b0:	e7945101 	ldr	r5, [r4, r1, lsl #2]
  4825b4:	e3540000 	cmp	r4, #0	; 0x0
  4825b8:	0a000002 	beq	4825c8 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0x100>
  4825bc:	e1a00004 	mov	r0, r4
  4825c0:	e3a01000 	mov	r1, #0	; 0x0
  4825c4:	ebfc276d 	bl	38c380 <_Z10CustomFreePvi>
  4825c8:	e1a00005 	mov	r0, r5
  4825cc:	e28dd024 	add	sp, sp, #36	; 0x24
  4825d0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4825d4:	e1a00007 	mov	r0, r7
  4825d8:	e1a01006 	mov	r1, r6
  4825dc:	eb0029a0 	bl	48cc64 <_ZNSt6vectorIP11LevelObject13GameAllocatorIS1_EE9push_backERKS1_>
  4825e0:	e59d201c 	ldr	r2, [sp, #28]
  4825e4:	eaffffe2 	b	482574 <_ZNK22RandomEncounterManager30findClosestRandomEncounterSpotERKN6glitch4core8vector3dIfEE+0xac>
  4825e8:	00a065c8 	.word	0x00a065c8
