/* _ZN9Character9setScaredEP11LevelObject
 * Character::setScared(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19041
 * Address: 0x0059311c  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19041
 * Status: analysis listing
 */

0059311c <_ZN9Character9setScaredEP11LevelObject>:
  59311c:	e92d40d0 	push	{r4, r6, r7, lr}
  593120:	e590304c 	ldr	r3, [r0, #76]
  593124:	e3a01000 	mov	r1, #0	; 0x0
  593128:	e1a04000 	mov	r4, r0
  59312c:	e3a00002 	mov	r0, #2	; 0x2
  593130:	e1c361d8 	ldrd	r6, [r3, #24]
  593134:	e0062000 	and	r2, r6, r0
  593138:	e0073001 	and	r3, r7, r1
  59313c:	e1921003 	orrs	r1, r2, r3
  593140:	08bd80d0 	popeq	{r4, r6, r7, pc}
  593144:	e5942050 	ldr	r2, [r4, #80]
  593148:	e59f3058 	ldr	r3, [pc, #88]	; 5931a8 <_ZN9Character9setScaredEP11LevelObject+0x8c>
  59314c:	e79f3003 	ldr	r3, [pc, r3]
  593150:	e1a01302 	lsl	r1, r2, #6
  593154:	e5933010 	ldr	r3, [r3, #16]
  593158:	e0412182 	sub	r2, r1, r2, lsl #3
  59315c:	e0833002 	add	r3, r3, r2
  593160:	e5932028 	ldr	r2, [r3, #40]
  593164:	e5933024 	ldr	r3, [r3, #36]
  593168:	e1530002 	cmp	r3, r2
  59316c:	0a000007 	beq	593190 <_ZN9Character9setScaredEP11LevelObject+0x74>
  593170:	e5933000 	ldr	r3, [r3]
  593174:	e3530000 	cmp	r3, #0	; 0x0
  593178:	ba000004 	blt	593190 <_ZN9Character9setScaredEP11LevelObject+0x74>
  59317c:	e59f3028 	ldr	r3, [pc, #40]	; 5931ac <_ZN9Character9setScaredEP11LevelObject+0x90>
  593180:	e79f3003 	ldr	r3, [pc, r3]
  593184:	e5930000 	ldr	r0, [r3]
  593188:	e8bd40d0 	pop	{r4, r6, r7, lr}
  59318c:	eaff5edc 	b	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  593190:	e1a00004 	mov	r0, r4
  593194:	eb00003c 	bl	59328c <_ZNK9Character12isAggressiveEv>
  593198:	e3500000 	cmp	r0, #0	; 0x0
  59319c:	03a03001 	moveq	r3, #1	; 0x1
  5931a0:	05c4361e 	strbeq	r3, [r4, #1566]
  5931a4:	e8bd80d0 	pop	{r4, r6, r7, pc}
  5931a8:	008f5958 	.word	0x008f5958
  5931ac:	008f55ec 	.word	0x008f55ec
