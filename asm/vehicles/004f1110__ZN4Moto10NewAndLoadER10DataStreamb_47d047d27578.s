/* _ZN4Moto10NewAndLoadER10DataStreamb
 * Moto::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11596
 * Address: 0x004f1110  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 11596
 * Status: analysis listing
 */

004f1110 <_ZN4Moto10NewAndLoadER10DataStreamb>:
  4f1110:	e59f20a0 	ldr	r2, [pc, #160]	; 4f11b8 <_ZN4Moto10NewAndLoadER10DataStreamb+0xa8>
  4f1114:	e59f30a0 	ldr	r3, [pc, #160]	; 4f11bc <_ZN4Moto10NewAndLoadER10DataStreamb+0xac>
  4f1118:	e08f2002 	add	r2, pc, r2
  4f111c:	e92d4070 	push	{r4, r5, r6, lr}
  4f1120:	e7923003 	ldr	r3, [r2, r3]
  4f1124:	e24dde17 	sub	sp, sp, #368	; 0x170
  4f1128:	e1a05000 	mov	r5, r0
  4f112c:	e1a06001 	mov	r6, r1
  4f1130:	e1a0000d 	mov	r0, sp
  4f1134:	e1a01005 	mov	r1, r5
  4f1138:	e283300c 	add	r3, r3, #12	; 0xc
  4f113c:	e3a02000 	mov	r2, #0	; 0x0
  4f1140:	e58d3124 	str	r3, [sp, #292]
  4f1144:	e58d20a4 	str	r2, [sp, #164]
  4f1148:	e1a0400d 	mov	r4, sp
  4f114c:	e58d3004 	str	r3, [sp, #4]
  4f1150:	e58d200c 	str	r2, [sp, #12]
  4f1154:	e58d2010 	str	r2, [sp, #16]
  4f1158:	e58d2014 	str	r2, [sp, #20]
  4f115c:	e58d3028 	str	r3, [sp, #40]
  4f1160:	e58d3030 	str	r3, [sp, #48]
  4f1164:	e58d3034 	str	r3, [sp, #52]
  4f1168:	e58d209c 	str	r2, [sp, #156]
  4f116c:	e58d20a0 	str	r2, [sp, #160]
  4f1170:	e58d30d4 	str	r3, [sp, #212]
  4f1174:	e58d3104 	str	r3, [sp, #260]
  4f1178:	ebff78cc 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  4f117c:	e1a00005 	mov	r0, r5
  4f1180:	eb011098 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4f1184:	e58d0168 	str	r0, [sp, #360]
  4f1188:	e1a00005 	mov	r0, r5
  4f118c:	eb011095 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4f1190:	e1a01006 	mov	r1, r6
  4f1194:	e58d016c 	str	r0, [sp, #364]
  4f1198:	e1a0000d 	mov	r0, sp
  4f119c:	eb000007 	bl	4f11c0 <_ZN4Moto10NewAndLoadERKN7Structs4MotoEb>
  4f11a0:	e1a05000 	mov	r5, r0
  4f11a4:	e1a0000d 	mov	r0, sp
  4f11a8:	eb008dcf 	bl	5148ec <_ZN7Structs7VehicleD2Ev>
  4f11ac:	e1a00005 	mov	r0, r5
  4f11b0:	e28dde17 	add	sp, sp, #368	; 0x170
  4f11b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f11b8:	0099438c 	.word	0x0099438c
  4f11bc:	000041b8 	.word	0x000041b8
