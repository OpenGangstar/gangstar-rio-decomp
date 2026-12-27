/* _ZN4Moto22LoadPhysicsTweakParamsEv
 * Moto::LoadPhysicsTweakParams()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27328
 * Address: 0x004f156c  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 27328
 * Status: analysis listing
 */

004f156c <_ZN4Moto22LoadPhysicsTweakParamsEv>:
  4f156c:	e59f30f4 	ldr	r3, [pc, #244]	; 4f1668 <_ZN4Moto22LoadPhysicsTweakParamsEv+0xfc>
  4f1570:	e3a01000 	mov	r1, #0	; 0x0
  4f1574:	e59f20f0 	ldr	r2, [pc, #240]	; 4f166c <_ZN4Moto22LoadPhysicsTweakParamsEv+0x100>
  4f1578:	e08f3003 	add	r3, pc, r3
  4f157c:	e92d0030 	push	{r4, r5}
  4f1580:	e7932002 	ldr	r2, [r3, r2]
  4f1584:	e2805e47 	add	r5, r0, #1136	; 0x470
  4f1588:	e5c21000 	strb	r1, [r2]
  4f158c:	edd57a00 	flds	s15, [r5]
  4f1590:	e59f20d8 	ldr	r2, [pc, #216]	; 4f1670 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x104>
  4f1594:	e2805e47 	add	r5, r0, #1136	; 0x470
  4f1598:	e2855008 	add	r5, r5, #8	; 0x8
  4f159c:	e7934002 	ldr	r4, [r3, r2]
  4f15a0:	edc47a00 	fsts	s15, [r4]
  4f15a4:	e59f20c8 	ldr	r2, [pc, #200]	; 4f1674 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x108>
  4f15a8:	e2804e47 	add	r4, r0, #1136	; 0x470
  4f15ac:	e2844004 	add	r4, r4, #4	; 0x4
  4f15b0:	edd47a00 	flds	s15, [r4]
  4f15b4:	e793c002 	ldr	ip, [r3, r2]
  4f15b8:	edcc7a00 	fsts	s15, [ip]
  4f15bc:	e59f20b4 	ldr	r2, [pc, #180]	; 4f1678 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x10c>
  4f15c0:	e280ce47 	add	ip, r0, #1136	; 0x470
  4f15c4:	edd57a00 	flds	s15, [r5]
  4f15c8:	e28cc00c 	add	ip, ip, #12	; 0xc
  4f15cc:	e7931002 	ldr	r1, [r3, r2]
  4f15d0:	edc17a00 	fsts	s15, [r1]
  4f15d4:	e59f20a0 	ldr	r2, [pc, #160]	; 4f167c <_ZN4Moto22LoadPhysicsTweakParamsEv+0x110>
  4f15d8:	eddc7a00 	flds	s15, [ip]
  4f15dc:	e59fc09c 	ldr	ip, [pc, #156]	; 4f1680 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x114>
  4f15e0:	e7932002 	ldr	r2, [r3, r2]
  4f15e4:	edc27a00 	fsts	s15, [r2]
  4f15e8:	edd07abc 	flds	s15, [r0, #752]
  4f15ec:	eef87a67 	fuitos	s15, s15
  4f15f0:	e59f208c 	ldr	r2, [pc, #140]	; 4f1684 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x118>
  4f15f4:	e793400c 	ldr	r4, [r3, ip]
  4f15f8:	e7931002 	ldr	r1, [r3, r2]
  4f15fc:	e59f2084 	ldr	r2, [pc, #132]	; 4f1688 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x11c>
  4f1600:	edc17a00 	fsts	s15, [r1]
  4f1604:	e59f1080 	ldr	r1, [pc, #128]	; 4f168c <_ZN4Moto22LoadPhysicsTweakParamsEv+0x120>
  4f1608:	edd07abd 	flds	s15, [r0, #756]
  4f160c:	e7932002 	ldr	r2, [r3, r2]
  4f1610:	edc27a00 	fsts	s15, [r2]
  4f1614:	e59f2074 	ldr	r2, [pc, #116]	; 4f1690 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x124>
  4f1618:	e793c001 	ldr	ip, [r3, r1]
  4f161c:	edd07abe 	flds	s15, [r0, #760]
  4f1620:	e59f106c 	ldr	r1, [pc, #108]	; 4f1694 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x128>
  4f1624:	edc47a00 	fsts	s15, [r4]
  4f1628:	e7932002 	ldr	r2, [r3, r2]
  4f162c:	edd07ac0 	flds	s15, [r0, #768]
  4f1630:	edcc7a00 	fsts	s15, [ip]
  4f1634:	edd07ac2 	flds	s15, [r0, #776]
  4f1638:	e7931001 	ldr	r1, [r3, r1]
  4f163c:	edc17a00 	fsts	s15, [r1]
  4f1640:	edd07ac3 	flds	s15, [r0, #780]
  4f1644:	edc27a00 	fsts	s15, [r2]
  4f1648:	eef77a02 	fconsts	s15, #114
  4f164c:	ed907abb 	flds	s14, [r0, #748]
  4f1650:	e59f2040 	ldr	r2, [pc, #64]	; 4f1698 <_ZN4Moto22LoadPhysicsTweakParamsEv+0x12c>
  4f1654:	e7933002 	ldr	r3, [r3, r2]
  4f1658:	eec77a27 	fdivs	s15, s14, s15
  4f165c:	edc37a00 	fsts	s15, [r3]
  4f1660:	e8bd0030 	pop	{r4, r5}
  4f1664:	e12fff1e 	bx	lr
  4f1668:	00993f2c 	.word	0x00993f2c
  4f166c:	000010b0 	.word	0x000010b0
  4f1670:	000029cc 	.word	0x000029cc
  4f1674:	000037c4 	.word	0x000037c4
  4f1678:	0000307c 	.word	0x0000307c
  4f167c:	00002b78 	.word	0x00002b78
  4f1680:	00003948 	.word	0x00003948
  4f1684:	0000410c 	.word	0x0000410c
  4f1688:	00002ebc 	.word	0x00002ebc
  4f168c:	00002f14 	.word	0x00002f14
  4f1690:	00002974 	.word	0x00002974
  4f1694:	00004930 	.word	0x00004930
  4f1698:	0000311c 	.word	0x0000311c
