/* _ZN3NPC4initEv
 * NPC::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12802
 * Address: 0x004a8058  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12802
 * Status: analysis listing
 */

004a8058 <_ZN3NPC4initEv>:
  4a8058:	e92d4070 	push	{r4, r5, r6, lr}
  4a805c:	e1a04000 	mov	r4, r0
  4a8060:	e24dd008 	sub	sp, sp, #8	; 0x8
  4a8064:	eb032f3a 	bl	573d54 <_ZN9Character4initEv>
  4a8068:	e5943008 	ldr	r3, [r4, #8]
  4a806c:	e3130081 	tst	r3, #129	; 0x81
  4a8070:	0a000001 	beq	4a807c <_ZN3NPC4initEv+0x24>
  4a8074:	e1a00004 	mov	r0, r4
  4a8078:	eb031a66 	bl	56ea18 <_ZN9Character10initPhysicEv>
  4a807c:	e5943024 	ldr	r3, [r4, #36]
  4a8080:	e3530000 	cmp	r3, #0	; 0x0
  4a8084:	0a00000f 	beq	4a80c8 <_ZN3NPC4initEv+0x70>
  4a8088:	e5943000 	ldr	r3, [r4]
  4a808c:	e1a00004 	mov	r0, r4
  4a8090:	e1a0e00f 	mov	lr, pc
  4a8094:	e593f08c 	ldr	pc, [r3, #140]
  4a8098:	e3500000 	cmp	r0, #0	; 0x0
  4a809c:	0a000009 	beq	4a80c8 <_ZN3NPC4initEv+0x70>
  4a80a0:	e5943024 	ldr	r3, [r4, #36]
  4a80a4:	e59f2088 	ldr	r2, [pc, #136]	; 4a8134 <_ZN3NPC4initEv+0xdc>
  4a80a8:	e79f0002 	ldr	r0, [pc, r2]
  4a80ac:	e59350d8 	ldr	r5, [r3, #216]
  4a80b0:	ebfd1850 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4a80b4:	e1550000 	cmp	r5, r0
  4a80b8:	0a000002 	beq	4a80c8 <_ZN3NPC4initEv+0x70>
  4a80bc:	e1a00004 	mov	r0, r4
  4a80c0:	e3a01001 	mov	r1, #1	; 0x1
  4a80c4:	eb032dd9 	bl	573830 <_ZN9Character15reparentToWorldEb>
  4a80c8:	e59fc068 	ldr	ip, [pc, #104]	; 4a8138 <_ZN3NPC4initEv+0xe0>
  4a80cc:	e3a0104f 	mov	r1, #79	; 0x4f
  4a80d0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4a80d4:	e3a0307d 	mov	r3, #125	; 0x7d
  4a80d8:	e1a00004 	mov	r0, r4
  4a80dc:	e3a05000 	mov	r5, #0	; 0x0
  4a80e0:	e79f600c 	ldr	r6, [pc, ip]
  4a80e4:	e58d5004 	str	r5, [sp, #4]
  4a80e8:	e58d6000 	str	r6, [sp]
  4a80ec:	eb033c63 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4a80f0:	e3a01059 	mov	r1, #89	; 0x59
  4a80f4:	e3a0307d 	mov	r3, #125	; 0x7d
  4a80f8:	e1a00004 	mov	r0, r4
  4a80fc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4a8100:	e58d6000 	str	r6, [sp]
  4a8104:	e58d5004 	str	r5, [sp, #4]
  4a8108:	eb033c5c 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4a810c:	e30038b8 	movw	r3, #2232	; 0x8b8
  4a8110:	e5845b0c 	str	r5, [r4, #2828]
  4a8114:	e58456f0 	str	r5, [r4, #1776]
  4a8118:	e3a00000 	mov	r0, #0	; 0x0
  4a811c:	e3a01000 	mov	r1, #0	; 0x0
  4a8120:	e18400f3 	strd	r0, [r4, r3]
  4a8124:	e5845888 	str	r5, [r4, #2184]
  4a8128:	e584588c 	str	r5, [r4, #2188]
  4a812c:	e28dd008 	add	sp, sp, #8	; 0x8
  4a8130:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a8134:	009df9b0 	.word	0x009df9b0
  4a8138:	009df704 	.word	0x009df704
