/* _ZN27MissionConditionStayBetweenC1EP11LevelObjectff
 * MissionConditionStayBetween::MissionConditionStayBetween(LevelObject*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17982
 * Address: 0x0047ee80  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17982
 * Status: analysis listing
 */

0047ee80 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff>:
  47ee80:	e59fc08c 	ldr	ip, [pc, #140]	; 47ef14 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff+0x94>
  47ee84:	e92d4070 	push	{r4, r5, r6, lr}
  47ee88:	e1a04000 	mov	r4, r0
  47ee8c:	e59f0084 	ldr	r0, [pc, #132]	; 47ef18 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff+0x98>
  47ee90:	e08fc00c 	add	ip, pc, ip
  47ee94:	e584200c 	str	r2, [r4, #12]
  47ee98:	e3a05000 	mov	r5, #0	; 0x0
  47ee9c:	e5841008 	str	r1, [r4, #8]
  47eea0:	e79c0000 	ldr	r0, [ip, r0]
  47eea4:	e5843010 	str	r3, [r4, #16]
  47eea8:	e3e03000 	mvn	r3, #0	; 0x0
  47eeac:	e5c45018 	strb	r5, [r4, #24]
  47eeb0:	e5843014 	str	r3, [r4, #20]
  47eeb4:	e2803028 	add	r3, r0, #40	; 0x28
  47eeb8:	e2800008 	add	r0, r0, #8	; 0x8
  47eebc:	e8840009 	stm	r4, {r0, r3}
  47eec0:	ebfc2f0c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47eec4:	ebfe950d 	bl	424300 <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  47eec8:	ebfc2f0a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47eecc:	e3a01001 	mov	r1, #1	; 0x1
  47eed0:	ebfe94fd 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47eed4:	ebfc46f4 	bl	390aac <_ZN12EventManager11getInstanceEv>
  47eed8:	e2842004 	add	r2, r4, #4	; 0x4
  47eedc:	e3a01010 	mov	r1, #16	; 0x10
  47eee0:	eb0527ce 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  47eee4:	e1a01005 	mov	r1, r5
  47eee8:	e5940008 	ldr	r0, [r4, #8]
  47eeec:	ebfd31c3 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47eef0:	e3a01001 	mov	r1, #1	; 0x1
  47eef4:	e1a02001 	mov	r2, r1
  47eef8:	e5940008 	ldr	r0, [r4, #8]
  47eefc:	ebfe8581 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47ef00:	ebfc46c1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47ef04:	e5941008 	ldr	r1, [r4, #8]
  47ef08:	ebff5a7d 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47ef0c:	e1a00004 	mov	r0, r4
  47ef10:	e8bd8070 	pop	{r4, r5, r6, pc}
  47ef14:	00a06614 	.word	0x00a06614
  47ef18:	00001f78 	.word	0x00001f78
