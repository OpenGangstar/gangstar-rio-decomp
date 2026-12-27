/* _ZN8TrailMgrD1Ev
 * TrailMgr::~TrailMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9157
 * Address: 0x00465c08  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9157
 * Status: analysis listing
 */

00465c08 <_ZN8TrailMgrD1Ev>:
  465c08:	e59f3068 	ldr	r3, [pc, #104]	; 465c78 <_ZN8TrailMgrD1Ev+0x70>
  465c0c:	e59f2068 	ldr	r2, [pc, #104]	; 465c7c <_ZN8TrailMgrD1Ev+0x74>
  465c10:	e08f3003 	add	r3, pc, r3
  465c14:	e92d4070 	push	{r4, r5, r6, lr}
  465c18:	e7932002 	ldr	r2, [r3, r2]
  465c1c:	e1a05000 	mov	r5, r0
  465c20:	e1a04000 	mov	r4, r0
  465c24:	e2822008 	add	r2, r2, #8	; 0x8
  465c28:	e4852004 	str	r2, [r5], #4
  465c2c:	eb00003f 	bl	465d30 <_ZN8TrailMgr7CleanUpEv>
  465c30:	e594310c 	ldr	r3, [r4, #268]
  465c34:	e2840f43 	add	r0, r4, #268	; 0x10c
  465c38:	e1a0e00f 	mov	lr, pc
  465c3c:	e593f000 	ldr	pc, [r3]
  465c40:	e59430b4 	ldr	r3, [r4, #180]
  465c44:	e28400b4 	add	r0, r4, #180	; 0xb4
  465c48:	e1a0e00f 	mov	lr, pc
  465c4c:	e593f000 	ldr	pc, [r3]
  465c50:	e594305c 	ldr	r3, [r4, #92]
  465c54:	e284005c 	add	r0, r4, #92	; 0x5c
  465c58:	e1a0e00f 	mov	lr, pc
  465c5c:	e593f000 	ldr	pc, [r3]
  465c60:	e1a00005 	mov	r0, r5
  465c64:	e5943004 	ldr	r3, [r4, #4]
  465c68:	e1a0e00f 	mov	lr, pc
  465c6c:	e593f000 	ldr	pc, [r3]
  465c70:	e1a00004 	mov	r0, r4
  465c74:	e8bd8070 	pop	{r4, r5, r6, pc}
  465c78:	00a1f894 	.word	0x00a1f894
  465c7c:	00002b04 	.word	0x00002b04
