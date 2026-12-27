/* _ZN9Character18triggerBloodPuddleEv
 * Character::triggerBloodPuddle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8343
 * Address: 0x005750e8  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8343
 * Status: analysis listing
 */

005750e8 <_ZN9Character18triggerBloodPuddleEv>:
  5750e8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5750ec:	e5906794 	ldr	r6, [r0, #1940]
  5750f0:	e24dd010 	sub	sp, sp, #16	; 0x10
  5750f4:	e1a04000 	mov	r4, r0
  5750f8:	e3560000 	cmp	r6, #0	; 0x0
  5750fc:	0a000001 	beq	575108 <_ZN9Character18triggerBloodPuddleEv+0x20>
  575100:	e28dd010 	add	sp, sp, #16	; 0x10
  575104:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  575108:	e59f30e8 	ldr	r3, [pc, #232]	; 5751f8 <_ZN9Character18triggerBloodPuddleEv+0x110>
  57510c:	e2805e79 	add	r5, r0, #1936	; 0x790
  575110:	e2855004 	add	r5, r5, #4	; 0x4
  575114:	e79f3003 	ldr	r3, [pc, r3]
  575118:	e1a00005 	mov	r0, r5
  57511c:	e5931000 	ldr	r1, [r3]
  575120:	ebf965a8 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  575124:	e5c467a0 	strb	r6, [r4, #1952]
  575128:	e1a00005 	mov	r0, r5
  57512c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  575130:	ebf965c1 	bl	3ce83c <_ZN11LevelObject22AttachedParticleSystem4fadeEf>
  575134:	e5943438 	ldr	r3, [r4, #1080]
  575138:	e3530000 	cmp	r3, #0	; 0x0
  57513c:	0a000004 	beq	575154 <_ZN9Character18triggerBloodPuddleEv+0x6c>
  575140:	e1a00003 	mov	r0, r3
  575144:	e1a01006 	mov	r1, r6
  575148:	e5933000 	ldr	r3, [r3]
  57514c:	e1a0e00f 	mov	lr, pc
  575150:	e593f054 	ldr	pc, [r3, #84]
  575154:	e5946024 	ldr	r6, [r4, #36]
  575158:	e3560000 	cmp	r6, #0	; 0x0
  57515c:	0a00001a 	beq	5751cc <_ZN9Character18triggerBloodPuddleEv+0xe4>
  575160:	e5963000 	ldr	r3, [r6]
  575164:	e28d700c 	add	r7, sp, #12	; 0xc
  575168:	e5941794 	ldr	r1, [r4, #1940]
  57516c:	e1a00007 	mov	r0, r7
  575170:	e5938070 	ldr	r8, [r3, #112]
  575174:	eb008f83 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  575178:	e1a01007 	mov	r1, r7
  57517c:	e1a00006 	mov	r0, r6
  575180:	e12fff38 	blx	r8
  575184:	e1a00007 	mov	r0, r7
  575188:	ebf9fecc 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  57518c:	e5943794 	ldr	r3, [r4, #1940]
  575190:	eddf7a17 	flds	s15, [pc, #92]
  575194:	e1a0100d 	mov	r1, sp
  575198:	e1a00003 	mov	r0, r3
  57519c:	e5933000 	ldr	r3, [r3]
  5751a0:	e59330a8 	ldr	r3, [r3, #168]
  5751a4:	edcd7a01 	fsts	s15, [sp, #4]
  5751a8:	edcd7a00 	fsts	s15, [sp]
  5751ac:	eef07a08 	fconsts	s15, #8
  5751b0:	edcd7a02 	fsts	s15, [sp, #8]
  5751b4:	e12fff33 	blx	r3
  5751b8:	e3a01000 	mov	r1, #0	; 0x0
  5751bc:	e1a00005 	mov	r0, r5
  5751c0:	e1a02001 	mov	r2, r1
  5751c4:	ebf966fa 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  5751c8:	eaffffcc 	b	575100 <_ZN9Character18triggerBloodPuddleEv+0x18>
  5751cc:	e59f0028 	ldr	r0, [pc, #40]	; 5751fc <_ZN9Character18triggerBloodPuddleEv+0x114>
  5751d0:	e3a010a6 	mov	r1, #166	; 0xa6
  5751d4:	e59f2024 	ldr	r2, [pc, #36]	; 575200 <_ZN9Character18triggerBloodPuddleEv+0x118>
  5751d8:	e59f3024 	ldr	r3, [pc, #36]	; 575204 <_ZN9Character18triggerBloodPuddleEv+0x11c>
  5751dc:	e08f0000 	add	r0, pc, r0
  5751e0:	e08f2002 	add	r2, pc, r2
  5751e4:	e08f3003 	add	r3, pc, r3
  5751e8:	ebf7f064 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5751ec:	e5946024 	ldr	r6, [r4, #36]
  5751f0:	eaffffda 	b	575160 <_ZN9Character18triggerBloodPuddleEv+0x78>
  5751f4:	00000000 	.word	0x00000000
  5751f8:	00911438 	.word	0x00911438
  5751fc:	007b4bb8 	.word	0x007b4bb8
  575200:	007da7a0 	.word	0x007da7a0
  575204:	007b4bec 	.word	0x007b4bec
