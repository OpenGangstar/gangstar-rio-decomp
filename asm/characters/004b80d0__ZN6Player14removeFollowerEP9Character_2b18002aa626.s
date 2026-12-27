/* _ZN6Player14removeFollowerEP9Character
 * Player::removeFollower(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8856
 * Address: 0x004b80d0  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 8856
 * Status: analysis listing
 */

004b80d0 <_ZN6Player14removeFollowerEP9Character>:
  4b80d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b80d4:	e2805ec9 	add	r5, r0, #3216	; 0xc90
  4b80d8:	e1a06000 	mov	r6, r0
  4b80dc:	e1a04001 	mov	r4, r1
  4b80e0:	e2807d33 	add	r7, r0, #3264	; 0xcc0
  4b80e4:	e285500c 	add	r5, r5, #12	; 0xc
  4b80e8:	e8150005 	ldmda	r5, {r0, r2}
  4b80ec:	e060c002 	rsb	ip, r0, r2
  4b80f0:	e1b0c14c 	asrs	ip, ip, #2
  4b80f4:	0a00000a 	beq	4b8124 <_ZN6Player14removeFollowerEP9Character+0x54>
  4b80f8:	e5903000 	ldr	r3, [r0]
  4b80fc:	e1530004 	cmp	r3, r4
  4b8100:	13a03000 	movne	r3, #0	; 0x0
  4b8104:	1a000003 	bne	4b8118 <_ZN6Player14removeFollowerEP9Character+0x48>
  4b8108:	ea000009 	b	4b8134 <_ZN6Player14removeFollowerEP9Character+0x64>
  4b810c:	e5b01004 	ldr	r1, [r0, #4]!
  4b8110:	e1510004 	cmp	r1, r4
  4b8114:	0a000006 	beq	4b8134 <_ZN6Player14removeFollowerEP9Character+0x64>
  4b8118:	e2833001 	add	r3, r3, #1	; 0x1
  4b811c:	e153000c 	cmp	r3, ip
  4b8120:	1afffff9 	bne	4b810c <_ZN6Player14removeFollowerEP9Character+0x3c>
  4b8124:	e285500c 	add	r5, r5, #12	; 0xc
  4b8128:	e1550007 	cmp	r5, r7
  4b812c:	1affffed 	bne	4b80e8 <_ZN6Player14removeFollowerEP9Character+0x18>
  4b8130:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b8134:	e2801004 	add	r1, r0, #4	; 0x4
  4b8138:	e1520001 	cmp	r2, r1
  4b813c:	0a000003 	beq	4b8150 <_ZN6Player14removeFollowerEP9Character+0x80>
  4b8140:	e0612002 	rsb	r2, r1, r2
  4b8144:	e3c22003 	bic	r2, r2, #3	; 0x3
  4b8148:	ebfae138 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4b814c:	e5951000 	ldr	r1, [r5]
  4b8150:	e2411004 	sub	r1, r1, #4	; 0x4
  4b8154:	e5851000 	str	r1, [r5]
  4b8158:	e285500c 	add	r5, r5, #12	; 0xc
  4b815c:	e5963ccc 	ldr	r3, [r6, #3276]
  4b8160:	e1550007 	cmp	r5, r7
  4b8164:	e2433001 	sub	r3, r3, #1	; 0x1
  4b8168:	e5863ccc 	str	r3, [r6, #3276]
  4b816c:	1affffdd 	bne	4b80e8 <_ZN6Player14removeFollowerEP9Character+0x18>
  4b8170:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
