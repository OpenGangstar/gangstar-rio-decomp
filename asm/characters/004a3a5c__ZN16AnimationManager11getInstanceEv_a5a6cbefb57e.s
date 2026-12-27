/* _ZN16AnimationManager11getInstanceEv
 * AnimationManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18582
 * Address: 0x004a3a5c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18582
 * Status: analysis listing
 */

004a3a5c <_ZN16AnimationManager11getInstanceEv>:
  4a3a5c:	e59f3044 	ldr	r3, [pc, #68]	; 4a3aa8 <_ZN16AnimationManager11getInstanceEv+0x4c>
  4a3a60:	e92d4070 	push	{r4, r5, r6, lr}
  4a3a64:	e79f4003 	ldr	r4, [pc, r3]
  4a3a68:	e5940000 	ldr	r0, [r4]
  4a3a6c:	e3500000 	cmp	r0, #0	; 0x0
  4a3a70:	18bd8070 	popne	{r4, r5, r6, pc}
  4a3a74:	e59f1030 	ldr	r1, [pc, #48]	; 4a3aac <_ZN16AnimationManager11getInstanceEv+0x50>
  4a3a78:	e3a020c0 	mov	r2, #192	; 0xc0
  4a3a7c:	e3a03001 	mov	r3, #1	; 0x1
  4a3a80:	e3a0004c 	mov	r0, #76	; 0x4c
  4a3a84:	e08f1001 	add	r1, pc, r1
  4a3a88:	ebfba207 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4a3a8c:	e1a05000 	mov	r5, r0
  4a3a90:	eb050788 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  4a3a94:	e1a00005 	mov	r0, r5
  4a3a98:	e5845000 	str	r5, [r4]
  4a3a9c:	eb0507d6 	bl	5e59fc <_ZN16AnimationManager4initEv>
  4a3aa0:	e5940000 	ldr	r0, [r4]
  4a3aa4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a3aa8:	009e6078 	.word	0x009e6078
  4a3aac:	00892f74 	.word	0x00892f74
