/* _ZN13ScriptManager7fadeOutEi
 * ScriptManager::fadeOut(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33592
 * Address: 0x0055b208  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 33592
 * Status: analysis listing
 */

0055b208 <_ZN13ScriptManager7fadeOutEi>:
  55b208:	e59f3044 	ldr	r3, [pc, #68]	; 55b254 <_ZN13ScriptManager7fadeOutEi+0x4c>
  55b20c:	e59f0044 	ldr	r0, [pc, #68]	; 55b258 <_ZN13ScriptManager7fadeOutEi+0x50>
  55b210:	e08f3003 	add	r3, pc, r3
  55b214:	e59f2040 	ldr	r2, [pc, #64]	; 55b25c <_ZN13ScriptManager7fadeOutEi+0x54>
  55b218:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  55b21c:	e793c000 	ldr	ip, [r3, r0]
  55b220:	e59f4038 	ldr	r4, [pc, #56]	; 55b260 <_ZN13ScriptManager7fadeOutEi+0x58>
  55b224:	e59f0038 	ldr	r0, [pc, #56]	; 55b264 <_ZN13ScriptManager7fadeOutEi+0x5c>
  55b228:	e7932002 	ldr	r2, [r3, r2]
  55b22c:	e58c1000 	str	r1, [ip]
  55b230:	e3a0c002 	mov	ip, #2	; 0x2
  55b234:	e7930000 	ldr	r0, [r3, r0]
  55b238:	e7933004 	ldr	r3, [r3, r4]
  55b23c:	e5821000 	str	r1, [r2]
  55b240:	e580c000 	str	ip, [r0]
  55b244:	e3a00000 	mov	r0, #0	; 0x0
  55b248:	e5830000 	str	r0, [r3]
  55b24c:	e8bd0010 	pop	{r4}
  55b250:	e12fff1e 	bx	lr
  55b254:	0092a294 	.word	0x0092a294
  55b258:	0000393c 	.word	0x0000393c
  55b25c:	00000db4 	.word	0x00000db4
  55b260:	000015a4 	.word	0x000015a4
  55b264:	000033d0 	.word	0x000033d0
