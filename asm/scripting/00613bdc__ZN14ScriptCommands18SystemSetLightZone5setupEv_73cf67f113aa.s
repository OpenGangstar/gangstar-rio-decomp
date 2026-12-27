/* _ZN14ScriptCommands18SystemSetLightZone5setupEv
 * ScriptCommands::SystemSetLightZone::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21893
 * Address: 0x00613bdc  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21893
 * Status: analysis listing
 */

00613bdc <_ZN14ScriptCommands18SystemSetLightZone5setupEv>:
  613bdc:	e92d4070 	push	{r4, r5, r6, lr}
  613be0:	e24dd010 	sub	sp, sp, #16	; 0x10
  613be4:	e1a04000 	mov	r4, r0
  613be8:	ebf64adf 	bl	3a676c <_ZN7DayTime3GetEv>
  613bec:	e5946014 	ldr	r6, [r4, #20]
  613bf0:	e246600c 	sub	r6, r6, #12	; 0xc
  613bf4:	e5963008 	ldr	r3, [r6, #8]
  613bf8:	e3530000 	cmp	r3, #0	; 0x0
  613bfc:	e1a05000 	mov	r5, r0
  613c00:	ba00000f 	blt	613c44 <_ZN14ScriptCommands18SystemSetLightZone5setupEv+0x68>
  613c04:	e59f3060 	ldr	r3, [pc, #96]	; 613c6c <_ZN14ScriptCommands18SystemSetLightZone5setupEv+0x90>
  613c08:	e79f3003 	ldr	r3, [pc, r3]
  613c0c:	e1560003 	cmp	r6, r3
  613c10:	1a000011 	bne	613c5c <_ZN14ScriptCommands18SystemSetLightZone5setupEv+0x80>
  613c14:	e286600c 	add	r6, r6, #12	; 0xc
  613c18:	e28d1010 	add	r1, sp, #16	; 0x10
  613c1c:	e1a00005 	mov	r0, r5
  613c20:	e5942010 	ldr	r2, [r4, #16]
  613c24:	e521600c 	str	r6, [r1, #-12]!
  613c28:	ebff0ea3 	bl	5d76bc <_ZN7DayTime21SetCinematicLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEEi>
  613c2c:	e59d0004 	ldr	r0, [sp, #4]
  613c30:	e28d1008 	add	r1, sp, #8	; 0x8
  613c34:	e240000c 	sub	r0, r0, #12	; 0xc
  613c38:	ebf7c508 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  613c3c:	e28dd010 	add	sp, sp, #16	; 0x10
  613c40:	e8bd8070 	pop	{r4, r5, r6, pc}
  613c44:	e1a00006 	mov	r0, r6
  613c48:	e28d100c 	add	r1, sp, #12	; 0xc
  613c4c:	e3a02000 	mov	r2, #0	; 0x0
  613c50:	ebf7da5a 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  613c54:	e1a06000 	mov	r6, r0
  613c58:	eaffffee 	b	613c18 <_ZN14ScriptCommands18SystemSetLightZone5setupEv+0x3c>
  613c5c:	e2860008 	add	r0, r6, #8	; 0x8
  613c60:	e3a01001 	mov	r1, #1	; 0x1
  613c64:	eb19c0e6 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  613c68:	eaffffe9 	b	613c14 <_ZN14ScriptCommands18SystemSetLightZone5setupEv+0x38>
  613c6c:	00875a54 	.word	0x00875a54
