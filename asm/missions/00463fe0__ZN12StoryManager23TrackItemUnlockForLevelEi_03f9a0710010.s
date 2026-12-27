/* _ZN12StoryManager23TrackItemUnlockForLevelEi
 * StoryManager::TrackItemUnlockForLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6182
 * Address: 0x00463fe0  Size: 0x218
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 6182
 * Status: analysis listing
 */

00463fe0 <_ZN12StoryManager23TrackItemUnlockForLevelEi>:
  463fe0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  463fe4:	e3510000 	cmp	r1, #0	; 0x0
  463fe8:	e24dd014 	sub	sp, sp, #20	; 0x14
  463fec:	e59f51fc 	ldr	r5, [pc, #508]	; 4641f0 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x210>
  463ff0:	e1a04000 	mov	r4, r0
  463ff4:	e58d1008 	str	r1, [sp, #8]
  463ff8:	e08f5005 	add	r5, pc, r5
  463ffc:	ba000079 	blt	4641e8 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x208>
  464000:	e590303c 	ldr	r3, [r0, #60]
  464004:	e5902040 	ldr	r2, [r0, #64]
  464008:	e0632002 	rsb	r2, r3, r2
  46400c:	e1a02142 	asr	r2, r2, #2
  464010:	e0821102 	add	r1, r2, r2, lsl #2
  464014:	e0811201 	add	r1, r1, r1, lsl #4
  464018:	e0811401 	add	r1, r1, r1, lsl #8
  46401c:	e0811801 	add	r1, r1, r1, lsl #16
  464020:	e0822081 	add	r2, r2, r1, lsl #1
  464024:	e59d1008 	ldr	r1, [sp, #8]
  464028:	e1510002 	cmp	r1, r2
  46402c:	2a00001b 	bcs	4640a0 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0xc0>
  464030:	e0818081 	add	r8, r1, r1, lsl #1
  464034:	e3077aec 	movw	r7, #31468	; 0x7aec
  464038:	e3407001 	movt	r7, #1	; 0x1
  46403c:	e59f91b0 	ldr	r9, [pc, #432]	; 4641f4 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x214>
  464040:	e7936108 	ldr	r6, [r3, r8, lsl #2]
  464044:	e281b001 	add	fp, r1, #1	; 0x1
  464048:	e1a08108 	lsl	r8, r8, #2
  46404c:	ea00000f 	b	464090 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0xb0>
  464050:	e7953009 	ldr	r3, [r5, r9]
  464054:	e5933000 	ldr	r3, [r3]
  464058:	e7933007 	ldr	r3, [r3, r7]
  46405c:	e58d3004 	str	r3, [sp, #4]
  464060:	eb1f32ee 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  464064:	e59d3004 	ldr	r3, [sp, #4]
  464068:	e4961004 	ldr	r1, [r6], #4
  46406c:	e1a0a000 	mov	sl, r0
  464070:	e1a00003 	mov	r0, r3
  464074:	ebfe102c 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  464078:	e3023335 	movw	r3, #9013	; 0x2335
  46407c:	e1a0100b 	mov	r1, fp
  464080:	e5902018 	ldr	r2, [r0, #24]
  464084:	e1a0000a 	mov	r0, sl
  464088:	eb00f78e 	bl	4a1ec8 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x4428>
  46408c:	e594303c 	ldr	r3, [r4, #60]
  464090:	e0833008 	add	r3, r3, r8
  464094:	e5933004 	ldr	r3, [r3, #4]
  464098:	e1530006 	cmp	r3, r6
  46409c:	1affffeb 	bne	464050 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x70>
  4640a0:	e5943048 	ldr	r3, [r4, #72]
  4640a4:	e594204c 	ldr	r2, [r4, #76]
  4640a8:	e0632002 	rsb	r2, r3, r2
  4640ac:	e1a02142 	asr	r2, r2, #2
  4640b0:	e0821102 	add	r1, r2, r2, lsl #2
  4640b4:	e0811201 	add	r1, r1, r1, lsl #4
  4640b8:	e0811401 	add	r1, r1, r1, lsl #8
  4640bc:	e0811801 	add	r1, r1, r1, lsl #16
  4640c0:	e0822081 	add	r2, r2, r1, lsl #1
  4640c4:	e59d1008 	ldr	r1, [sp, #8]
  4640c8:	e1510002 	cmp	r1, r2
  4640cc:	2a00001d 	bcs	464148 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x168>
  4640d0:	e0818081 	add	r8, r1, r1, lsl #1
  4640d4:	e3077aec 	movw	r7, #31468	; 0x7aec
  4640d8:	e2811001 	add	r1, r1, #1	; 0x1
  4640dc:	e3407001 	movt	r7, #1	; 0x1
  4640e0:	e7936108 	ldr	r6, [r3, r8, lsl #2]
  4640e4:	e1a08108 	lsl	r8, r8, #2
  4640e8:	e59f9104 	ldr	r9, [pc, #260]	; 4641f4 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x214>
  4640ec:	e58d100c 	str	r1, [sp, #12]
  4640f0:	ea000010 	b	464138 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x158>
  4640f4:	e7953009 	ldr	r3, [r5, r9]
  4640f8:	e5961000 	ldr	r1, [r6]
  4640fc:	e5933000 	ldr	r3, [r3]
  464100:	e793b007 	ldr	fp, [r3, r7]
  464104:	e1a0000b 	mov	r0, fp
  464108:	ebfe1007 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  46410c:	eb1f32c3 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  464110:	e4961004 	ldr	r1, [r6], #4
  464114:	e1a0a000 	mov	sl, r0
  464118:	e1a0000b 	mov	r0, fp
  46411c:	ebfe1002 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  464120:	e3023332 	movw	r3, #9010	; 0x2332
  464124:	e59d100c 	ldr	r1, [sp, #12]
  464128:	e5902018 	ldr	r2, [r0, #24]
  46412c:	e1a0000a 	mov	r0, sl
  464130:	eb00f764 	bl	4a1ec8 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x4428>
  464134:	e5943048 	ldr	r3, [r4, #72]
  464138:	e0833008 	add	r3, r3, r8
  46413c:	e5933004 	ldr	r3, [r3, #4]
  464140:	e1560003 	cmp	r6, r3
  464144:	1affffea 	bne	4640f4 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x114>
  464148:	e5943054 	ldr	r3, [r4, #84]
  46414c:	e5942058 	ldr	r2, [r4, #88]
  464150:	e0632002 	rsb	r2, r3, r2
  464154:	e1a02142 	asr	r2, r2, #2
  464158:	e0821102 	add	r1, r2, r2, lsl #2
  46415c:	e0811201 	add	r1, r1, r1, lsl #4
  464160:	e0811401 	add	r1, r1, r1, lsl #8
  464164:	e0811801 	add	r1, r1, r1, lsl #16
  464168:	e0822081 	add	r2, r2, r1, lsl #1
  46416c:	e59d1008 	ldr	r1, [sp, #8]
  464170:	e1510002 	cmp	r1, r2
  464174:	2a00001b 	bcs	4641e8 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x208>
  464178:	e0817081 	add	r7, r1, r1, lsl #1
  46417c:	e3078aec 	movw	r8, #31468	; 0x7aec
  464180:	e3408001 	movt	r8, #1	; 0x1
  464184:	e2819001 	add	r9, r1, #1	; 0x1
  464188:	e7936107 	ldr	r6, [r3, r7, lsl #2]
  46418c:	e1a07107 	lsl	r7, r7, #2
  464190:	e59fb05c 	ldr	fp, [pc, #92]	; 4641f4 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x214>
  464194:	ea00000f 	b	4641d8 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x1f8>
  464198:	e795300b 	ldr	r3, [r5, fp]
  46419c:	e5933000 	ldr	r3, [r3]
  4641a0:	e7933008 	ldr	r3, [r3, r8]
  4641a4:	e58d3004 	str	r3, [sp, #4]
  4641a8:	eb1f329c 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  4641ac:	e59d3004 	ldr	r3, [sp, #4]
  4641b0:	e4961004 	ldr	r1, [r6], #4
  4641b4:	e1a0a000 	mov	sl, r0
  4641b8:	e1a00003 	mov	r0, r3
  4641bc:	ebfe0fda 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  4641c0:	e3023336 	movw	r3, #9014	; 0x2336
  4641c4:	e1a01009 	mov	r1, r9
  4641c8:	e5902018 	ldr	r2, [r0, #24]
  4641cc:	e1a0000a 	mov	r0, sl
  4641d0:	eb00f73c 	bl	4a1ec8 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x4428>
  4641d4:	e5943054 	ldr	r3, [r4, #84]
  4641d8:	e0833007 	add	r3, r3, r7
  4641dc:	e5933004 	ldr	r3, [r3, #4]
  4641e0:	e1560003 	cmp	r6, r3
  4641e4:	1affffeb 	bne	464198 <_ZN12StoryManager23TrackItemUnlockForLevelEi+0x1b8>
  4641e8:	e28dd014 	add	sp, sp, #20	; 0x14
  4641ec:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4641f0:	00a214ac 	.word	0x00a214ac
  4641f4:	000047e0 	.word	0x000047e0
