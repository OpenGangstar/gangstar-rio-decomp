/* _ZN21GSSpaceCheckAtStartupC2Ev
 * GSSpaceCheckAtStartup::GSSpaceCheckAtStartup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26240
 * Address: 0x003c3f1c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSpaceCheckAtStartup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26240
 * Status: analysis listing
 */

003c3f1c <_ZN21GSSpaceCheckAtStartupC2Ev>:
  3c3f1c:	e59f3030 	ldr	r3, [pc, #48]	; 3c3f54 <_ZN21GSSpaceCheckAtStartupC2Ev+0x38>
  3c3f20:	e3a0c000 	mov	ip, #0	; 0x0
  3c3f24:	e59f102c 	ldr	r1, [pc, #44]	; 3c3f58 <_ZN21GSSpaceCheckAtStartupC2Ev+0x3c>
  3c3f28:	e08f3003 	add	r3, pc, r3
  3c3f2c:	e5c0c010 	strb	ip, [r0, #16]
  3c3f30:	e92d0030 	push	{r4, r5}
  3c3f34:	e7931001 	ldr	r1, [r3, r1]
  3c3f38:	e3a04000 	mov	r4, #0	; 0x0
  3c3f3c:	e3a05000 	mov	r5, #0	; 0x0
  3c3f40:	e2811008 	add	r1, r1, #8	; 0x8
  3c3f44:	e1c040f8 	strd	r4, [r0, #8]
  3c3f48:	e5801000 	str	r1, [r0]
  3c3f4c:	e8bd0030 	pop	{r4, r5}
  3c3f50:	e12fff1e 	bx	lr
  3c3f54:	00ac157c 	.word	0x00ac157c
  3c3f58:	00000f08 	.word	0x00000f08
