/* _ZN35CustomSceneNodeAnimatorTrackBlenderD0Ev
 * CustomSceneNodeAnimatorTrackBlender::~CustomSceneNodeAnimatorTrackBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 707
 * Address: 0x0051acf4  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorTrackBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 707
 * Status: analysis listing
 */

0051acf4 <_ZN35CustomSceneNodeAnimatorTrackBlenderD0Ev>:
  51acf4:	e92d4070 	push	{r4, r5, r6, lr}
  51acf8:	e59f5088 	ldr	r5, [pc, #136]	; 51ad88 <_ZN35CustomSceneNodeAnimatorTrackBlenderD0Ev+0x94>
  51acfc:	e59f6088 	ldr	r6, [pc, #136]	; 51ad8c <_ZN35CustomSceneNodeAnimatorTrackBlenderD0Ev+0x98>
  51ad00:	e1a04000 	mov	r4, r0
  51ad04:	e08f5005 	add	r5, pc, r5
  51ad08:	e59f3080 	ldr	r3, [pc, #128]	; 51ad90 <_ZN35CustomSceneNodeAnimatorTrackBlenderD0Ev+0x9c>
  51ad0c:	e59f2080 	ldr	r2, [pc, #128]	; 51ad94 <_ZN35CustomSceneNodeAnimatorTrackBlenderD0Ev+0xa0>
  51ad10:	e7950006 	ldr	r0, [r5, r6]
  51ad14:	e7953003 	ldr	r3, [r5, r3]
  51ad18:	e7952002 	ldr	r2, [r5, r2]
  51ad1c:	e5901004 	ldr	r1, [r0, #4]
  51ad20:	e283c0c8 	add	ip, r3, #200	; 0xc8
  51ad24:	e5900028 	ldr	r0, [r0, #40]
  51ad28:	e28330e4 	add	r3, r3, #228	; 0xe4
  51ad2c:	e584c004 	str	ip, [r4, #4]
  51ad30:	e28220c8 	add	r2, r2, #200	; 0xc8
  51ad34:	e584305c 	str	r3, [r4, #92]
  51ad38:	e5841000 	str	r1, [r4]
  51ad3c:	e511300c 	ldr	r3, [r1, #-12]
  51ad40:	e7840003 	str	r0, [r4, r3]
  51ad44:	e5940058 	ldr	r0, [r4, #88]
  51ad48:	e5842004 	str	r2, [r4, #4]
  51ad4c:	e3500000 	cmp	r0, #0	; 0x0
  51ad50:	0a000000 	beq	51ad58 <_ZN35CustomSceneNodeAnimatorTrackBlenderD0Ev+0x64>
  51ad54:	ebf9ba20 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51ad58:	e5940054 	ldr	r0, [r4, #84]
  51ad5c:	e3500000 	cmp	r0, #0	; 0x0
  51ad60:	0a000000 	beq	51ad68 <_ZN35CustomSceneNodeAnimatorTrackBlenderD0Ev+0x74>
  51ad64:	ebf9ba1c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51ad68:	e7951006 	ldr	r1, [r5, r6]
  51ad6c:	e1a00004 	mov	r0, r4
  51ad70:	e2811008 	add	r1, r1, #8	; 0x8
  51ad74:	eb0b1339 	bl	7dfa60 <_ZN6glitch7collada25CSceneNodeAnimatorBlenderD2Ev>
  51ad78:	e1a00004 	mov	r0, r4
  51ad7c:	ebf9c638 	bl	38c664 <_ZdlPv>
  51ad80:	e1a00004 	mov	r0, r4
  51ad84:	e8bd8070 	pop	{r4, r5, r6, pc}
  51ad88:	0096a7a0 	.word	0x0096a7a0
  51ad8c:	0000428c 	.word	0x0000428c
  51ad90:	0000363c 	.word	0x0000363c
  51ad94:	000022f0 	.word	0x000022f0
