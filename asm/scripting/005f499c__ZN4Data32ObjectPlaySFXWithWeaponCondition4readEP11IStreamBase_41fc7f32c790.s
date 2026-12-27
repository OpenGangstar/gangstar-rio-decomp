/* _ZN4Data32ObjectPlaySFXWithWeaponCondition4readEP11IStreamBase
 * Data::ObjectPlaySFXWithWeaponCondition::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19411
 * Address: 0x005f499c  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectPlaySFXWithWeaponCondition
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19411
 * Status: analysis listing
 */

005f499c <_ZN4Data32ObjectPlaySFXWithWeaponCondition4readEP11IStreamBase>:
  5f499c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f49a0:	e2807004 	add	r7, r0, #4	; 0x4
  5f49a4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f49a8:	e1a04001 	mov	r4, r1
  5f49ac:	e1a05000 	mov	r5, r0
  5f49b0:	e591c000 	ldr	ip, [r1]
  5f49b4:	e3a02004 	mov	r2, #4	; 0x4
  5f49b8:	e3a03000 	mov	r3, #0	; 0x0
  5f49bc:	e1a00001 	mov	r0, r1
  5f49c0:	e1a01007 	mov	r1, r7
  5f49c4:	e1a0e00f 	mov	lr, pc
  5f49c8:	e59cf014 	ldr	pc, [ip, #20]
  5f49cc:	e1a00007 	mov	r0, r7
  5f49d0:	ebfd4d7c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f49d4:	e285600c 	add	r6, r5, #12	; 0xc
  5f49d8:	e594c000 	ldr	ip, [r4]
  5f49dc:	e3a02001 	mov	r2, #1	; 0x1
  5f49e0:	e3a03000 	mov	r3, #0	; 0x0
  5f49e4:	e1a00004 	mov	r0, r4
  5f49e8:	e2851008 	add	r1, r5, #8	; 0x8
  5f49ec:	e2857010 	add	r7, r5, #16	; 0x10
  5f49f0:	e1a0e00f 	mov	lr, pc
  5f49f4:	e59cf014 	ldr	pc, [ip, #20]
  5f49f8:	e594c000 	ldr	ip, [r4]
  5f49fc:	e3a02004 	mov	r2, #4	; 0x4
  5f4a00:	e3a03000 	mov	r3, #0	; 0x0
  5f4a04:	e1a00004 	mov	r0, r4
  5f4a08:	e1a01006 	mov	r1, r6
  5f4a0c:	e1a0e00f 	mov	lr, pc
  5f4a10:	e59cf014 	ldr	pc, [ip, #20]
  5f4a14:	e1a00006 	mov	r0, r6
  5f4a18:	ebfd4d6a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4a1c:	e594c000 	ldr	ip, [r4]
  5f4a20:	e3a02004 	mov	r2, #4	; 0x4
  5f4a24:	e3a03000 	mov	r3, #0	; 0x0
  5f4a28:	e1a00004 	mov	r0, r4
  5f4a2c:	e1a01007 	mov	r1, r7
  5f4a30:	e1a0e00f 	mov	lr, pc
  5f4a34:	e59cf014 	ldr	pc, [ip, #20]
  5f4a38:	e28d8004 	add	r8, sp, #4	; 0x4
  5f4a3c:	e1a00007 	mov	r0, r7
  5f4a40:	e2856014 	add	r6, r5, #20	; 0x14
  5f4a44:	ebfd4d5f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4a48:	e594c000 	ldr	ip, [r4]
  5f4a4c:	e3a02004 	mov	r2, #4	; 0x4
  5f4a50:	e3a03000 	mov	r3, #0	; 0x0
  5f4a54:	e1a00004 	mov	r0, r4
  5f4a58:	e1a01008 	mov	r1, r8
  5f4a5c:	e1a0e00f 	mov	lr, pc
  5f4a60:	e59cf014 	ldr	pc, [ip, #20]
  5f4a64:	e1a00008 	mov	r0, r8
  5f4a68:	eb0085cc 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4a6c:	e59d1004 	ldr	r1, [sp, #4]
  5f4a70:	e1a00006 	mov	r0, r6
  5f4a74:	e2855018 	add	r5, r5, #24	; 0x18
  5f4a78:	ebfd4faa 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4a7c:	e1a00006 	mov	r0, r6
  5f4a80:	eb008d17 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4a84:	e59d2004 	ldr	r2, [sp, #4]
  5f4a88:	e3a03000 	mov	r3, #0	; 0x0
  5f4a8c:	e1a01000 	mov	r1, r0
  5f4a90:	e1a00004 	mov	r0, r4
  5f4a94:	ebf66a61 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4a98:	e1a00004 	mov	r0, r4
  5f4a9c:	e594c000 	ldr	ip, [r4]
  5f4aa0:	e1a01005 	mov	r1, r5
  5f4aa4:	e3a02004 	mov	r2, #4	; 0x4
  5f4aa8:	e3a03000 	mov	r3, #0	; 0x0
  5f4aac:	e1a0e00f 	mov	lr, pc
  5f4ab0:	e59cf014 	ldr	pc, [ip, #20]
  5f4ab4:	e1a00005 	mov	r0, r5
  5f4ab8:	ebfd4d42 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4abc:	e28dd008 	add	sp, sp, #8	; 0x8
  5f4ac0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
