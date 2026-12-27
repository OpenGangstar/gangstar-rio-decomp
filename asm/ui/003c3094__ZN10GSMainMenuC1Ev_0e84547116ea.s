/* _ZN10GSMainMenuC1Ev
 * GSMainMenu::GSMainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19033
 * Address: 0x003c3094  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19033
 * Status: analysis listing
 */

003c3094 <_ZN10GSMainMenuC1Ev>:
  3c3094:	e59f1028 	ldr	r1, [pc, #40]	; 3c30c4 <_ZN10GSMainMenuC1Ev+0x30>
  3c3098:	e3a02000 	mov	r2, #0	; 0x0
  3c309c:	e59fc024 	ldr	ip, [pc, #36]	; 3c30c8 <_ZN10GSMainMenuC1Ev+0x34>
  3c30a0:	e08f1001 	add	r1, pc, r1
  3c30a4:	e5802010 	str	r2, [r0, #16]
  3c30a8:	e5802004 	str	r2, [r0, #4]
  3c30ac:	e791c00c 	ldr	ip, [r1, ip]
  3c30b0:	e5802008 	str	r2, [r0, #8]
  3c30b4:	e28cc008 	add	ip, ip, #8	; 0x8
  3c30b8:	e580200c 	str	r2, [r0, #12]
  3c30bc:	e580c000 	str	ip, [r0]
  3c30c0:	e12fff1e 	bx	lr
  3c30c4:	00ac2404 	.word	0x00ac2404
  3c30c8:	000047fc 	.word	0x000047fc
