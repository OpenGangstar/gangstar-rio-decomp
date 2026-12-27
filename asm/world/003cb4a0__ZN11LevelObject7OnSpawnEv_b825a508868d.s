/* _ZN11LevelObject7OnSpawnEv
 * LevelObject::OnSpawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13450
 * Address: 0x003cb4a0  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 13450
 * Status: analysis listing
 */

003cb4a0 <_ZN11LevelObject7OnSpawnEv>:
  3cb4a0:	e92d4010 	push	{r4, lr}
  3cb4a4:	e3a03000 	mov	r3, #0	; 0x0
  3cb4a8:	e5902050 	ldr	r2, [r0, #80]
  3cb4ac:	e1a04000 	mov	r4, r0
  3cb4b0:	e5803018 	str	r3, [r0, #24]
  3cb4b4:	e59f308c 	ldr	r3, [pc, #140]	; 3cb548 <_ZN11LevelObject7OnSpawnEv+0xa8>
  3cb4b8:	e5901008 	ldr	r1, [r0, #8]
  3cb4bc:	e1a00302 	lsl	r0, r2, #6
  3cb4c0:	e79f3003 	ldr	r3, [pc, r3]
  3cb4c4:	e3811081 	orr	r1, r1, #129	; 0x81
  3cb4c8:	e0402182 	sub	r2, r0, r2, lsl #3
  3cb4cc:	e3c11a01 	bic	r1, r1, #4096	; 0x1000
  3cb4d0:	e5841008 	str	r1, [r4, #8]
  3cb4d4:	e5933010 	ldr	r3, [r3, #16]
  3cb4d8:	e0833002 	add	r3, r3, r2
  3cb4dc:	e5932028 	ldr	r2, [r3, #40]
  3cb4e0:	e5933024 	ldr	r3, [r3, #36]
  3cb4e4:	e1530002 	cmp	r3, r2
  3cb4e8:	0a00000f 	beq	3cb52c <_ZN11LevelObject7OnSpawnEv+0x8c>
  3cb4ec:	e5933000 	ldr	r3, [r3]
  3cb4f0:	e3530000 	cmp	r3, #0	; 0x0
  3cb4f4:	ba00000c 	blt	3cb52c <_ZN11LevelObject7OnSpawnEv+0x8c>
  3cb4f8:	e594304c 	ldr	r3, [r4, #76]
  3cb4fc:	e5d33020 	ldrb	r3, [r3, #32]
  3cb500:	e3530000 	cmp	r3, #0	; 0x0
  3cb504:	1a000008 	bne	3cb52c <_ZN11LevelObject7OnSpawnEv+0x8c>
  3cb508:	e3811020 	orr	r1, r1, #32	; 0x20
  3cb50c:	e5841008 	str	r1, [r4, #8]
  3cb510:	ebfefd78 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3cb514:	e59000c8 	ldr	r0, [r0, #200]
  3cb518:	e3500000 	cmp	r0, #0	; 0x0
  3cb51c:	0a000002 	beq	3cb52c <_ZN11LevelObject7OnSpawnEv+0x8c>
  3cb520:	e1a01004 	mov	r1, r4
  3cb524:	e3a02001 	mov	r2, #1	; 0x1
  3cb528:	eb01a512 	bl	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  3cb52c:	eb02f6fd 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  3cb530:	e5903004 	ldr	r3, [r0, #4]
  3cb534:	e1a00004 	mov	r0, r4
  3cb538:	e59330e4 	ldr	r3, [r3, #228]
  3cb53c:	e5d31008 	ldrb	r1, [r3, #8]
  3cb540:	e8bd4010 	pop	{r4, lr}
  3cb544:	ea000a53 	b	3cde98 <_ZN11LevelObject21updateShaderTechniqueEb>
  3cb548:	00abd5e4 	.word	0x00abd5e4
