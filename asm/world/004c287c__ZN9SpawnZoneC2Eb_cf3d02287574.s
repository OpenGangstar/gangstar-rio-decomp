/* _ZN9SpawnZoneC2Eb
 * SpawnZone::SpawnZone(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14559
 * Address: 0x004c287c  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14559
 * Status: analysis listing
 */

004c287c <_ZN9SpawnZoneC2Eb>:
  4c287c:	e92d4070 	push	{r4, r5, r6, lr}
  4c2880:	e1a02001 	mov	r2, r1
  4c2884:	e59f50ac 	ldr	r5, [pc, #172]	; 4c2938 <_ZN9SpawnZoneC2Eb+0xbc>
  4c2888:	e3a01001 	mov	r1, #1	; 0x1
  4c288c:	e1a04000 	mov	r4, r0
  4c2890:	ebfff98d 	bl	4c0ecc <_ZN10SpawnPointC2Ebb>
  4c2894:	e59f20a0 	ldr	r2, [pc, #160]	; 4c293c <_ZN9SpawnZoneC2Eb+0xc0>
  4c2898:	e08f5005 	add	r5, pc, r5
  4c289c:	e59f109c 	ldr	r1, [pc, #156]	; 4c2940 <_ZN9SpawnZoneC2Eb+0xc4>
  4c28a0:	e3a03000 	mov	r3, #0	; 0x0
  4c28a4:	e59f0098 	ldr	r0, [pc, #152]	; 4c2944 <_ZN9SpawnZoneC2Eb+0xc8>
  4c28a8:	eddf7a1f 	flds	s15, [pc, #124]
  4c28ac:	e7952002 	ldr	r2, [r5, r2]
  4c28b0:	edc47a28 	fsts	s15, [r4, #160]
  4c28b4:	e7951001 	ldr	r1, [r5, r1]
  4c28b8:	edc47a26 	fsts	s15, [r4, #152]
  4c28bc:	e282ce12 	add	ip, r2, #288	; 0x120
  4c28c0:	e58430c8 	str	r3, [r4, #200]
  4c28c4:	e7950000 	ldr	r0, [r5, r0]
  4c28c8:	edc47a27 	fsts	s15, [r4, #156]
  4c28cc:	e58430b0 	str	r3, [r4, #176]
  4c28d0:	eddf7a16 	flds	s15, [pc, #88]
  4c28d4:	e58430b4 	str	r3, [r4, #180]
  4c28d8:	edc47a2b 	fsts	s15, [r4, #172]
  4c28dc:	edc47a29 	fsts	s15, [r4, #164]
  4c28e0:	edc47a2a 	fsts	s15, [r4, #168]
  4c28e4:	e58430b8 	str	r3, [r4, #184]
  4c28e8:	eddf7a11 	flds	s15, [pc, #68]
  4c28ec:	e58430c0 	str	r3, [r4, #192]
  4c28f0:	e2822008 	add	r2, r2, #8	; 0x8
  4c28f4:	e58430c4 	str	r3, [r4, #196]
  4c28f8:	e281100c 	add	r1, r1, #12	; 0xc
  4c28fc:	e3a03001 	mov	r3, #1	; 0x1
  4c2900:	e58410bc 	str	r1, [r4, #188]
  4c2904:	e584c004 	str	ip, [r4, #4]
  4c2908:	edc47a38 	fsts	s15, [r4, #224]
  4c290c:	edc47a36 	fsts	s15, [r4, #216]
  4c2910:	edc47a37 	fsts	s15, [r4, #220]
  4c2914:	e5842000 	str	r2, [r4]
  4c2918:	e1a01004 	mov	r1, r4
  4c291c:	e5c430e4 	strb	r3, [r4, #228]
  4c2920:	ebffe881 	bl	4bcb2c <_ZN8SpawnMgr3AddEP9SpawnZone>
  4c2924:	e1a00004 	mov	r0, r4
  4c2928:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c292c:	7f7fffff 	.word	0x7f7fffff
  4c2930:	ff7fffff 	.word	0xff7fffff
  4c2934:	00000000 	.word	0x00000000
  4c2938:	009c2c0c 	.word	0x009c2c0c
  4c293c:	000049c4 	.word	0x000049c4
  4c2940:	000041b8 	.word	0x000041b8
  4c2944:	000029f4 	.word	0x000029f4
