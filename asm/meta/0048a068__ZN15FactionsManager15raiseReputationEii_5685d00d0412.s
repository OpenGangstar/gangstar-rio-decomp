/* _ZN15FactionsManager15raiseReputationEii
 * FactionsManager::raiseReputation(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28389
 * Address: 0x0048a068  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28389
 * Status: analysis listing
 */

0048a068 <_ZN15FactionsManager15raiseReputationEii>:
  48a068:	e1510002 	cmp	r1, r2
  48a06c:	e59f3048 	ldr	r3, [pc, #72]	; 48a0bc <_ZN15FactionsManager15raiseReputationEii+0x54>
  48a070:	e92d0030 	push	{r4, r5}
  48a074:	e08f3003 	add	r3, pc, r3
  48a078:	0a00000d 	beq	48a0b4 <_ZN15FactionsManager15raiseReputationEii+0x4c>
  48a07c:	e59f503c 	ldr	r5, [pc, #60]	; 48a0c0 <_ZN15FactionsManager15raiseReputationEii+0x58>
  48a080:	e0614181 	rsb	r4, r1, r1, lsl #3
  48a084:	e0844002 	add	r4, r4, r2
  48a088:	e0622182 	rsb	r2, r2, r2, lsl #3
  48a08c:	e0821001 	add	r1, r2, r1
  48a090:	e793c005 	ldr	ip, [r3, r5]
  48a094:	e7933005 	ldr	r3, [r3, r5]
  48a098:	e79c0104 	ldr	r0, [ip, r4, lsl #2]
  48a09c:	e2800064 	add	r0, r0, #100	; 0x64
  48a0a0:	e78c0104 	str	r0, [ip, r4, lsl #2]
  48a0a4:	e3500064 	cmp	r0, #100	; 0x64
  48a0a8:	c3a00064 	movgt	r0, #100	; 0x64
  48a0ac:	c78c0104 	strgt	r0, [ip, r4, lsl #2]
  48a0b0:	e7830101 	str	r0, [r3, r1, lsl #2]
  48a0b4:	e8bd0030 	pop	{r4, r5}
  48a0b8:	e12fff1e 	bx	lr
  48a0bc:	009fb430 	.word	0x009fb430
  48a0c0:	00001428 	.word	0x00001428
