/* _ZN15WorldDescriptorC2Ei
 * WorldDescriptor::WorldDescriptor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22843
 * Address: 0x003f111c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22843
 * Status: analysis listing
 */

003f111c <_ZN15WorldDescriptorC2Ei>:
  3f111c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3f1120:	e59f60e4 	ldr	r6, [pc, #228]	; 3f120c <_ZN15WorldDescriptorC2Ei+0xf0>
  3f1124:	e59f20e4 	ldr	r2, [pc, #228]	; 3f1210 <_ZN15WorldDescriptorC2Ei+0xf4>
  3f1128:	e24dde43 	sub	sp, sp, #1072	; 0x430
  3f112c:	e08f6006 	add	r6, pc, r6
  3f1130:	e59f30dc 	ldr	r3, [pc, #220]	; 3f1214 <_ZN15WorldDescriptorC2Ei+0xf8>
  3f1134:	e24dd008 	sub	sp, sp, #8	; 0x8
  3f1138:	e1a04000 	mov	r4, r0
  3f113c:	e7968002 	ldr	r8, [r6, r2]
  3f1140:	e28d7018 	add	r7, sp, #24	; 0x18
  3f1144:	e7963003 	ldr	r3, [r6, r3]
  3f1148:	e2477004 	sub	r7, r7, #4	; 0x4
  3f114c:	e28d5008 	add	r5, sp, #8	; 0x8
  3f1150:	e1a00007 	mov	r0, r7
  3f1154:	e5982000 	ldr	r2, [r8]
  3f1158:	e283300c 	add	r3, r3, #12	; 0xc
  3f115c:	e2455004 	sub	r5, r5, #4	; 0x4
  3f1160:	e5843014 	str	r3, [r4, #20]
  3f1164:	e5843004 	str	r3, [r4, #4]
  3f1168:	e5843008 	str	r3, [r4, #8]
  3f116c:	e584300c 	str	r3, [r4, #12]
  3f1170:	e58d2434 	str	r2, [sp, #1076]
  3f1174:	eb051402 	bl	536184 <_ZN9ResStreamC1Ei>
  3f1178:	e3a02001 	mov	r2, #1	; 0x1
  3f117c:	e1a01007 	mov	r1, r7
  3f1180:	e1a00005 	mov	r0, r5
  3f1184:	eb051038 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3f1188:	e1a00005 	mov	r0, r5
  3f118c:	eb051095 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3f1190:	e1a01004 	mov	r1, r4
  3f1194:	e4810004 	str	r0, [r1], #4
  3f1198:	e1a00005 	mov	r0, r5
  3f119c:	eb05112c 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f11a0:	e1a00005 	mov	r0, r5
  3f11a4:	e2841008 	add	r1, r4, #8	; 0x8
  3f11a8:	eb051129 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f11ac:	e284100c 	add	r1, r4, #12	; 0xc
  3f11b0:	e1a00005 	mov	r0, r5
  3f11b4:	eb051126 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f11b8:	e1a00005 	mov	r0, r5
  3f11bc:	eb051089 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3f11c0:	e2841014 	add	r1, r4, #20	; 0x14
  3f11c4:	e5840010 	str	r0, [r4, #16]
  3f11c8:	e1a00005 	mov	r0, r5
  3f11cc:	eb051120 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f11d0:	e59f3040 	ldr	r3, [pc, #64]	; 3f1218 <_ZN15WorldDescriptorC2Ei+0xfc>
  3f11d4:	e1a00007 	mov	r0, r7
  3f11d8:	e7963003 	ldr	r3, [r6, r3]
  3f11dc:	e2833008 	add	r3, r3, #8	; 0x8
  3f11e0:	e58d3004 	str	r3, [sp, #4]
  3f11e4:	eb051446 	bl	536304 <_ZN9ResStreamD1Ev>
  3f11e8:	e59d2434 	ldr	r2, [sp, #1076]
  3f11ec:	e5983000 	ldr	r3, [r8]
  3f11f0:	e1a00004 	mov	r0, r4
  3f11f4:	e1520003 	cmp	r2, r3
  3f11f8:	1a000002 	bne	3f1208 <_ZN15WorldDescriptorC2Ei+0xec>
  3f11fc:	e28dd038 	add	sp, sp, #56	; 0x38
  3f1200:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3f1204:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f1208:	ebfdfe07 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3f120c:	00a94378 	.word	0x00a94378
  3f1210:	00004038 	.word	0x00004038
  3f1214:	000041b8 	.word	0x000041b8
  3f1218:	00003058 	.word	0x00003058
