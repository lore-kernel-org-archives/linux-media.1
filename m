Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417601;
	b=dvO6UFuDFhEb2u6UmejaflpZDDcYSdPjfQ75uW0iRj1Sn15s2ZSrG2CBQYoszao1zlT1
	 E1gW8vue3+r9RspolsdsMB5/RKH+RBXWhmT3yDTEetXAHXtqlclZAJLebeZxhLJHyAn6R
	 kc2v1j9D5A9pSaDTYTxwhNAb+nGL+Gw9FbsVj1+gsZKKdDauoelyjKUS+cLRWFDtS+4Q/
	 kk0CqQteBjBSoG+dq462H58Z6jlEv+22A2TWQlmCl1hsjsrOWjhWeACGXlQeW0XlVH6Hp
	 hIJOGehblHwMX8hlH3U1YQdZQDBZwNMxAukoDkWaTG6RN79tcJ2z3Phr76hWvJNd0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417601;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=URmKJbpxcW+UR8BN0ZXvxkZXJEzdVNUgZAQoUgdqX7g=;
	b=UxyKJqxvdsLxH/joG1UKlCR8VVhpfVzxmBSk9aR0zAnCRdIVxgH9BiHGjuDPJcfEjWGi
	 fKvewaw48kt3hVE5TMMw4ttejN2FVlE4h/m6tZFQQU33ZaPjZmLoVGwvc8eq8hHIBrns9
	 f76rsAi1czWiVoXAil7Brvybya2DuST0txibQFHMIRZNcUdWEBt8Q9xibFJwN00xcziGI
	 cZXVfbSq142bEIgfNs5DFjqgtVZZO2OkenpLRtEX5T0pFqJ0EKw4kXmiykFKJQLM25idw
	 x0nrKZkHflgTYEJ/bo9NWs5QfJLEeJ7igp4u1o4Zi4K9u+pywfdmp78bSBfRKDUVPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="p/OEGKNH";
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826E7606A689;
	Wed, 16 Dec 2026 10:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826E7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=p/OEGKNH
X-UUID: 0703bfb6f93d11f1b9cf3d4034dccee2-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=URmKJbpxcW+UR8BN0ZXvxkZXJEzdVNUgZAQoUgdqX7g=;
	b=p/OEGKNHHm/TSHiI8xNPXEvgxzpBu6KZiydUU75uYK5TEATPj8V1CjSU/wxIc71IemRd0JgTOBmrkCq/QfxMsuqJQmSYVOB0ggrSxO67vN7Rak86QKxtOzSskmb69GJNEoxCqPYk61Md2w79jxm2H4uWNYeTXEw9x9Fl5avbMzA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:30d1772c-e4d4-438d-b462-187524e6a2fa,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:3ad7a34a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:1,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0703bfb6f93d11f1b9cf3d4034dccee2-20261216
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <justin.yeh@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1562147404; Wed, 16 Dec 2026 18:39:53 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 18:39:51 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 18:39:51 +0800
From: Justin Yeh <justin.yeh@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-media@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Justin Yeh <justin.yeh@mediatek.com>
Subject: [PATCH v8 0/5] media: platform: mediatek: Add the MT8188 AIE driver
Date: Wed, 16 Dec 2026 18:39:03 +0800
Message-ID: <20261216103924.1202381-1-justin.yeh@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N

Add a V4L2 memory-to-memory driver for the MediaTek AI Engine (AIE) found
in the MT8188 SoC, together with its device tree binding, the userspace
API and its documentation.

The AIE accelerates face detection, facial landmark detection and face
attribute analysis. The driver exposes it as a single video node with a
raw image output queue and a V4L2_META_FMT_MTFD_RESULT metadata capture
queue, and it is driven through the media request API: the per-frame
parameters travel in request controls, so several frames with different
parameters can be in flight.

The driver is posted one operation mode at a time, so that each can be
reviewed on its own:

  1/5  the device tree binding.
  2/5  face detection, the foundation: buffer management, the hardware
       bring-up, the V4L2 plumbing and the request/control handling.
  3/5  face attribute analysis, which adds a second set of DMA
       descriptors and result buffers.
  4/5  facial landmark detection, which is a separate hardware path with
       its own firmware blobs, register window and DMA buffers.
  5/5  documentation of the driver and of the metadata format.

Userspace
~~~~~~~~~

The AIE is already used by the MTK ISP7 IPA of the ChromiumOS libcamera
tree, which sets the two controls by name ("FD detection init" and
"FD detection param"), see:

  src/libcamera/pipeline/mtkisp7/face_detect/aie.cpp
  https://chromium.googlesource.com/chromiumos/third_party/libcamera

The control names and the layout of the init and param structures are
exactly what that implementation passes, so an application written
against it works with this driver unchanged. The control base is
V4L2_CID_USER_MTK_AIE_BASE, reserved in v4l2-controls.h; the controls are
looked up by name.

