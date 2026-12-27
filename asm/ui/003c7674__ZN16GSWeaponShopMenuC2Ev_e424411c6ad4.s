/* _ZN16GSWeaponShopMenuC2Ev
 * GSWeaponShopMenu::GSWeaponShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33154
 * Address: 0x003c7674  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33154
 * Status: analysis listing
 */

003c7674 <_ZN16GSWeaponShopMenuC2Ev>:
  3c7674:	e59f204c 	ldr	r2, [pc, #76]	; 3c76c8 <_ZN16GSWeaponShopMenuC2Ev+0x54>
  3c7678:	e3a01000 	mov	r1, #0	; 0x0
  3c767c:	e92d0030 	push	{r4, r5}
  3c7680:	e59f5044 	ldr	r5, [pc, #68]	; 3c76cc <_ZN16GSWeaponShopMenuC2Ev+0x58>
  3c7684:	e08f2002 	add	r2, pc, r2
  3c7688:	e59f4040 	ldr	r4, [pc, #64]	; 3c76d0 <_ZN16GSWeaponShopMenuC2Ev+0x5c>
  3c768c:	e59fc040 	ldr	ip, [pc, #64]	; 3c76d4 <_ZN16GSWeaponShopMenuC2Ev+0x60>
  3c7690:	e3a03001 	mov	r3, #1	; 0x1
  3c7694:	e7925005 	ldr	r5, [r2, r5]
  3c7698:	e7924004 	ldr	r4, [r2, r4]
  3c769c:	e792c00c 	ldr	ip, [r2, ip]
  3c76a0:	e5c01034 	strb	r1, [r0, #52]
  3c76a4:	e2844008 	add	r4, r4, #8	; 0x8
  3c76a8:	e28cc00c 	add	ip, ip, #12	; 0xc
  3c76ac:	e5804000 	str	r4, [r0]
  3c76b0:	e9801002 	stmib	r0, {r1, ip}
  3c76b4:	e5c0100c 	strb	r1, [r0, #12]
  3c76b8:	e5801018 	str	r1, [r0, #24]
  3c76bc:	e5c53000 	strb	r3, [r5]
  3c76c0:	e8bd0030 	pop	{r4, r5}
  3c76c4:	e12fff1e 	bx	lr
  3c76c8:	00abde20 	.word	0x00abde20
  3c76cc:	00003e4c 	.word	0x00003e4c
  3c76d0:	00001894 	.word	0x00001894
  3c76d4:	000041b8 	.word	0x000041b8
