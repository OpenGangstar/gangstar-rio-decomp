/* _ZN10GameObject7OnEventENS_5EventEPv
 * GameObject::OnEvent(GameObject::Event, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3308
 * Address: 0x004f6ce0  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 3308
 * Status: analysis listing
 */

004f6ce0 <_ZN10GameObject7OnEventENS_5EventEPv>:
  4f6ce0:	e3510004 	cmp	r1, #4	; 0x4
  4f6ce4:	e92d4010 	push	{r4, lr}
  4f6ce8:	e1a04000 	mov	r4, r0
  4f6cec:	18bd8010 	popne	{r4, pc}
  4f6cf0:	e5903100 	ldr	r3, [r0, #256]
  4f6cf4:	e3530000 	cmp	r3, #0	; 0x0
  4f6cf8:	0a00000b 	beq	4f6d2c <_ZN10GameObject7OnEventENS_5EventEPv+0x4c>
  4f6cfc:	e1a00003 	mov	r0, r3
  4f6d00:	e3a01000 	mov	r1, #0	; 0x0
  4f6d04:	e5933000 	ldr	r3, [r3]
  4f6d08:	e1a0e00f 	mov	lr, pc
  4f6d0c:	e593f044 	ldr	pc, [r3, #68]
  4f6d10:	e5943100 	ldr	r3, [r4, #256]
  4f6d14:	e59f1040 	ldr	r1, [pc, #64]	; 4f6d5c <_ZN10GameObject7OnEventENS_5EventEPv+0x7c>
  4f6d18:	e1a00003 	mov	r0, r3
  4f6d1c:	e08f1001 	add	r1, pc, r1
  4f6d20:	e5933000 	ldr	r3, [r3]
  4f6d24:	e1a0e00f 	mov	lr, pc
  4f6d28:	e593f018 	ldr	pc, [r3, #24]
  4f6d2c:	e59430b4 	ldr	r3, [r4, #180]
  4f6d30:	e3130801 	tst	r3, #65536	; 0x10000
  4f6d34:	08bd8010 	popeq	{r4, pc}
  4f6d38:	e1a00004 	mov	r0, r4
  4f6d3c:	e3a01000 	mov	r1, #0	; 0x0
  4f6d40:	e3a02001 	mov	r2, #1	; 0x1
  4f6d44:	e5943000 	ldr	r3, [r4]
  4f6d48:	e1a0e00f 	mov	lr, pc
  4f6d4c:	e593f144 	ldr	pc, [r3, #324]
  4f6d50:	ebfa67b2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4f6d54:	e8bd4010 	pop	{r4, lr}
  4f6d58:	ea0178c3 	b	55506c <_ZN13ScriptManager12taggedKilledEv>
  4f6d5c:	0084cf70 	.word	0x0084cf70
