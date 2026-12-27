/* _ZN4Cash8setColorEi
 * Cash::setColor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19309
 * Address: 0x004295a8  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19309
 * Status: analysis listing
 */

004295a8 <_ZN4Cash8setColorEi>:
  4295a8:	e3510001 	cmp	r1, #1	; 0x1
  4295ac:	0a00001d 	beq	429628 <_ZN4Cash8setColorEi+0x80>
  4295b0:	e3510002 	cmp	r1, #2	; 0x2
  4295b4:	0a00000e 	beq	4295f4 <_ZN4Cash8setColorEi+0x4c>
  4295b8:	e3510000 	cmp	r1, #0	; 0x0
  4295bc:	112fff1e 	bxne	lr
  4295c0:	e3a03041 	mov	r3, #65	; 0x41
  4295c4:	e5803030 	str	r3, [r0, #48]
  4295c8:	e3a03040 	mov	r3, #64	; 0x40
  4295cc:	e580306c 	str	r3, [r0, #108]
  4295d0:	e3a0303f 	mov	r3, #63	; 0x3f
  4295d4:	e580307c 	str	r3, [r0, #124]
  4295d8:	e3a0304b 	mov	r3, #75	; 0x4b
  4295dc:	e5803070 	str	r3, [r0, #112]
  4295e0:	e3a0304c 	mov	r3, #76	; 0x4c
  4295e4:	e5803074 	str	r3, [r0, #116]
  4295e8:	e3e03000 	mvn	r3, #0	; 0x0
  4295ec:	e5803078 	str	r3, [r0, #120]
  4295f0:	e12fff1e 	bx	lr
  4295f4:	e3a0305e 	mov	r3, #94	; 0x5e
  4295f8:	e5803030 	str	r3, [r0, #48]
  4295fc:	e3a0305d 	mov	r3, #93	; 0x5d
  429600:	e580306c 	str	r3, [r0, #108]
  429604:	e3a0305c 	mov	r3, #92	; 0x5c
  429608:	e580307c 	str	r3, [r0, #124]
  42960c:	e3a03068 	mov	r3, #104	; 0x68
  429610:	e5803070 	str	r3, [r0, #112]
  429614:	e3a03069 	mov	r3, #105	; 0x69
  429618:	e5803074 	str	r3, [r0, #116]
  42961c:	e3a0306a 	mov	r3, #106	; 0x6a
  429620:	e5803078 	str	r3, [r0, #120]
  429624:	e12fff1e 	bx	lr
  429628:	e3a0304f 	mov	r3, #79	; 0x4f
  42962c:	e5803030 	str	r3, [r0, #48]
  429630:	e3a0304e 	mov	r3, #78	; 0x4e
  429634:	e580306c 	str	r3, [r0, #108]
  429638:	e3a0304d 	mov	r3, #77	; 0x4d
  42963c:	e580307c 	str	r3, [r0, #124]
  429640:	e3a03059 	mov	r3, #89	; 0x59
  429644:	e5803070 	str	r3, [r0, #112]
  429648:	e3a0305a 	mov	r3, #90	; 0x5a
  42964c:	e5803074 	str	r3, [r0, #116]
  429650:	e3a0305b 	mov	r3, #91	; 0x5b
  429654:	e5803078 	str	r3, [r0, #120]
  429658:	e12fff1e 	bx	lr
