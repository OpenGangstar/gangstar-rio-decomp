/* _ZN10WeaponShopD2Ev
 * WeaponShop::~WeaponShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34817
 * Address: 0x00631800  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34817
 * Status: analysis listing
 */

00631800 <_ZN10WeaponShopD2Ev>:
  631800:	e59f3064 	ldr	r3, [pc, #100]	; 63186c <_ZN10WeaponShopD2Ev+0x6c>
  631804:	e59f2064 	ldr	r2, [pc, #100]	; 631870 <_ZN10WeaponShopD2Ev+0x70>
  631808:	e92d4010 	push	{r4, lr}
  63180c:	e08f3003 	add	r3, pc, r3
  631810:	e1a04000 	mov	r4, r0
  631814:	e5900024 	ldr	r0, [r0, #36]
  631818:	e7932002 	ldr	r2, [r3, r2]
  63181c:	e3500000 	cmp	r0, #0	; 0x0
  631820:	e2822008 	add	r2, r2, #8	; 0x8
  631824:	e5842000 	str	r2, [r4]
  631828:	0a000001 	beq	631834 <_ZN10WeaponShopD2Ev+0x34>
  63182c:	e3a01000 	mov	r1, #0	; 0x0
  631830:	ebf56ad2 	bl	38c380 <_Z10CustomFreePvi>
  631834:	e5940018 	ldr	r0, [r4, #24]
  631838:	e3500000 	cmp	r0, #0	; 0x0
  63183c:	0a000001 	beq	631848 <_ZN10WeaponShopD2Ev+0x48>
  631840:	e3a01000 	mov	r1, #0	; 0x0
  631844:	ebf56acd 	bl	38c380 <_Z10CustomFreePvi>
  631848:	e594000c 	ldr	r0, [r4, #12]
  63184c:	e3500000 	cmp	r0, #0	; 0x0
  631850:	0a000001 	beq	63185c <_ZN10WeaponShopD2Ev+0x5c>
  631854:	e3a01000 	mov	r1, #0	; 0x0
  631858:	ebf56ac8 	bl	38c380 <_Z10CustomFreePvi>
  63185c:	e1a00004 	mov	r0, r4
  631860:	ebfffa9f 	bl	6302e4 <_ZN10CommonShopD2Ev>
  631864:	e1a00004 	mov	r0, r4
  631868:	e8bd8010 	pop	{r4, pc}
  63186c:	00853c98 	.word	0x00853c98
  631870:	00001520 	.word	0x00001520
