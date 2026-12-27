/* _Z9CloseGamev
 * CloseGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2405
 * Address: 0x00547414  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:CloseGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2405
 * Status: analysis listing
 */

00547414 <_Z9CloseGamev>:
  547414:	e59f00a8 	ldr	r0, [pc, #168]	; 5474c4 <_Z9CloseGamev+0xb0>
  547418:	e92d4010 	push	{r4, lr}
  54741c:	e08f0000 	add	r0, pc, r0
  547420:	e24dd008 	sub	sp, sp, #8	; 0x8
  547424:	eb0ef6b7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  547428:	e59f3098 	ldr	r3, [pc, #152]	; 5474c8 <_Z9CloseGamev+0xb4>
  54742c:	e3a02000 	mov	r2, #0	; 0x0
  547430:	e28d1004 	add	r1, sp, #4	; 0x4
  547434:	e79f3003 	ldr	r3, [pc, r3]
  547438:	e5933000 	ldr	r3, [r3]
  54743c:	e1a00003 	mov	r0, r3
  547440:	e5933000 	ldr	r3, [r3]
  547444:	e1a0e00f 	mov	lr, pc
  547448:	e593f010 	ldr	pc, [r3, #16]
  54744c:	e59d3004 	ldr	r3, [sp, #4]
  547450:	e59f1074 	ldr	r1, [pc, #116]	; 5474cc <_Z9CloseGamev+0xb8>
  547454:	e1a00003 	mov	r0, r3
  547458:	e08f1001 	add	r1, pc, r1
  54745c:	e5933000 	ldr	r3, [r3]
  547460:	e1a0e00f 	mov	lr, pc
  547464:	e593f018 	ldr	pc, [r3, #24]
  547468:	e59d3004 	ldr	r3, [sp, #4]
  54746c:	e1a01000 	mov	r1, r0
  547470:	e1a00003 	mov	r0, r3
  547474:	e5933000 	ldr	r3, [r3]
  547478:	e1a0e00f 	mov	lr, pc
  54747c:	e593f064 	ldr	pc, [r3, #100]
  547480:	e59d3004 	ldr	r3, [sp, #4]
  547484:	e59f2044 	ldr	r2, [pc, #68]	; 5474d0 <_Z9CloseGamev+0xbc>
  547488:	e593c000 	ldr	ip, [r3]
  54748c:	e08f2002 	add	r2, pc, r2
  547490:	e1a04000 	mov	r4, r0
  547494:	e1a01000 	mov	r1, r0
  547498:	e1a00003 	mov	r0, r3
  54749c:	e59f3030 	ldr	r3, [pc, #48]	; 5474d4 <_Z9CloseGamev+0xc0>
  5474a0:	e08f3003 	add	r3, pc, r3
  5474a4:	e1a0e00f 	mov	lr, pc
  5474a8:	e59cf1c4 	ldr	pc, [ip, #452]
  5474ac:	e1a01004 	mov	r1, r4
  5474b0:	e1a02000 	mov	r2, r0
  5474b4:	e59d0004 	ldr	r0, [sp, #4]
  5474b8:	ebf8a8da 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  5474bc:	e28dd008 	add	sp, sp, #8	; 0x8
  5474c0:	e8bd8010 	pop	{r4, pc}
  5474c4:	007ffa04 	.word	0x007ffa04
  5474c8:	0093fd6c 	.word	0x0093fd6c
  5474cc:	007ff898 	.word	0x007ff898
  5474d0:	007ff998 	.word	0x007ff998
  5474d4:	00748408 	.word	0x00748408
