/* _ZN13PlayerCustoms24UnEquipCurrentCustomListEv
 * PlayerCustoms::UnEquipCurrentCustomList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4094
 * Address: 0x004880d0  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4094
 * Status: analysis listing
 */

004880d0 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv>:
  4880d0:	e92d4070 	push	{r4, r5, r6, lr}
  4880d4:	e59f4094 	ldr	r4, [pc, #148]	; 488170 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0xa0>
  4880d8:	e59f3094 	ldr	r3, [pc, #148]	; 488174 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0xa4>
  4880dc:	e1a05000 	mov	r5, r0
  4880e0:	e08f4004 	add	r4, pc, r4
  4880e4:	e7943003 	ldr	r3, [r4, r3]
  4880e8:	e5d33000 	ldrb	r3, [r3]
  4880ec:	e3530000 	cmp	r3, #0	; 0x0
  4880f0:	08bd8070 	popeq	{r4, r5, r6, pc}
  4880f4:	ebfc2378 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  4880f8:	e5902010 	ldr	r2, [r0, #16]
  4880fc:	e5903014 	ldr	r3, [r0, #20]
  488100:	e0622003 	rsb	r2, r2, r3
  488104:	e1b02122 	lsrs	r2, r2, #2
  488108:	0a000013 	beq	48815c <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0x8c>
  48810c:	e5136004 	ldr	r6, [r3, #-4]
  488110:	e3560000 	cmp	r6, #0	; 0x0
  488114:	0a000010 	beq	48815c <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0x8c>
  488118:	e5963000 	ldr	r3, [r6]
  48811c:	e1a00006 	mov	r0, r6
  488120:	e1a0e00f 	mov	lr, pc
  488124:	e593f008 	ldr	pc, [r3, #8]
  488128:	e3500000 	cmp	r0, #0	; 0x0
  48812c:	0a00000a 	beq	48815c <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0x8c>
  488130:	e59f2040 	ldr	r2, [pc, #64]	; 488178 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0xa8>
  488134:	e7943002 	ldr	r3, [r4, r2]
  488138:	e1500003 	cmp	r0, r3
  48813c:	1a000003 	bne	488150 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0x80>
  488140:	ea000006 	b	488160 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0x90>
  488144:	e7943002 	ldr	r3, [r4, r2]
  488148:	e1500003 	cmp	r0, r3
  48814c:	0a000003 	beq	488160 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0x90>
  488150:	e5900004 	ldr	r0, [r0, #4]
  488154:	e3500000 	cmp	r0, #0	; 0x0
  488158:	1afffff9 	bne	488144 <_ZN13PlayerCustoms24UnEquipCurrentCustomListEv+0x74>
  48815c:	e3a06000 	mov	r6, #0	; 0x0
  488160:	e1a00005 	mov	r0, r5
  488164:	e5961048 	ldr	r1, [r6, #72]
  488168:	e8bd4070 	pop	{r4, r5, r6, lr}
  48816c:	ea000002 	b	48817c <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  488170:	009fd3c4 	.word	0x009fd3c4
  488174:	00003e4c 	.word	0x00003e4c
  488178:	00003ae4 	.word	0x00003ae4
