/* _ZN15WorldDescriptorC1Ei
 * WorldDescriptor::WorldDescriptor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11899
 * Address: 0x003f121c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11899
 * Status: analysis listing
 */

003f121c <_ZN15WorldDescriptorC1Ei>:
  3f121c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3f1220:	e59f60e4 	ldr	r6, [pc, #228]	; 3f130c <_ZN15WorldDescriptorC1Ei+0xf0>
  3f1224:	e59f20e4 	ldr	r2, [pc, #228]	; 3f1310 <_ZN15WorldDescriptorC1Ei+0xf4>
  3f1228:	e24dde43 	sub	sp, sp, #1072	; 0x430
  3f122c:	e08f6006 	add	r6, pc, r6
  3f1230:	e59f30dc 	ldr	r3, [pc, #220]	; 3f1314 <_ZN15WorldDescriptorC1Ei+0xf8>
  3f1234:	e24dd008 	sub	sp, sp, #8	; 0x8
  3f1238:	e1a04000 	mov	r4, r0
  3f123c:	e7968002 	ldr	r8, [r6, r2]
  3f1240:	e28d7018 	add	r7, sp, #24	; 0x18
  3f1244:	e7963003 	ldr	r3, [r6, r3]
  3f1248:	e2477004 	sub	r7, r7, #4	; 0x4
  3f124c:	e28d5008 	add	r5, sp, #8	; 0x8
  3f1250:	e1a00007 	mov	r0, r7
  3f1254:	e5982000 	ldr	r2, [r8]
  3f1258:	e283300c 	add	r3, r3, #12	; 0xc
  3f125c:	e2455004 	sub	r5, r5, #4	; 0x4
  3f1260:	e5843014 	str	r3, [r4, #20]
  3f1264:	e5843004 	str	r3, [r4, #4]
  3f1268:	e5843008 	str	r3, [r4, #8]
  3f126c:	e584300c 	str	r3, [r4, #12]
  3f1270:	e58d2434 	str	r2, [sp, #1076]
  3f1274:	eb0513c2 	bl	536184 <_ZN9ResStreamC1Ei>
  3f1278:	e3a02001 	mov	r2, #1	; 0x1
  3f127c:	e1a01007 	mov	r1, r7
  3f1280:	e1a00005 	mov	r0, r5
  3f1284:	eb050ff8 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3f1288:	e1a00005 	mov	r0, r5
  3f128c:	eb051055 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3f1290:	e1a01004 	mov	r1, r4
  3f1294:	e4810004 	str	r0, [r1], #4
  3f1298:	e1a00005 	mov	r0, r5
  3f129c:	eb0510ec 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f12a0:	e1a00005 	mov	r0, r5
  3f12a4:	e2841008 	add	r1, r4, #8	; 0x8
  3f12a8:	eb0510e9 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f12ac:	e284100c 	add	r1, r4, #12	; 0xc
  3f12b0:	e1a00005 	mov	r0, r5
  3f12b4:	eb0510e6 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f12b8:	e1a00005 	mov	r0, r5
  3f12bc:	eb051049 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3f12c0:	e2841014 	add	r1, r4, #20	; 0x14
  3f12c4:	e5840010 	str	r0, [r4, #16]
  3f12c8:	e1a00005 	mov	r0, r5
  3f12cc:	eb0510e0 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f12d0:	e59f3040 	ldr	r3, [pc, #64]	; 3f1318 <_ZN15WorldDescriptorC1Ei+0xfc>
  3f12d4:	e1a00007 	mov	r0, r7
  3f12d8:	e7963003 	ldr	r3, [r6, r3]
  3f12dc:	e2833008 	add	r3, r3, #8	; 0x8
  3f12e0:	e58d3004 	str	r3, [sp, #4]
  3f12e4:	eb051406 	bl	536304 <_ZN9ResStreamD1Ev>
  3f12e8:	e59d2434 	ldr	r2, [sp, #1076]
  3f12ec:	e5983000 	ldr	r3, [r8]
  3f12f0:	e1a00004 	mov	r0, r4
  3f12f4:	e1520003 	cmp	r2, r3
  3f12f8:	1a000002 	bne	3f1308 <_ZN15WorldDescriptorC1Ei+0xec>
  3f12fc:	e28dd038 	add	sp, sp, #56	; 0x38
  3f1300:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3f1304:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f1308:	ebfdfdc7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3f130c:	00a94278 	.word	0x00a94278
  3f1310:	00004038 	.word	0x00004038
  3f1314:	000041b8 	.word	0x000041b8
  3f1318:	00003058 	.word	0x00003058
