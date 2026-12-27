/* _ZN27MissionConditionStayBetweenD2Ev
 * MissionConditionStayBetween::~MissionConditionStayBetween()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1483
 * Address: 0x0047ef1c  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionStayBetween
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1483
 * Status: analysis listing
 */

0047ef1c <_ZN27MissionConditionStayBetweenD2Ev>:
  47ef1c:	e59f30b4 	ldr	r3, [pc, #180]	; 47efd8 <_ZN27MissionConditionStayBetweenD2Ev+0xbc>
  47ef20:	e59f20b4 	ldr	r2, [pc, #180]	; 47efdc <_ZN27MissionConditionStayBetweenD2Ev+0xc0>
  47ef24:	e08f3003 	add	r3, pc, r3
  47ef28:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47ef2c:	e7932002 	ldr	r2, [r3, r2]
  47ef30:	e1a05000 	mov	r5, r0
  47ef34:	e1a04000 	mov	r4, r0
  47ef38:	e2823028 	add	r3, r2, #40	; 0x28
  47ef3c:	e2822008 	add	r2, r2, #8	; 0x8
  47ef40:	e5802000 	str	r2, [r0]
  47ef44:	e5a53004 	str	r3, [r5, #4]!
  47ef48:	ebfc2eea 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47ef4c:	e3a01000 	mov	r1, #0	; 0x0
  47ef50:	ebfe94dd 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47ef54:	ebfc46d4 	bl	390aac <_ZN12EventManager11getInstanceEv>
  47ef58:	e1a02005 	mov	r2, r5
  47ef5c:	e3a01010 	mov	r1, #16	; 0x10
  47ef60:	eb0527bd 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  47ef64:	e5940008 	ldr	r0, [r4, #8]
  47ef68:	e3a01000 	mov	r1, #0	; 0x0
  47ef6c:	e3a02001 	mov	r2, #1	; 0x1
  47ef70:	ebfe8564 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47ef74:	ebfc46a4 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47ef78:	e5947008 	ldr	r7, [r4, #8]
  47ef7c:	e1a06000 	mov	r6, r0
  47ef80:	e5b680fc 	ldr	r8, [r6, #252]!
  47ef84:	e1580006 	cmp	r8, r6
  47ef88:	0a000007 	beq	47efac <_ZN27MissionConditionStayBetweenD2Ev+0x90>
  47ef8c:	e5983008 	ldr	r3, [r8, #8]
  47ef90:	e5985000 	ldr	r5, [r8]
  47ef94:	e1570003 	cmp	r7, r3
  47ef98:	0a000008 	beq	47efc0 <_ZN27MissionConditionStayBetweenD2Ev+0xa4>
  47ef9c:	e1560005 	cmp	r6, r5
  47efa0:	e1a08005 	mov	r8, r5
  47efa4:	1afffff8 	bne	47ef8c <_ZN27MissionConditionStayBetweenD2Ev+0x70>
  47efa8:	e5947008 	ldr	r7, [r4, #8]
  47efac:	e1a00007 	mov	r0, r7
  47efb0:	e3e01000 	mvn	r1, #0	; 0x0
  47efb4:	ebfd3191 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  47efb8:	e1a00004 	mov	r0, r4
  47efbc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47efc0:	e1a00008 	mov	r0, r8
  47efc4:	eb1ef11b 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47efc8:	e1a00008 	mov	r0, r8
  47efcc:	e3a01000 	mov	r1, #0	; 0x0
  47efd0:	ebfc34ea 	bl	38c380 <_Z10CustomFreePvi>
  47efd4:	eafffff0 	b	47ef9c <_ZN27MissionConditionStayBetweenD2Ev+0x80>
  47efd8:	00a06580 	.word	0x00a06580
  47efdc:	00001f78 	.word	0x00001f78
