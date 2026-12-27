/* _ZN9Character13setCoverStateEb
 * Character::setCoverState(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29590
 * Address: 0x0059371c  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29590
 * Status: analysis listing
 */

0059371c <_ZN9Character13setCoverStateEb>:
  59371c:	e3510000 	cmp	r1, #0	; 0x0
  593720:	e92d4070 	push	{r4, r5, r6, lr}
  593724:	e1a04000 	mov	r4, r0
  593728:	0a00000d 	beq	593764 <_ZN9Character13setCoverStateEb+0x48>
  59372c:	e3a03001 	mov	r3, #1	; 0x1
  593730:	e58036b8 	str	r3, [r0, #1720]
  593734:	e5903000 	ldr	r3, [r0]
  593738:	e1a0e00f 	mov	lr, pc
  59373c:	e593f08c 	ldr	pc, [r3, #140]
  593740:	e3500000 	cmp	r0, #0	; 0x0
  593744:	08bd8070 	popeq	{r4, r5, r6, pc}
  593748:	e5943000 	ldr	r3, [r4]
  59374c:	e1a00004 	mov	r0, r4
  593750:	e3065666 	movw	r5, #26214	; 0x6666
  593754:	e1a0e00f 	mov	lr, pc
  593758:	e593f08c 	ldr	pc, [r3, #140]
  59375c:	e3435f66 	movt	r5, #16230	; 0x3f66
  593760:	ea00000b 	b	593794 <_ZN9Character13setCoverStateEb+0x78>
  593764:	e58016b8 	str	r1, [r0, #1720]
  593768:	e5903000 	ldr	r3, [r0]
  59376c:	e1a0e00f 	mov	lr, pc
  593770:	e593f08c 	ldr	pc, [r3, #140]
  593774:	e3500000 	cmp	r0, #0	; 0x0
  593778:	08bd8070 	popeq	{r4, r5, r6, pc}
  59377c:	e5943000 	ldr	r3, [r4]
  593780:	e1a00004 	mov	r0, r4
  593784:	e1a0e00f 	mov	lr, pc
  593788:	e593f08c 	ldr	pc, [r3, #140]
  59378c:	e30c5ccd 	movw	r5, #52429	; 0xcccd
  593790:	e3435fec 	movt	r5, #16364	; 0x3fec
  593794:	e5903078 	ldr	r3, [r0, #120]
  593798:	e1a01005 	mov	r1, r5
  59379c:	e5930024 	ldr	r0, [r3, #36]
  5937a0:	eb0f518d 	bl	967ddc <_ZN13b2CircleShape7SetZMaxEf>
  5937a4:	e1a00004 	mov	r0, r4
  5937a8:	e5943000 	ldr	r3, [r4]
  5937ac:	e1a0e00f 	mov	lr, pc
  5937b0:	e593f08c 	ldr	pc, [r3, #140]
  5937b4:	e58050ac 	str	r5, [r0, #172]
  5937b8:	e8bd8070 	pop	{r4, r5, r6, pc}
