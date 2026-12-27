/* _ZN10CustomItem15EquipSkinModuleEP6Player
 * CustomItem::EquipSkinModule(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17714
 * Address: 0x004bad98  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17714
 * Status: analysis listing
 */

004bad98 <_ZN10CustomItem15EquipSkinModuleEP6Player>:
  4bad98:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4bad9c:	e59f40b4 	ldr	r4, [pc, #180]	; 4bae58 <_ZN10CustomItem15EquipSkinModuleEP6Player+0xc0>
  4bada0:	e59f70b4 	ldr	r7, [pc, #180]	; 4bae5c <_ZN10CustomItem15EquipSkinModuleEP6Player+0xc4>
  4bada4:	e24dd048 	sub	sp, sp, #72	; 0x48
  4bada8:	e08f4004 	add	r4, pc, r4
  4badac:	e28d5004 	add	r5, sp, #4	; 0x4
  4badb0:	e1a06000 	mov	r6, r0
  4badb4:	e1a08001 	mov	r8, r1
  4badb8:	e7943007 	ldr	r3, [r4, r7]
  4badbc:	e3a02040 	mov	r2, #64	; 0x40
  4badc0:	e3a01000 	mov	r1, #0	; 0x0
  4badc4:	e1a00005 	mov	r0, r5
  4badc8:	e5933000 	ldr	r3, [r3]
  4badcc:	e58d3044 	str	r3, [sp, #68]
  4badd0:	ebfad766 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4badd4:	e59f1084 	ldr	r1, [pc, #132]	; 4bae60 <_ZN10CustomItem15EquipSkinModuleEP6Player+0xc8>
  4badd8:	e1a00005 	mov	r0, r5
  4baddc:	e5963038 	ldr	r3, [r6, #56]
  4bade0:	e08f1001 	add	r1, pc, r1
  4bade4:	e596203c 	ldr	r2, [r6, #60]
  4bade8:	ebfad907 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4badec:	e1a00008 	mov	r0, r8
  4badf0:	e596103c 	ldr	r1, [r6, #60]
  4badf4:	e1a02005 	mov	r2, r5
  4badf8:	eb02a298 	bl	563860 <_ZN9Character13setSkinModuleEPKcS1_>
  4badfc:	ebff38c9 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4bae00:	e5903004 	ldr	r3, [r0, #4]
  4bae04:	e3530000 	cmp	r3, #0	; 0x0
  4bae08:	0a00000a 	beq	4bae38 <_ZN10CustomItem15EquipSkinModuleEP6Player+0xa0>
  4bae0c:	ebff38c5 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4bae10:	e5903004 	ldr	r3, [r0, #4]
  4bae14:	e59330e4 	ldr	r3, [r3, #228]
  4bae18:	e3530000 	cmp	r3, #0	; 0x0
  4bae1c:	0a000005 	beq	4bae38 <_ZN10CustomItem15EquipSkinModuleEP6Player+0xa0>
  4bae20:	ebff38c0 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4bae24:	e5903004 	ldr	r3, [r0, #4]
  4bae28:	e1a00008 	mov	r0, r8
  4bae2c:	e59330e4 	ldr	r3, [r3, #228]
  4bae30:	e5d31008 	ldrb	r1, [r3, #8]
  4bae34:	ebfc4c17 	bl	3cde98 <_ZN11LevelObject21updateShaderTechniqueEb>
  4bae38:	e7943007 	ldr	r3, [r4, r7]
  4bae3c:	e59d2044 	ldr	r2, [sp, #68]
  4bae40:	e5933000 	ldr	r3, [r3]
  4bae44:	e1520003 	cmp	r2, r3
  4bae48:	1a000001 	bne	4bae54 <_ZN10CustomItem15EquipSkinModuleEP6Player+0xbc>
  4bae4c:	e28dd048 	add	sp, sp, #72	; 0x48
  4bae50:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4bae54:	ebfad6f4 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  4bae58:	009ca6fc 	.word	0x009ca6fc
  4bae5c:	00004038 	.word	0x00004038
  4bae60:	008802d0 	.word	0x008802d0
