/* _ZN8TrailMgr9FreeTrailEP5Trail
 * TrailMgr::FreeTrail(Trail*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36209
 * Address: 0x00465ef8  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36209
 * Status: analysis listing
 */

00465ef8 <_ZN8TrailMgr9FreeTrailEP5Trail>:
  465ef8:	e590c168 	ldr	ip, [r0, #360]
  465efc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  465f00:	e35c0000 	cmp	ip, #0	; 0x0
  465f04:	da00000d 	ble	465f40 <_ZN8TrailMgr9FreeTrailEP5Trail+0x48>
  465f08:	e2803004 	add	r3, r0, #4	; 0x4
  465f0c:	e1510003 	cmp	r1, r3
  465f10:	03a03000 	moveq	r3, #0	; 0x0
  465f14:	0a00000b 	beq	465f48 <_ZN8TrailMgr9FreeTrailEP5Trail+0x50>
  465f18:	e3a03000 	mov	r3, #0	; 0x0
  465f1c:	e3a04058 	mov	r4, #88	; 0x58
  465f20:	ea000002 	b	465f30 <_ZN8TrailMgr9FreeTrailEP5Trail+0x38>
  465f24:	e2822004 	add	r2, r2, #4	; 0x4
  465f28:	e1510002 	cmp	r1, r2
  465f2c:	0a000005 	beq	465f48 <_ZN8TrailMgr9FreeTrailEP5Trail+0x50>
  465f30:	e2833001 	add	r3, r3, #1	; 0x1
  465f34:	e153000c 	cmp	r3, ip
  465f38:	e0220394 	mla	r2, r4, r3, r0
  465f3c:	1afffff8 	bne	465f24 <_ZN8TrailMgr9FreeTrailEP5Trail+0x2c>
  465f40:	e8bd0010 	pop	{r4}
  465f44:	e12fff1e 	bx	lr
  465f48:	e0803003 	add	r3, r0, r3
  465f4c:	e3a02000 	mov	r2, #0	; 0x0
  465f50:	e2833e16 	add	r3, r3, #352	; 0x160
  465f54:	e5c32004 	strb	r2, [r3, #4]
  465f58:	eafffff8 	b	465f40 <_ZN8TrailMgr9FreeTrailEP5Trail+0x48>
