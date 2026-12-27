/* _ZN16GameDataFilesMgr8FileInfoC2Ev
 * GameDataFilesMgr::FileInfo::FileInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12163
 * Address: 0x00389c68  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 12163
 * Status: analysis listing
 */

00389c68 <_ZN16GameDataFilesMgr8FileInfoC2Ev>:
  389c68:	e59f1038 	ldr	r1, [pc, #56]	; 389ca8 <_ZN16GameDataFilesMgr8FileInfoC2Ev+0x40>
  389c6c:	e3e03000 	mvn	r3, #0	; 0x0
  389c70:	e92d4010 	push	{r4, lr}
  389c74:	e1a04000 	mov	r4, r0
  389c78:	e24dd008 	sub	sp, sp, #8	; 0x8
  389c7c:	e08f1001 	add	r1, pc, r1
  389c80:	e28d2004 	add	r2, sp, #4	; 0x4
  389c84:	e4803004 	str	r3, [r0], #4
  389c88:	eb239323 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  389c8c:	e3a03000 	mov	r3, #0	; 0x0
  389c90:	e1a00004 	mov	r0, r4
  389c94:	e5843010 	str	r3, [r4, #16]
  389c98:	e5843008 	str	r3, [r4, #8]
  389c9c:	e584300c 	str	r3, [r4, #12]
  389ca0:	e28dd008 	add	sp, sp, #8	; 0x8
  389ca4:	e8bd8010 	pop	{r4, pc}
  389ca8:	009ea868 	.word	0x009ea868
