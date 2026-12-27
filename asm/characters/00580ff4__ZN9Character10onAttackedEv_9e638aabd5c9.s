/* _ZN9Character10onAttackedEv
 * Character::onAttacked()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9342
 * Address: 0x00580ff4  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 9342
 * Status: analysis listing
 */

00580ff4 <_ZN9Character10onAttackedEv>:
  580ff4:	e59f205c 	ldr	r2, [pc, #92]	; 581058 <_ZN9Character10onAttackedEv+0x64>
  580ff8:	e3073abc 	movw	r3, #31420	; 0x7abc
  580ffc:	e92d4070 	push	{r4, r5, r6, lr}
  581000:	e79f2002 	ldr	r2, [pc, r2]
  581004:	e3403001 	movt	r3, #1	; 0x1
  581008:	e1a04000 	mov	r4, r0
  58100c:	e5922000 	ldr	r2, [r2]
  581010:	e7923003 	ldr	r3, [r2, r3]
  581014:	e593301c 	ldr	r3, [r3, #28]
  581018:	e1a00003 	mov	r0, r3
  58101c:	e5933000 	ldr	r3, [r3]
  581020:	e1a0e00f 	mov	lr, pc
  581024:	e593f010 	ldr	pc, [r3, #16]
  581028:	e59439f0 	ldr	r3, [r4, #2544]
  58102c:	e2833c27 	add	r3, r3, #9984	; 0x2700
  581030:	e2833010 	add	r3, r3, #16	; 0x10
  581034:	e1500003 	cmp	r0, r3
  581038:	e1a05000 	mov	r5, r0
  58103c:	38bd8070 	popcc	{r4, r5, r6, pc}
  581040:	e1a00004 	mov	r0, r4
  581044:	e3a0100b 	mov	r1, #11	; 0xb
  581048:	ebfffecb 	bl	580b7c <_ZN9Character5shoutEi>
  58104c:	e3500000 	cmp	r0, #0	; 0x0
  581050:	158459f0 	strne	r5, [r4, #2544]
  581054:	e8bd8070 	pop	{r4, r5, r6, pc}
  581058:	00908c84 	.word	0x00908c84
