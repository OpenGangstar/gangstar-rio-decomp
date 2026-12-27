/* _ZN11DebugCamera4zoomEf
 * DebugCamera::zoom(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23473
 * Address: 0x00504824  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23473
 * Status: analysis listing
 */

00504824 <_ZN11DebugCamera4zoomEf>:
  504824:	e92d4010 	push	{r4, lr}
  504828:	e1a04001 	mov	r4, r1
  50482c:	ebfff35c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  504830:	e1a01004 	mov	r1, r4
  504834:	e8bd4010 	pop	{r4, lr}
  504838:	eafff5a2 	b	501ec8 <_ZN13CameraManager6setFOVEf>
