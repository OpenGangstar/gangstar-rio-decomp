/* _ZN6WeaponC2Eb
 * Weapon::Weapon(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7985
 * Address: 0x00445440  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7985
 * Status: analysis listing
 */

00445440 <_ZN6WeaponC2Eb>:
  445440:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  445444:	e59f50f0 	ldr	r5, [pc, #240]	; 44553c <_ZN6WeaponC2Eb+0xfc>
  445448:	e1a04000 	mov	r4, r0
  44544c:	ebfe14e6 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  445450:	e59f10e8 	ldr	r1, [pc, #232]	; 445540 <_ZN6WeaponC2Eb+0x100>
  445454:	e08f5005 	add	r5, pc, r5
  445458:	e59f20e4 	ldr	r2, [pc, #228]	; 445544 <_ZN6WeaponC2Eb+0x104>
  44545c:	e3a03000 	mov	r3, #0	; 0x0
  445460:	e59fc0e0 	ldr	ip, [pc, #224]	; 445548 <_ZN6WeaponC2Eb+0x108>
  445464:	eddf7a33 	flds	s15, [pc, #204]
  445468:	e7951001 	ldr	r1, [r5, r1]
  44546c:	edc47a2a 	fsts	s15, [r4, #168]
  445470:	e7952002 	ldr	r2, [r5, r2]
  445474:	e3e06000 	mvn	r6, #0	; 0x0
  445478:	e795c00c 	ldr	ip, [r5, ip]
  44547c:	e2815f46 	add	r5, r1, #280	; 0x118
  445480:	e2811008 	add	r1, r1, #8	; 0x8
  445484:	e5841000 	str	r1, [r4]
  445488:	e3e01000 	mvn	r1, #0	; 0x0
  44548c:	e58410f0 	str	r1, [r4, #240]
  445490:	e3a01f4a 	mov	r1, #296	; 0x128
  445494:	e282200c 	add	r2, r2, #12	; 0xc
  445498:	e5845004 	str	r5, [r4, #4]
  44549c:	e28cc008 	add	ip, ip, #8	; 0x8
  4454a0:	e5842148 	str	r2, [r4, #328]
  4454a4:	e3e07000 	mvn	r7, #0	; 0x0
  4454a8:	e584c120 	str	ip, [r4, #288]
  4454ac:	e1a00004 	mov	r0, r4
  4454b0:	e5843090 	str	r3, [r4, #144]
  4454b4:	e5c430bc 	strb	r3, [r4, #188]
  4454b8:	e18460f1 	strd	r6, [r4, r1]
  4454bc:	e3a01001 	mov	r1, #1	; 0x1
  4454c0:	e58430dc 	str	r3, [r4, #220]
  4454c4:	e5c41158 	strb	r1, [r4, #344]
  4454c8:	e58430e8 	str	r3, [r4, #232]
  4454cc:	e58430f4 	str	r3, [r4, #244]
  4454d0:	e58430f8 	str	r3, [r4, #248]
  4454d4:	e58430fc 	str	r3, [r4, #252]
  4454d8:	e5843100 	str	r3, [r4, #256]
  4454dc:	e5842108 	str	r2, [r4, #264]
  4454e0:	e584210c 	str	r2, [r4, #268]
  4454e4:	e5842110 	str	r2, [r4, #272]
  4454e8:	e5842114 	str	r2, [r4, #276]
  4454ec:	e5842118 	str	r2, [r4, #280]
  4454f0:	e584211c 	str	r2, [r4, #284]
  4454f4:	e5843130 	str	r3, [r4, #304]
  4454f8:	e5843134 	str	r3, [r4, #308]
  4454fc:	e5843138 	str	r3, [r4, #312]
  445500:	e584313c 	str	r3, [r4, #316]
  445504:	e5843140 	str	r3, [r4, #320]
  445508:	e5c43159 	strb	r3, [r4, #345]
  44550c:	e5843160 	str	r3, [r4, #352]
  445510:	e5843168 	str	r3, [r4, #360]
  445514:	e584316c 	str	r3, [r4, #364]
  445518:	e5c43188 	strb	r3, [r4, #392]
  44551c:	e5843170 	str	r3, [r4, #368]
  445520:	e5843174 	str	r3, [r4, #372]
  445524:	e5843178 	str	r3, [r4, #376]
  445528:	e584317c 	str	r3, [r4, #380]
  44552c:	e5843180 	str	r3, [r4, #384]
  445530:	e5843184 	str	r3, [r4, #388]
  445534:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  445538:	00000000 	.word	0x00000000
  44553c:	00a40050 	.word	0x00a40050
  445540:	0000451c 	.word	0x0000451c
  445544:	000041b8 	.word	0x000041b8
  445548:	00002e28 	.word	0x00002e28
