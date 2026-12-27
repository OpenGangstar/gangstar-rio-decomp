/* _ZN14GSFailSkipMenuD2Ev
 * GSFailSkipMenu::~GSFailSkipMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12023
 * Address: 0x003bfaec  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12023
 * Status: analysis listing
 */

003bfaec <_ZN14GSFailSkipMenuD2Ev>:
  3bfaec:	e59f303c 	ldr	r3, [pc, #60]	; 3bfb30 <_ZN14GSFailSkipMenuD2Ev+0x44>
  3bfaf0:	e59f203c 	ldr	r2, [pc, #60]	; 3bfb34 <_ZN14GSFailSkipMenuD2Ev+0x48>
  3bfaf4:	e08f3003 	add	r3, pc, r3
  3bfaf8:	e92d4010 	push	{r4, lr}
  3bfafc:	e7932002 	ldr	r2, [r3, r2]
  3bfb00:	e1a04000 	mov	r4, r0
  3bfb04:	e2822008 	add	r2, r2, #8	; 0x8
  3bfb08:	e5802000 	str	r2, [r0]
  3bfb0c:	ebff43be 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfb10:	e5903004 	ldr	r3, [r0, #4]
  3bfb14:	e3530000 	cmp	r3, #0	; 0x0
  3bfb18:	0a000002 	beq	3bfb28 <_ZN14GSFailSkipMenuD2Ev+0x3c>
  3bfb1c:	ebff43ba 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfb20:	e5900004 	ldr	r0, [r0, #4]
  3bfb24:	eb07fcfd 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3bfb28:	e1a00004 	mov	r0, r4
  3bfb2c:	e8bd8010 	pop	{r4, pc}
  3bfb30:	00ac59b0 	.word	0x00ac59b0
  3bfb34:	00000aa8 	.word	0x00000aa8
