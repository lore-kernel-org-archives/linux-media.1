Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821409;
	b=0rLYMmRKnxv8NkNTwukMLRfExWO0cGCOzn0/MFUn5i/TRZmrwLrTz1KReE2Ls/4kkZbE
	 rRjFeL774DC+9bLJbOhotCciPft3J/fN0iMd4Q2q8ZeeI2b5WU2PIriHC9jvL9sYPgJaI
	 yQK0ziE/wdPj5F7Wax/hLPmYHuGmOxKa8l5+B7dagDoDG+6JAUknXdbfMV1OWlSbYl/5e
	 tPHI+ghvBWFihhJTFa4AOUEP4ycRWXfl+yjXQuLH/v+vtNTDyE6rYKHcU3Jf+WkhISmpd
	 wq4uS+Pv4cMc/QF5lov3eP+B1YRzWhFV6NFmhxU7GnbIv2QULjWIJtalf0mSkqjCqtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821409;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=rYZqH/0rth62IyHQR3VpsWqQhAwbZmCI82Pd8ACH83Y=;
	b=TtHbCOD/tUjqp09gxb3z3E32QUY0ichVlLXExYgzUfSgBhntoqtwldYPnszdkilBDEm5
	 dkbj0SCVJ5+9ZuwnA5fqQQXJDxGSGyVYArPL3SWHiHI/ZyuFvw+SfeNQFpHiHiiupHS6v
	 re7QBfLSxbUoThvee/eR39VT9sjb2pkQbvGVtBxFpbw+VUrXtW3DI1dMVph79hj1lwxNo
	 YBhJhQcrjvSCw2zCAA8lB5P28PiqkiSFKkXWpzomzuE1tdQQyddSoI1+M8B7FdOl2d6Jh
	 U35RVuihOaTwEwMv3dSWU8bi7oM2bUfuYYXKJ0MQRELwq5jbeRmRqLJUOkm0uIhRRjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DvLODnZd;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAE1606A33C;
	Wed,  9 Dec 2026 13:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAE1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DvLODnZd
