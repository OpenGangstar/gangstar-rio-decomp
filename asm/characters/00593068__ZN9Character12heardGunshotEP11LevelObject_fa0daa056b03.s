/* _ZN9Character12heardGunshotEP11LevelObject
 * Character::heardGunshot(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34050
 * Address: 0x00593068  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 34050
 * Status: analysis listing
 */

00593068 <_ZN9Character12heardGunshotEP11LevelObject>:
  593068:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  59306c:	e590204c 	ldr	r2, [r0, #76]
  593070:	e3a04002 	mov	r4, #2	; 0x2
  593074:	e3a05000 	mov	r5, #0	; 0x0
  593078:	e1a03000 	mov	r3, r0
  59307c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  593080:	e1c261d8 	ldrd	r6, [r2, #24]
  593084:	e0060004 	and	r0, r6, r4
  593088:	e0071005 	and	r1, r7, r5
  59308c:	e1900001 	orrs	r0, r0, r1
  593090:	0a00001d 	beq	59310c <_ZN9Character12heardGunshotEP11LevelObject+0xa4>
  593094:	e1a01003 	mov	r1, r3
  593098:	e28d000c 	add	r0, sp, #12	; 0xc
  59309c:	e5933000 	ldr	r3, [r3]
  5930a0:	e1a0e00f 	mov	lr, pc
  5930a4:	e593f06c 	ldr	pc, [r3, #108]
  5930a8:	e59f3068 	ldr	r3, [pc, #104]	; 593118 <_ZN9Character12heardGunshotEP11LevelObject+0xb0>
  5930ac:	e1a0000d 	mov	r0, sp
  5930b0:	e79f3003 	ldr	r3, [pc, r3]
  5930b4:	e5933000 	ldr	r3, [r3]
  5930b8:	e1a01003 	mov	r1, r3
  5930bc:	e5933000 	ldr	r3, [r3]
  5930c0:	e1a0e00f 	mov	lr, pc
  5930c4:	e593f06c 	ldr	pc, [r3, #108]
  5930c8:	ed9d7a04 	flds	s14, [sp, #16]
  5930cc:	eddd7a01 	flds	s15, [sp, #4]
  5930d0:	ee777a67 	fsubs	s15, s14, s15
  5930d4:	eddd6a03 	flds	s13, [sp, #12]
  5930d8:	ed9d7a00 	flds	s14, [sp]
  5930dc:	ee677aa7 	fmuls	s15, s15, s15
  5930e0:	ee367ac7 	fsubs	s14, s13, s14
  5930e4:	eddd6a05 	flds	s13, [sp, #20]
  5930e8:	ee477a07 	fmacs	s15, s14, s14
  5930ec:	ed9d7a02 	flds	s14, [sp, #8]
  5930f0:	ee367ac7 	fsubs	s14, s13, s14
  5930f4:	ee477a07 	fmacs	s15, s14, s14
  5930f8:	ed9f7a05 	flds	s14, [pc, #20]
  5930fc:	eef47ac7 	fcmpes	s15, s14
  593100:	eef1fa10 	fmstat
  593104:	83a00000 	movhi	r0, #0	; 0x0
  593108:	93a00001 	movls	r0, #1	; 0x1
  59310c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  593110:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  593114:	4b095440 	.word	0x4b095440
  593118:	008f56bc 	.word	0x008f56bc
