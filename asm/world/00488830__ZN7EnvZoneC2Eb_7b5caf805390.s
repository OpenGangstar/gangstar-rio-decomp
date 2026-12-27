/* _ZN7EnvZoneC2Eb
 * EnvZone::EnvZone(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3836
 * Address: 0x00488830  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 3836
 * Status: analysis listing
 */

00488830 <_ZN7EnvZoneC2Eb>:
  488830:	e92d4010 	push	{r4, lr}
  488834:	e1a04000 	mov	r4, r0
  488838:	eb00ffd3 	bl	4c878c <_ZN14TransformationC2Eb>
  48883c:	eddf7a2a 	flds	s15, [pc, #168]
  488840:	edc47a24 	fsts	s15, [r4, #144]
  488844:	edc47a22 	fsts	s15, [r4, #136]
  488848:	edc47a23 	fsts	s15, [r4, #140]
  48884c:	eef77a00 	fconsts	s15, #112
  488850:	e59f209c 	ldr	r2, [pc, #156]	; 4888f4 <_ZN7EnvZoneC2Eb+0xc4>
  488854:	e59f109c 	ldr	r1, [pc, #156]	; 4888f8 <_ZN7EnvZoneC2Eb+0xc8>
  488858:	e3a03000 	mov	r3, #0	; 0x0
  48885c:	e59f0098 	ldr	r0, [pc, #152]	; 4888fc <_ZN7EnvZoneC2Eb+0xcc>
  488860:	e08f2002 	add	r2, pc, r2
  488864:	e59fc094 	ldr	ip, [pc, #148]	; 488900 <_ZN7EnvZoneC2Eb+0xd0>
  488868:	e7921001 	ldr	r1, [r2, r1]
  48886c:	e7920000 	ldr	r0, [r2, r0]
  488870:	e792c00c 	ldr	ip, [r2, ip]
  488874:	e281ef45 	add	lr, r1, #276	; 0x114
  488878:	e280000c 	add	r0, r0, #12	; 0xc
  48887c:	e58430e4 	str	r3, [r4, #228]
  488880:	e28cc008 	add	ip, ip, #8	; 0x8
  488884:	e584e004 	str	lr, [r4, #4]
  488888:	e58400e0 	str	r0, [r4, #224]
  48888c:	e2811008 	add	r1, r1, #8	; 0x8
  488890:	e584c0b8 	str	ip, [r4, #184]
  488894:	edc47a3b 	fsts	s15, [r4, #236]
  488898:	e58400ac 	str	r0, [r4, #172]
  48889c:	eddf7a13 	flds	s15, [pc, #76]
  4888a0:	e58400b0 	str	r0, [r4, #176]
  4888a4:	edc47a27 	fsts	s15, [r4, #156]
  4888a8:	edc47a25 	fsts	s15, [r4, #148]
  4888ac:	edc47a26 	fsts	s15, [r4, #152]
  4888b0:	e58400b4 	str	r0, [r4, #180]
  4888b4:	e3e00000 	mvn	r0, #0	; 0x0
  4888b8:	e5841000 	str	r1, [r4]
  4888bc:	e3e01000 	mvn	r1, #0	; 0x0
  4888c0:	e58430c8 	str	r3, [r4, #200]
  4888c4:	e1c40cf0 	strd	r0, [r4, #192]
  4888c8:	e58430cc 	str	r3, [r4, #204]
  4888cc:	e58430d0 	str	r3, [r4, #208]
  4888d0:	e58430d4 	str	r3, [r4, #212]
  4888d4:	e58430d8 	str	r3, [r4, #216]
  4888d8:	eb000212 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4888dc:	e1a01004 	mov	r1, r4
  4888e0:	eb000445 	bl	4899fc <_ZN10EnvZoneMgr3AddEP7EnvZone>
  4888e4:	e1a00004 	mov	r0, r4
  4888e8:	e8bd8010 	pop	{r4, pc}
  4888ec:	7f7fffff 	.word	0x7f7fffff
  4888f0:	ff7fffff 	.word	0xff7fffff
  4888f4:	009fcc44 	.word	0x009fcc44
  4888f8:	00001b94 	.word	0x00001b94
  4888fc:	000041b8 	.word	0x000041b8
  488900:	00002e28 	.word	0x00002e28
