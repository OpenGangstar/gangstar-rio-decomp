/* _ZN6Player13onObjectAimedEP11LevelObject
 * Player::onObjectAimed(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4396
 * Address: 0x004b190c  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 4396
 * Status: analysis listing
 */

004b190c <_ZN6Player13onObjectAimedEP11LevelObject>:
  4b190c:	e59f3138 	ldr	r3, [pc, #312]	; 4b1a4c <_ZN6Player13onObjectAimedEP11LevelObject+0x140>
  4b1910:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b1914:	e79f6003 	ldr	r6, [pc, r3]
  4b1918:	e1a05000 	mov	r5, r0
  4b191c:	e1a04001 	mov	r4, r1
  4b1920:	e5967000 	ldr	r7, [r6]
  4b1924:	e3570000 	cmp	r7, #0	; 0x0
  4b1928:	0a000034 	beq	4b1a00 <_ZN6Player13onObjectAimedEP11LevelObject+0xf4>
  4b192c:	e1a00007 	mov	r0, r7
  4b1930:	e1a01004 	mov	r1, r4
  4b1934:	ebfe80a8 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4b1938:	e3500000 	cmp	r0, #0	; 0x0
  4b193c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b1940:	e594304c 	ldr	r3, [r4, #76]
  4b1944:	e3a00002 	mov	r0, #2	; 0x2
  4b1948:	e3a01000 	mov	r1, #0	; 0x0
  4b194c:	e1c381d8 	ldrd	r8, [r3, #24]
  4b1950:	e0086000 	and	r6, r8, r0
  4b1954:	e0097001 	and	r7, r9, r1
  4b1958:	e1966007 	orrs	r6, r6, r7
  4b195c:	1a000015 	bne	4b19b8 <_ZN6Player13onObjectAimedEP11LevelObject+0xac>
  4b1960:	e5d33020 	ldrb	r3, [r3, #32]
  4b1964:	e3530000 	cmp	r3, #0	; 0x0
  4b1968:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b196c:	e59437d0 	ldr	r3, [r4, #2000]
  4b1970:	e3530000 	cmp	r3, #0	; 0x0
  4b1974:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b1978:	e1a01006 	mov	r1, r6
  4b197c:	e1a00004 	mov	r0, r4
  4b1980:	eb05b918 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  4b1984:	e1a01006 	mov	r1, r6
  4b1988:	e2866001 	add	r6, r6, #1	; 0x1
  4b198c:	e3500000 	cmp	r0, #0	; 0x0
  4b1990:	e1a00004 	mov	r0, r4
  4b1994:	0a000003 	beq	4b19a8 <_ZN6Player13onObjectAimedEP11LevelObject+0x9c>
  4b1998:	eb05b912 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  4b199c:	e1a01000 	mov	r1, r0
  4b19a0:	e1a00005 	mov	r0, r5
  4b19a4:	ebffffd8 	bl	4b190c <_ZN6Player13onObjectAimedEP11LevelObject>
  4b19a8:	e59437d0 	ldr	r3, [r4, #2000]
  4b19ac:	e1560003 	cmp	r6, r3
  4b19b0:	bafffff0 	blt	4b1978 <_ZN6Player13onObjectAimedEP11LevelObject+0x6c>
  4b19b4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b19b8:	e5942050 	ldr	r2, [r4, #80]
  4b19bc:	e59f308c 	ldr	r3, [pc, #140]	; 4b1a50 <_ZN6Player13onObjectAimedEP11LevelObject+0x144>
  4b19c0:	e79f3003 	ldr	r3, [pc, r3]
  4b19c4:	e1a01302 	lsl	r1, r2, #6
  4b19c8:	e5933010 	ldr	r3, [r3, #16]
  4b19cc:	e0412182 	sub	r2, r1, r2, lsl #3
  4b19d0:	e0833002 	add	r3, r3, r2
  4b19d4:	e5932028 	ldr	r2, [r3, #40]
  4b19d8:	e5933024 	ldr	r3, [r3, #36]
  4b19dc:	e1530002 	cmp	r3, r2
  4b19e0:	0a000015 	beq	4b1a3c <_ZN6Player13onObjectAimedEP11LevelObject+0x130>
  4b19e4:	e5933000 	ldr	r3, [r3]
  4b19e8:	e3530000 	cmp	r3, #0	; 0x0
  4b19ec:	ba000012 	blt	4b1a3c <_ZN6Player13onObjectAimedEP11LevelObject+0x130>
  4b19f0:	ebfb7d5b 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b19f4:	e3a01001 	mov	r1, #1	; 0x1
  4b19f8:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b19fc:	eafe7f5b 	b	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1a00:	e59f104c 	ldr	r1, [pc, #76]	; 4b1a54 <_ZN6Player13onObjectAimedEP11LevelObject+0x148>
  4b1a04:	e3a02085 	mov	r2, #133	; 0x85
  4b1a08:	e3a03001 	mov	r3, #1	; 0x1
  4b1a0c:	e3a00080 	mov	r0, #128	; 0x80
  4b1a10:	e08f1001 	add	r1, pc, r1
  4b1a14:	ebfb6a24 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b1a18:	e1a07000 	mov	r7, r0
  4b1a1c:	ebfe7d1b 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4b1a20:	e5867000 	str	r7, [r6]
  4b1a24:	e1a00007 	mov	r0, r7
  4b1a28:	e1a01004 	mov	r1, r4
  4b1a2c:	ebfe806a 	bl	451bdc <_ZNK18WantedLevelManager10isAffectedERK11LevelObject>
  4b1a30:	e3500000 	cmp	r0, #0	; 0x0
  4b1a34:	1affffc1 	bne	4b1940 <_ZN6Player13onObjectAimedEP11LevelObject+0x34>
  4b1a38:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b1a3c:	ebfb7d48 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4b1a40:	e3a01000 	mov	r1, #0	; 0x0
  4b1a44:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b1a48:	eafe7f48 	b	451770 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  4b1a4c:	009d67e4 	.word	0x009d67e4
  4b1a50:	009d70e4 	.word	0x009d70e4
  4b1a54:	00878554 	.word	0x00878554
