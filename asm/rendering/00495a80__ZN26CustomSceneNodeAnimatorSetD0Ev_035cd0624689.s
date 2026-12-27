/* _ZN26CustomSceneNodeAnimatorSetD0Ev
 * CustomSceneNodeAnimatorSet::~CustomSceneNodeAnimatorSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31851
 * Address: 0x00495a80  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31851
 * Status: analysis listing
 */

00495a80 <_ZN26CustomSceneNodeAnimatorSetD0Ev>:
  495a80:	e59f2048 	ldr	r2, [pc, #72]	; 495ad0 <_ZN26CustomSceneNodeAnimatorSetD0Ev+0x50>
  495a84:	e59f3048 	ldr	r3, [pc, #72]	; 495ad4 <_ZN26CustomSceneNodeAnimatorSetD0Ev+0x54>
  495a88:	e59f1048 	ldr	r1, [pc, #72]	; 495ad8 <_ZN26CustomSceneNodeAnimatorSetD0Ev+0x58>
  495a8c:	e08f2002 	add	r2, pc, r2
  495a90:	e92d4010 	push	{r4, lr}
  495a94:	e7923003 	ldr	r3, [r2, r3]
  495a98:	e7921001 	ldr	r1, [r2, r1]
  495a9c:	e1a04000 	mov	r4, r0
  495aa0:	e28320d4 	add	r2, r3, #212	; 0xd4
  495aa4:	e5802004 	str	r2, [r0, #4]
  495aa8:	e2811004 	add	r1, r1, #4	; 0x4
  495aac:	e283200c 	add	r2, r3, #12	; 0xc
  495ab0:	e28330f0 	add	r3, r3, #240	; 0xf0
  495ab4:	e5802000 	str	r2, [r0]
  495ab8:	e5803048 	str	r3, [r0, #72]
  495abc:	eb0d94f9 	bl	7faea8 <_ZN6glitch7collada21CSceneNodeAnimatorSetD2Ev>
  495ac0:	e1a00004 	mov	r0, r4
  495ac4:	ebfbdae6 	bl	38c664 <_ZdlPv>
  495ac8:	e1a00004 	mov	r0, r4
  495acc:	e8bd8010 	pop	{r4, pc}
  495ad0:	009efa18 	.word	0x009efa18
  495ad4:	000036fc 	.word	0x000036fc
  495ad8:	00003908 	.word	0x00003908
