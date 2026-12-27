/* _ZN14GSFailSkipMenuD1Ev
 * GSFailSkipMenu::~GSFailSkipMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4262
 * Address: 0x003bfb38  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailSkipMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4262
 * Status: analysis listing
 */

003bfb38 <_ZN14GSFailSkipMenuD1Ev>:
  3bfb38:	e59f303c 	ldr	r3, [pc, #60]	; 3bfb7c <_ZN14GSFailSkipMenuD1Ev+0x44>
  3bfb3c:	e59f203c 	ldr	r2, [pc, #60]	; 3bfb80 <_ZN14GSFailSkipMenuD1Ev+0x48>
  3bfb40:	e08f3003 	add	r3, pc, r3
  3bfb44:	e92d4010 	push	{r4, lr}
  3bfb48:	e7932002 	ldr	r2, [r3, r2]
  3bfb4c:	e1a04000 	mov	r4, r0
  3bfb50:	e2822008 	add	r2, r2, #8	; 0x8
  3bfb54:	e5802000 	str	r2, [r0]
  3bfb58:	ebff43ab 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfb5c:	e5903004 	ldr	r3, [r0, #4]
  3bfb60:	e3530000 	cmp	r3, #0	; 0x0
  3bfb64:	0a000002 	beq	3bfb74 <_ZN14GSFailSkipMenuD1Ev+0x3c>
  3bfb68:	ebff43a7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3bfb6c:	e5900004 	ldr	r0, [r0, #4]
  3bfb70:	eb07fcea 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3bfb74:	e1a00004 	mov	r0, r4
  3bfb78:	e8bd8010 	pop	{r4, pc}
  3bfb7c:	00ac5964 	.word	0x00ac5964
  3bfb80:	00000aa8 	.word	0x00000aa8
