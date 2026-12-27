/* _ZN4Data15ActorStayWithin4readEP11IStreamBase
 * Data::ActorStayWithin::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6147
 * Address: 0x005f1058  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStayWithin
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6147
 * Status: analysis listing
 */

005f1058 <_ZN4Data15ActorStayWithin4readEP11IStreamBase>:
  5f1058:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f105c:	e1a04001 	mov	r4, r1
  5f1060:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f1064:	e2801004 	add	r1, r0, #4	; 0x4
  5f1068:	e3a03000 	mov	r3, #0	; 0x0
  5f106c:	e1a05000 	mov	r5, r0
  5f1070:	e594c000 	ldr	ip, [r4]
  5f1074:	e1a00004 	mov	r0, r4
  5f1078:	e3a02004 	mov	r2, #4	; 0x4
  5f107c:	e1a0e00f 	mov	lr, pc
  5f1080:	e59cf014 	ldr	pc, [ip, #20]
  5f1084:	e3a03001 	mov	r3, #1	; 0x1
  5f1088:	e3530000 	cmp	r3, #0	; 0x0
  5f108c:	e58d3000 	str	r3, [sp]
  5f1090:	1a00000f 	bne	5f10d4 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x7c>
  5f1094:	e2853005 	add	r3, r5, #5	; 0x5
  5f1098:	e2852006 	add	r2, r5, #6	; 0x6
  5f109c:	e5d20001 	ldrb	r0, [r2, #1]
  5f10a0:	e1520003 	cmp	r2, r3
  5f10a4:	e5531001 	ldrb	r1, [r3, #-1]
  5f10a8:	e0201001 	eor	r1, r0, r1
  5f10ac:	e5431001 	strb	r1, [r3, #-1]
  5f10b0:	e5d20001 	ldrb	r0, [r2, #1]
  5f10b4:	e0211000 	eor	r1, r1, r0
  5f10b8:	e5c21001 	strb	r1, [r2, #1]
  5f10bc:	e5530001 	ldrb	r0, [r3, #-1]
  5f10c0:	e2422001 	sub	r2, r2, #1	; 0x1
  5f10c4:	e0211000 	eor	r1, r1, r0
  5f10c8:	e5431001 	strb	r1, [r3, #-1]
  5f10cc:	e2833001 	add	r3, r3, #1	; 0x1
  5f10d0:	8afffff1 	bhi	5f109c <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x44>
  5f10d4:	e2857008 	add	r7, r5, #8	; 0x8
  5f10d8:	e594c000 	ldr	ip, [r4]
  5f10dc:	e3a02004 	mov	r2, #4	; 0x4
  5f10e0:	e3a03000 	mov	r3, #0	; 0x0
  5f10e4:	e1a00004 	mov	r0, r4
  5f10e8:	e1a01007 	mov	r1, r7
  5f10ec:	e1a0e00f 	mov	lr, pc
  5f10f0:	e59cf014 	ldr	pc, [ip, #20]
  5f10f4:	e285600c 	add	r6, r5, #12	; 0xc
  5f10f8:	e1a00007 	mov	r0, r7
  5f10fc:	e2857014 	add	r7, r5, #20	; 0x14
  5f1100:	ebfd5bb0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1104:	e594c000 	ldr	ip, [r4]
  5f1108:	e3a02004 	mov	r2, #4	; 0x4
  5f110c:	e3a03000 	mov	r3, #0	; 0x0
  5f1110:	e1a00004 	mov	r0, r4
  5f1114:	e1a01006 	mov	r1, r6
  5f1118:	e1a0e00f 	mov	lr, pc
  5f111c:	e59cf014 	ldr	pc, [ip, #20]
  5f1120:	e1a00006 	mov	r0, r6
  5f1124:	ebfd5ba7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1128:	e594c000 	ldr	ip, [r4]
  5f112c:	e3a02001 	mov	r2, #1	; 0x1
  5f1130:	e3a03000 	mov	r3, #0	; 0x0
  5f1134:	e1a00004 	mov	r0, r4
  5f1138:	e2851010 	add	r1, r5, #16	; 0x10
  5f113c:	e1a0e00f 	mov	lr, pc
  5f1140:	e59cf014 	ldr	pc, [ip, #20]
  5f1144:	e594c000 	ldr	ip, [r4]
  5f1148:	e3a02004 	mov	r2, #4	; 0x4
  5f114c:	e3a03000 	mov	r3, #0	; 0x0
  5f1150:	e1a00004 	mov	r0, r4
  5f1154:	e1a01007 	mov	r1, r7
  5f1158:	e1a0e00f 	mov	lr, pc
  5f115c:	e59cf014 	ldr	pc, [ip, #20]
  5f1160:	e2856018 	add	r6, r5, #24	; 0x18
  5f1164:	e1a00007 	mov	r0, r7
  5f1168:	e28d8004 	add	r8, sp, #4	; 0x4
  5f116c:	ebfd5b95 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1170:	e594c000 	ldr	ip, [r4]
  5f1174:	e3a02004 	mov	r2, #4	; 0x4
  5f1178:	e3a03000 	mov	r3, #0	; 0x0
  5f117c:	e1a00004 	mov	r0, r4
  5f1180:	e1a01006 	mov	r1, r6
  5f1184:	e1a0e00f 	mov	lr, pc
  5f1188:	e59cf014 	ldr	pc, [ip, #20]
  5f118c:	e1a00006 	mov	r0, r6
  5f1190:	ebfd5b8c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f1194:	e3a02004 	mov	r2, #4	; 0x4
  5f1198:	e3a03000 	mov	r3, #0	; 0x0
  5f119c:	e594c000 	ldr	ip, [r4]
  5f11a0:	e1a00004 	mov	r0, r4
  5f11a4:	e1a01008 	mov	r1, r8
  5f11a8:	e1a0e00f 	mov	lr, pc
  5f11ac:	e59cf014 	ldr	pc, [ip, #20]
  5f11b0:	e285501c 	add	r5, r5, #28	; 0x1c
  5f11b4:	e1a00008 	mov	r0, r8
  5f11b8:	eb0093f8 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f11bc:	e59d1004 	ldr	r1, [sp, #4]
  5f11c0:	e1a00005 	mov	r0, r5
  5f11c4:	ebfd5dd7 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f11c8:	e1a00005 	mov	r0, r5
  5f11cc:	eb009b44 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f11d0:	e59d2004 	ldr	r2, [sp, #4]
  5f11d4:	e3a03000 	mov	r3, #0	; 0x0
  5f11d8:	e1a01000 	mov	r1, r0
  5f11dc:	e1a00004 	mov	r0, r4
  5f11e0:	ebf6788e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f11e4:	e28dd008 	add	sp, sp, #8	; 0x8
  5f11e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
