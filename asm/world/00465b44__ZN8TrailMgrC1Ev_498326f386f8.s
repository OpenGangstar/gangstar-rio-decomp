/* _ZN8TrailMgrC1Ev
 * TrailMgr::TrailMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2665
 * Address: 0x00465b44  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2665
 * Status: analysis listing
 */

00465b44 <_ZN8TrailMgrC1Ev>:
  465b44:	e59f303c 	ldr	r3, [pc, #60]	; 465b88 <_ZN8TrailMgrC1Ev+0x44>
  465b48:	e59f203c 	ldr	r2, [pc, #60]	; 465b8c <_ZN8TrailMgrC1Ev+0x48>
  465b4c:	e08f3003 	add	r3, pc, r3
  465b50:	e92d4010 	push	{r4, lr}
  465b54:	e7932002 	ldr	r2, [r3, r2]
  465b58:	e1a04000 	mov	r4, r0
  465b5c:	e2822008 	add	r2, r2, #8	; 0x8
  465b60:	e4802004 	str	r2, [r0], #4
  465b64:	ebfff9c9 	bl	464290 <_ZN5TrailC1Ev>
  465b68:	e284005c 	add	r0, r4, #92	; 0x5c
  465b6c:	ebfff9c7 	bl	464290 <_ZN5TrailC1Ev>
  465b70:	e28400b4 	add	r0, r4, #180	; 0xb4
  465b74:	ebfff9c5 	bl	464290 <_ZN5TrailC1Ev>
  465b78:	e2840f43 	add	r0, r4, #268	; 0x10c
  465b7c:	ebfff9c3 	bl	464290 <_ZN5TrailC1Ev>
  465b80:	e1a00004 	mov	r0, r4
  465b84:	e8bd8010 	pop	{r4, pc}
  465b88:	00a1f958 	.word	0x00a1f958
  465b8c:	00002b04 	.word	0x00002b04
