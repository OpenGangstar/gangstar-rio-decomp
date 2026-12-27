/* _ZN4Data18ActorCanCombatMove4readEP11IStreamBase
 * Data::ActorCanCombatMove::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29042
 * Address: 0x005ecfd8  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCanCombatMove
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29042
 * Status: analysis listing
 */

005ecfd8 <_ZN4Data18ActorCanCombatMove4readEP11IStreamBase>:
  5ecfd8:	e92d4070 	push	{r4, r5, r6, lr}
  5ecfdc:	e1a04001 	mov	r4, r1
  5ecfe0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ecfe4:	e2801004 	add	r1, r0, #4	; 0x4
  5ecfe8:	e3a03000 	mov	r3, #0	; 0x0
  5ecfec:	e1a05000 	mov	r5, r0
  5ecff0:	e594c000 	ldr	ip, [r4]
  5ecff4:	e1a00004 	mov	r0, r4
  5ecff8:	e3a02004 	mov	r2, #4	; 0x4
  5ecffc:	e1a0e00f 	mov	lr, pc
  5ed000:	e59cf014 	ldr	pc, [ip, #20]
  5ed004:	e3a03001 	mov	r3, #1	; 0x1
  5ed008:	e3530000 	cmp	r3, #0	; 0x0
  5ed00c:	e58d3000 	str	r3, [sp]
  5ed010:	1a00000f 	bne	5ed054 <_ZN4Data18ActorCanCombatMove4readEP11IStreamBase+0x7c>
  5ed014:	e2853005 	add	r3, r5, #5	; 0x5
  5ed018:	e2852006 	add	r2, r5, #6	; 0x6
  5ed01c:	e5d20001 	ldrb	r0, [r2, #1]
  5ed020:	e1520003 	cmp	r2, r3
  5ed024:	e5531001 	ldrb	r1, [r3, #-1]
  5ed028:	e0201001 	eor	r1, r0, r1
  5ed02c:	e5431001 	strb	r1, [r3, #-1]
  5ed030:	e5d20001 	ldrb	r0, [r2, #1]
  5ed034:	e0211000 	eor	r1, r1, r0
  5ed038:	e5c21001 	strb	r1, [r2, #1]
  5ed03c:	e5530001 	ldrb	r0, [r3, #-1]
  5ed040:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed044:	e0211000 	eor	r1, r1, r0
  5ed048:	e5431001 	strb	r1, [r3, #-1]
  5ed04c:	e2833001 	add	r3, r3, #1	; 0x1
  5ed050:	8afffff1 	bhi	5ed01c <_ZN4Data18ActorCanCombatMove4readEP11IStreamBase+0x44>
  5ed054:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed058:	e594c000 	ldr	ip, [r4]
  5ed05c:	e3a02001 	mov	r2, #1	; 0x1
  5ed060:	e3a03000 	mov	r3, #0	; 0x0
  5ed064:	e1a00004 	mov	r0, r4
  5ed068:	e2851008 	add	r1, r5, #8	; 0x8
  5ed06c:	e1a0e00f 	mov	lr, pc
  5ed070:	e59cf014 	ldr	pc, [ip, #20]
  5ed074:	e3a02004 	mov	r2, #4	; 0x4
  5ed078:	e3a03000 	mov	r3, #0	; 0x0
  5ed07c:	e594c000 	ldr	ip, [r4]
  5ed080:	e1a00004 	mov	r0, r4
  5ed084:	e1a01006 	mov	r1, r6
  5ed088:	e1a0e00f 	mov	lr, pc
  5ed08c:	e59cf014 	ldr	pc, [ip, #20]
  5ed090:	e285500c 	add	r5, r5, #12	; 0xc
  5ed094:	e1a00006 	mov	r0, r6
  5ed098:	eb00a440 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed09c:	e59d1004 	ldr	r1, [sp, #4]
  5ed0a0:	e1a00005 	mov	r0, r5
  5ed0a4:	ebfd6e1f 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed0a8:	e1a00005 	mov	r0, r5
  5ed0ac:	eb00ab8c 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed0b0:	e59d2004 	ldr	r2, [sp, #4]
  5ed0b4:	e3a03000 	mov	r3, #0	; 0x0
  5ed0b8:	e1a01000 	mov	r1, r0
  5ed0bc:	e1a00004 	mov	r0, r4
  5ed0c0:	ebf688d6 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed0c4:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed0c8:	e8bd8070 	pop	{r4, r5, r6, pc}