X-UUID: ea066ef2f3d011f1b9cf3d4034dccee2-20261209
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=rYZqH/0rth62IyHQR3VpsWqQhAwbZmCI82Pd8ACH83Y=;
	b=DvLODnZdowR7fFvqmqVZVS3SCcgq7+2asu4s5BNYWzztp5hXnSns32fXqIxe8w1at57X6E2gSwxe2A2AsUxs7R56Wej+LR7IrxGL0Me9hSbfcv4sxVM5fYekZa5J91ORrrUtxG0aPC4q/tCMCIIdPthNczM3RLobEHZwuVKUCqo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:591c0da7-abad-4dc8-9209-a491491a191c,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:36191dd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,CO
	L:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ea066ef2f3d011f1b9cf3d4034dccee2-20261209
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <justin.yeh@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1418182868; Wed, 09 Dec 2026 21:03:23 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N2.mediatek.inc (172.21.101.76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 21:03:21 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 21:03:21 +0800
From: Justin Yeh <justin.yeh@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: Fish Wu <fish.wu@mediatek.com>, Bo Kong <bo.kong@mediatek.com>,
	<Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-media@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Justin Yeh <justin.yeh@mediatek.com>
Subject: [PATCH v7 5/5] media: docs: Document the MediaTek AIE driver and its metadata format
Date: Wed, 9 Dec 2026 21:02:07 +0800
Message-ID: <20261209130227.1089985-6-justin.yeh@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261209130227.1089985-1-justin.yeh@mediatek.com>
References: <20261209130227.1089985-1-justin.yeh@mediatek.com>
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

Describe the MT8188 AIE driver and the layout of the
V4L2_META_FMT_MTFD_RESULT metadata buffer, including the request/control
sequence userspace has to follow.

Signed-off-by: Justin Yeh <justin.yeh@mediatek.com>

---
 .../userspace-api/media/drivers/mtk-aie.rst   | 57 ++++++++++++
 .../media/v4l/metafmt-mtk-aie.rst             | 87 +++++++++++++++++++
 2 files changed, 144 insertions(+)
 create mode 100644 Documentation/userspace-api/media/drivers/mtk-aie.rst
 create mode 100644 Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst

diff --git a/Documentation/userspace-api/media/drivers/mtk-aie.rst b/Documentation/userspace-api/media/drivers/mtk-aie.rst
new file mode 100644
index 000000000000..aaf85ffbf4ea
--- /dev/null
+++ b/Documentation/userspace-api/media/drivers/mtk-aie.rst
@@ -0,0 +1,57 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _mtk-aie-driver:
+
+====================================
+MediaTek AI Engine (AIE) driver
+====================================
+
+The AIE is a hardware accelerator found in the MT8188 SoC that performs
+face detection, facial landmark detection and face attribute analysis.
+
+The ``mtk-aie`` driver exposes the AIE as a V4L2 memory-to-memory device.
+It is a video node, not a sub-device: the driver creates a media device
+with the two queues of the mem2mem device only. The graph contains a single
+video node with an output queue (the image to analyse) and a metadata
+capture queue (the result), and no external entity.
+
+Output queue
+	Accepts raw images up to 4096x4096 pixels in ``V4L2_PIX_FMT_NV12``,
+	``V4L2_PIX_FMT_NV12M``, ``V4L2_PIX_FMT_NV16M``, ``V4L2_PIX_FMT_NV61M``,
+	``V4L2_PIX_FMT_YUYV``, ``V4L2_PIX_FMT_YVYU``, ``V4L2_PIX_FMT_VUYV``,
+	``V4L2_PIX_FMT_VYUY`` or ``V4L2_PIX_FMT_GREY``.
+
+Capture queue
+	Metadata of format ``V4L2_META_FMT_MTFD_RESULT``. See
+	:ref:`v4l2-meta-fmt-mtk-aie` for the layout of the result buffer.
+
+The device is driven with the media request API. The parameters of a frame
+are attached to its request, so several frames can be in flight with
+different parameters. See :ref:`v4l2-meta-fmt-mtk-aie` for the control
+identifiers and the userspace sequence.
+
+The driver implements three operation modes, selected per request through
+``V4L2_CID_MTK_AIE_PARAM``:
+
+Face detection (``V4L2_MTK_AIE_MODE_FD``)
+	Locates faces in the image. The image is rescaled into one to three
+	pyramid levels so that faces of different sizes are found; the result
+	reports the faces per level.
+
+Face attribute analysis (``V4L2_MTK_AIE_MODE_ATTR``)
+	Classifies a face and reports age, gender, race and an "is indian"
+	result. The attribute engine takes a whole image and reports one
+	value per output channel.
+
+Facial landmark detection (``V4L2_MTK_AIE_MODE_FLD``)
+	Locates eleven landmarks on each of the faces found by a previous face
+	detection run. The faces are passed in ``v4l2_mtk_aie_param.fld_input``.
+	This mode is available only on hardware variants that support it.
+
+Test tools
+==========
+
+The driver can be exercised with a small userspace program that sets
+``V4L2_CID_MTK_AIE_INIT``, queues a raw image and a metadata buffer in a
+request and prints the faces that come back. No such program is shipped
+with the kernel.
diff --git a/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst b/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
new file mode 100644
index 000000000000..90d287d8c87c
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/metafmt-mtk-aie.rst
@@ -0,0 +1,87 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. c:namespace:: V4L
+
+.. _v4l2-meta-fmt-mtk-aie:
+
+*******************************************
+V4L2_META_FMT_MTFD_RESULT ('MTfd')
+*******************************************
+
+MediaTek AI Engine Results
+==========================
+
+The MediaTek AI Engine (AIE) is a hardware accelerator for face detection,
+facial landmark detection and face attribute analysis. The driver exposes it
+as a memory-to-memory device: the image to analyse is queued on the output
+queue and the result is returned on the capture queue as metadata.
+
+The capture buffer must be at least ``sizeof(struct v4l2_mtk_aie_result)``
+bytes, as reported by the ``V4L2_META_FMT_MTFD_RESULT`` metadata format. The
+buffer contains a single instance of that structure, defined in
+``linux/mtk_aie_v4l2_controls.h``.
+
+Because the hardware works in one operation mode at a time, only the member
+of the union corresponding to the mode of the run is filled in. The other
+members are not meaningful.
+
+.. code-block:: c
+
+	struct v4l2_mtk_aie_result *result = (struct v4l2_mtk_aie_result *)buffer;
+
+Requests and parameters
+=======================
+
+The driver uses the media request API. The per-frame parameters are carried
+by two request controls, defined in ``linux/mtk_aie_v4l2_controls.h``:
+
+``V4L2_CID_MTK_AIE_INIT``
+	One-time engine setup, a ``struct v4l2_mtk_aie_init``. It bounds the
+	pyramid size and sets the face detection threshold. It is set once
+	before the first request, with :c:func:`VIDIOC_S_CTRL`.
+
+``V4L2_CID_MTK_AIE_PARAM``
+	Per-frame parameters, a ``struct v4l2_mtk_aie_param``. It selects the
+	operation mode and, for face detection, the region of interest,
+	rotation, padding and pyramid layout.
+
+Both are ``V4L2_CTRL_TYPE_U32`` compound controls, so the payload is passed
+in ``v4l2_ext_control.string``.
+
+A typical userspace sequence is:
+
+1. Allocate a request with ``MEDIA_IOC_REQUEST_ALLOC``.
+2. Queue the image buffer and the result buffer with ``VIDIOC_QBUF``, using
+   the request file descriptor as the buffer's request.
+3. Set ``V4L2_CID_MTK_AIE_PARAM`` on the request with ``VIDIOC_S_EXT_CTRLS``
+   and ``V4L2_CTRL_WHICH_REQUEST_VAL``.
+4. Queue the request with ``MEDIA_IOC_REQUEST_QUEUE``.
+5. Wait for the buffers to be dequeued with ``VIDIOC_DQBUF``; the request is
+   completed once all its buffers are done.
+
+The source image format, width, height and stride are not part of the
+controls; they are taken from the format negotiated on the output queue with
+:c:func:`VIDIOC_S_FMT`.
+
+Face detection results
+======================
+
+When the request runs in ``V4L2_MTK_AIE_MODE_FD``, ``result->fd`` is valid.
+``num_faces[level]`` is the number of faces found on pyramid level
+``level``, and the first ``num_faces[level]`` entries of
+``faces[level]`` describe them. The bounding box is in the coordinate
+system of that pyramid level.
+
+Face attribute results
+======================
+
+When the request runs in ``V4L2_MTK_AIE_MODE_ATTR``, ``result->attr`` is
+valid. It holds the raw hardware output of the age, gender, race and
+"is indian" channels.
+
+Facial landmark results
+=======================
+
+When the request runs in ``V4L2_MTK_AIE_MODE_FLD``, ``result->fld`` is
+valid. The driver reports ``V4L2_MTK_AIE_FLD_LANDMARKS`` landmark positions
+for each of the faces passed in ``v4l2_mtk_aie_param.fld_input``, together
+with a blink score and a confidence value.
-- 
2.45.2

