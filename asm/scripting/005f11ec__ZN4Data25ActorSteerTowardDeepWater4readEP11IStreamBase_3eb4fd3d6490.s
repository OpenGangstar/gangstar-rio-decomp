/* _ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase
 * Data::ActorSteerTowardDeepWater::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31488
 * Address: 0x005f11ec  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSteerTowardDeepWater
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31488
 * Status: analysis listing
 */

005f11ec <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase>:
  5f11ec:	e92d4070 	push	{r4, r5, r6, lr}
  5f11f0:	e1a04001 	mov	r4, r1
  5f11f4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f11f8:	e2801004 	add	r1, r0, #4	; 0x4
  5f11fc:	e3a03000 	mov	r3, #0	; 0x0
  5f1200:	e1a05000 	mov	r5, r0
  5f1204:	e594c000 	ldr	ip, [r4]
  5f1208:	e1a00004 	mov	r0, r4
  5f120c:	e3a02004 	mov	r2, #4	; 0x4
  5f1210:	e1a0e00f 	mov	lr, pc
  5f1214:	e59cf014 	ldr	pc, [ip, #20]
  5f1218:	e3a03001 	mov	r3, #1	; 0x1
  5f121c:	e3530000 	cmp	r3, #0	; 0x0
  5f1220:	e58d3000 	str	r3, [sp]
  5f1224:	1a00000f 	bne	5f1268 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0x7c>
  5f1228:	e2853005 	add	r3, r5, #5	; 0x5
  5f122c:	e2852006 	add	r2, r5, #6	; 0x6
  5f1230:	e5d20001 	ldrb	r0, [r2, #1]
  5f1234:	e1530002 	cmp	r3, r2
  5f1238:	e5531001 	ldrb	r1, [r3, #-1]
  5f123c:	e0201001 	eor	r1, r0, r1
  5f1240:	e5431001 	strb	r1, [r3, #-1]
  5f1244:	e5d20001 	ldrb	r0, [r2, #1]
  5f1248:	e0211000 	eor	r1, r1, r0
  5f124c:	e5c21001 	strb	r1, [r2, #1]
  5f1250:	e5530001 	ldrb	r0, [r3, #-1]
  5f1254:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1258:	e0211000 	eor	r1, r1, r0
  5f125c:	e5431001 	strb	r1, [r3, #-1]
  5f1260:	e2833001 	add	r3, r3, #1	; 0x1
  5f1264:	3afffff1 	bcc	5f1230 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0x44>
  5f1268:	e28d6004 	add	r6, sp, #4	; 0x4
  5f126c:	e3a02004 	mov	r2, #4	; 0x4
  5f1270:	e3a03000 	mov	r3, #0	; 0x0
  5f1274:	e594c000 	ldr	ip, [r4]
  5f1278:	e1a00004 	mov	r0, r4
  5f127c:	e1a01006 	mov	r1, r6
  5f1280:	e1a0e00f 	mov	lr, pc
  5f1284:	e59cf014 	ldr	pc, [ip, #20]
  5f1288:	e2855008 	add	r5, r5, #8	; 0x8
  5f128c:	e1a00006 	mov	r0, r6
  5f1290:	eb0093c2 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1294:	e59d1004 	ldr	r1, [sp, #4]
  5f1298:	e1a00005 	mov	r0, r5
  5f129c:	ebfd5da1 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f12a0:	e1a00005 	mov	r0, r5
  5f12a4:	eb009b0e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f12a8:	e59d2004 	ldr	r2, [sp, #4]
  5f12ac:	e3a03000 	mov	r3, #0	; 0x0
  5f12b0:	e1a01000 	mov	r1, r0
  5f12b4:	e1a00004 	mov	r0, r4
  5f12b8:	ebf67858 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f12bc:	e28dd008 	add	sp, sp, #8	; 0x8
  5f12c0:	e8bd8070 	pop	{r4, r5, r6, pc}
