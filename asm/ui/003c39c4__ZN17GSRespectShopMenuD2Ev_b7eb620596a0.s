/* _ZN17GSRespectShopMenuD2Ev
 * GSRespectShopMenu::~GSRespectShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10445
 * Address: 0x003c39c4  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10445
 * Status: analysis listing
 */

003c39c4 <_ZN17GSRespectShopMenuD2Ev>:
  3c39c4:	e59f3038 	ldr	r3, [pc, #56]	; 3c3a04 <_ZN17GSRespectShopMenuD2Ev+0x40>
  3c39c8:	e3a01000 	mov	r1, #0	; 0x0
  3c39cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  3c39d0:	e59fc030 	ldr	ip, [pc, #48]	; 3c3a08 <_ZN17GSRespectShopMenuD2Ev+0x44>
  3c39d4:	e59f4030 	ldr	r4, [pc, #48]	; 3c3a0c <_ZN17GSRespectShopMenuD2Ev+0x48>
  3c39d8:	e08f3003 	add	r3, pc, r3
  3c39dc:	e59f202c 	ldr	r2, [pc, #44]	; 3c3a10 <_ZN17GSRespectShopMenuD2Ev+0x4c>
  3c39e0:	e793c00c 	ldr	ip, [r3, ip]
  3c39e4:	e7934004 	ldr	r4, [r3, r4]
  3c39e8:	e7932002 	ldr	r2, [r3, r2]
  3c39ec:	e2822008 	add	r2, r2, #8	; 0x8
  3c39f0:	e5802000 	str	r2, [r0]
  3c39f4:	e5c41000 	strb	r1, [r4]
  3c39f8:	e5cc1000 	strb	r1, [ip]
  3c39fc:	e8bd0010 	pop	{r4}
  3c3a00:	e12fff1e 	bx	lr
  3c3a04:	00ac1acc 	.word	0x00ac1acc
  3c3a08:	00003e4c 	.word	0x00003e4c
  3c3a0c:	0000405c 	.word	0x0000405c
  3c3a10:	00002900 	.word	0x00002900
