/* _ZN8TrailMgr10AllocTrailEv
 * TrailMgr::AllocTrail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4253
 * Address: 0x00465d78  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4253
 * Status: analysis listing
 */

00465d78 <_ZN8TrailMgr10AllocTrailEv>:
  465d78:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  465d7c:	e5904168 	ldr	r4, [r0, #360]
  465d80:	e3540000 	cmp	r4, #0	; 0x0
  465d84:	da000016 	ble	465de4 <_ZN8TrailMgr10AllocTrailEv+0x6c>
  465d88:	e2801e16 	add	r1, r0, #352	; 0x160
  465d8c:	e1a02000 	mov	r2, r0
  465d90:	e2811003 	add	r1, r1, #3	; 0x3
  465d94:	e3a03000 	mov	r3, #0	; 0x0
  465d98:	ea000003 	b	465dac <_ZN8TrailMgr10AllocTrailEv+0x34>
  465d9c:	e2833001 	add	r3, r3, #1	; 0x1
  465da0:	e2822058 	add	r2, r2, #88	; 0x58
  465da4:	e1530004 	cmp	r3, r4
  465da8:	0a00000d 	beq	465de4 <_ZN8TrailMgr10AllocTrailEv+0x6c>
  465dac:	e5f1c001 	ldrb	ip, [r1, #1]!
  465db0:	e35c0000 	cmp	ip, #0	; 0x0
  465db4:	1afffff8 	bne	465d9c <_ZN8TrailMgr10AllocTrailEv+0x24>
  465db8:	e592c028 	ldr	ip, [r2, #40]
  465dbc:	e59cc018 	ldr	ip, [ip, #24]
  465dc0:	e35c0000 	cmp	ip, #0	; 0x0
  465dc4:	cafffff4 	bgt	465d9c <_ZN8TrailMgr10AllocTrailEv+0x24>
  465dc8:	e3a01058 	mov	r1, #88	; 0x58
  465dcc:	e0802003 	add	r2, r0, r3
  465dd0:	e0200391 	mla	r0, r1, r3, r0
  465dd4:	e3a03001 	mov	r3, #1	; 0x1
  465dd8:	e5c23164 	strb	r3, [r2, #356]
  465ddc:	e2800004 	add	r0, r0, #4	; 0x4
  465de0:	ea000000 	b	465de8 <_ZN8TrailMgr10AllocTrailEv+0x70>
  465de4:	e3a00000 	mov	r0, #0	; 0x0
  465de8:	e8bd0010 	pop	{r4}
  465dec:	e12fff1e 	bx	lr
