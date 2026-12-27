/* _ZNK9Character12isAggressiveEv
 * Character::isAggressive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7323
 * Address: 0x0059328c  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 7323
 * Status: analysis listing
 */

0059328c <_ZNK9Character12isAggressiveEv>:
  59328c:	e92d00f0 	push	{r4, r5, r6, r7}
  593290:	e5d0366d 	ldrb	r3, [r0, #1645]
  593294:	e3530000 	cmp	r3, #0	; 0x0
  593298:	0a000002 	beq	5932a8 <_ZNK9Character12isAggressiveEv+0x1c>
  59329c:	e3a00001 	mov	r0, #1	; 0x1
  5932a0:	e8bd00f0 	pop	{r4, r5, r6, r7}
  5932a4:	e12fff1e 	bx	lr
  5932a8:	e5902050 	ldr	r2, [r0, #80]
  5932ac:	e59f3088 	ldr	r3, [pc, #136]	; 59333c <_ZNK9Character12isAggressiveEv+0xb0>
  5932b0:	e79f3003 	ldr	r3, [pc, r3]
  5932b4:	e1a01302 	lsl	r1, r2, #6
  5932b8:	e5933010 	ldr	r3, [r3, #16]
  5932bc:	e0412182 	sub	r2, r1, r2, lsl #3
  5932c0:	e0833002 	add	r3, r3, r2
  5932c4:	e5932028 	ldr	r2, [r3, #40]
  5932c8:	e5933024 	ldr	r3, [r3, #36]
  5932cc:	e1530002 	cmp	r3, r2
  5932d0:	0a000002 	beq	5932e0 <_ZNK9Character12isAggressiveEv+0x54>
  5932d4:	e5933000 	ldr	r3, [r3]
  5932d8:	e3530000 	cmp	r3, #0	; 0x0
  5932dc:	aaffffee 	bge	59329c <_ZNK9Character12isAggressiveEv+0x10>
  5932e0:	e30038b8 	movw	r3, #2232	; 0x8b8
  5932e4:	e3a04c01 	mov	r4, #256	; 0x100
  5932e8:	e3a05000 	mov	r5, #0	; 0x0
  5932ec:	e18060d3 	ldrd	r6, [r0, r3]
  5932f0:	e0062004 	and	r2, r6, r4
  5932f4:	e0073005 	and	r3, r7, r5
  5932f8:	e3520c01 	cmp	r2, #256	; 0x100
  5932fc:	0a000001 	beq	593308 <_ZNK9Character12isAggressiveEv+0x7c>
  593300:	e3a00000 	mov	r0, #0	; 0x0
  593304:	eaffffe5 	b	5932a0 <_ZNK9Character12isAggressiveEv+0x14>
  593308:	e3530000 	cmp	r3, #0	; 0x0
  59330c:	1afffffb 	bne	593300 <_ZNK9Character12isAggressiveEv+0x74>
  593310:	e5903708 	ldr	r3, [r0, #1800]
  593314:	e3530000 	cmp	r3, #0	; 0x0
  593318:	1afffff8 	bne	593300 <_ZNK9Character12isAggressiveEv+0x74>
  59331c:	e5903914 	ldr	r3, [r0, #2324]
  593320:	e3530000 	cmp	r3, #0	; 0x0
  593324:	0afffff5 	beq	593300 <_ZNK9Character12isAggressiveEv+0x74>
  593328:	e5900920 	ldr	r0, [r0, #2336]
  59332c:	e3500001 	cmp	r0, #1	; 0x1
  593330:	13a00000 	movne	r0, #0	; 0x0
  593334:	03a00001 	moveq	r0, #1	; 0x1
  593338:	eaffffd8 	b	5932a0 <_ZNK9Character12isAggressiveEv+0x14>
  59333c:	008f57f4 	.word	0x008f57f4