This is also why max_img_width, max_img_height, src_img_fmt,
src_img_width, src_img_height and src_img_stride are still part of the
parameter structures even though the driver could take them from the
output queue format: existing userspace fills them in. The driver uses
them when they are set and falls back to the negotiated format otherwise.

The device tree node uses interrupt 787, which is the value the hardware
uses on MT8188.

Testing
~~~~~~~

The series was run on an MT8188 Geralt Chromebook, using the firmware
already present on the device:

 - probe, IOMMU attachment and the firmware load (22 MB of blobs) succeed
 - both controls accept the structures userspace passes: 20 bytes for the
   init control and 444 bytes for the parameter control
 - a run driven by plain streaming completes and returns a result buffer,
   and a run queued as a media request, with the output buffer inside the
   request, returns the same result
 - no IOMMU faults are reported
 - feeding a 640x480 image containing a face returns 41 candidate boxes;
   the highest scoring box, (264,180)-(440,404) with score 154, covers the
   face. An image without a face returns no candidates, so the engine is
   not reporting spurious detections.
 - requests that ask for more than the hardware can do are rejected before
   they reach it: a crop narrow enough to produce an oversized pyramid
   level, a crop one line high, and a size above what the 11-bit hardware
   fields can hold all return a buffer with V4L2_BUF_FLAG_ERROR set.

v4l2-compliance 1.28.1 reports 42 of 46 tests passing. The four failures
come from two causes:

 - VIDIOC_QUERYCAP. The tool treats V4L2_CAP_META_CAPTURE as an input
   capability, so a device with a video output queue and a metadata
   capture queue looks inconsistent to it unless
   V4L2_CAP_VIDEO_M2M_MPLANE is set. Setting that bit makes the tool
   require video capture formats instead, which this device does not
   have, so the capability is left as is.

 - the second-open and unlimited-open tests, and the REQBUFS test that
   then cannot run. The driver keeps a single context by design: the
   hardware has a single instance and can only run one job at a time.

Every commit builds on its own: the driver was compiled as a module with
clang (LLVM=1, W=1) for arm64 against linux-next 20261215, with DEBUG_FS
both on and off, and checkpatch reports no errors or warnings. The device
tree binding passes dt_binding_check and mt8188-evb.dtb builds. sparse,
smatch and coccinelle report nothing for the driver.

Note on authorship
~~~~~~~~~~~~~~~~~~

The series was posted as v2-v6 by Sarang Chaudhari, who has since moved
to another team. I picked it up, reworked it according to the review
comments, and am posting this version.

Changes since v7:

 - v7 got an automated review from sashiko-bot and build warnings from
   the kernel test robot. This version addresses all of them; the items
   that are real bugs are listed below.

 - The binding changed, so I did not carry over Conor's Acked-by on
   patch 1. Conor, could you have another look? The maintainer is now me
   instead of two people who have left, iommus allows up to eight entries
   because the LARB serves several ports, the properties are in the usual
   order (interrupts after clock-names), and the example uses interrupt
   787 like the device tree node does.

 - The image and pyramid size fields in the configuration tables are
   eleven bits wide. The driver accepted up to 4096, so a valid-looking
   size could be truncated on the way to the hardware. The limit is now
   2047 and is checked before a request is prepared.

 - The three base address registers only hold the low 32 bits, and the
   driver wrote a constant 2 into the matching MSB registers. The high
   bits are now taken from the actual DMA address, and a warning is
   emitted if a buffer ever lands outside the expected region.

 - The pyramid level from userspace was only validated when a base width
   was given; with a width of 0 the driver used a default internally but
   still took the user value when computing a DMA offset, which pointed
   the hardware at an arbitrary address.

 - A stream that failed to start left the buffers queued and the stream
   count incremented. The buffers are now returned and the count undone.

 - VIDIOC_S_FMT checked vb2_is_streaming() instead of vb2_is_busy(), so
   the format could be changed after the buffers were allocated.

 - The completion worker and the timeout work could both finish the same
   job. Only the first of the two now does.

 - The interrupt was requested before the register window, the clocks and
   the completion workqueue existed, so an interrupt arriving early would
   have dereferenced a half-initialised device. It is now requested last.

 - Teardown released the resources without draining the workqueue and
   without unregistering the media device.

 - The completion workqueue was allocated with WQ_FREEZABLE, which
   deadlocks suspend whenever a job is in flight.

 - Runtime PM switched the power domain on and off for every frame; it now
   uses a 100 ms autosuspend delay.

 - The landmark step buffers were allocated as one 4.9 MB block, which is
   larger than the page allocator will serve contiguously. They are
   allocated one by one, skipping the entries that have a size of zero.

 - The landmark firmware blobs were required. When they are missing only
   this mode is now turned off, face detection and the attribute engine
   keep working.

 - The landmark result was parsed through a 1680-byte stack buffer, which
   is over the frame size limit on several architectures. It is parsed in
   place from the DMA buffer.

 - Several debugfs dentries were stored and never read; only the root is
   kept, which is all debugfs_remove_recursive() needs.

 - The attribute mode also reset the pyramid layout used by face
   detection, so mixing the two modes in one stream produced wrong
   results.

 - Further small ones: the per-request control value was read without the
   control lock, VIDIOC_CREATE_BUFS did not validate the plane count or
   the sizes, poll() slept for a second inside f_op->poll, a failure in
   aie_init() could free the parameter structures twice, and the debugfs
   dump could be read while a job was writing it.

