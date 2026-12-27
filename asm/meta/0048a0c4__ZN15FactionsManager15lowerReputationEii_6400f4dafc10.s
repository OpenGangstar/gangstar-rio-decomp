/* _ZN15FactionsManager15lowerReputationEii
 * FactionsManager::lowerReputation(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8941
 * Address: 0x0048a0c4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8941
 * Status: analysis listing
 */

0048a0c4 <_ZN15FactionsManager15lowerReputationEii>:
  48a0c4:	e1510002 	cmp	r1, r2
  48a0c8:	e59f3048 	ldr	r3, [pc, #72]	; 48a118 <_ZN15FactionsManager15lowerReputationEii+0x54>
  48a0cc:	e92d0030 	push	{r4, r5}
  48a0d0:	e08f3003 	add	r3, pc, r3
  48a0d4:	0a00000d 	beq	48a110 <_ZN15FactionsManager15lowerReputationEii+0x4c>
  48a0d8:	e59f503c 	ldr	r5, [pc, #60]	; 48a11c <_ZN15FactionsManager15lowerReputationEii+0x58>
  48a0dc:	e0614181 	rsb	r4, r1, r1, lsl #3
  48a0e0:	e0844002 	add	r4, r4, r2
  48a0e4:	e0622182 	rsb	r2, r2, r2, lsl #3
  48a0e8:	e0821001 	add	r1, r2, r1
  48a0ec:	e793c005 	ldr	ip, [r3, r5]
  48a0f0:	e7933005 	ldr	r3, [r3, r5]
  48a0f4:	e79c0104 	ldr	r0, [ip, r4, lsl #2]
  48a0f8:	e2400064 	sub	r0, r0, #100	; 0x64
  48a0fc:	e78c0104 	str	r0, [ip, r4, lsl #2]
  48a100:	e3700064 	cmn	r0, #100	; 0x64
  48a104:	b3e00063 	mvnlt	r0, #99	; 0x63
  48a108:	b78c0104 	strlt	r0, [ip, r4, lsl #2]
  48a10c:	e7830101 	str	r0, [r3, r1, lsl #2]
  48a110:	e8bd0030 	pop	{r4, r5}
  48a114:	e12fff1e 	bx	lr
  48a118:	009fb3d4 	.word	0x009fb3d4
  48a11c:	00001428 	.word	0x00001428
