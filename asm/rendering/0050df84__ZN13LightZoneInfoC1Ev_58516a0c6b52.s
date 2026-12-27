/* _ZN13LightZoneInfoC1Ev
 * LightZoneInfo::LightZoneInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17418
 * Address: 0x0050df84  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17418
 * Status: analysis listing
 */

0050df84 <_ZN13LightZoneInfoC1Ev>:
  50df84:	e59f1034 	ldr	r1, [pc, #52]	; 50dfc0 <_ZN13LightZoneInfoC1Ev+0x3c>
  50df88:	e3a02000 	mov	r2, #0	; 0x0
  50df8c:	e59fc030 	ldr	ip, [pc, #48]	; 50dfc4 <_ZN13LightZoneInfoC1Ev+0x40>
  50df90:	e08f1001 	add	r1, pc, r1
  50df94:	e5802020 	str	r2, [r0, #32]
  50df98:	e5c02008 	strb	r2, [r0, #8]
  50df9c:	e791c00c 	ldr	ip, [r1, ip]
  50dfa0:	e580200c 	str	r2, [r0, #12]
  50dfa4:	e28cc00c 	add	ip, ip, #12	; 0xc
  50dfa8:	e5802010 	str	r2, [r0, #16]
  50dfac:	e580c004 	str	ip, [r0, #4]
  50dfb0:	e5802014 	str	r2, [r0, #20]
  50dfb4:	e5802018 	str	r2, [r0, #24]
  50dfb8:	e580201c 	str	r2, [r0, #28]
  50dfbc:	e12fff1e 	bx	lr
  50dfc0:	00977514 	.word	0x00977514
  50dfc4:	000041b8 	.word	0x000041b8
