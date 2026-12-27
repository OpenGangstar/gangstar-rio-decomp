/* _ZN17GSSideMissionMenuC2Ev
 * GSSideMissionMenu::GSSideMissionMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12964
 * Address: 0x003c3ca8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12964
 * Status: analysis listing
 */

003c3ca8 <_ZN17GSSideMissionMenuC2Ev>:
  3c3ca8:	e59f3020 	ldr	r3, [pc, #32]	; 3c3cd0 <_ZN17GSSideMissionMenuC2Ev+0x28>
  3c3cac:	e3a0c000 	mov	ip, #0	; 0x0
  3c3cb0:	e59f101c 	ldr	r1, [pc, #28]	; 3c3cd4 <_ZN17GSSideMissionMenuC2Ev+0x2c>
  3c3cb4:	e08f3003 	add	r3, pc, r3
  3c3cb8:	e580c008 	str	ip, [r0, #8]
  3c3cbc:	e580c004 	str	ip, [r0, #4]
  3c3cc0:	e7931001 	ldr	r1, [r3, r1]
  3c3cc4:	e2811008 	add	r1, r1, #8	; 0x8
  3c3cc8:	e5801000 	str	r1, [r0]
  3c3ccc:	e12fff1e 	bx	lr
  3c3cd0:	00ac17f0 	.word	0x00ac17f0
  3c3cd4:	000031cc 	.word	0x000031cc
