/* _ZN17GSRespectShopMenuD1Ev
 * GSRespectShopMenu::~GSRespectShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9879
 * Address: 0x003c3a14  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSRespectShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9879
 * Status: analysis listing
 */

003c3a14 <_ZN17GSRespectShopMenuD1Ev>:
  3c3a14:	e59f3038 	ldr	r3, [pc, #56]	; 3c3a54 <_ZN17GSRespectShopMenuD1Ev+0x40>
  3c3a18:	e3a01000 	mov	r1, #0	; 0x0
  3c3a1c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  3c3a20:	e59fc030 	ldr	ip, [pc, #48]	; 3c3a58 <_ZN17GSRespectShopMenuD1Ev+0x44>
  3c3a24:	e59f4030 	ldr	r4, [pc, #48]	; 3c3a5c <_ZN17GSRespectShopMenuD1Ev+0x48>
  3c3a28:	e08f3003 	add	r3, pc, r3
  3c3a2c:	e59f202c 	ldr	r2, [pc, #44]	; 3c3a60 <_ZN17GSRespectShopMenuD1Ev+0x4c>
  3c3a30:	e793c00c 	ldr	ip, [r3, ip]
  3c3a34:	e7934004 	ldr	r4, [r3, r4]
  3c3a38:	e7932002 	ldr	r2, [r3, r2]
  3c3a3c:	e2822008 	add	r2, r2, #8	; 0x8
  3c3a40:	e5802000 	str	r2, [r0]
  3c3a44:	e5c41000 	strb	r1, [r4]
  3c3a48:	e5cc1000 	strb	r1, [ip]
  3c3a4c:	e8bd0010 	pop	{r4}
  3c3a50:	e12fff1e 	bx	lr
  3c3a54:	00ac1a7c 	.word	0x00ac1a7c
  3c3a58:	00003e4c 	.word	0x00003e4c
  3c3a5c:	0000405c 	.word	0x0000405c
  3c3a60:	00002900 	.word	0x00002900
