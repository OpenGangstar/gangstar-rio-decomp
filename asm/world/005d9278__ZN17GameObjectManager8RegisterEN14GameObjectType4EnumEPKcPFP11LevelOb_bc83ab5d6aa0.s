/* _ZN17GameObjectManager8RegisterEN14GameObjectType4EnumEPKcPFP11LevelObjectbEPFS5_R10DataStreambE
 * GameObjectManager::Register(GameObjectType::Enum, char const*, LevelObject* (*)(bool), LevelObject* (*)(DataStream&, bool))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 842
 * Address: 0x005d9278  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 842
 * Status: analysis listing
 */

005d9278 <_ZN17GameObjectManager8RegisterEN14GameObjectType4EnumEPKcPFP11LevelObjectbEPFS5_R10DataStreambE>:
  5d9278:	e59fc040 	ldr	ip, [pc, #64]	; 5d92c0 <_ZN17GameObjectManager8RegisterEN14GameObjectType4EnumEPKcPFP11LevelObjectbEPFS5_R10DataStreambE+0x48>
  5d927c:	e92d05f0 	push	{r4, r5, r6, r7, r8, sl}
  5d9280:	e79f500c 	ldr	r5, [pc, ip]
  5d9284:	e59fc038 	ldr	ip, [pc, #56]	; 5d92c4 <_ZN17GameObjectManager8RegisterEN14GameObjectType4EnumEPKcPFP11LevelObjectbEPFS5_R10DataStreambE+0x4c>
  5d9288:	e5954000 	ldr	r4, [r5]
  5d928c:	e79fc00c 	ldr	ip, [pc, ip]
  5d9290:	e284a001 	add	sl, r4, #1	; 0x1
  5d9294:	e1a07084 	lsl	r7, r4, #1
  5d9298:	e08c8204 	add	r8, ip, r4, lsl #4
  5d929c:	e2877001 	add	r7, r7, #1	; 0x1
  5d92a0:	e08c6187 	add	r6, ip, r7, lsl #3
  5d92a4:	e5863004 	str	r3, [r6, #4]
  5d92a8:	e78c2187 	str	r2, [ip, r7, lsl #3]
  5d92ac:	e5881004 	str	r1, [r8, #4]
  5d92b0:	e78c0204 	str	r0, [ip, r4, lsl #4]
  5d92b4:	e585a000 	str	sl, [r5]
  5d92b8:	e8bd05f0 	pop	{r4, r5, r6, r7, r8, sl}
  5d92bc:	e12fff1e 	bx	lr
  5d92c0:	008b0714 	.word	0x008b0714
  5d92c4:	008ae6ec 	.word	0x008ae6ec
