/* _ZN7ASprite9_erasePtrEv
 * ASprite::_erasePtr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7278
 * Address: 0x005eb164  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 7278
 * Status: analysis listing
 */

005eb164 <_ZN7ASprite9_erasePtrEv>:
  5eb164:	e92d4010 	push	{r4, lr}
  5eb168:	e5d0300c 	ldrb	r3, [r0, #12]
  5eb16c:	e1a04000 	mov	r4, r0
  5eb170:	e3530000 	cmp	r3, #0	; 0x0
  5eb174:	0a000006 	beq	5eb194 <_ZN7ASprite9_erasePtrEv+0x30>
  5eb178:	e5900004 	ldr	r0, [r0, #4]
  5eb17c:	e3500000 	cmp	r0, #0	; 0x0
  5eb180:	0a000000 	beq	5eb188 <_ZN7ASprite9_erasePtrEv+0x24>
  5eb184:	ebf68538 	bl	38c66c <_ZdaPv>
  5eb188:	e3a03000 	mov	r3, #0	; 0x0
  5eb18c:	e5c4300c 	strb	r3, [r4, #12]
  5eb190:	e5843004 	str	r3, [r4, #4]
  5eb194:	e3a03000 	mov	r3, #0	; 0x0
  5eb198:	e5843004 	str	r3, [r4, #4]
  5eb19c:	e8bd8010 	pop	{r4, pc}
