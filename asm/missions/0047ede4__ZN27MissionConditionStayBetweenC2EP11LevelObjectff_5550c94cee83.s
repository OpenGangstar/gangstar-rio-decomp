/* _ZN27MissionConditionStayBetweenC2EP11LevelObjectff
 * MissionConditionStayBetween::MissionConditionStayBetween(LevelObject*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16286
 * Address: 0x0047ede4  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16286
 * Status: analysis listing
 */

0047ede4 <_ZN27MissionConditionStayBetweenC2EP11LevelObjectff>:
  47ede4:	e59fc08c 	ldr	ip, [pc, #140]	; 47ee78 <_ZN27MissionConditionStayBetweenC2EP11LevelObjectff+0x94>
  47ede8:	e92d4070 	push	{r4, r5, r6, lr}
  47edec:	e1a04000 	mov	r4, r0
  47edf0:	e59f0084 	ldr	r0, [pc, #132]	; 47ee7c <_ZN27MissionConditionStayBetweenC2EP11LevelObjectff+0x98>
  47edf4:	e08fc00c 	add	ip, pc, ip
  47edf8:	e584200c 	str	r2, [r4, #12]
  47edfc:	e3a05000 	mov	r5, #0	; 0x0
  47ee00:	e5841008 	str	r1, [r4, #8]
  47ee04:	e79c0000 	ldr	r0, [ip, r0]
  47ee08:	e5843010 	str	r3, [r4, #16]
  47ee0c:	e3e03000 	mvn	r3, #0	; 0x0
  47ee10:	e5c45018 	strb	r5, [r4, #24]
  47ee14:	e5843014 	str	r3, [r4, #20]
  47ee18:	e2803028 	add	r3, r0, #40	; 0x28
  47ee1c:	e2800008 	add	r0, r0, #8	; 0x8
  47ee20:	e8840009 	stm	r4, {r0, r3}
  47ee24:	ebfc2f33 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47ee28:	ebfe9534 	bl	424300 <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  47ee2c:	ebfc2f31 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47ee30:	e3a01001 	mov	r1, #1	; 0x1
  47ee34:	ebfe9524 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47ee38:	ebfc471b 	bl	390aac <_ZN12EventManager11getInstanceEv>
  47ee3c:	e2842004 	add	r2, r4, #4	; 0x4
  47ee40:	e3a01010 	mov	r1, #16	; 0x10
  47ee44:	eb0527f5 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  47ee48:	e1a01005 	mov	r1, r5
  47ee4c:	e5940008 	ldr	r0, [r4, #8]
  47ee50:	ebfd31ea 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47ee54:	e3a01001 	mov	r1, #1	; 0x1
  47ee58:	e1a02001 	mov	r2, r1
  47ee5c:	e5940008 	ldr	r0, [r4, #8]
  47ee60:	ebfe85a8 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47ee64:	ebfc46e8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47ee68:	e5941008 	ldr	r1, [r4, #8]
  47ee6c:	ebff5aa4 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47ee70:	e1a00004 	mov	r0, r4
  47ee74:	e8bd8070 	pop	{r4, r5, r6, pc}
  47ee78:	00a066b0 	.word	0x00a066b0
  47ee7c:	00001f78 	.word	0x00001f78
