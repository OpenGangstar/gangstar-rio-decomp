/* _ZN17GSSideMissionMenuC1Ev
 * GSSideMissionMenu::GSSideMissionMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24745
 * Address: 0x003c3cd8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24745
 * Status: analysis listing
 */

003c3cd8 <_ZN17GSSideMissionMenuC1Ev>:
  3c3cd8:	e59f3020 	ldr	r3, [pc, #32]	; 3c3d00 <_ZN17GSSideMissionMenuC1Ev+0x28>
  3c3cdc:	e3a0c000 	mov	ip, #0	; 0x0
  3c3ce0:	e59f101c 	ldr	r1, [pc, #28]	; 3c3d04 <_ZN17GSSideMissionMenuC1Ev+0x2c>
  3c3ce4:	e08f3003 	add	r3, pc, r3
  3c3ce8:	e580c008 	str	ip, [r0, #8]
  3c3cec:	e580c004 	str	ip, [r0, #4]
  3c3cf0:	e7931001 	ldr	r1, [r3, r1]
  3c3cf4:	e2811008 	add	r1, r1, #8	; 0x8
  3c3cf8:	e5801000 	str	r1, [r0]
  3c3cfc:	e12fff1e 	bx	lr
  3c3d00:	00ac17c0 	.word	0x00ac17c0
  3c3d04:	000031cc 	.word	0x000031cc
