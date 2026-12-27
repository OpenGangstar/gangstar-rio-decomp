/* _ZN13ScriptManager12updateFadingEi
 * ScriptManager::updateFading(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29695
 * Address: 0x0055b284  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 29695
 * Status: analysis listing
 */

0055b284 <_ZN13ScriptManager12updateFadingEi>:
  55b284:	e59f30e0 	ldr	r3, [pc, #224]	; 55b36c <_ZN13ScriptManager12updateFadingEi+0xe8>
  55b288:	e59f20e0 	ldr	r2, [pc, #224]	; 55b370 <_ZN13ScriptManager12updateFadingEi+0xec>
  55b28c:	e08f3003 	add	r3, pc, r3
  55b290:	e92d4010 	push	{r4, lr}
  55b294:	e7932002 	ldr	r2, [r3, r2]
  55b298:	e5920000 	ldr	r0, [r2]
  55b29c:	e0610000 	rsb	r0, r1, r0
  55b2a0:	e5820000 	str	r0, [r2]
  55b2a4:	e3500000 	cmp	r0, #0	; 0x0
  55b2a8:	da000011 	ble	55b2f4 <_ZN13ScriptManager12updateFadingEi+0x70>
  55b2ac:	e59f20c0 	ldr	r2, [pc, #192]	; 55b374 <_ZN13ScriptManager12updateFadingEi+0xf0>
  55b2b0:	e7932002 	ldr	r2, [r3, r2]
  55b2b4:	e5922000 	ldr	r2, [r2]
  55b2b8:	e3520001 	cmp	r2, #1	; 0x1
  55b2bc:	0a00001c 	beq	55b334 <_ZN13ScriptManager12updateFadingEi+0xb0>
  55b2c0:	e3520002 	cmp	r2, #2	; 0x2
  55b2c4:	18bd8010 	popne	{r4, pc}
  55b2c8:	e3e020fe 	mvn	r2, #254	; 0xfe
  55b2cc:	e59f10a4 	ldr	r1, [pc, #164]	; 55b378 <_ZN13ScriptManager12updateFadingEi+0xf4>
  55b2d0:	e0000092 	mul	r0, r2, r0
  55b2d4:	e59f20a0 	ldr	r2, [pc, #160]	; 55b37c <_ZN13ScriptManager12updateFadingEi+0xf8>
  55b2d8:	e7934001 	ldr	r4, [r3, r1]
  55b2dc:	e7932002 	ldr	r2, [r3, r2]
  55b2e0:	e5921000 	ldr	r1, [r2]
  55b2e4:	ebf89891 	bl	381530 <__aeabi_idiv>
  55b2e8:	e28000ff 	add	r0, r0, #255	; 0xff
  55b2ec:	e5840000 	str	r0, [r4]
  55b2f0:	e8bd8010 	pop	{r4, pc}
  55b2f4:	e59f2078 	ldr	r2, [pc, #120]	; 55b374 <_ZN13ScriptManager12updateFadingEi+0xf0>
  55b2f8:	e7931002 	ldr	r1, [r3, r2]
  55b2fc:	e5911000 	ldr	r1, [r1]
  55b300:	e3510002 	cmp	r1, #2	; 0x2
  55b304:	0a000005 	beq	55b320 <_ZN13ScriptManager12updateFadingEi+0x9c>
  55b308:	e3510001 	cmp	r1, #1	; 0x1
  55b30c:	0a000011 	beq	55b358 <_ZN13ScriptManager12updateFadingEi+0xd4>
  55b310:	e7933002 	ldr	r3, [r3, r2]
  55b314:	e3a02000 	mov	r2, #0	; 0x0
  55b318:	e5832000 	str	r2, [r3]
  55b31c:	e8bd8010 	pop	{r4, pc}
  55b320:	e59f1050 	ldr	r1, [pc, #80]	; 55b378 <_ZN13ScriptManager12updateFadingEi+0xf4>
  55b324:	e3a000ff 	mov	r0, #255	; 0xff
  55b328:	e7931001 	ldr	r1, [r3, r1]
  55b32c:	e5810000 	str	r0, [r1]
  55b330:	eafffff6 	b	55b310 <_ZN13ScriptManager12updateFadingEi+0x8c>
  55b334:	e59f2040 	ldr	r2, [pc, #64]	; 55b37c <_ZN13ScriptManager12updateFadingEi+0xf8>
  55b338:	e0600400 	rsb	r0, r0, r0, lsl #8
  55b33c:	e59f1034 	ldr	r1, [pc, #52]	; 55b378 <_ZN13ScriptManager12updateFadingEi+0xf4>
  55b340:	e7932002 	ldr	r2, [r3, r2]
  55b344:	e7934001 	ldr	r4, [r3, r1]
  55b348:	e5921000 	ldr	r1, [r2]
  55b34c:	ebf89877 	bl	381530 <__aeabi_idiv>
  55b350:	e5840000 	str	r0, [r4]
  55b354:	e8bd8010 	pop	{r4, pc}
  55b358:	e59f1018 	ldr	r1, [pc, #24]	; 55b378 <_ZN13ScriptManager12updateFadingEi+0xf4>
  55b35c:	e3a00000 	mov	r0, #0	; 0x0
  55b360:	e7931001 	ldr	r1, [r3, r1]
  55b364:	e5810000 	str	r0, [r1]
  55b368:	eaffffe8 	b	55b310 <_ZN13ScriptManager12updateFadingEi+0x8c>
  55b36c:	0092a218 	.word	0x0092a218
  55b370:	00000db4 	.word	0x00000db4
  55b374:	000033d0 	.word	0x000033d0
  55b378:	000015a4 	.word	0x000015a4
  55b37c:	0000393c 	.word	0x0000393c
