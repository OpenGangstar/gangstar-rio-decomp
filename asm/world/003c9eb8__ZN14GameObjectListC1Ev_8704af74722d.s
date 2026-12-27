/* _ZN14GameObjectListC1Ev
 * GameObjectList::GameObjectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33993
 * Address: 0x003c9eb8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33993
 * Status: analysis listing
 */

003c9eb8 <_ZN14GameObjectListC1Ev>:
  3c9eb8:	e59f2028 	ldr	r2, [pc, #40]	; 3c9ee8 <_ZN14GameObjectListC1Ev+0x30>
  3c9ebc:	e3a0c000 	mov	ip, #0	; 0x0
  3c9ec0:	e59f1024 	ldr	r1, [pc, #36]	; 3c9eec <_ZN14GameObjectListC1Ev+0x34>
  3c9ec4:	e08f2002 	add	r2, pc, r2
  3c9ec8:	e580c00c 	str	ip, [r0, #12]
  3c9ecc:	e580c008 	str	ip, [r0, #8]
  3c9ed0:	e7921001 	ldr	r1, [r2, r1]
  3c9ed4:	e3e02000 	mvn	r2, #0	; 0x0
  3c9ed8:	e5802004 	str	r2, [r0, #4]
  3c9edc:	e2811008 	add	r1, r1, #8	; 0x8
  3c9ee0:	e5801000 	str	r1, [r0]
  3c9ee4:	e12fff1e 	bx	lr
  3c9ee8:	00abb5e0 	.word	0x00abb5e0
  3c9eec:	00000958 	.word	0x00000958
