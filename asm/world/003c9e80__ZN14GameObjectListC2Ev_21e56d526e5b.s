/* _ZN14GameObjectListC2Ev
 * GameObjectList::GameObjectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9183
 * Address: 0x003c9e80  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9183
 * Status: analysis listing
 */

003c9e80 <_ZN14GameObjectListC2Ev>:
  3c9e80:	e59f2028 	ldr	r2, [pc, #40]	; 3c9eb0 <_ZN14GameObjectListC2Ev+0x30>
  3c9e84:	e3a0c000 	mov	ip, #0	; 0x0
  3c9e88:	e59f1024 	ldr	r1, [pc, #36]	; 3c9eb4 <_ZN14GameObjectListC2Ev+0x34>
  3c9e8c:	e08f2002 	add	r2, pc, r2
  3c9e90:	e580c00c 	str	ip, [r0, #12]
  3c9e94:	e580c008 	str	ip, [r0, #8]
  3c9e98:	e7921001 	ldr	r1, [r2, r1]
  3c9e9c:	e3e02000 	mvn	r2, #0	; 0x0
  3c9ea0:	e5802004 	str	r2, [r0, #4]
  3c9ea4:	e2811008 	add	r1, r1, #8	; 0x8
  3c9ea8:	e5801000 	str	r1, [r0]
  3c9eac:	e12fff1e 	bx	lr
  3c9eb0:	00abb618 	.word	0x00abb618
  3c9eb4:	00000958 	.word	0x00000958
