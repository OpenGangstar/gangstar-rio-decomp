/* _ZN7Android12notifyTrophyEi
 * Android::notifyTrophy(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13228
 * Address: 0x00546720  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Android
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13228
 * Status: analysis listing
 */

00546720 <_ZN7Android12notifyTrophyEi>:
  546720:	e59f30ec 	ldr	r3, [pc, #236]	; 546814 <_ZN7Android12notifyTrophyEi+0xf4>
  546724:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  546728:	e79f4003 	ldr	r4, [pc, r3]
  54672c:	e59f70e4 	ldr	r7, [pc, #228]	; 546818 <_ZN7Android12notifyTrophyEi+0xf8>
  546730:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  546734:	e5943000 	ldr	r3, [r4]
  546738:	e1a06000 	mov	r6, r0
  54673c:	e08f7007 	add	r7, pc, r7
  546740:	e28d5004 	add	r5, sp, #4	; 0x4
  546744:	e1a00007 	mov	r0, r7
  546748:	e58d3044 	str	r3, [sp, #68]
  54674c:	eb0ef9ed 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546750:	e59f30c4 	ldr	r3, [pc, #196]	; 54681c <_ZN7Android12notifyTrophyEi+0xfc>
  546754:	e1a0100d 	mov	r1, sp
  546758:	e3a02000 	mov	r2, #0	; 0x0
  54675c:	e79f3003 	ldr	r3, [pc, r3]
  546760:	e5933000 	ldr	r3, [r3]
  546764:	e1a00003 	mov	r0, r3
  546768:	e5933000 	ldr	r3, [r3]
  54676c:	e1a0e00f 	mov	lr, pc
  546770:	e593f010 	ldr	pc, [r3, #16]
  546774:	e59f10a4 	ldr	r1, [pc, #164]	; 546820 <_ZN7Android12notifyTrophyEi+0x100>
  546778:	e59f20a4 	ldr	r2, [pc, #164]	; 546824 <_ZN7Android12notifyTrophyEi+0x104>
  54677c:	e1a00005 	mov	r0, r5
  546780:	e08f1001 	add	r1, pc, r1
  546784:	e08f2002 	add	r2, pc, r2
  546788:	ebf8aa9f 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  54678c:	e59d3000 	ldr	r3, [sp]
  546790:	e1a01005 	mov	r1, r5
  546794:	e1a00003 	mov	r0, r3
  546798:	e5933000 	ldr	r3, [r3]
  54679c:	e1a0e00f 	mov	lr, pc
  5467a0:	e593f018 	ldr	pc, [r3, #24]
  5467a4:	e59d3000 	ldr	r3, [sp]
  5467a8:	e1a01000 	mov	r1, r0
  5467ac:	e1a00003 	mov	r0, r3
  5467b0:	e5933000 	ldr	r3, [r3]
  5467b4:	e1a0e00f 	mov	lr, pc
  5467b8:	e593f064 	ldr	pc, [r3, #100]
  5467bc:	e59dc000 	ldr	ip, [sp]
  5467c0:	e59f3060 	ldr	r3, [pc, #96]	; 546828 <_ZN7Android12notifyTrophyEi+0x108>
  5467c4:	e1a02007 	mov	r2, r7
  5467c8:	e08f3003 	add	r3, pc, r3
  5467cc:	e1a01000 	mov	r1, r0
  5467d0:	e1a05000 	mov	r5, r0
  5467d4:	e1a0000c 	mov	r0, ip
  5467d8:	e59cc000 	ldr	ip, [ip]
  5467dc:	e1a0e00f 	mov	lr, pc
  5467e0:	e59cf1c4 	ldr	pc, [ip, #452]
  5467e4:	e1a03006 	mov	r3, r6
  5467e8:	e1a01005 	mov	r1, r5
  5467ec:	e1a02000 	mov	r2, r0
  5467f0:	e59d0000 	ldr	r0, [sp]
  5467f4:	ebf8ac0b 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  5467f8:	e59d2044 	ldr	r2, [sp, #68]
  5467fc:	e5943000 	ldr	r3, [r4]
  546800:	e1520003 	cmp	r2, r3
  546804:	1a000001 	bne	546810 <_ZN7Android12notifyTrophyEi+0xf0>
  546808:	e28dd04c 	add	sp, sp, #76	; 0x4c
  54680c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  546810:	ebf8a885 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  546814:	00942db4 	.word	0x00942db4
  546818:	007492f8 	.word	0x007492f8
  54681c:	00940a44 	.word	0x00940a44
  546820:	008003d4 	.word	0x008003d4
  546824:	007e3134 	.word	0x007e3134
  546828:	00749264 	.word	0x00749264
