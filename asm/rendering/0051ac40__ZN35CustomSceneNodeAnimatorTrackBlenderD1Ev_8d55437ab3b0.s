/* _ZN35CustomSceneNodeAnimatorTrackBlenderD1Ev
 * CustomSceneNodeAnimatorTrackBlender::~CustomSceneNodeAnimatorTrackBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26732
 * Address: 0x0051ac40  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorTrackBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26732
 * Status: analysis listing
 */

0051ac40 <_ZN35CustomSceneNodeAnimatorTrackBlenderD1Ev>:
  51ac40:	e92d4070 	push	{r4, r5, r6, lr}
  51ac44:	e59f5080 	ldr	r5, [pc, #128]	; 51accc <_ZN35CustomSceneNodeAnimatorTrackBlenderD1Ev+0x8c>
  51ac48:	e59f6080 	ldr	r6, [pc, #128]	; 51acd0 <_ZN35CustomSceneNodeAnimatorTrackBlenderD1Ev+0x90>
  51ac4c:	e1a04000 	mov	r4, r0
  51ac50:	e08f5005 	add	r5, pc, r5
  51ac54:	e59f3078 	ldr	r3, [pc, #120]	; 51acd4 <_ZN35CustomSceneNodeAnimatorTrackBlenderD1Ev+0x94>
  51ac58:	e59f2078 	ldr	r2, [pc, #120]	; 51acd8 <_ZN35CustomSceneNodeAnimatorTrackBlenderD1Ev+0x98>
  51ac5c:	e7950006 	ldr	r0, [r5, r6]
  51ac60:	e7953003 	ldr	r3, [r5, r3]
  51ac64:	e7952002 	ldr	r2, [r5, r2]
  51ac68:	e5901004 	ldr	r1, [r0, #4]
  51ac6c:	e283c0c8 	add	ip, r3, #200	; 0xc8
  51ac70:	e5900028 	ldr	r0, [r0, #40]
  51ac74:	e28330e4 	add	r3, r3, #228	; 0xe4
  51ac78:	e584c004 	str	ip, [r4, #4]
  51ac7c:	e28220c8 	add	r2, r2, #200	; 0xc8
  51ac80:	e584305c 	str	r3, [r4, #92]
  51ac84:	e5841000 	str	r1, [r4]
  51ac88:	e511300c 	ldr	r3, [r1, #-12]
  51ac8c:	e7840003 	str	r0, [r4, r3]
  51ac90:	e5940058 	ldr	r0, [r4, #88]
  51ac94:	e5842004 	str	r2, [r4, #4]
  51ac98:	e3500000 	cmp	r0, #0	; 0x0
  51ac9c:	0a000000 	beq	51aca4 <_ZN35CustomSceneNodeAnimatorTrackBlenderD1Ev+0x64>
  51aca0:	ebf9ba4d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51aca4:	e5940054 	ldr	r0, [r4, #84]
  51aca8:	e3500000 	cmp	r0, #0	; 0x0
  51acac:	0a000000 	beq	51acb4 <_ZN35CustomSceneNodeAnimatorTrackBlenderD1Ev+0x74>
  51acb0:	ebf9ba49 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51acb4:	e7951006 	ldr	r1, [r5, r6]
  51acb8:	e1a00004 	mov	r0, r4
  51acbc:	e2811008 	add	r1, r1, #8	; 0x8
  51acc0:	eb0b1366 	bl	7dfa60 <_ZN6glitch7collada25CSceneNodeAnimatorBlenderD2Ev>
  51acc4:	e1a00004 	mov	r0, r4
  51acc8:	e8bd8070 	pop	{r4, r5, r6, pc}
  51accc:	0096a854 	.word	0x0096a854
  51acd0:	0000428c 	.word	0x0000428c
  51acd4:	0000363c 	.word	0x0000363c
  51acd8:	000022f0 	.word	0x000022f0
