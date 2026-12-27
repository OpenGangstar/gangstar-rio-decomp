/* _ZN4Data15ControlsSetLock4readEP11IStreamBase
 * Data::ControlsSetLock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2771
 * Address: 0x005f2a50  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ControlsSetLock
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2771
 * Status: analysis listing
 */

005f2a50 <_ZN4Data15ControlsSetLock4readEP11IStreamBase>:
  5f2a50:	e92d4030 	push	{r4, r5, lr}
  5f2a54:	e1a04001 	mov	r4, r1
  5f2a58:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f2a5c:	e2801004 	add	r1, r0, #4	; 0x4
  5f2a60:	e3a03000 	mov	r3, #0	; 0x0
  5f2a64:	e1a05000 	mov	r5, r0
  5f2a68:	e594c000 	ldr	ip, [r4]
  5f2a6c:	e1a00004 	mov	r0, r4
  5f2a70:	e3a02004 	mov	r2, #4	; 0x4
  5f2a74:	e1a0e00f 	mov	lr, pc
  5f2a78:	e59cf014 	ldr	pc, [ip, #20]
  5f2a7c:	e3a03001 	mov	r3, #1	; 0x1
  5f2a80:	e3530000 	cmp	r3, #0	; 0x0
  5f2a84:	e58d3004 	str	r3, [sp, #4]
  5f2a88:	1a00000f 	bne	5f2acc <_ZN4Data15ControlsSetLock4readEP11IStreamBase+0x7c>
  5f2a8c:	e2853005 	add	r3, r5, #5	; 0x5
  5f2a90:	e2852006 	add	r2, r5, #6	; 0x6
  5f2a94:	e5d20001 	ldrb	r0, [r2, #1]
  5f2a98:	e1520003 	cmp	r2, r3
  5f2a9c:	e5531001 	ldrb	r1, [r3, #-1]
  5f2aa0:	e0201001 	eor	r1, r0, r1
  5f2aa4:	e5431001 	strb	r1, [r3, #-1]
  5f2aa8:	e5d20001 	ldrb	r0, [r2, #1]
  5f2aac:	e0211000 	eor	r1, r1, r0
  5f2ab0:	e5c21001 	strb	r1, [r2, #1]
  5f2ab4:	e5530001 	ldrb	r0, [r3, #-1]
  5f2ab8:	e2422001 	sub	r2, r2, #1	; 0x1
  5f2abc:	e0211000 	eor	r1, r1, r0
  5f2ac0:	e5431001 	strb	r1, [r3, #-1]
  5f2ac4:	e2833001 	add	r3, r3, #1	; 0x1
  5f2ac8:	8afffff1 	bhi	5f2a94 <_ZN4Data15ControlsSetLock4readEP11IStreamBase+0x44>
  5f2acc:	e1a00004 	mov	r0, r4
  5f2ad0:	e2851008 	add	r1, r5, #8	; 0x8
  5f2ad4:	e594c000 	ldr	ip, [r4]
  5f2ad8:	e3a02001 	mov	r2, #1	; 0x1
  5f2adc:	e3a03000 	mov	r3, #0	; 0x0
  5f2ae0:	e1a0e00f 	mov	lr, pc
  5f2ae4:	e59cf014 	ldr	pc, [ip, #20]
  5f2ae8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f2aec:	e8bd8030 	pop	{r4, r5, pc}
