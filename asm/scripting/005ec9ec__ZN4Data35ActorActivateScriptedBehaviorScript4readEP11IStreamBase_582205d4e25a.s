/* _ZN4Data35ActorActivateScriptedBehaviorScript4readEP11IStreamBase
 * Data::ActorActivateScriptedBehaviorScript::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25606
 * Address: 0x005ec9ec  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorActivateScriptedBehaviorScript
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25606
 * Status: analysis listing
 */

005ec9ec <_ZN4Data35ActorActivateScriptedBehaviorScript4readEP11IStreamBase>:
  5ec9ec:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ec9f0:	e1a04001 	mov	r4, r1
  5ec9f4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ec9f8:	e2801004 	add	r1, r0, #4	; 0x4
  5ec9fc:	e3a03000 	mov	r3, #0	; 0x0
  5eca00:	e1a05000 	mov	r5, r0
  5eca04:	e594c000 	ldr	ip, [r4]
  5eca08:	e1a00004 	mov	r0, r4
  5eca0c:	e3a02004 	mov	r2, #4	; 0x4
  5eca10:	e1a0e00f 	mov	lr, pc
  5eca14:	e59cf014 	ldr	pc, [ip, #20]
  5eca18:	e3a03001 	mov	r3, #1	; 0x1
  5eca1c:	e3530000 	cmp	r3, #0	; 0x0
  5eca20:	e58d3000 	str	r3, [sp]
  5eca24:	1a00000f 	bne	5eca68 <_ZN4Data35ActorActivateScriptedBehaviorScript4readEP11IStreamBase+0x7c>
  5eca28:	e2853005 	add	r3, r5, #5	; 0x5
  5eca2c:	e2852006 	add	r2, r5, #6	; 0x6
  5eca30:	e5d20001 	ldrb	r0, [r2, #1]
  5eca34:	e1520003 	cmp	r2, r3
  5eca38:	e5531001 	ldrb	r1, [r3, #-1]
  5eca3c:	e0201001 	eor	r1, r0, r1
  5eca40:	e5431001 	strb	r1, [r3, #-1]
  5eca44:	e5d20001 	ldrb	r0, [r2, #1]
  5eca48:	e0211000 	eor	r1, r1, r0
  5eca4c:	e5c21001 	strb	r1, [r2, #1]
  5eca50:	e5530001 	ldrb	r0, [r3, #-1]
  5eca54:	e2422001 	sub	r2, r2, #1	; 0x1
  5eca58:	e0211000 	eor	r1, r1, r0
  5eca5c:	e5431001 	strb	r1, [r3, #-1]
  5eca60:	e2833001 	add	r3, r3, #1	; 0x1
  5eca64:	8afffff1 	bhi	5eca30 <_ZN4Data35ActorActivateScriptedBehaviorScript4readEP11IStreamBase+0x44>
  5eca68:	e28d7004 	add	r7, sp, #4	; 0x4
  5eca6c:	e594c000 	ldr	ip, [r4]
  5eca70:	e3a02004 	mov	r2, #4	; 0x4
  5eca74:	e3a03000 	mov	r3, #0	; 0x0
  5eca78:	e1a00004 	mov	r0, r4
  5eca7c:	e1a01007 	mov	r1, r7
  5eca80:	e1a0e00f 	mov	lr, pc
  5eca84:	e59cf014 	ldr	pc, [ip, #20]
  5eca88:	e2856008 	add	r6, r5, #8	; 0x8
  5eca8c:	e1a00007 	mov	r0, r7
  5eca90:	eb00a5c2 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eca94:	e59d1004 	ldr	r1, [sp, #4]
  5eca98:	e1a00006 	mov	r0, r6
  5eca9c:	ebfd6fa1 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ecaa0:	e1a00006 	mov	r0, r6
  5ecaa4:	eb00ad0e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ecaa8:	e59d2004 	ldr	r2, [sp, #4]
  5ecaac:	e3a03000 	mov	r3, #0	; 0x0
  5ecab0:	e1a01000 	mov	r1, r0
  5ecab4:	e1a00004 	mov	r0, r4
  5ecab8:	ebf68a58 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ecabc:	e1a00004 	mov	r0, r4
  5ecac0:	e285100c 	add	r1, r5, #12	; 0xc
  5ecac4:	e594c000 	ldr	ip, [r4]
  5ecac8:	e3a02001 	mov	r2, #1	; 0x1
  5ecacc:	e3a03000 	mov	r3, #0	; 0x0
  5ecad0:	e1a0e00f 	mov	lr, pc
  5ecad4:	e59cf014 	ldr	pc, [ip, #20]
  5ecad8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ecadc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
