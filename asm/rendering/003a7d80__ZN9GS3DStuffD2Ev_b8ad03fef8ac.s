/* _ZN9GS3DStuffD2Ev
 * GS3DStuff::~GS3DStuff()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31605
 * Address: 0x003a7d80  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 31605
 * Status: analysis listing
 */

003a7d80 <_ZN9GS3DStuffD2Ev>:
  3a7d80:	e59f3050 	ldr	r3, [pc, #80]	; 3a7dd8 <_ZN9GS3DStuffD2Ev+0x58>
  3a7d84:	e59f2050 	ldr	r2, [pc, #80]	; 3a7ddc <_ZN9GS3DStuffD2Ev+0x5c>
  3a7d88:	e08f3003 	add	r3, pc, r3
  3a7d8c:	e92d4070 	push	{r4, r5, r6, lr}
  3a7d90:	e7932002 	ldr	r2, [r3, r2]
  3a7d94:	e1a05000 	mov	r5, r0
  3a7d98:	e1a04000 	mov	r4, r0
  3a7d9c:	e2823048 	add	r3, r2, #72	; 0x48
  3a7da0:	e2822008 	add	r2, r2, #8	; 0x8
  3a7da4:	e5802000 	str	r2, [r0]
  3a7da8:	e5a53004 	str	r3, [r5, #4]!
  3a7dac:	ebffa33e 	bl	390aac <_ZN12EventManager11getInstanceEv>
  3a7db0:	e1a02005 	mov	r2, r5
  3a7db4:	e3a01004 	mov	r1, #4	; 0x4
  3a7db8:	eb088427 	bl	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  3a7dbc:	e5940010 	ldr	r0, [r4, #16]
  3a7dc0:	e3500000 	cmp	r0, #0	; 0x0
  3a7dc4:	0a000001 	beq	3a7dd0 <_ZN9GS3DStuffD2Ev+0x50>
  3a7dc8:	e3a01000 	mov	r1, #0	; 0x0
  3a7dcc:	ebff916b 	bl	38c380 <_Z10CustomFreePvi>
  3a7dd0:	e1a00004 	mov	r0, r4
  3a7dd4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a7dd8:	00add71c 	.word	0x00add71c
  3a7ddc:	00001c50 	.word	0x00001c50
