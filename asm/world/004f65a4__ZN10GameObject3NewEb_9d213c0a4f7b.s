/* _ZN10GameObject3NewEb
 * GameObject::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23921
 * Address: 0x004f65a4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 23921
 * Status: analysis listing
 */

004f65a4 <_ZN10GameObject3NewEb>:
  4f65a4:	e59f102c 	ldr	r1, [pc, #44]	; 4f65d8 <_ZN10GameObject3NewEb+0x34>
  4f65a8:	e3a020e3 	mov	r2, #227	; 0xe3
  4f65ac:	e92d4070 	push	{r4, r5, r6, lr}
  4f65b0:	e3a03001 	mov	r3, #1	; 0x1
  4f65b4:	e1a04000 	mov	r4, r0
  4f65b8:	e08f1001 	add	r1, pc, r1
  4f65bc:	e3a00f42 	mov	r0, #264	; 0x108
  4f65c0:	ebfa5739 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f65c4:	e1a01004 	mov	r1, r4
  4f65c8:	e1a05000 	mov	r5, r0
  4f65cc:	eb000053 	bl	4f6720 <_ZN10GameObjectC1Eb>
  4f65d0:	e1a00005 	mov	r0, r5
  4f65d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f65d8:	008372f4 	.word	0x008372f4
