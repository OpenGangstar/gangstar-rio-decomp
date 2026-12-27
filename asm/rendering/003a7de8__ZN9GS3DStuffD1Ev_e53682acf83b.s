/* _ZN9GS3DStuffD1Ev
 * GS3DStuff::~GS3DStuff()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6241
 * Address: 0x003a7de8  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 6241
 * Status: analysis listing
 */

003a7de8 <_ZN9GS3DStuffD1Ev>:
  3a7de8:	e59f3050 	ldr	r3, [pc, #80]	; 3a7e40 <_ZN9GS3DStuffD1Ev+0x58>
  3a7dec:	e59f2050 	ldr	r2, [pc, #80]	; 3a7e44 <_ZN9GS3DStuffD1Ev+0x5c>
  3a7df0:	e08f3003 	add	r3, pc, r3
  3a7df4:	e92d4070 	push	{r4, r5, r6, lr}
  3a7df8:	e7932002 	ldr	r2, [r3, r2]
  3a7dfc:	e1a05000 	mov	r5, r0
  3a7e00:	e1a04000 	mov	r4, r0
  3a7e04:	e2823048 	add	r3, r2, #72	; 0x48
  3a7e08:	e2822008 	add	r2, r2, #8	; 0x8
  3a7e0c:	e5802000 	str	r2, [r0]
  3a7e10:	e5a53004 	str	r3, [r5, #4]!
  3a7e14:	ebffa324 	bl	390aac <_ZN12EventManager11getInstanceEv>
  3a7e18:	e1a02005 	mov	r2, r5
  3a7e1c:	e3a01004 	mov	r1, #4	; 0x4
  3a7e20:	eb08840d 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  3a7e24:	e5940010 	ldr	r0, [r4, #16]
  3a7e28:	e3500000 	cmp	r0, #0	; 0x0
  3a7e2c:	0a000001 	beq	3a7e38 <_ZN9GS3DStuffD1Ev+0x50>
  3a7e30:	e3a01000 	mov	r1, #0	; 0x0
  3a7e34:	ebff9151 	bl	38c380 <_Z10CustomFreePvi>
  3a7e38:	e1a00004 	mov	r0, r4
  3a7e3c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a7e40:	00add6b4 	.word	0x00add6b4
  3a7e44:	00001c50 	.word	0x00001c50
