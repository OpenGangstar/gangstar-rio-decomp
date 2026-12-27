/* _ZN9Character6hurdleEffN6glitch4core8vector3dIfEE
 * Character::hurdle(float, float, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25208
 * Address: 0x00580948  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 25208
 * Status: analysis listing
 */

00580948 <_ZN9Character6hurdleEffN6glitch4core8vector3dIfEE>:
  580948:	e92d4030 	push	{r4, r5, lr}
  58094c:	e3a05000 	mov	r5, #0	; 0x0
  580950:	e5c05900 	strb	r5, [r0, #2304]
  580954:	edd36a00 	flds	s13, [r3]
  580958:	ed937a01 	flds	s14, [r3, #4]
  58095c:	edd37a02 	flds	s15, [r3, #8]
  580960:	eef16a66 	fnegs	s13, s13
  580964:	e24dd014 	sub	sp, sp, #20	; 0x14
  580968:	e1a04000 	mov	r4, r0
  58096c:	e28d1004 	add	r1, sp, #4	; 0x4
  580970:	eeb17a47 	fnegs	s14, s14
  580974:	edcd6a01 	fsts	s13, [sp, #4]
  580978:	eef17a67 	fnegs	s15, s15
  58097c:	ed8d7a02 	fsts	s14, [sp, #8]
  580980:	edcd7a03 	fsts	s15, [sp, #12]
  580984:	ebffbf90 	bl	5707cc <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE>
  580988:	e3a03001 	mov	r3, #1	; 0x1
  58098c:	e5c4597e 	strb	r5, [r4, #2430]
  580990:	e5c43623 	strb	r3, [r4, #1571]
  580994:	e28dd014 	add	sp, sp, #20	; 0x14
  580998:	e8bd8030 	pop	{r4, r5, pc}
