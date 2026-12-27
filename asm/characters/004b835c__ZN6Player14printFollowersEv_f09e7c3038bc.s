/* _ZN6Player14printFollowersEv
 * Player::printFollowers()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24079
 * Address: 0x004b835c  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 24079
 * Status: analysis listing
 */

004b835c <_ZN6Player14printFollowersEv>:
  4b835c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b8360:	e1a06000 	mov	r6, r0
  4b8364:	e2805ec9 	add	r5, r0, #3216	; 0xc90
  4b8368:	e59f0158 	ldr	r0, [pc, #344]	; 4b84c8 <_ZN6Player14printFollowersEv+0x16c>
  4b836c:	e59fa158 	ldr	sl, [pc, #344]	; 4b84cc <_ZN6Player14printFollowersEv+0x170>
  4b8370:	e3a04000 	mov	r4, #0	; 0x0
  4b8374:	e08f0000 	add	r0, pc, r0
  4b8378:	e285500c 	add	r5, r5, #12	; 0xc
  4b837c:	eb1132e1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b8380:	e1a00006 	mov	r0, r6
  4b8384:	ebfffcd0 	bl	4b76cc <_ZN6Player13getReputationEv>
  4b8388:	e08fa00a 	add	sl, pc, sl
  4b838c:	e1a07000 	mov	r7, r0
  4b8390:	ebfea2c1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b8394:	e1a01007 	mov	r1, r7
  4b8398:	ebfeab03 	bl	462fac <_ZNK12StoryManager8getLevelEi>
  4b839c:	e1a01007 	mov	r1, r7
  4b83a0:	e59f7128 	ldr	r7, [pc, #296]	; 4b84d0 <_ZN6Player14printFollowersEv+0x174>
  4b83a4:	e08f7007 	add	r7, pc, r7
  4b83a8:	e1a08000 	mov	r8, r0
  4b83ac:	e59f0120 	ldr	r0, [pc, #288]	; 4b84d4 <_ZN6Player14printFollowersEv+0x178>
  4b83b0:	e08f0000 	add	r0, pc, r0
  4b83b4:	eb1132d3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b83b8:	e59f0118 	ldr	r0, [pc, #280]	; 4b84d8 <_ZN6Player14printFollowersEv+0x17c>
  4b83bc:	e2881001 	add	r1, r8, #1	; 0x1
  4b83c0:	e59f8114 	ldr	r8, [pc, #276]	; 4b84dc <_ZN6Player14printFollowersEv+0x180>
  4b83c4:	e08f0000 	add	r0, pc, r0
  4b83c8:	eb1132ce 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b83cc:	e59f010c 	ldr	r0, [pc, #268]	; 4b84e0 <_ZN6Player14printFollowersEv+0x184>
  4b83d0:	e5961cbc 	ldr	r1, [r6, #3260]
  4b83d4:	e08f8008 	add	r8, pc, r8
  4b83d8:	e08f0000 	add	r0, pc, r0
  4b83dc:	e5962cc0 	ldr	r2, [r6, #3264]
  4b83e0:	e5963cc4 	ldr	r3, [r6, #3268]
  4b83e4:	eb1132c7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b83e8:	e5963c98 	ldr	r3, [r6, #3224]
  4b83ec:	e5961c9c 	ldr	r1, [r6, #3228]
  4b83f0:	e596cca8 	ldr	ip, [r6, #3240]
  4b83f4:	e5960cb4 	ldr	r0, [r6, #3252]
  4b83f8:	e0631001 	rsb	r1, r3, r1
  4b83fc:	e5962ca4 	ldr	r2, [r6, #3236]
  4b8400:	e5963cb0 	ldr	r3, [r6, #3248]
  4b8404:	e1a01141 	asr	r1, r1, #2
  4b8408:	e062200c 	rsb	r2, r2, ip
  4b840c:	e0633000 	rsb	r3, r3, r0
  4b8410:	e59f00cc 	ldr	r0, [pc, #204]	; 4b84e4 <_ZN6Player14printFollowersEv+0x188>
  4b8414:	e1a02142 	asr	r2, r2, #2
  4b8418:	e08f0000 	add	r0, pc, r0
  4b841c:	e1a03143 	asr	r3, r3, #2
  4b8420:	eb1132b8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b8424:	e59f00bc 	ldr	r0, [pc, #188]	; 4b84e8 <_ZN6Player14printFollowersEv+0x18c>
  4b8428:	e08f0000 	add	r0, pc, r0
  4b842c:	eb1132b5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b8430:	e5951000 	ldr	r1, [r5]
  4b8434:	e5153004 	ldr	r3, [r5, #-4]
  4b8438:	e0632001 	rsb	r2, r3, r1
  4b843c:	e1b02122 	lsrs	r2, r2, #2
  4b8440:	13a02000 	movne	r2, #0	; 0x0
  4b8444:	11a06002 	movne	r6, r2
  4b8448:	1a00000a 	bne	4b8478 <_ZN6Player14printFollowersEv+0x11c>
  4b844c:	ea000018 	b	4b84b4 <_ZN6Player14printFollowersEv+0x158>
  4b8450:	e3540002 	cmp	r4, #2	; 0x2
  4b8454:	01a00008 	moveq	r0, r8
  4b8458:	eb1132aa 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b845c:	e5951000 	ldr	r1, [r5]
  4b8460:	e5153004 	ldr	r3, [r5, #-4]
  4b8464:	e0630001 	rsb	r0, r3, r1
  4b8468:	e2866001 	add	r6, r6, #1	; 0x1
  4b846c:	e1a02006 	mov	r2, r6
  4b8470:	e1560140 	cmp	r6, r0, asr #2
  4b8474:	2a00000e 	bcs	4b84b4 <_ZN6Player14printFollowersEv+0x158>
  4b8478:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  4b847c:	e1a00007 	mov	r0, r7
  4b8480:	e3520000 	cmp	r2, #0	; 0x0
  4b8484:	0afffff6 	beq	4b8464 <_ZN6Player14printFollowersEv+0x108>
  4b8488:	e3540001 	cmp	r4, #1	; 0x1
  4b848c:	1affffef 	bne	4b8450 <_ZN6Player14printFollowersEv+0xf4>
  4b8490:	e1a0000a 	mov	r0, sl
  4b8494:	e2866001 	add	r6, r6, #1	; 0x1
  4b8498:	eb11329a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b849c:	e5951000 	ldr	r1, [r5]
  4b84a0:	e5153004 	ldr	r3, [r5, #-4]
  4b84a4:	e1a02006 	mov	r2, r6
  4b84a8:	e0630001 	rsb	r0, r3, r1
  4b84ac:	e1560140 	cmp	r6, r0, asr #2
  4b84b0:	3afffff0 	bcc	4b8478 <_ZN6Player14printFollowersEv+0x11c>
  4b84b4:	e2844001 	add	r4, r4, #1	; 0x1
  4b84b8:	e285500c 	add	r5, r5, #12	; 0xc
  4b84bc:	e3540003 	cmp	r4, #3	; 0x3
  4b84c0:	1affffda 	bne	4b8430 <_ZN6Player14printFollowersEv+0xd4>
  4b84c4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b84c8:	00882c14 	.word	0x00882c14
  4b84cc:	00882c9c 	.word	0x00882c9c
  4b84d0:	00882c80 	.word	0x00882c80
  4b84d4:	00882bec 	.word	0x00882bec
  4b84d8:	00882bec 	.word	0x00882bec
  4b84dc:	00882c50 	.word	0x00882c50
  4b84e0:	00882be4 	.word	0x00882be4
  4b84e4:	00882bd0 	.word	0x00882bd0
  4b84e8:	00882bec 	.word	0x00882bec
