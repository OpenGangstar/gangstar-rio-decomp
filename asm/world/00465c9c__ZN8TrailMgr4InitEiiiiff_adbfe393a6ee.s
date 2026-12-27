/* _ZN8TrailMgr4InitEiiiiff
 * TrailMgr::Init(int, int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15886
 * Address: 0x00465c9c  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15886
 * Status: analysis listing
 */

00465c9c <_ZN8TrailMgr4InitEiiiiff>:
  465c9c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  465ca0:	ed2d8b02 	vstmdb	sp!, {d8}
  465ca4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  465ca8:	eddd8a0d 	flds	s17, [sp, #52]
  465cac:	e3a01000 	mov	r1, #0	; 0x0
  465cb0:	e1a06003 	mov	r6, r3
  465cb4:	e59da030 	ldr	sl, [sp, #48]
  465cb8:	e3a03004 	mov	r3, #4	; 0x4
  465cbc:	e5801164 	str	r1, [r0, #356]
  465cc0:	e1a05000 	mov	r5, r0
  465cc4:	e5803168 	str	r3, [r0, #360]
  465cc8:	e1a07002 	mov	r7, r2
  465ccc:	e5806170 	str	r6, [r0, #368]
  465cd0:	e1a04001 	mov	r4, r1
  465cd4:	ed9d8a0e 	flds	s16, [sp, #56]
  465cd8:	e3a08058 	mov	r8, #88	; 0x58
  465cdc:	ed808a5b 	fsts	s16, [r0, #364]
  465ce0:	ea000002 	b	465cf0 <_ZN8TrailMgr4InitEiiiiff+0x54>
  465ce4:	e5953168 	ldr	r3, [r5, #360]
  465ce8:	e1530004 	cmp	r3, r4
  465cec:	da00000d 	ble	465d28 <_ZN8TrailMgr4InitEiiiiff+0x8c>
  465cf0:	e0205498 	mla	r0, r8, r4, r5
  465cf4:	edcd8a00 	fsts	s17, [sp]
  465cf8:	e1a01007 	mov	r1, r7
  465cfc:	ed8d8a01 	fsts	s16, [sp, #4]
  465d00:	e1a02006 	mov	r2, r6
  465d04:	e1a0300a 	mov	r3, sl
  465d08:	e2844001 	add	r4, r4, #1	; 0x1
  465d0c:	e2800004 	add	r0, r0, #4	; 0x4
  465d10:	ebfff9cb 	bl	464444 <_ZN5Trail4InitEiiiff>
  465d14:	e3500000 	cmp	r0, #0	; 0x0
  465d18:	1afffff1 	bne	465ce4 <_ZN8TrailMgr4InitEiiiiff+0x48>
  465d1c:	e28dd00c 	add	sp, sp, #12	; 0xc
  465d20:	ecbd8b02 	vldmia	sp!, {d8}
  465d24:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  465d28:	e3a00001 	mov	r0, #1	; 0x1
  465d2c:	eafffffa 	b	465d1c <_ZN8TrailMgr4InitEiiiiff+0x80>
