/* _ZN27MissionConditionStayBetweenD1Ev
 * MissionConditionStayBetween::~MissionConditionStayBetween()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35578
 * Address: 0x0047efe8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35578
 * Status: analysis listing
 */

0047efe8 <_ZN27MissionConditionStayBetweenD1Ev>:
  47efe8:	e59f30b4 	ldr	r3, [pc, #180]	; 47f0a4 <_ZN27MissionConditionStayBetweenD1Ev+0xbc>
  47efec:	e59f20b4 	ldr	r2, [pc, #180]	; 47f0a8 <_ZN27MissionConditionStayBetweenD1Ev+0xc0>
  47eff0:	e08f3003 	add	r3, pc, r3
  47eff4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47eff8:	e7932002 	ldr	r2, [r3, r2]
  47effc:	e1a05000 	mov	r5, r0
  47f000:	e1a04000 	mov	r4, r0
  47f004:	e2823028 	add	r3, r2, #40	; 0x28
  47f008:	e2822008 	add	r2, r2, #8	; 0x8
  47f00c:	e5802000 	str	r2, [r0]
  47f010:	e5a53004 	str	r3, [r5, #4]!
  47f014:	ebfc2eb7 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47f018:	e3a01000 	mov	r1, #0	; 0x0
  47f01c:	ebfe94aa 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47f020:	ebfc46a1 	bl	390aac <_ZN12EventManager11getInstanceEv>
  47f024:	e1a02005 	mov	r2, r5
  47f028:	e3a01010 	mov	r1, #16	; 0x10
  47f02c:	eb05278a 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  47f030:	e5940008 	ldr	r0, [r4, #8]
  47f034:	e3a01000 	mov	r1, #0	; 0x0
  47f038:	e3a02001 	mov	r2, #1	; 0x1
  47f03c:	ebfe8531 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47f040:	ebfc4671 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47f044:	e5947008 	ldr	r7, [r4, #8]
  47f048:	e1a06000 	mov	r6, r0
  47f04c:	e5b680fc 	ldr	r8, [r6, #252]!
  47f050:	e1580006 	cmp	r8, r6
  47f054:	0a000007 	beq	47f078 <_ZN27MissionConditionStayBetweenD1Ev+0x90>
  47f058:	e5983008 	ldr	r3, [r8, #8]
  47f05c:	e5985000 	ldr	r5, [r8]
  47f060:	e1570003 	cmp	r7, r3
  47f064:	0a000008 	beq	47f08c <_ZN27MissionConditionStayBetweenD1Ev+0xa4>
  47f068:	e1560005 	cmp	r6, r5
  47f06c:	e1a08005 	mov	r8, r5
  47f070:	1afffff8 	bne	47f058 <_ZN27MissionConditionStayBetweenD1Ev+0x70>
  47f074:	e5947008 	ldr	r7, [r4, #8]
  47f078:	e1a00007 	mov	r0, r7
  47f07c:	e3e01000 	mvn	r1, #0	; 0x0
  47f080:	ebfd315e 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47f084:	e1a00004 	mov	r0, r4
  47f088:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47f08c:	e1a00008 	mov	r0, r8
  47f090:	eb1ef0e8 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47f094:	e1a00008 	mov	r0, r8
  47f098:	e3a01000 	mov	r1, #0	; 0x0
  47f09c:	ebfc34b7 	bl	38c380 <_Z10CustomFreePvi>
  47f0a0:	eafffff0 	b	47f068 <_ZN27MissionConditionStayBetweenD1Ev+0x80>
  47f0a4:	00a064b4 	.word	0x00a064b4
  47f0a8:	00001f78 	.word	0x00001f78