Changes since v6:

 - The driver is now split by operation mode, with the UAPI defined once
   in patch 2 because the result structure is a union that covers all
   modes.

 - The payload of V4L2_CID_MTK_AIE_INIT and V4L2_CID_MTK_AIE_PARAM is
   defined in the UAPI header, so that userspace knows what to pass.

 - freq_level is part of the parameter structure: the libcamera IPA fills
   it in.

 - V4L2_META_FMT_MTFD_RESULT and the driver are documented, including the
   request/control sequence. The driver documentation follows the
   structure of dw100.rst.

 - Unused fields are gone (fd_pose_adr, the two reserved fields, the
   aie_static_info wrapper, the attribute parameter queue with w_idx/r_idx,
   and the per-face FLD output array), the face detection and attribute
   start sequences are merged, and the driver no longer copies back to
   userspace data it already knows.

 - The YUV2RGB, RS and FD configuration tables are described by
   structures, so a field is set by name instead of being masked into a
   32-bit word. Fields the driver does not program are kept as unnamed
   members, so the table layout is unchanged.

 - The per-loop loop is kept flat rather than nested by RPN level: the
   body indexes four parallel per-loop arrays by the same index, so
   nesting would still need the flat index and would not simplify it.

 - Fixed a bug where the per-request control values were never applied:
   the driver never called v4l2_ctrl_request_setup().

 - Fixed an out-of-bounds write: fld_face_num was used as a loop bound
   over arrays of FLD_MAX_FRAME entries without any check. It is now
   validated, together with the region of interest, the rotation, the
   padding and the pyramid size.

 - Fixed an out-of-bounds read in the debugfs dump of the attribute
   configuration buffers.

 - Rejected a crop that would make an up-scaled pyramid level a single
   line, which divided by zero in the resizer step calculation.

 - Removed the CONFIG_INTERCONNECT_MTK_EXTENSION DVFS/QoS code; that
   symbol does not exist upstream.

 - Converted the driver to the current kernel APIs: the vb2 wait_prepare
   and wait_finish callbacks no longer exist and v4l2_fh_add() and
   v4l2_fh_del() now take the struct file. v6 does not build on
   linux-next any more.


Justin Yeh (5):
  dt-bindings: media: mediatek: Add MT8188 AIE
  media: platform: mediatek: Add MT8188 AIE face detection driver
  media: platform: mediatek: Add MT8188 AIE face attribute support
  media: platform: mediatek: Add MT8188 AIE facial landmark support
  media: docs: Document the MediaTek AIE driver and its metadata format

 .../bindings/media/mediatek,mt8188-aie.yaml   |   85 +
 .../userspace-api/media/drivers/index.rst     |    1 +
 .../userspace-api/media/drivers/mtk-aie.rst   |   58 +
 .../userspace-api/media/v4l/meta-formats.rst  |    1 +
 .../media/v4l/metafmt-mtk-aie.rst             |   88 +
 MAINTAINERS                                   |   42 +-
 arch/arm64/boot/dts/mediatek/mt8188.dtsi      |   13 +
 drivers/media/platform/mediatek/Kconfig       |    1 +
 drivers/media/platform/mediatek/Makefile      |    1 +
 drivers/media/platform/mediatek/aie/Kconfig   |   20 +
 drivers/media/platform/mediatek/aie/Makefile  |    5 +
 drivers/media/platform/mediatek/aie/mtk_aie.h | 1218 ++++++
 .../media/platform/mediatek/aie/mtk_aie_drv.c | 3648 +++++++++++++++++
 .../platform/mediatek/aie/mtk_aie_v4l2.c      | 1696 ++++++++
 include/uapi/linux/mtk_aie_v4l2_controls.h    |  305 ++
 include/uapi/linux/v4l2-controls.h            |    6 +
 include/uapi/linux/videodev2.h                |    3 +
 17 files changed, 7161 insertions(+), 30 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml
 create mode 100644 Documentation/userspace-api/media/drivers/mtk-aie.rst
 create mode 100644 Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
 create mode 100644 drivers/media/platform/mediatek/aie/Kconfig
 create mode 100644 drivers/media/platform/mediatek/aie/Makefile
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie.h
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie_drv.c
 create mode 100644 drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
 create mode 100644 include/uapi/linux/mtk_aie_v4l2_controls.h


base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.45.2

