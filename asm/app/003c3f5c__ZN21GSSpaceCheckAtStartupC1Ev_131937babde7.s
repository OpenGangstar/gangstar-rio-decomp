/* _ZN21GSSpaceCheckAtStartupC1Ev
 * GSSpaceCheckAtStartup::GSSpaceCheckAtStartup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 646
 * Address: 0x003c3f5c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSpaceCheckAtStartup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 646
 * Status: analysis listing
 */

003c3f5c <_ZN21GSSpaceCheckAtStartupC1Ev>:
  3c3f5c:	e59f3030 	ldr	r3, [pc, #48]	; 3c3f94 <_ZN21GSSpaceCheckAtStartupC1Ev+0x38>
  3c3f60:	e3a0c000 	mov	ip, #0	; 0x0
  3c3f64:	e59f102c 	ldr	r1, [pc, #44]	; 3c3f98 <_ZN21GSSpaceCheckAtStartupC1Ev+0x3c>
  3c3f68:	e08f3003 	add	r3, pc, r3
  3c3f6c:	e5c0c010 	strb	ip, [r0, #16]
  3c3f70:	e92d0030 	push	{r4, r5}
  3c3f74:	e7931001 	ldr	r1, [r3, r1]
  3c3f78:	e3a04000 	mov	r4, #0	; 0x0
  3c3f7c:	e3a05000 	mov	r5, #0	; 0x0
  3c3f80:	e2811008 	add	r1, r1, #8	; 0x8
  3c3f84:	e1c040f8 	strd	r4, [r0, #8]
  3c3f88:	e5801000 	str	r1, [r0]
  3c3f8c:	e8bd0030 	pop	{r4, r5}
  3c3f90:	e12fff1e 	bx	lr
  3c3f94:	00ac153c 	.word	0x00ac153c
  3c3f98:	00000f08 	.word	0x00000f08
