/* _ZN13LightZoneInfoC2Ev
 * LightZoneInfo::LightZoneInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34072
 * Address: 0x0050df40  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34072
 * Status: analysis listing
 */

0050df40 <_ZN13LightZoneInfoC2Ev>:
  50df40:	e59f1034 	ldr	r1, [pc, #52]	; 50df7c <_ZN13LightZoneInfoC2Ev+0x3c>
  50df44:	e3a02000 	mov	r2, #0	; 0x0
  50df48:	e59fc030 	ldr	ip, [pc, #48]	; 50df80 <_ZN13LightZoneInfoC2Ev+0x40>
  50df4c:	e08f1001 	add	r1, pc, r1
  50df50:	e5802020 	str	r2, [r0, #32]
  50df54:	e5c02008 	strb	r2, [r0, #8]
  50df58:	e791c00c 	ldr	ip, [r1, ip]
  50df5c:	e580200c 	str	r2, [r0, #12]
  50df60:	e28cc00c 	add	ip, ip, #12	; 0xc
  50df64:	e5802010 	str	r2, [r0, #16]
  50df68:	e580c004 	str	ip, [r0, #4]
  50df6c:	e5802014 	str	r2, [r0, #20]
  50df70:	e5802018 	str	r2, [r0, #24]
  50df74:	e580201c 	str	r2, [r0, #28]
  50df78:	e12fff1e 	bx	lr
  50df7c:	00977558 	.word	0x00977558
  50df80:	000041b8 	.word	0x000041b8
