/* _ZN8TrailMgr14AllocTrailListEPP5Traili
 * TrailMgr::AllocTrailList(Trail**, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21843
 * Address: 0x00465df0  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21843
 * Status: analysis listing
 */

00465df0 <_ZN8TrailMgr14AllocTrailListEPP5Traili>:
  465df0:	e92d07f0 	push	{r4, r5, r6, r7, r8, r9, sl}
  465df4:	e590c168 	ldr	ip, [r0, #360]
  465df8:	e35c0000 	cmp	ip, #0	; 0x0
  465dfc:	e1a0700c 	mov	r7, ip
  465e00:	d3a08000 	movle	r8, #0	; 0x0
  465e04:	da000011 	ble	465e50 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x60>
  465e08:	e3a03000 	mov	r3, #0	; 0x0
  465e0c:	e2805f59 	add	r5, r0, #356	; 0x164
  465e10:	e1a04000 	mov	r4, r0
  465e14:	e1a08003 	mov	r8, r3
  465e18:	e3a09058 	mov	r9, #88	; 0x58
  465e1c:	e3a0a001 	mov	sl, #1	; 0x1
  465e20:	e4d56001 	ldrb	r6, [r5], #1
  465e24:	e3560000 	cmp	r6, #0	; 0x0
  465e28:	1a000004 	bne	465e40 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x50>
  465e2c:	e5946028 	ldr	r6, [r4, #40]
  465e30:	e1a0700c 	mov	r7, ip
  465e34:	e5966018 	ldr	r6, [r6, #24]
  465e38:	e3560000 	cmp	r6, #0	; 0x0
  465e3c:	da000021 	ble	465ec8 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xd8>
  465e40:	e2833001 	add	r3, r3, #1	; 0x1
  465e44:	e2844058 	add	r4, r4, #88	; 0x58
  465e48:	e153000c 	cmp	r3, ip
  465e4c:	bafffff3 	blt	465e20 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x30>
  465e50:	e1580002 	cmp	r8, r2
  465e54:	03a00001 	moveq	r0, #1	; 0x1
  465e58:	0a000018 	beq	465ec0 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xd0>
  465e5c:	e35c0000 	cmp	ip, #0	; 0x0
  465e60:	c3520000 	cmpgt	r2, #0	; 0x0
  465e64:	da000014 	ble	465ebc <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xcc>
  465e68:	e5915000 	ldr	r5, [r1]
  465e6c:	e3550000 	cmp	r5, #0	; 0x0
  465e70:	0a000011 	beq	465ebc <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xcc>
  465e74:	e3a03000 	mov	r3, #0	; 0x0
  465e78:	e1a0c000 	mov	ip, r0
  465e7c:	e1a04003 	mov	r4, r3
  465e80:	e3a08058 	mov	r8, #88	; 0x58
  465e84:	e1a0a003 	mov	sl, r3
  465e88:	ea000002 	b	465e98 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xa8>
  465e8c:	e7915104 	ldr	r5, [r1, r4, lsl #2]
  465e90:	e3550000 	cmp	r5, #0	; 0x0
  465e94:	0a000008 	beq	465ebc <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xcc>
  465e98:	e0260398 	mla	r6, r8, r3, r0
  465e9c:	e2866004 	add	r6, r6, #4	; 0x4
  465ea0:	e1550006 	cmp	r5, r6
  465ea4:	0a00000f 	beq	465ee8 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xf8>
  465ea8:	e2833001 	add	r3, r3, #1	; 0x1
  465eac:	e28cc001 	add	ip, ip, #1	; 0x1
  465eb0:	e1540002 	cmp	r4, r2
  465eb4:	b1530007 	cmplt	r3, r7
  465eb8:	bafffff3 	blt	465e8c <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x9c>
  465ebc:	e3a00000 	mov	r0, #0	; 0x0
  465ec0:	e8bd07f0 	pop	{r4, r5, r6, r7, r8, r9, sl}
  465ec4:	e12fff1e 	bx	lr
  465ec8:	e02c0399 	mla	ip, r9, r3, r0
  465ecc:	e28cc004 	add	ip, ip, #4	; 0x4
  465ed0:	e781c108 	str	ip, [r1, r8, lsl #2]
  465ed4:	e545a001 	strb	sl, [r5, #-1]
  465ed8:	e2888001 	add	r8, r8, #1	; 0x1
  465edc:	e590c168 	ldr	ip, [r0, #360]
  465ee0:	e1a0700c 	mov	r7, ip
  465ee4:	eaffffd5 	b	465e40 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x50>
  465ee8:	e5cca164 	strb	sl, [ip, #356]
  465eec:	e2844001 	add	r4, r4, #1	; 0x1
  465ef0:	e5907168 	ldr	r7, [r0, #360]
  465ef4:	eaffffeb 	b	465ea8 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xb8>
