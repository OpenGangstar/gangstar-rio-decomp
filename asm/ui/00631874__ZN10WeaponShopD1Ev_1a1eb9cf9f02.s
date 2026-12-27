/* _ZN10WeaponShopD1Ev
 * WeaponShop::~WeaponShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12496
 * Address: 0x00631874  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12496
 * Status: analysis listing
 */

00631874 <_ZN10WeaponShopD1Ev>:
  631874:	e59f3064 	ldr	r3, [pc, #100]	; 6318e0 <_ZN10WeaponShopD1Ev+0x6c>
  631878:	e59f2064 	ldr	r2, [pc, #100]	; 6318e4 <_ZN10WeaponShopD1Ev+0x70>
  63187c:	e92d4010 	push	{r4, lr}
  631880:	e08f3003 	add	r3, pc, r3
  631884:	e1a04000 	mov	r4, r0
  631888:	e5900024 	ldr	r0, [r0, #36]
  63188c:	e7932002 	ldr	r2, [r3, r2]
  631890:	e3500000 	cmp	r0, #0	; 0x0
  631894:	e2822008 	add	r2, r2, #8	; 0x8
  631898:	e5842000 	str	r2, [r4]
  63189c:	0a000001 	beq	6318a8 <_ZN10WeaponShopD1Ev+0x34>
  6318a0:	e3a01000 	mov	r1, #0	; 0x0
  6318a4:	ebf56ab5 	bl	38c380 <_Z10CustomFreePvi>
  6318a8:	e5940018 	ldr	r0, [r4, #24]
  6318ac:	e3500000 	cmp	r0, #0	; 0x0
  6318b0:	0a000001 	beq	6318bc <_ZN10WeaponShopD1Ev+0x48>
  6318b4:	e3a01000 	mov	r1, #0	; 0x0
  6318b8:	ebf56ab0 	bl	38c380 <_Z10CustomFreePvi>
  6318bc:	e594000c 	ldr	r0, [r4, #12]
  6318c0:	e3500000 	cmp	r0, #0	; 0x0
  6318c4:	0a000001 	beq	6318d0 <_ZN10WeaponShopD1Ev+0x5c>
  6318c8:	e3a01000 	mov	r1, #0	; 0x0
  6318cc:	ebf56aab 	bl	38c380 <_Z10CustomFreePvi>
  6318d0:	e1a00004 	mov	r0, r4
  6318d4:	ebfffa82 	bl	6302e4 <_ZN10CommonShopD2Ev>
  6318d8:	e1a00004 	mov	r0, r4
  6318dc:	e8bd8010 	pop	{r4, pc}
  6318e0:	00853c24 	.word	0x00853c24
  6318e4:	00001520 	.word	0x00001520
