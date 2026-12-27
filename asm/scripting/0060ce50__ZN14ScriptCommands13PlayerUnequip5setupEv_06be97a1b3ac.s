/* _ZN14ScriptCommands13PlayerUnequip5setupEv
 * ScriptCommands::PlayerUnequip::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18812
 * Address: 0x0060ce50  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18812
 * Status: analysis listing
 */

0060ce50 <_ZN14ScriptCommands13PlayerUnequip5setupEv>:
  60ce50:	e59f30a4 	ldr	r3, [pc, #164]	; 60cefc <_ZN14ScriptCommands13PlayerUnequip5setupEv+0xac>
  60ce54:	e92d4070 	push	{r4, r5, r6, lr}
  60ce58:	e79f3003 	ldr	r3, [pc, r3]
  60ce5c:	e24dd010 	sub	sp, sp, #16	; 0x10
  60ce60:	e1a05000 	mov	r5, r0
  60ce64:	e5930000 	ldr	r0, [r3]
  60ce68:	e28d4004 	add	r4, sp, #4	; 0x4
  60ce6c:	ebfaa8f2 	bl	4b723c <_ZNK6Player10getCustomsEv>
  60ce70:	e59f2088 	ldr	r2, [pc, #136]	; 60cf00 <_ZN14ScriptCommands13PlayerUnequip5setupEv+0xb0>
  60ce74:	e3073aec 	movw	r3, #31468	; 0x7aec
  60ce78:	e5951010 	ldr	r1, [r5, #16]
  60ce7c:	e79f2002 	ldr	r2, [pc, r2]
  60ce80:	e3403001 	movt	r3, #1	; 0x1
  60ce84:	e5922000 	ldr	r2, [r2]
  60ce88:	e7925003 	ldr	r5, [r2, r3]
  60ce8c:	e1a06000 	mov	r6, r0
  60ce90:	e3070ae8 	movw	r0, #31464	; 0x7ae8
  60ce94:	e3400001 	movt	r0, #1	; 0x1
  60ce98:	e7920000 	ldr	r0, [r2, r0]
  60ce9c:	ebfc5da9 	bl	524548 <_ZNK13StringManager9getStringEi>
  60cea0:	e28d200c 	add	r2, sp, #12	; 0xc
  60cea4:	e1a01000 	mov	r1, r0
  60cea8:	e1a00004 	mov	r0, r4
  60ceac:	ebf7a065 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60ceb0:	e1a01004 	mov	r1, r4
  60ceb4:	e1a00005 	mov	r0, r5
  60ceb8:	ebf77117 	bl	3e931c <_ZN15ShopItemManager11getBodyPartERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60cebc:	e28d1008 	add	r1, sp, #8	; 0x8
  60cec0:	e1a04000 	mov	r4, r0
  60cec4:	e59d0004 	ldr	r0, [sp, #4]
  60cec8:	e240000c 	sub	r0, r0, #12	; 0xc
  60cecc:	ebf7e063 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60ced0:	e3540001 	cmp	r4, #1	; 0x1
  60ced4:	0a000003 	beq	60cee8 <_ZN14ScriptCommands13PlayerUnequip5setupEv+0x98>
  60ced8:	e3540002 	cmp	r4, #2	; 0x2
  60cedc:	0a000001 	beq	60cee8 <_ZN14ScriptCommands13PlayerUnequip5setupEv+0x98>
  60cee0:	e3540000 	cmp	r4, #0	; 0x0
  60cee4:	1a000002 	bne	60cef4 <_ZN14ScriptCommands13PlayerUnequip5setupEv+0xa4>
  60cee8:	e1a00006 	mov	r0, r6
  60ceec:	e1a01004 	mov	r1, r4
  60cef0:	ebff7ea1 	bl	5ec97c <_ZN13PlayerCustoms17UnEquipCustonListEN15ShopItemManager8BodyPartE>
  60cef4:	e28dd010 	add	sp, sp, #16	; 0x10
  60cef8:	e8bd8070 	pop	{r4, r5, r6, pc}
  60cefc:	0087bd94 	.word	0x0087bd94
  60cf00:	0087ce08 	.word	0x0087ce08
