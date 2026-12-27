/* _ZN16GSCustomShopMenuC1Ev
 * GSCustomShopMenu::GSCustomShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31871
 * Address: 0x003beecc  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31871
 * Status: analysis listing
 */

003beecc <_ZN16GSCustomShopMenuC1Ev>:
  3beecc:	e59f307c 	ldr	r3, [pc, #124]	; 3bef50 <_ZN16GSCustomShopMenuC1Ev+0x84>
  3beed0:	e3a02000 	mov	r2, #0	; 0x0
  3beed4:	e92d4010 	push	{r4, lr}
  3beed8:	e59fe074 	ldr	lr, [pc, #116]	; 3bef54 <_ZN16GSCustomShopMenuC1Ev+0x88>
  3beedc:	e1a04000 	mov	r4, r0
  3beee0:	e08f3003 	add	r3, pc, r3
  3beee4:	e59fc06c 	ldr	ip, [pc, #108]	; 3bef58 <_ZN16GSCustomShopMenuC1Ev+0x8c>
  3beee8:	e1a01002 	mov	r1, r2
  3beeec:	e59f0068 	ldr	r0, [pc, #104]	; 3bef5c <_ZN16GSCustomShopMenuC1Ev+0x90>
  3beef0:	e793e00e 	ldr	lr, [r3, lr]
  3beef4:	e793c00c 	ldr	ip, [r3, ip]
  3beef8:	e7930000 	ldr	r0, [r3, r0]
  3beefc:	e28cc008 	add	ip, ip, #8	; 0x8
  3bef00:	e5842004 	str	r2, [r4, #4]
  3bef04:	e584c000 	str	ip, [r4]
  3bef08:	e280000c 	add	r0, r0, #12	; 0xc
  3bef0c:	e5842008 	str	r2, [r4, #8]
  3bef10:	e5840028 	str	r0, [r4, #40]
  3bef14:	e584200c 	str	r2, [r4, #12]
  3bef18:	e5842010 	str	r2, [r4, #16]
  3bef1c:	e5842014 	str	r2, [r4, #20]
  3bef20:	e5842018 	str	r2, [r4, #24]
  3bef24:	e584201c 	str	r2, [r4, #28]
  3bef28:	e5842020 	str	r2, [r4, #32]
  3bef2c:	e5842024 	str	r2, [r4, #36]
  3bef30:	e584202c 	str	r2, [r4, #44]
  3bef34:	e584204c 	str	r2, [r4, #76]
  3bef38:	e5c42050 	strb	r2, [r4, #80]
  3bef3c:	e5c42051 	strb	r2, [r4, #81]
  3bef40:	e59e0000 	ldr	r0, [lr]
  3bef44:	ebff6803 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3bef48:	e1a00004 	mov	r0, r4
  3bef4c:	e8bd8010 	pop	{r4, pc}
  3bef50:	00ac65c4 	.word	0x00ac65c4
  3bef54:	000047e0 	.word	0x000047e0
  3bef58:	00000d1c 	.word	0x00000d1c
  3bef5c:	000041b8 	.word	0x000041b8
