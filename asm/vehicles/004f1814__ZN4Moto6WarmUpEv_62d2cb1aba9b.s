/* _ZN4Moto6WarmUpEv
 * Moto::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50
 * Address: 0x004f1814  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 50
 * Status: analysis listing
 */

004f1814 <_ZN4Moto6WarmUpEv>:
  4f1814:	e92d4070 	push	{r4, r5, r6, lr}
  4f1818:	e1a04000 	mov	r4, r0
  4f181c:	ebfb671d 	bl	3cb498 <_ZN11LevelObject6WarmUpEv>
  4f1820:	e1a00004 	mov	r0, r4
  4f1824:	ebfb6862 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4f1828:	e3500000 	cmp	r0, #0	; 0x0
  4f182c:	08bd8070 	popeq	{r4, r5, r6, pc}
  4f1830:	ebfbcfec 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4f1834:	e1a05000 	mov	r5, r0
  4f1838:	e1a00004 	mov	r0, r4
  4f183c:	ebfb6866 	bl	3cb9dc <_ZNK11LevelObject13getNodePoolIDEv>
  4f1840:	e1a02004 	mov	r2, r4
  4f1844:	e3a0301c 	mov	r3, #28	; 0x1c
  4f1848:	e1a01000 	mov	r1, r0
  4f184c:	e1a00005 	mov	r0, r5
  4f1850:	e8bd4070 	pop	{r4, r5, r6, lr}
  4f1854:	eafbd2a8 	b	3e62fc <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
