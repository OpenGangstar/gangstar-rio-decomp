/* _ZN13ScriptManager6fadeInEi
 * ScriptManager::fadeIn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11114
 * Address: 0x0055b1a8  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 11114
 * Status: analysis listing
 */

0055b1a8 <_ZN13ScriptManager6fadeInEi>:
  55b1a8:	e59f3044 	ldr	r3, [pc, #68]	; 55b1f4 <_ZN13ScriptManager6fadeInEi+0x4c>
  55b1ac:	e59f0044 	ldr	r0, [pc, #68]	; 55b1f8 <_ZN13ScriptManager6fadeInEi+0x50>
  55b1b0:	e08f3003 	add	r3, pc, r3
  55b1b4:	e59f2040 	ldr	r2, [pc, #64]	; 55b1fc <_ZN13ScriptManager6fadeInEi+0x54>
  55b1b8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  55b1bc:	e793c000 	ldr	ip, [r3, r0]
  55b1c0:	e59f4038 	ldr	r4, [pc, #56]	; 55b200 <_ZN13ScriptManager6fadeInEi+0x58>
  55b1c4:	e59f0038 	ldr	r0, [pc, #56]	; 55b204 <_ZN13ScriptManager6fadeInEi+0x5c>
  55b1c8:	e7932002 	ldr	r2, [r3, r2]
  55b1cc:	e58c1000 	str	r1, [ip]
  55b1d0:	e3a0c001 	mov	ip, #1	; 0x1
  55b1d4:	e7930000 	ldr	r0, [r3, r0]
  55b1d8:	e7933004 	ldr	r3, [r3, r4]
  55b1dc:	e5821000 	str	r1, [r2]
  55b1e0:	e580c000 	str	ip, [r0]
  55b1e4:	e3a000ff 	mov	r0, #255	; 0xff
  55b1e8:	e5830000 	str	r0, [r3]
  55b1ec:	e8bd0010 	pop	{r4}
  55b1f0:	e12fff1e 	bx	lr
  55b1f4:	0092a2f4 	.word	0x0092a2f4
  55b1f8:	0000393c 	.word	0x0000393c
  55b1fc:	00000db4 	.word	0x00000db4
  55b200:	000015a4 	.word	0x000015a4
  55b204:	000033d0 	.word	0x000033d0
