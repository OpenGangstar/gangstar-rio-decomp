/* _ZNK14GameObjectList4SizeEv
 * GameObjectList::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1424
 * Address: 0x003c9fb4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1424
 * Status: analysis listing
 */

003c9fb4 <_ZNK14GameObjectList4SizeEv>:
  3c9fb4:	e5903008 	ldr	r3, [r0, #8]
  3c9fb8:	e3530000 	cmp	r3, #0	; 0x0
  3c9fbc:	01a00003 	moveq	r0, r3
  3c9fc0:	012fff1e 	bxeq	lr
  3c9fc4:	e3a00000 	mov	r0, #0	; 0x0
  3c9fc8:	e5933014 	ldr	r3, [r3, #20]
  3c9fcc:	e2800001 	add	r0, r0, #1	; 0x1
  3c9fd0:	e3530000 	cmp	r3, #0	; 0x0
  3c9fd4:	1afffffb 	bne	3c9fc8 <_ZNK14GameObjectList4SizeEv+0x14>
  3c9fd8:	e12fff1e 	bx	lr
