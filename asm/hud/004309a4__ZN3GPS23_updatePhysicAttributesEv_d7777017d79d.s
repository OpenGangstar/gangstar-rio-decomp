/* _ZN3GPS23_updatePhysicAttributesEv
 * GPS::_updatePhysicAttributes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14376
 * Address: 0x004309a4  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 14376
 * Status: analysis listing
 */

004309a4 <_ZN3GPS23_updatePhysicAttributesEv>:
  4309a4:	e59f3084 	ldr	r3, [pc, #132]	; 430a30 <_ZN3GPS23_updatePhysicAttributesEv+0x8c>
  4309a8:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  4309ac:	e79f3003 	ldr	r3, [pc, r3]
  4309b0:	e1a04000 	mov	r4, r0
  4309b4:	e5933000 	ldr	r3, [r3]
  4309b8:	e3530000 	cmp	r3, #0	; 0x0
  4309bc:	0a000007 	beq	4309e0 <_ZN3GPS23_updatePhysicAttributesEv+0x3c>
  4309c0:	e30028b8 	movw	r2, #2232	; 0x8b8
  4309c4:	e3a08c01 	mov	r8, #256	; 0x100
  4309c8:	e3a09000 	mov	r9, #0	; 0x0
  4309cc:	e18360d2 	ldrd	r6, [r3, r2]
  4309d0:	e0060008 	and	r0, r6, r8
  4309d4:	e0071009 	and	r1, r7, r9
  4309d8:	e3500c01 	cmp	r0, #256	; 0x100
  4309dc:	0a000002 	beq	4309ec <_ZN3GPS23_updatePhysicAttributesEv+0x48>
  4309e0:	e593302c 	ldr	r3, [r3, #44]
  4309e4:	e5843000 	str	r3, [r4]
  4309e8:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  4309ec:	e3510000 	cmp	r1, #0	; 0x0
  4309f0:	1afffffa 	bne	4309e0 <_ZN3GPS23_updatePhysicAttributesEv+0x3c>
  4309f4:	e3a08502 	mov	r8, #8388608	; 0x800000
  4309f8:	e3a09000 	mov	r9, #0	; 0x0
  4309fc:	e0060008 	and	r0, r6, r8
  430a00:	e0071009 	and	r1, r7, r9
  430a04:	e3500502 	cmp	r0, #8388608	; 0x800000
  430a08:	1afffff4 	bne	4309e0 <_ZN3GPS23_updatePhysicAttributesEv+0x3c>
  430a0c:	e3510000 	cmp	r1, #0	; 0x0
  430a10:	1afffff2 	bne	4309e0 <_ZN3GPS23_updatePhysicAttributesEv+0x3c>
  430a14:	e1a00003 	mov	r0, r3
  430a18:	e5933000 	ldr	r3, [r3]
  430a1c:	e1a0e00f 	mov	lr, pc
  430a20:	e593f140 	ldr	pc, [r3, #320]
  430a24:	e590302c 	ldr	r3, [r0, #44]
  430a28:	e5843000 	str	r3, [r4]
  430a2c:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  430a30:	00a58240 	.word	0x00a58240
