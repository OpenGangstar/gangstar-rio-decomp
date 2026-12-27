/* _ZN26CustomSceneNodeAnimatorSetD1Ev
 * CustomSceneNodeAnimatorSet::~CustomSceneNodeAnimatorSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3127
 * Address: 0x00495a14  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3127
 * Status: analysis listing
 */

00495a14 <_ZN26CustomSceneNodeAnimatorSetD1Ev>:
  495a14:	e59f2040 	ldr	r2, [pc, #64]	; 495a5c <_ZN26CustomSceneNodeAnimatorSetD1Ev+0x48>
  495a18:	e59f3040 	ldr	r3, [pc, #64]	; 495a60 <_ZN26CustomSceneNodeAnimatorSetD1Ev+0x4c>
  495a1c:	e59f1040 	ldr	r1, [pc, #64]	; 495a64 <_ZN26CustomSceneNodeAnimatorSetD1Ev+0x50>
  495a20:	e08f2002 	add	r2, pc, r2
  495a24:	e92d4010 	push	{r4, lr}
  495a28:	e7923003 	ldr	r3, [r2, r3]
  495a2c:	e7921001 	ldr	r1, [r2, r1]
  495a30:	e1a04000 	mov	r4, r0
  495a34:	e28320d4 	add	r2, r3, #212	; 0xd4
  495a38:	e5802004 	str	r2, [r0, #4]
  495a3c:	e2811004 	add	r1, r1, #4	; 0x4
  495a40:	e283200c 	add	r2, r3, #12	; 0xc
  495a44:	e28330f0 	add	r3, r3, #240	; 0xf0
  495a48:	e5802000 	str	r2, [r0]
  495a4c:	e5803048 	str	r3, [r0, #72]
  495a50:	eb0d9514 	bl	7faea8 <_ZN6glitch7collada21CSceneNodeAnimatorSetD2Ev>
  495a54:	e1a00004 	mov	r0, r4
  495a58:	e8bd8010 	pop	{r4, pc}
  495a5c:	009efa84 	.word	0x009efa84
  495a60:	000036fc 	.word	0x000036fc
  495a64:	00003908 	.word	0x00003908
