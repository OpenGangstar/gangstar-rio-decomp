/* _ZN9SpawnZoneC1Eb
 * SpawnZone::SpawnZone(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11210
 * Address: 0x004c2948  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11210
 * Status: analysis listing
 */

004c2948 <_ZN9SpawnZoneC1Eb>:
  4c2948:	e92d4070 	push	{r4, r5, r6, lr}
  4c294c:	e1a02001 	mov	r2, r1
  4c2950:	e59f50ac 	ldr	r5, [pc, #172]	; 4c2a04 <_ZN9SpawnZoneC1Eb+0xbc>
  4c2954:	e3a01001 	mov	r1, #1	; 0x1
  4c2958:	e1a04000 	mov	r4, r0
  4c295c:	ebfff95a 	bl	4c0ecc <_ZN10SpawnPointC2Ebb>
  4c2960:	e59f20a0 	ldr	r2, [pc, #160]	; 4c2a08 <_ZN9SpawnZoneC1Eb+0xc0>
  4c2964:	e08f5005 	add	r5, pc, r5
  4c2968:	e59f109c 	ldr	r1, [pc, #156]	; 4c2a0c <_ZN9SpawnZoneC1Eb+0xc4>
  4c296c:	e3a03000 	mov	r3, #0	; 0x0
  4c2970:	e59f0098 	ldr	r0, [pc, #152]	; 4c2a10 <_ZN9SpawnZoneC1Eb+0xc8>
  4c2974:	eddf7a1f 	flds	s15, [pc, #124]
  4c2978:	e7952002 	ldr	r2, [r5, r2]
  4c297c:	edc47a28 	fsts	s15, [r4, #160]
  4c2980:	e7951001 	ldr	r1, [r5, r1]
  4c2984:	edc47a26 	fsts	s15, [r4, #152]
  4c2988:	e282ce12 	add	ip, r2, #288	; 0x120
  4c298c:	e58430c8 	str	r3, [r4, #200]
  4c2990:	e7950000 	ldr	r0, [r5, r0]
  4c2994:	edc47a27 	fsts	s15, [r4, #156]
  4c2998:	e58430b0 	str	r3, [r4, #176]
  4c299c:	eddf7a16 	flds	s15, [pc, #88]
  4c29a0:	e58430b4 	str	r3, [r4, #180]
  4c29a4:	edc47a2b 	fsts	s15, [r4, #172]
  4c29a8:	edc47a29 	fsts	s15, [r4, #164]
  4c29ac:	edc47a2a 	fsts	s15, [r4, #168]
  4c29b0:	e58430b8 	str	r3, [r4, #184]
  4c29b4:	eddf7a11 	flds	s15, [pc, #68]
  4c29b8:	e58430c0 	str	r3, [r4, #192]
  4c29bc:	e2822008 	add	r2, r2, #8	; 0x8
  4c29c0:	e58430c4 	str	r3, [r4, #196]
  4c29c4:	e281100c 	add	r1, r1, #12	; 0xc
  4c29c8:	e3a03001 	mov	r3, #1	; 0x1
  4c29cc:	e58410bc 	str	r1, [r4, #188]
  4c29d0:	e584c004 	str	ip, [r4, #4]
  4c29d4:	edc47a38 	fsts	s15, [r4, #224]
  4c29d8:	edc47a36 	fsts	s15, [r4, #216]
  4c29dc:	edc47a37 	fsts	s15, [r4, #220]
  4c29e0:	e5842000 	str	r2, [r4]
  4c29e4:	e1a01004 	mov	r1, r4
  4c29e8:	e5c430e4 	strb	r3, [r4, #228]
  4c29ec:	ebffe84e 	bl	4bcb2c <_ZN8SpawnMgr3AddEP9SpawnZone>
  4c29f0:	e1a00004 	mov	r0, r4
  4c29f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c29f8:	7f7fffff 	.word	0x7f7fffff
  4c29fc:	ff7fffff 	.word	0xff7fffff
  4c2a00:	00000000 	.word	0x00000000
  4c2a04:	009c2b40 	.word	0x009c2b40
  4c2a08:	000049c4 	.word	0x000049c4
  4c2a0c:	000041b8 	.word	0x000041b8
  4c2a10:	000029f4 	.word	0x000029f4
