/* _ZN16CSInitParametersD1Ev
 * CSInitParameters::~CSInitParameters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21031
 * Address: 0x00536b5c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CSInitParameters
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21031
 * Status: analysis listing
 */

00536b5c <_ZN16CSInitParametersD1Ev>:
  536b5c:	e92d4070 	push	{r4, r5, r6, lr}
  536b60:	e1a05000 	mov	r5, r0
  536b64:	e59001ec 	ldr	r0, [r0, #492]
  536b68:	e3500000 	cmp	r0, #0	; 0x0
  536b6c:	0a000000 	beq	536b74 <_ZN16CSInitParametersD1Ev+0x18>
  536b70:	ebf9569c 	bl	38c5e8 <_Z7VoxFreePv>
  536b74:	e59501f0 	ldr	r0, [r5, #496]
  536b78:	e3500000 	cmp	r0, #0	; 0x0
  536b7c:	0a000000 	beq	536b84 <_ZN16CSInitParametersD1Ev+0x28>
  536b80:	ebf95698 	bl	38c5e8 <_Z7VoxFreePv>
  536b84:	e59501f4 	ldr	r0, [r5, #500]
  536b88:	e3500000 	cmp	r0, #0	; 0x0
  536b8c:	0a000000 	beq	536b94 <_ZN16CSInitParametersD1Ev+0x38>
  536b90:	ebf95694 	bl	38c5e8 <_Z7VoxFreePv>
  536b94:	e595039c 	ldr	r0, [r5, #924]
  536b98:	e3500000 	cmp	r0, #0	; 0x0
  536b9c:	0a000000 	beq	536ba4 <_ZN16CSInitParametersD1Ev+0x48>
  536ba0:	ebf95690 	bl	38c5e8 <_Z7VoxFreePv>
  536ba4:	e59503a0 	ldr	r0, [r5, #928]
  536ba8:	e3500000 	cmp	r0, #0	; 0x0
  536bac:	0a000000 	beq	536bb4 <_ZN16CSInitParametersD1Ev+0x58>
  536bb0:	ebf9568c 	bl	38c5e8 <_Z7VoxFreePv>
  536bb4:	e59503a4 	ldr	r0, [r5, #932]
  536bb8:	e3500000 	cmp	r0, #0	; 0x0
  536bbc:	0a000000 	beq	536bc4 <_ZN16CSInitParametersD1Ev+0x68>
  536bc0:	ebf95688 	bl	38c5e8 <_Z7VoxFreePv>
  536bc4:	e2850e43 	add	r0, r5, #1072	; 0x430
  536bc8:	e2856f82 	add	r6, r5, #520	; 0x208
  536bcc:	eb0f8626 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536bd0:	e2850b01 	add	r0, r5, #1024	; 0x400
  536bd4:	eb0f8624 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536bd8:	e2850fee 	add	r0, r5, #952	; 0x3b8
  536bdc:	eb0f8622 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536be0:	e2854fe6 	add	r4, r5, #920	; 0x398
  536be4:	e5343028 	ldr	r3, [r4, #-40]!
  536be8:	e1a00004 	mov	r0, r4
  536bec:	e1a0e00f 	mov	lr, pc
  536bf0:	e593f000 	ldr	pc, [r3]
  536bf4:	e1540006 	cmp	r4, r6
  536bf8:	1afffff9 	bne	536be4 <_ZN16CSInitParametersD1Ev+0x88>
  536bfc:	e2856058 	add	r6, r5, #88	; 0x58
  536c00:	e2854f7a 	add	r4, r5, #488	; 0x1e8
  536c04:	e5343028 	ldr	r3, [r4, #-40]!
  536c08:	e1a00004 	mov	r0, r4
  536c0c:	e1a0e00f 	mov	lr, pc
  536c10:	e593f000 	ldr	pc, [r3]
  536c14:	e1540006 	cmp	r4, r6
  536c18:	1afffff9 	bne	536c04 <_ZN16CSInitParametersD1Ev+0xa8>
  536c1c:	e1a00005 	mov	r0, r5
  536c20:	e8bd8070 	pop	{r4, r5, r6, pc}
