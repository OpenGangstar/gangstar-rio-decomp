/* _ZN6WeaponC1Eb
 * Weapon::Weapon(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18885
 * Address: 0x0044554c  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18885
 * Status: analysis listing
 */

0044554c <_ZN6WeaponC1Eb>:
  44554c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  445550:	e59f50f0 	ldr	r5, [pc, #240]	; 445648 <_ZN6WeaponC1Eb+0xfc>
  445554:	e1a04000 	mov	r4, r0
  445558:	ebfe14a3 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  44555c:	e59f10e8 	ldr	r1, [pc, #232]	; 44564c <_ZN6WeaponC1Eb+0x100>
  445560:	e08f5005 	add	r5, pc, r5
  445564:	e59f20e4 	ldr	r2, [pc, #228]	; 445650 <_ZN6WeaponC1Eb+0x104>
  445568:	e3a03000 	mov	r3, #0	; 0x0
  44556c:	e59fc0e0 	ldr	ip, [pc, #224]	; 445654 <_ZN6WeaponC1Eb+0x108>
  445570:	eddf7a33 	flds	s15, [pc, #204]
  445574:	e7951001 	ldr	r1, [r5, r1]
  445578:	edc47a2a 	fsts	s15, [r4, #168]
  44557c:	e7952002 	ldr	r2, [r5, r2]
  445580:	e3e06000 	mvn	r6, #0	; 0x0
  445584:	e795c00c 	ldr	ip, [r5, ip]
  445588:	e2815f46 	add	r5, r1, #280	; 0x118
  44558c:	e2811008 	add	r1, r1, #8	; 0x8
  445590:	e5841000 	str	r1, [r4]
  445594:	e3e01000 	mvn	r1, #0	; 0x0
  445598:	e58410f0 	str	r1, [r4, #240]
  44559c:	e3a01f4a 	mov	r1, #296	; 0x128
  4455a0:	e282200c 	add	r2, r2, #12	; 0xc
  4455a4:	e5845004 	str	r5, [r4, #4]
  4455a8:	e28cc008 	add	ip, ip, #8	; 0x8
  4455ac:	e5842148 	str	r2, [r4, #328]
  4455b0:	e3e07000 	mvn	r7, #0	; 0x0
  4455b4:	e584c120 	str	ip, [r4, #288]
  4455b8:	e1a00004 	mov	r0, r4
  4455bc:	e5843090 	str	r3, [r4, #144]
  4455c0:	e5c430bc 	strb	r3, [r4, #188]
  4455c4:	e18460f1 	strd	r6, [r4, r1]
  4455c8:	e3a01001 	mov	r1, #1	; 0x1
  4455cc:	e58430dc 	str	r3, [r4, #220]
  4455d0:	e5c41158 	strb	r1, [r4, #344]
  4455d4:	e58430e8 	str	r3, [r4, #232]
  4455d8:	e58430f4 	str	r3, [r4, #244]
  4455dc:	e58430f8 	str	r3, [r4, #248]
  4455e0:	e58430fc 	str	r3, [r4, #252]
  4455e4:	e5843100 	str	r3, [r4, #256]
  4455e8:	e5842108 	str	r2, [r4, #264]
  4455ec:	e584210c 	str	r2, [r4, #268]
  4455f0:	e5842110 	str	r2, [r4, #272]
  4455f4:	e5842114 	str	r2, [r4, #276]
  4455f8:	e5842118 	str	r2, [r4, #280]
  4455fc:	e584211c 	str	r2, [r4, #284]
  445600:	e5843130 	str	r3, [r4, #304]
  445604:	e5843134 	str	r3, [r4, #308]
  445608:	e5843138 	str	r3, [r4, #312]
  44560c:	e584313c 	str	r3, [r4, #316]
  445610:	e5843140 	str	r3, [r4, #320]
  445614:	e5c43159 	strb	r3, [r4, #345]
  445618:	e5843160 	str	r3, [r4, #352]
  44561c:	e5843168 	str	r3, [r4, #360]
  445620:	e584316c 	str	r3, [r4, #364]
  445624:	e5c43188 	strb	r3, [r4, #392]
  445628:	e5843170 	str	r3, [r4, #368]
  44562c:	e5843174 	str	r3, [r4, #372]
  445630:	e5843178 	str	r3, [r4, #376]
  445634:	e584317c 	str	r3, [r4, #380]
  445638:	e5843180 	str	r3, [r4, #384]
  44563c:	e5843184 	str	r3, [r4, #388]
  445640:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  445644:	00000000 	.word	0x00000000
  445648:	00a3ff44 	.word	0x00a3ff44
  44564c:	0000451c 	.word	0x0000451c
  445650:	000041b8 	.word	0x000041b8
  445654:	00002e28 	.word	0x00002e28
