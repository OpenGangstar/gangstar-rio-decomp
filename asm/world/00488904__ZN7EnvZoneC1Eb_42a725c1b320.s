/* _ZN7EnvZoneC1Eb
 * EnvZone::EnvZone(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7310
 * Address: 0x00488904  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 7310
 * Status: analysis listing
 */

00488904 <_ZN7EnvZoneC1Eb>:
  488904:	e92d4010 	push	{r4, lr}
  488908:	e1a04000 	mov	r4, r0
  48890c:	eb00ff9e 	bl	4c878c <_ZN14TransformationC2Eb>
  488910:	eddf7a2a 	flds	s15, [pc, #168]
  488914:	edc47a24 	fsts	s15, [r4, #144]
  488918:	edc47a22 	fsts	s15, [r4, #136]
  48891c:	edc47a23 	fsts	s15, [r4, #140]
  488920:	eef77a00 	fconsts	s15, #112
  488924:	e59f209c 	ldr	r2, [pc, #156]	; 4889c8 <_ZN7EnvZoneC1Eb+0xc4>
  488928:	e59f109c 	ldr	r1, [pc, #156]	; 4889cc <_ZN7EnvZoneC1Eb+0xc8>
  48892c:	e3a03000 	mov	r3, #0	; 0x0
  488930:	e59f0098 	ldr	r0, [pc, #152]	; 4889d0 <_ZN7EnvZoneC1Eb+0xcc>
  488934:	e08f2002 	add	r2, pc, r2
  488938:	e59fc094 	ldr	ip, [pc, #148]	; 4889d4 <_ZN7EnvZoneC1Eb+0xd0>
  48893c:	e7921001 	ldr	r1, [r2, r1]
  488940:	e7920000 	ldr	r0, [r2, r0]
  488944:	e792c00c 	ldr	ip, [r2, ip]
  488948:	e281ef45 	add	lr, r1, #276	; 0x114
  48894c:	e280000c 	add	r0, r0, #12	; 0xc
  488950:	e58430e4 	str	r3, [r4, #228]
  488954:	e28cc008 	add	ip, ip, #8	; 0x8
  488958:	e584e004 	str	lr, [r4, #4]
  48895c:	e58400e0 	str	r0, [r4, #224]
  488960:	e2811008 	add	r1, r1, #8	; 0x8
  488964:	e584c0b8 	str	ip, [r4, #184]
  488968:	edc47a3b 	fsts	s15, [r4, #236]
  48896c:	e58400ac 	str	r0, [r4, #172]
  488970:	eddf7a13 	flds	s15, [pc, #76]
  488974:	e58400b0 	str	r0, [r4, #176]
  488978:	edc47a27 	fsts	s15, [r4, #156]
  48897c:	edc47a25 	fsts	s15, [r4, #148]
  488980:	edc47a26 	fsts	s15, [r4, #152]
  488984:	e58400b4 	str	r0, [r4, #180]
  488988:	e3e00000 	mvn	r0, #0	; 0x0
  48898c:	e5841000 	str	r1, [r4]
  488990:	e3e01000 	mvn	r1, #0	; 0x0
  488994:	e58430c8 	str	r3, [r4, #200]
  488998:	e1c40cf0 	strd	r0, [r4, #192]
  48899c:	e58430cc 	str	r3, [r4, #204]
  4889a0:	e58430d0 	str	r3, [r4, #208]
  4889a4:	e58430d4 	str	r3, [r4, #212]
  4889a8:	e58430d8 	str	r3, [r4, #216]
  4889ac:	eb0001dd 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4889b0:	e1a01004 	mov	r1, r4
  4889b4:	eb000410 	bl	4899fc <_ZN10EnvZoneMgr3AddEP7EnvZone>
  4889b8:	e1a00004 	mov	r0, r4
  4889bc:	e8bd8010 	pop	{r4, pc}
  4889c0:	7f7fffff 	.word	0x7f7fffff
  4889c4:	ff7fffff 	.word	0xff7fffff
  4889c8:	009fcb70 	.word	0x009fcb70
  4889cc:	00001b94 	.word	0x00001b94
  4889d0:	000041b8 	.word	0x000041b8
  4889d4:	00002e28 	.word	0x00002e28
