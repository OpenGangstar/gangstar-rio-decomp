/* _ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE
 * SCustomSegmentCompileCallback::operator()(glitch::scene::SCompileInfo const&, unsigned int, unsigned int, void*, void*, glitch::collada::CLODMeshSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29045
 * Address: 0x0052a124  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomSegmentCompileCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29045
 * Status: analysis listing
 */

0052a124 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE>:
  52a124:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52a128:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52a12c:	e1a08000 	mov	r8, r0
  52a130:	e1a0b002 	mov	fp, r2
  52a134:	e59d4038 	ldr	r4, [sp, #56]
  52a138:	e1a09003 	mov	r9, r3
  52a13c:	e59d6030 	ldr	r6, [sp, #48]
  52a140:	e1a0a001 	mov	sl, r1
  52a144:	e1a00004 	mov	r0, r4
  52a148:	e5942000 	ldr	r2, [r4]
  52a14c:	e1a0e00f 	mov	lr, pc
  52a150:	e592f038 	ldr	pc, [r2, #56]
  52a154:	e5963000 	ldr	r3, [r6]
  52a158:	e3530000 	cmp	r3, #0	; 0x0
  52a15c:	0a000026 	beq	52a1fc <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE+0xd8>
  52a160:	e59d2034 	ldr	r2, [sp, #52]
  52a164:	e5925000 	ldr	r5, [r2]
  52a168:	e3550000 	cmp	r5, #0	; 0x0
  52a16c:	0a00002e 	beq	52a22c <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE+0x108>
  52a170:	e5967000 	ldr	r7, [r6]
  52a174:	e1a00008 	mov	r0, r8
  52a178:	e1a0100a 	mov	r1, sl
  52a17c:	e1a02004 	mov	r2, r4
  52a180:	e1a03007 	mov	r3, r7
  52a184:	e88d0220 	stm	sp, {r5, r9}
  52a188:	ebfffeb9 	bl	529c74 <_ZN29SCustomSegmentCompileCallback11ProcessNodeERKN6glitch5scene12SCompileInfoEPNS1_10ISceneNodeER11SSegmentExtS8_i>
  52a18c:	e1d730f0 	ldrsh	r3, [r7]
  52a190:	e3730001 	cmn	r3, #1	; 0x1
  52a194:	0a000007 	beq	52a1b8 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE+0x94>
  52a198:	e1d530f0 	ldrsh	r3, [r5]
  52a19c:	e3730001 	cmn	r3, #1	; 0x1
  52a1a0:	0a00000d 	beq	52a1dc <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE+0xb8>
  52a1a4:	e59430fc 	ldr	r3, [r4, #252]
  52a1a8:	e3530000 	cmp	r3, #0	; 0x0
  52a1ac:	1583b004 	strne	fp, [r3, #4]
  52a1b0:	e28dd00c 	add	sp, sp, #12	; 0xc
  52a1b4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52a1b8:	e1a00007 	mov	r0, r7
  52a1bc:	eb0006ec 	bl	52bd74 <_ZN11SSegmentExtD1Ev>
  52a1c0:	e1a00007 	mov	r0, r7
  52a1c4:	ebf98926 	bl	38c664 <_ZdlPv>
  52a1c8:	e3a03000 	mov	r3, #0	; 0x0
  52a1cc:	e5863000 	str	r3, [r6]
  52a1d0:	e1d530f0 	ldrsh	r3, [r5]
  52a1d4:	e3730001 	cmn	r3, #1	; 0x1
  52a1d8:	1afffff1 	bne	52a1a4 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE+0x80>
  52a1dc:	e1a00005 	mov	r0, r5
  52a1e0:	eb0006e3 	bl	52bd74 <_ZN11SSegmentExtD1Ev>
  52a1e4:	e1a00005 	mov	r0, r5
  52a1e8:	ebf9891d 	bl	38c664 <_ZdlPv>
  52a1ec:	e59d2034 	ldr	r2, [sp, #52]
  52a1f0:	e3a03000 	mov	r3, #0	; 0x0
  52a1f4:	e5823000 	str	r3, [r2]
  52a1f8:	eaffffe9 	b	52a1a4 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE+0x80>
  52a1fc:	e3a0002c 	mov	r0, #44	; 0x2c
  52a200:	ebf98915 	bl	38c65c <_Znwj>
  52a204:	e1a05000 	mov	r5, r0
  52a208:	eb000690 	bl	52bc50 <_ZN11SSegmentExtC1Ev>
  52a20c:	e5865000 	str	r5, [r6]
  52a210:	e3e03000 	mvn	r3, #0	; 0x0
  52a214:	e5853014 	str	r3, [r5, #20]
  52a218:	e5963000 	ldr	r3, [r6]
  52a21c:	e1d320b2 	ldrh	r2, [r3, #2]
  52a220:	e3822020 	orr	r2, r2, #32	; 0x20
  52a224:	e1c320b2 	strh	r2, [r3, #2]
  52a228:	eaffffcc 	b	52a160 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE+0x3c>
  52a22c:	e3a0002c 	mov	r0, #44	; 0x2c
  52a230:	ebf98909 	bl	38c65c <_Znwj>
  52a234:	e1a05000 	mov	r5, r0
  52a238:	eb000684 	bl	52bc50 <_ZN11SSegmentExtC1Ev>
  52a23c:	e59d3034 	ldr	r3, [sp, #52]
  52a240:	e5835000 	str	r5, [r3]
  52a244:	e5963000 	ldr	r3, [r6]
  52a248:	e59a2008 	ldr	r2, [sl, #8]
  52a24c:	e5832014 	str	r2, [r3, #20]
  52a250:	e59d2034 	ldr	r2, [sp, #52]
  52a254:	e5923000 	ldr	r3, [r2]
  52a258:	e1d320b2 	ldrh	r2, [r3, #2]
  52a25c:	e3822040 	orr	r2, r2, #64	; 0x40
  52a260:	e1c320b2 	strh	r2, [r3, #2]
  52a264:	e59d3034 	ldr	r3, [sp, #52]
  52a268:	e5935000 	ldr	r5, [r3]
  52a26c:	eaffffbf 	b	52a170 <_ZN29SCustomSegmentCompileCallbackclERKN6glitch5scene12SCompileInfoEjjPvS5_PNS0_7collada17CLODMeshSceneNodeE+0x4c>
