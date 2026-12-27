/* _ZN8TrailMgrC2Ev
 * TrailMgr::TrailMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27546
 * Address: 0x00465af8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27546
 * Status: analysis listing
 */

00465af8 <_ZN8TrailMgrC2Ev>:
  465af8:	e59f303c 	ldr	r3, [pc, #60]	; 465b3c <_ZN8TrailMgrC2Ev+0x44>
  465afc:	e59f203c 	ldr	r2, [pc, #60]	; 465b40 <_ZN8TrailMgrC2Ev+0x48>
  465b00:	e08f3003 	add	r3, pc, r3
  465b04:	e92d4010 	push	{r4, lr}
  465b08:	e7932002 	ldr	r2, [r3, r2]
  465b0c:	e1a04000 	mov	r4, r0
  465b10:	e2822008 	add	r2, r2, #8	; 0x8
  465b14:	e4802004 	str	r2, [r0], #4
  465b18:	ebfff9dc 	bl	464290 <_ZN5TrailC1Ev>
  465b1c:	e284005c 	add	r0, r4, #92	; 0x5c
  465b20:	ebfff9da 	bl	464290 <_ZN5TrailC1Ev>
  465b24:	e28400b4 	add	r0, r4, #180	; 0xb4
  465b28:	ebfff9d8 	bl	464290 <_ZN5TrailC1Ev>
  465b2c:	e2840f43 	add	r0, r4, #268	; 0x10c
  465b30:	ebfff9d6 	bl	464290 <_ZN5TrailC1Ev>
  465b34:	e1a00004 	mov	r0, r4
  465b38:	e8bd8010 	pop	{r4, pc}
  465b3c:	00a1f9a4 	.word	0x00a1f9a4
  465b40:	00002b04 	.word	0x00002b04
