/* _ZN16GSWeaponShopMenuC1Ev
 * GSWeaponShopMenu::GSWeaponShopMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21269
 * Address: 0x003c76d8  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21269
 * Status: analysis listing
 */

003c76d8 <_ZN16GSWeaponShopMenuC1Ev>:
  3c76d8:	e59f204c 	ldr	r2, [pc, #76]	; 3c772c <_ZN16GSWeaponShopMenuC1Ev+0x54>
  3c76dc:	e3a01000 	mov	r1, #0	; 0x0
  3c76e0:	e92d0030 	push	{r4, r5}
  3c76e4:	e59f5044 	ldr	r5, [pc, #68]	; 3c7730 <_ZN16GSWeaponShopMenuC1Ev+0x58>
  3c76e8:	e08f2002 	add	r2, pc, r2
  3c76ec:	e59f4040 	ldr	r4, [pc, #64]	; 3c7734 <_ZN16GSWeaponShopMenuC1Ev+0x5c>
  3c76f0:	e59fc040 	ldr	ip, [pc, #64]	; 3c7738 <_ZN16GSWeaponShopMenuC1Ev+0x60>
  3c76f4:	e3a03001 	mov	r3, #1	; 0x1
  3c76f8:	e7925005 	ldr	r5, [r2, r5]
  3c76fc:	e7924004 	ldr	r4, [r2, r4]
  3c7700:	e792c00c 	ldr	ip, [r2, ip]
  3c7704:	e5c01034 	strb	r1, [r0, #52]
  3c7708:	e2844008 	add	r4, r4, #8	; 0x8
  3c770c:	e28cc00c 	add	ip, ip, #12	; 0xc
  3c7710:	e5804000 	str	r4, [r0]
  3c7714:	e9801002 	stmib	r0, {r1, ip}
  3c7718:	e5c0100c 	strb	r1, [r0, #12]
  3c771c:	e5801018 	str	r1, [r0, #24]
  3c7720:	e5c53000 	strb	r3, [r5]
  3c7724:	e8bd0030 	pop	{r4, r5}
  3c7728:	e12fff1e 	bx	lr
  3c772c:	00abddbc 	.word	0x00abddbc
  3c7730:	00003e4c 	.word	0x00003e4c
  3c7734:	00001894 	.word	0x00001894
  3c7738:	000041b8 	.word	0x000041b8
