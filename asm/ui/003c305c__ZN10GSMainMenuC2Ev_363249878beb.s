/* _ZN10GSMainMenuC2Ev
 * GSMainMenu::GSMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21824
 * Address: 0x003c305c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21824
 * Status: analysis listing
 */

003c305c <_ZN10GSMainMenuC2Ev>:
  3c305c:	e59f1028 	ldr	r1, [pc, #40]	; 3c308c <_ZN10GSMainMenuC2Ev+0x30>
  3c3060:	e3a02000 	mov	r2, #0	; 0x0
  3c3064:	e59fc024 	ldr	ip, [pc, #36]	; 3c3090 <_ZN10GSMainMenuC2Ev+0x34>
  3c3068:	e08f1001 	add	r1, pc, r1
  3c306c:	e5802010 	str	r2, [r0, #16]
  3c3070:	e5802004 	str	r2, [r0, #4]
  3c3074:	e791c00c 	ldr	ip, [r1, ip]
  3c3078:	e5802008 	str	r2, [r0, #8]
  3c307c:	e28cc008 	add	ip, ip, #8	; 0x8
  3c3080:	e580200c 	str	r2, [r0, #12]
  3c3084:	e580c000 	str	ip, [r0]
  3c3088:	e12fff1e 	bx	lr
  3c308c:	00ac243c 	.word	0x00ac243c
  3c3090:	000047fc 	.word	0x000047fc
