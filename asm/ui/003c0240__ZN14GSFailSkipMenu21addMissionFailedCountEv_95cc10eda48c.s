/* _ZN14GSFailSkipMenu21addMissionFailedCountEv
 * GSFailSkipMenu::addMissionFailedCount()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21388
 * Address: 0x003c0240  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21388
 * Status: analysis listing
 */

003c0240 <_ZN14GSFailSkipMenu21addMissionFailedCountEv>:
  3c0240:	e59f3030 	ldr	r3, [pc, #48]	; 3c0278 <_ZN14GSFailSkipMenu21addMissionFailedCountEv+0x38>
  3c0244:	e79f3003 	ldr	r3, [pc, r3]
  3c0248:	e5933000 	ldr	r3, [r3]
  3c024c:	e3530000 	cmp	r3, #0	; 0x0
  3c0250:	012fff1e 	bxeq	lr
  3c0254:	e593367c 	ldr	r3, [r3, #1660]
  3c0258:	e3730001 	cmn	r3, #1	; 0x1
  3c025c:	012fff1e 	bxeq	lr
  3c0260:	e59f3014 	ldr	r3, [pc, #20]	; 3c027c <_ZN14GSFailSkipMenu21addMissionFailedCountEv+0x3c>
  3c0264:	e79f3003 	ldr	r3, [pc, r3]
  3c0268:	e5932000 	ldr	r2, [r3]
  3c026c:	e2822001 	add	r2, r2, #1	; 0x1
  3c0270:	e5832000 	str	r2, [r3]
  3c0274:	e12fff1e 	bx	lr
  3c0278:	00ac89a8 	.word	0x00ac89a8
  3c027c:	00ac7a5c 	.word	0x00ac7a5c
