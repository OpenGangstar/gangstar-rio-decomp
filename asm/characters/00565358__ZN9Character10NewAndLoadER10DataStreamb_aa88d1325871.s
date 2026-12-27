/* _ZN9Character10NewAndLoadER10DataStreamb
 * Character::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15897
 * Address: 0x00565358  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15897
 * Status: analysis listing
 */

00565358 <_ZN9Character10NewAndLoadER10DataStreamb>:
  565358:	e59f3148 	ldr	r3, [pc, #328]	; 5654a8 <_ZN9Character10NewAndLoadER10DataStreamb+0x150>
  56535c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  565360:	e59f4144 	ldr	r4, [pc, #324]	; 5654ac <_ZN9Character10NewAndLoadER10DataStreamb+0x154>
  565364:	e08f3003 	add	r3, pc, r3
  565368:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  56536c:	e28d6004 	add	r6, sp, #4	; 0x4
  565370:	e1a07001 	mov	r7, r1
  565374:	e7934004 	ldr	r4, [r3, r4]
  565378:	e1a01000 	mov	r1, r0
  56537c:	e1a00006 	mov	r0, r6
  565380:	e3a05000 	mov	r5, #0	; 0x0
  565384:	e58d5010 	str	r5, [sp, #16]
  565388:	e284300c 	add	r3, r4, #12	; 0xc
  56538c:	e58d5014 	str	r5, [sp, #20]
  565390:	e58d3038 	str	r3, [sp, #56]
  565394:	e58d3008 	str	r3, [sp, #8]
  565398:	e58d302c 	str	r3, [sp, #44]
  56539c:	e58d3034 	str	r3, [sp, #52]
  5653a0:	e58d5018 	str	r5, [sp, #24]
  5653a4:	ebfae9e4 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5653a8:	e1a00006 	mov	r0, r6
  5653ac:	e1a01007 	mov	r1, r7
  5653b0:	eb00003e 	bl	5654b0 <_ZN9Character10NewAndLoadERKN7Structs15GameObjectBasicEb>
  5653b4:	e59d6038 	ldr	r6, [sp, #56]
  5653b8:	e246600c 	sub	r6, r6, #12	; 0xc
  5653bc:	e1560004 	cmp	r6, r4
  5653c0:	e1a07000 	mov	r7, r0
  5653c4:	1a000013 	bne	565418 <_ZN9Character10NewAndLoadER10DataStreamb+0xc0>
  5653c8:	e59d5034 	ldr	r5, [sp, #52]
  5653cc:	e245500c 	sub	r5, r5, #12	; 0xc
  5653d0:	e1550004 	cmp	r5, r4
  5653d4:	1a00002a 	bne	565484 <_ZN9Character10NewAndLoadER10DataStreamb+0x12c>
  5653d8:	e59d502c 	ldr	r5, [sp, #44]
  5653dc:	e245500c 	sub	r5, r5, #12	; 0xc
  5653e0:	e1550004 	cmp	r5, r4
  5653e4:	1a00001d 	bne	565460 <_ZN9Character10NewAndLoadER10DataStreamb+0x108>
  5653e8:	e59d0010 	ldr	r0, [sp, #16]
  5653ec:	e3500000 	cmp	r0, #0	; 0x0
  5653f0:	0a000001 	beq	5653fc <_ZN9Character10NewAndLoadER10DataStreamb+0xa4>
  5653f4:	e3a01000 	mov	r1, #0	; 0x0
  5653f8:	ebf89be0 	bl	38c380 <_Z10CustomFreePvi>
  5653fc:	e59d5008 	ldr	r5, [sp, #8]
  565400:	e245500c 	sub	r5, r5, #12	; 0xc
  565404:	e1550004 	cmp	r5, r4
  565408:	1a00000b 	bne	56543c <_ZN9Character10NewAndLoadER10DataStreamb+0xe4>
  56540c:	e1a00007 	mov	r0, r7
  565410:	e28dd06c 	add	sp, sp, #108	; 0x6c
  565414:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  565418:	e2860008 	add	r0, r6, #8	; 0x8
  56541c:	e3e01000 	mvn	r1, #0	; 0x0
  565420:	eb1c7aae 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  565424:	e1500005 	cmp	r0, r5
  565428:	caffffe6 	bgt	5653c8 <_ZN9Character10NewAndLoadER10DataStreamb+0x70>
  56542c:	e1a00006 	mov	r0, r6
  565430:	e1a01005 	mov	r1, r5
  565434:	ebf89bd1 	bl	38c380 <_Z10CustomFreePvi>
  565438:	eaffffe2 	b	5653c8 <_ZN9Character10NewAndLoadER10DataStreamb+0x70>
  56543c:	e2850008 	add	r0, r5, #8	; 0x8
  565440:	e3e01000 	mvn	r1, #0	; 0x0
  565444:	eb1c7aa5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  565448:	e3500000 	cmp	r0, #0	; 0x0
  56544c:	caffffee 	bgt	56540c <_ZN9Character10NewAndLoadER10DataStreamb+0xb4>
  565450:	e1a00005 	mov	r0, r5
  565454:	e3a01000 	mov	r1, #0	; 0x0
  565458:	ebf89bc8 	bl	38c380 <_Z10CustomFreePvi>
  56545c:	eaffffea 	b	56540c <_ZN9Character10NewAndLoadER10DataStreamb+0xb4>
  565460:	e2850008 	add	r0, r5, #8	; 0x8
  565464:	e3e01000 	mvn	r1, #0	; 0x0
  565468:	eb1c7a9c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  56546c:	e3500000 	cmp	r0, #0	; 0x0
  565470:	caffffdc 	bgt	5653e8 <_ZN9Character10NewAndLoadER10DataStreamb+0x90>
  565474:	e1a00005 	mov	r0, r5
  565478:	e3a01000 	mov	r1, #0	; 0x0
  56547c:	ebf89bbf 	bl	38c380 <_Z10CustomFreePvi>
  565480:	eaffffd8 	b	5653e8 <_ZN9Character10NewAndLoadER10DataStreamb+0x90>
  565484:	e2850008 	add	r0, r5, #8	; 0x8
  565488:	e3e01000 	mvn	r1, #0	; 0x0
  56548c:	eb1c7a93 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  565490:	e3500000 	cmp	r0, #0	; 0x0
  565494:	caffffcf 	bgt	5653d8 <_ZN9Character10NewAndLoadER10DataStreamb+0x80>
  565498:	e1a00005 	mov	r0, r5
  56549c:	e3a01000 	mov	r1, #0	; 0x0
  5654a0:	ebf89bb6 	bl	38c380 <_Z10CustomFreePvi>
  5654a4:	eaffffcb 	b	5653d8 <_ZN9Character10NewAndLoadER10DataStreamb+0x80>
  5654a8:	00920140 	.word	0x00920140
  5654ac:	000041b8 	.word	0x000041b8
