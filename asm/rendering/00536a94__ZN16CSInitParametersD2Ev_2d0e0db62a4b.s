/* _ZN16CSInitParametersD2Ev
 * CSInitParameters::~CSInitParameters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20564
 * Address: 0x00536a94  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CSInitParameters
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20564
 * Status: analysis listing
 */

00536a94 <_ZN16CSInitParametersD2Ev>:
  536a94:	e92d4070 	push	{r4, r5, r6, lr}
  536a98:	e1a05000 	mov	r5, r0
  536a9c:	e59001ec 	ldr	r0, [r0, #492]
  536aa0:	e3500000 	cmp	r0, #0	; 0x0
  536aa4:	0a000000 	beq	536aac <_ZN16CSInitParametersD2Ev+0x18>
  536aa8:	ebf956ce 	bl	38c5e8 <_Z7VoxFreePv>
  536aac:	e59501f0 	ldr	r0, [r5, #496]
  536ab0:	e3500000 	cmp	r0, #0	; 0x0
  536ab4:	0a000000 	beq	536abc <_ZN16CSInitParametersD2Ev+0x28>
  536ab8:	ebf956ca 	bl	38c5e8 <_Z7VoxFreePv>
  536abc:	e59501f4 	ldr	r0, [r5, #500]
  536ac0:	e3500000 	cmp	r0, #0	; 0x0
  536ac4:	0a000000 	beq	536acc <_ZN16CSInitParametersD2Ev+0x38>
  536ac8:	ebf956c6 	bl	38c5e8 <_Z7VoxFreePv>
  536acc:	e595039c 	ldr	r0, [r5, #924]
  536ad0:	e3500000 	cmp	r0, #0	; 0x0
  536ad4:	0a000000 	beq	536adc <_ZN16CSInitParametersD2Ev+0x48>
  536ad8:	ebf956c2 	bl	38c5e8 <_Z7VoxFreePv>
  536adc:	e59503a0 	ldr	r0, [r5, #928]
  536ae0:	e3500000 	cmp	r0, #0	; 0x0
  536ae4:	0a000000 	beq	536aec <_ZN16CSInitParametersD2Ev+0x58>
  536ae8:	ebf956be 	bl	38c5e8 <_Z7VoxFreePv>
  536aec:	e59503a4 	ldr	r0, [r5, #932]
  536af0:	e3500000 	cmp	r0, #0	; 0x0
  536af4:	0a000000 	beq	536afc <_ZN16CSInitParametersD2Ev+0x68>
  536af8:	ebf956ba 	bl	38c5e8 <_Z7VoxFreePv>
  536afc:	e2850e43 	add	r0, r5, #1072	; 0x430
  536b00:	e2856f82 	add	r6, r5, #520	; 0x208
  536b04:	eb0f8658 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536b08:	e2850b01 	add	r0, r5, #1024	; 0x400
  536b0c:	eb0f8656 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536b10:	e2850fee 	add	r0, r5, #952	; 0x3b8
  536b14:	eb0f8654 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  536b18:	e2854fe6 	add	r4, r5, #920	; 0x398
  536b1c:	e5343028 	ldr	r3, [r4, #-40]!
  536b20:	e1a00004 	mov	r0, r4
  536b24:	e1a0e00f 	mov	lr, pc
  536b28:	e593f000 	ldr	pc, [r3]
  536b2c:	e1540006 	cmp	r4, r6
  536b30:	1afffff9 	bne	536b1c <_ZN16CSInitParametersD2Ev+0x88>
  536b34:	e2856058 	add	r6, r5, #88	; 0x58
  536b38:	e2854f7a 	add	r4, r5, #488	; 0x1e8
  536b3c:	e5343028 	ldr	r3, [r4, #-40]!
  536b40:	e1a00004 	mov	r0, r4
  536b44:	e1a0e00f 	mov	lr, pc
  536b48:	e593f000 	ldr	pc, [r3]
  536b4c:	e1540006 	cmp	r4, r6
  536b50:	1afffff9 	bne	536b3c <_ZN16CSInitParametersD2Ev+0xa8>
  536b54:	e1a00005 	mov	r0, r5
  536b58:	e8bd8070 	pop	{r4, r5, r6, pc}
