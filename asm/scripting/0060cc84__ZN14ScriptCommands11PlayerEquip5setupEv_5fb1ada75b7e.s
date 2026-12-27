/* _ZN14ScriptCommands11PlayerEquip5setupEv
 * ScriptCommands::PlayerEquip::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3136
 * Address: 0x0060cc84  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3136
 * Status: analysis listing
 */

0060cc84 <_ZN14ScriptCommands11PlayerEquip5setupEv>:
  60cc84:	e59f30ec 	ldr	r3, [pc, #236]	; 60cd78 <_ZN14ScriptCommands11PlayerEquip5setupEv+0xf4>
  60cc88:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  60cc8c:	e79f3003 	ldr	r3, [pc, r3]
  60cc90:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  60cc94:	e1a06000 	mov	r6, r0
  60cc98:	e5930000 	ldr	r0, [r3]
  60cc9c:	e28d5004 	add	r5, sp, #4	; 0x4
  60cca0:	ebfaa965 	bl	4b723c <_ZNK6Player10getCustomsEv>
  60cca4:	e59f20d0 	ldr	r2, [pc, #208]	; 60cd7c <_ZN14ScriptCommands11PlayerEquip5setupEv+0xf8>
  60cca8:	e3073aec 	movw	r3, #31468	; 0x7aec
  60ccac:	e5961010 	ldr	r1, [r6, #16]
  60ccb0:	e79f2002 	ldr	r2, [pc, r2]
  60ccb4:	e3403001 	movt	r3, #1	; 0x1
  60ccb8:	e5922000 	ldr	r2, [r2]
  60ccbc:	e7927003 	ldr	r7, [r2, r3]
  60ccc0:	e1a04000 	mov	r4, r0
  60ccc4:	e3070ae8 	movw	r0, #31464	; 0x7ae8
  60ccc8:	e3400001 	movt	r0, #1	; 0x1
  60cccc:	e7920000 	ldr	r0, [r2, r0]
  60ccd0:	ebfc5e1c 	bl	524548 <_ZNK13StringManager9getStringEi>
  60ccd4:	e28d2014 	add	r2, sp, #20	; 0x14
  60ccd8:	e1a06000 	mov	r6, r0
  60ccdc:	e1a00005 	mov	r0, r5
  60cce0:	e1a01006 	mov	r1, r6
  60cce4:	ebf7a0d7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60cce8:	e1a01005 	mov	r1, r5
  60ccec:	e1a00007 	mov	r0, r7
  60ccf0:	ebf77189 	bl	3e931c <_ZN15ShopItemManager11getBodyPartERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60ccf4:	e28d100c 	add	r1, sp, #12	; 0xc
  60ccf8:	e1a05000 	mov	r5, r0
  60ccfc:	e59d0004 	ldr	r0, [sp, #4]
  60cd00:	e240000c 	sub	r0, r0, #12	; 0xc
  60cd04:	ebf7e0d5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60cd08:	e3550001 	cmp	r5, #1	; 0x1
  60cd0c:	0a000015 	beq	60cd68 <_ZN14ScriptCommands11PlayerEquip5setupEv+0xe4>
  60cd10:	e3550002 	cmp	r5, #2	; 0x2
  60cd14:	0a000013 	beq	60cd68 <_ZN14ScriptCommands11PlayerEquip5setupEv+0xe4>
  60cd18:	e3550000 	cmp	r5, #0	; 0x0
  60cd1c:	0a000011 	beq	60cd68 <_ZN14ScriptCommands11PlayerEquip5setupEv+0xe4>
  60cd20:	e1a01006 	mov	r1, r6
  60cd24:	e28d2010 	add	r2, sp, #16	; 0x10
  60cd28:	e1a0000d 	mov	r0, sp
  60cd2c:	e1a0500d 	mov	r5, sp
  60cd30:	ebf7a0c4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60cd34:	e1a0100d 	mov	r1, sp
  60cd38:	e1a00004 	mov	r0, r4
  60cd3c:	ebf9ed44 	bl	488254 <_ZNK13PlayerCustoms13GetCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60cd40:	e2501000 	subs	r1, r0, #0	; 0x0
  60cd44:	0a000001 	beq	60cd50 <_ZN14ScriptCommands11PlayerEquip5setupEv+0xcc>
  60cd48:	e1a00004 	mov	r0, r4
  60cd4c:	ebf9eb06 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  60cd50:	e59d0000 	ldr	r0, [sp]
  60cd54:	e28d1008 	add	r1, sp, #8	; 0x8
  60cd58:	e240000c 	sub	r0, r0, #12	; 0xc
  60cd5c:	ebf7e0bf 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60cd60:	e28dd01c 	add	sp, sp, #28	; 0x1c
  60cd64:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  60cd68:	e1a01005 	mov	r1, r5
  60cd6c:	e1a00004 	mov	r0, r4
  60cd70:	ebff7f01 	bl	5ec97c <_ZN13PlayerCustoms17UnEquipCustonListEN15ShopItemManager8BodyPartE>
  60cd74:	eaffffe9 	b	60cd20 <_ZN14ScriptCommands11PlayerEquip5setupEv+0x9c>
  60cd78:	0087bf60 	.word	0x0087bf60
  60cd7c:	0087cfd4 	.word	0x0087cfd4
