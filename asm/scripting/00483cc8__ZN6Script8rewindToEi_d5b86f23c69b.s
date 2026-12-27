/* _ZN6Script8rewindToEi
 * Script::rewindTo(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35665
 * Address: 0x00483cc8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 35665
 * Status: analysis listing
 */

00483cc8 <_ZN6Script8rewindToEi>:
  483cc8:	e92d4070 	push	{r4, r5, r6, lr}
  483ccc:	e990000c 	ldmib	r0, {r2, r3}
  483cd0:	e1a04000 	mov	r4, r0
  483cd4:	e1a05001 	mov	r5, r1
  483cd8:	e1530002 	cmp	r3, r2
  483cdc:	08bd8070 	popeq	{r4, r5, r6, pc}
  483ce0:	e3530000 	cmp	r3, #0	; 0x0
  483ce4:	b8bd8070 	poplt	{r4, r5, r6, pc}
  483ce8:	e5942014 	ldr	r2, [r4, #20]
  483cec:	e7922103 	ldr	r2, [r2, r3, lsl #2]
  483cf0:	e2520000 	subs	r0, r2, #0	; 0x0
  483cf4:	0a00000c 	beq	483d2c <_ZN6Script8rewindToEi+0x64>
  483cf8:	e5923000 	ldr	r3, [r2]
  483cfc:	e1a0e00f 	mov	lr, pc
  483d00:	e593f020 	ldr	pc, [r3, #32]
  483d04:	e1500005 	cmp	r0, r5
  483d08:	08bd8070 	popeq	{r4, r5, r6, pc}
  483d0c:	e5942008 	ldr	r2, [r4, #8]
  483d10:	e5943014 	ldr	r3, [r4, #20]
  483d14:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  483d18:	e1a00003 	mov	r0, r3
  483d1c:	e5933000 	ldr	r3, [r3]
  483d20:	e1a0e00f 	mov	lr, pc
  483d24:	e593f014 	ldr	pc, [r3, #20]
  483d28:	e5943008 	ldr	r3, [r4, #8]
  483d2c:	e2433001 	sub	r3, r3, #1	; 0x1
  483d30:	e5843008 	str	r3, [r4, #8]
  483d34:	e3530000 	cmp	r3, #0	; 0x0
  483d38:	aaffffea 	bge	483ce8 <_ZN6Script8rewindToEi+0x20>
  483d3c:	e8bd8070 	pop	{r4, r5, r6, pc}
