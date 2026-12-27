/* _ZN16GameDataFilesMgr8FileInfoC1Ev
 * GameDataFilesMgr::FileInfo::FileInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15187
 * Address: 0x00389cac  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 15187
 * Status: analysis listing
 */

00389cac <_ZN16GameDataFilesMgr8FileInfoC1Ev>:
  389cac:	e59f1038 	ldr	r1, [pc, #56]	; 389cec <_ZN16GameDataFilesMgr8FileInfoC1Ev+0x40>
  389cb0:	e3e03000 	mvn	r3, #0	; 0x0
  389cb4:	e92d4010 	push	{r4, lr}
  389cb8:	e1a04000 	mov	r4, r0
  389cbc:	e24dd008 	sub	sp, sp, #8	; 0x8
  389cc0:	e08f1001 	add	r1, pc, r1
  389cc4:	e28d2004 	add	r2, sp, #4	; 0x4
  389cc8:	e4803004 	str	r3, [r0], #4
  389ccc:	eb239312 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  389cd0:	e3a03000 	mov	r3, #0	; 0x0
  389cd4:	e1a00004 	mov	r0, r4
  389cd8:	e5843010 	str	r3, [r4, #16]
  389cdc:	e5843008 	str	r3, [r4, #8]
  389ce0:	e584300c 	str	r3, [r4, #12]
  389ce4:	e28dd008 	add	sp, sp, #8	; 0x8
  389ce8:	e8bd8010 	pop	{r4, pc}
  389cec:	009ea824 	.word	0x009ea824
