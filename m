Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341308;
	b=0kU7VW29PwCH3DlJsWhs4GzihLm2kEuksiPWIKEH8ytTZl2qXA5gQuCYrhozyeOtboA+
	 9KpBTyY5lXoECOumzrxv90ANO++LyHGZ7tMJCbtJ094DIWmIOMIjg4KgMTL2MfiXorZS3
	 Qf93UM+CBxABBaSIhzG9VWS8fbhAKiQyLNvqvWoQwQ51FUaAUpMC+/AdFYsDVoy1FYTlG
	 0FksjdT06sKKxx6AklRVnKwQqFZs6rFlSLJQyYdOhQ3uDS24PC+TjY180bb5j3xBnaYps
	 tQ12fqBoUSXbbQ9zXt90M0B85b9Y4XWmI94vCtNnR09WzSPJ0KxFSixmu1ft6pfpG2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341308;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=JUuIgEyluuKtX/55+hYCRkoFtlYYNZsjwrJSqG6Gt9A=;
	b=Hgrz4mDPy+4uGYqDc2FRl1WCnWVGzJYXgriMbYYTUAZ8xcdeZPgwb5joAiKfZ9SJyo9W
	 NeqqPqiCJzj3YoTzqphqQLoCYanfCOsfGhztDY2SdDHwK8ztSzQ4xQizvamMu+Wzx6kUK
	 gaBMQeNuldIyjmg8MU3VFSz87TVpDuc3MsHC3BluURrFzNwRNIys831zEvUPFg6jGnPUa
	 8cCRmKxHiwyaymicfYgMohExDAuIdcSg6E9F4AkkQBhHSRPhDC0MoDzlP/MvoX0PtB8ZW
	 w6ZfeQwbDqkf/OAAfwgXo+A1M9uZRLBIWCJblBtq2jHjqLEGtIXXpUmgFBHUTQh4JDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dn1g43FM;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CA6A606A6B7;
	Tue, 15 Dec 2026 13:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA6A606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dn1g43FM
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4B76916F2;
	Tue, 15 Dec 2026 05:28:24 -0800 (PST)
Received: from e126453.arm.com (e126453.arm.com [10.33.8.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 953723F632;
	Tue, 15 Dec 2026 05:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797341307; bh=Gju0O/lxe15bdJK2+8P9qjh0EGK4OI0dMzx9SXwB/Wc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dn1g43FMx+nZIVVV7Z5f7OKFjqmwl/pt6XI4qMLOdwmJ40IVuLIUrdjYm/lBl19Nk
	 ed/vYT6Qz+T2KBcnniVKN4zRA4JuG3eCiSyAtFlIh4Qq00K8kmGTXqPk9krHfVXpj2
	 EmZPuGMPJpNFhyrk/cefSLZkuF+CPrGAtQAqD6QA=
From: Anthony McGivern <anthony.mcgivern@arm.com>
Date: Tue, 15 Dec 2026 13:26:26 +0000
Subject: [PATCH v2 18/23] media: Documentation: Document Mali-C720
 statistics capture
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-initial-upstream-candidate-v2-18-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
To: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Cc: Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
 kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, 
 dan.scally@ideasonboard.com, Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Anthony McGivern <Anthony.McGivern@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341254; l=12876;
 i=Anthony.McGivern@arm.com; s=20261124; h=from:subject:message-id;
 bh=rLqM6i0TnIChlon/pIRXXeSYQwihOzII2y02+PtZv5k=;
 b=48cBfoWT6Xkk2OJhVe9flLe0bsXp4tfW1uVxZhWRpwGa9kkRmf4zdlFJN64sKhtjoi/FKOjNT
 Y5vM3RUjoLLDgSD0hWkPU8hBEC85E/pgEWnLYIyyWumIcr+lP15cmIo
X-Developer-Key: i=Anthony.McGivern@arm.com; a=ed25519;
 pk=cvw1HHVRuWpdkn55JpnRyCO2oGBkBWaBXcc2S3CmHTU=

From: Anthony McGivern <Anthony.McGivern@arm.com>

Document statistics capture and querying available statistics blocks
through the capability control. Include a capture example and explain
how frame sequence numbers associate statistics with image buffers.

Describe the statistics metadata format, its use of the generic V4L2
ISP buffer layout and the Mali-C720 UAPI structures.

Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
---
 .../admin-guide/media/mali-c720-graph.dot          |  4 +-
 Documentation/admin-guide/media/mali-c720.rst      | 55 ++++++++++++++++++----
 .../userspace-api/media/drivers/index.rst          |  1 +
 .../userspace-api/media/drivers/mali-c720.rst      | 41 ++++++++++++++++
 .../userspace-api/media/v4l/meta-formats.rst       |  1 +
 .../media/v4l/metafmt-arm-mali-c720.rst            | 40 ++++++++++++++++
 6 files changed, 132 insertions(+), 10 deletions(-)

diff --git a/Documentation/admin-guide/media/mali-c720-graph.dot b/Documentation/admin-guide/media/mali-c720-graph.dot
index f1d481b98aebd6ab5424fb78331337f2d7479c1f..c3594c525370734cca4acfb6e1bf03834b611029 100644
--- a/Documentation/admin-guide/media/mali-c720-graph.dot
+++ b/Documentation/admin-guide/media/mali-c720-graph.dot
@@ -6,8 +6,9 @@ digraph board {
         n00000003:port0 -> n00000009:port1 [style=dashed]
         n00000009 [label="{{<port1> 1} | mali-c720 input\n/dev/v4l-subdev2 | {<port0> 0}}", shape=Mrecord, style=filled, fillcolor=green]
         n00000009:port0 -> n0000000c:port0
-        n0000000c [label="{{<port0> 0} | mali-c720 isp\n/dev/v4l-subdev3 | {<port1> 1}}", shape=Mrecord, style=filled, fillcolor=green]
+        n0000000c [label="{{<port0> 0} | mali-c720 isp\n/dev/v4l-subdev3 | {<port1> 1 | <port2> 2}}", shape=Mrecord, style=filled, fillcolor=green]
         n0000000c:port1 -> n00000014:port0
+        n0000000c:port2 -> n0000006c [style=dashed]
         n00000014 [label="{{<port0> 0} | mali-c720 hv pipe\n/dev/v4l-subdev4 | {<port1> 1}}", shape=Mrecord, style=filled, fillcolor=green]
         n00000014:port1 -> n0000001c:port0
         n0000001c [label="{{<port0> 0} | mali-c720 fr 0 pipe\n/dev/v4l-subdev5 | {<port1> 1 | <port2> 2}}", shape=Mrecord, style=filled, fillcolor=green]
@@ -15,6 +16,7 @@ digraph board {
         n0000001c:port2 -> n0000003c [style=dashed]
         n00000038 [label="mali-c720 fr0-rgb\n/dev/video0", shape=box, style=filled, fillcolor=yellow]
         n0000003c [label="mali-c720 fr0-yuv\n/dev/video1", shape=box, style=filled, fillcolor=yellow]
+        n0000006c [label="mali-c720 3a stats\n/dev/video2", shape=box, style=filled, fillcolor=yellow]
         n00000074 [label="{{<port0> 0} | csi2-rx\n/dev/v4l-subdev6 | {<port1> 1}}", shape=Mrecord, style=filled, fillcolor=green]
         n00000074:port1 -> n00000009:port1
         n00000079 [label="{{} | imx415 1-001a\n/dev/v4l-subdev7 | {<port0> 0}}", shape=Mrecord, style=filled, fillcolor=green]
diff --git a/Documentation/admin-guide/media/mali-c720.rst b/Documentation/admin-guide/media/mali-c720.rst
index e8c89e88fe2807618ef7075a0a2344c89fdd5e2a..952c136afba5255e5fda8e97ab588db440dfbb85 100644
--- a/Documentation/admin-guide/media/mali-c720.rst
+++ b/Documentation/admin-guide/media/mali-c720.rst
@@ -129,9 +129,10 @@ The driver has up to six V4L2 subdevices:
 - ``mali-c720 hv pipe``: Human vision pipeline.
 - ``mali-c720 fr 0 pipe``: Full-resolution crop/scale pipeline.
 
-The driver has two V4L2 video devices:
+The driver has three V4L2 video devices:
 
 - ``mali-c720 fr0-rgb`` and ``mali-c720 fr0-yuv``: FR capture devices.
+- ``mali-c720 3a stats``: 3A statistics capture device.
 
 Input formats
 -------------
@@ -317,6 +318,39 @@ then configure a capture format like NV12:
     media-ctl -l "'mali-c720 fr 0 pipe':2->'mali-c720 fr0-yuv':0[1]"
     yavta -f NV12 -s 1920x1080 -c10 /dev/video1
 
+.. _mali-c720-3a-stats:
+
+Capturing ISP Statistics
+========================
+
+The ISP is capable of producing statistics for consumption by image processing
+algorithms running in userspace. These statistics can be captured by queueing
+buffers to the `mali-c720 3a stats` V4L2 device whilst the ISP is streaming.
+
+Each successfully captured statistics buffer carries the processed frame's
+sequence number in its :c:type:`v4l2_buffer` ``sequence`` field. This matches
+the sequence number of image buffers produced from the same frame.
+
+Only the :ref:`V4L2_META_FMT_MALI_C720_STATS <v4l2-meta-fmt-mali-c720-stats>`
+format is supported, so no format-setting need be done:
+
+.. code-block:: none
+
+    # We assume the media graph has been configured to support RGB24 capture
+    # from the mali-c720 fr0-rgb V4L2 Device, which is at /dev/video0. The
+    # statistics V4L2 device is at /dev/video2. Run the capture processes
+    # concurrently so that both video devices start streaming:
+
+    media-ctl -l "'mali-c720 isp':2->'mali-c720 3a stats':0[1]"
+    yavta -f RGB24 -s 1920x1080 -c10 /dev/video0
+    yavta -c10 -F /dev/video2
+
+As our hardware is configurable, the modules present can vary depending upon
+its configuration. This means that certain statistics may only be present if
+their respective pipelines are present. We expose a V4L2 control
+:ref:`V4L2_CID_MALI_C720_STATS_CAPABILITIES <mali-c720-controls>` which allows
+the userspace to query the statistics produced by the ISP.
+
 .. _mali-c720-frame-scheduling:
 
 Frame scheduling and Media Requests
@@ -328,12 +362,13 @@ direct buffer queuing or Media Requests. Use of Media Requests is optional.
 Direct mode
 -----------
 
-When all streaming image capture queues use direct buffer queuing through
-:ref:`VIDIOC_QBUF`, the driver schedules frames in free-running mode.
-Scheduling starts only when at least one image output buffer is ready.
-Once started, it continues scheduling frames using the available buffers.
-Empty image capture queues disable their respective capture for the
-scheduled frame.
+When all streaming statistics and image capture queues use direct buffer
+queuing through :ref:`VIDIOC_QBUF`, the driver schedules frames in
+free-running mode. Scheduling starts only when at least one image or
+statistics output buffer is ready. Once started, it continues scheduling
+frames using the available buffers.
+Empty statistics or image capture queues disable their respective capture
+for the scheduled frame.
 
 Request mode
 ------------
@@ -344,7 +379,7 @@ request.
 
 Applications allocate a request using :ref:`MEDIA_IOC_REQUEST_ALLOC` on the
 media device.
-Image buffers are associated with it through
+Statistics and image buffers are associated with it through
 :ref:`VIDIOC_QBUF`, setting ``V4L2_BUF_FLAG_REQUEST_FD`` and ``request_fd``.
 The request is then submitted using :ref:`MEDIA_REQUEST_IOC_QUEUE` on the
 request file descriptor.
@@ -357,7 +392,9 @@ Queues without a buffer will be disabled for the scheduled frame.
 
 All buffers associated with the request are usually applied on the same
 frame, but a request could span multiple frames if multiple buffers are
-queued for the same buffer queue. Completed buffers are returned to userspace through
+queued for the same buffer queue.
+The statistics and image buffers are filled with the results from that
+frame. Completed buffers are returned to userspace through
 :ref:`VIDIOC_DQBUF <VIDIOC_QBUF>`.
 
 It is permitted to queue buffers directly in other VB2 queues alongside
diff --git a/Documentation/userspace-api/media/drivers/index.rst b/Documentation/userspace-api/media/drivers/index.rst
index 8d2c489b8453e11b8e15ef9d9c1c0312f3da06af..ff93248d203d8b7109ff08d61a8e5121ce80c2a8 100644
--- a/Documentation/userspace-api/media/drivers/index.rst
+++ b/Documentation/userspace-api/media/drivers/index.rst
@@ -34,6 +34,7 @@ For more details see the file COPYING in the source distribution of Linux.
 	dw100
 	imx-uapi
 	mali-c55
+	mali-c720
 	max2175
 	npcm-video
 	omap3isp-uapi
diff --git a/Documentation/userspace-api/media/drivers/mali-c720.rst b/Documentation/userspace-api/media/drivers/mali-c720.rst
new file mode 100644
index 0000000000000000000000000000000000000000..306112582cd62b5c7131d8e7d8bab7ecae9f2eee
--- /dev/null
+++ b/Documentation/userspace-api/media/drivers/mali-c720.rst
@@ -0,0 +1,41 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+.. _mali-c720-controls:
+
+Arm Mali-C720 ISP driver
+========================
+
+The Arm Mali-C720 ISP driver implements the following driver-specific control:
+
+``V4L2_CID_MALI_C720_STATS_CAPABILITIES (__u16 array)``
+    Lists the statistics block types supported by the ISP. Each element is a
+    value from :c:type:`mali_c720_stats_type`.
+
+The Mali-C720 ISP can be configured to include or exclude statistics blocks.
+This control allows the driver to communicate to userspace which statistics
+block types are supported by the driver and present in the hardware.
+
+Format enumeration
+------------------
+
+The available image formats depend on the output pipeline. For example, the
+``mali-c720 fr0-rgb`` capture device supports RGB formats, while the
+``mali-c720 fr0-yuv`` capture device supports YUV formats. Future hardware
+versions may also expose different supported formats. Applications must select
+an image format compatible with the media bus format configured on the connected
+subdevice's source pad. Applications should enumerate the formats supported by
+each video device using :ref:`VIDIOC_ENUM_FMT <VIDIOC_ENUM_FMT>`.
+
+Buffer alignment
+----------------
+
+Image capture buffers require DMA base addresses aligned to 32 bytes.
+Statistics capture buffers require DMA base addresses aligned to 16 bytes.
+
+Buffers allocated by the driver using MMAP satisfy these requirements
+automatically. Imported DMA-BUFs must provide suitable alignment.
+The driver rejects buffers whose DMA base addresses do not meet these
+requirements.
+
+Image strides must also be aligned to 32 bytes. Format negotiation adjusts
+``bytesperline`` accordingly, and applications must use the returned value.
diff --git a/Documentation/userspace-api/media/v4l/meta-formats.rst b/Documentation/userspace-api/media/v4l/meta-formats.rst
index b5455229837e707c24e134438d5e2fd12cb3bf37..6d4423155fd90a9557cd744e2fc010d3e283be0c 100644
--- a/Documentation/userspace-api/media/v4l/meta-formats.rst
+++ b/Documentation/userspace-api/media/v4l/meta-formats.rst
@@ -14,6 +14,7 @@ These formats are used for the :ref:`metadata` interface only.
     :maxdepth: 1
 
     metafmt-arm-mali-c55
+    metafmt-arm-mali-c720
     metafmt-c3-isp
     metafmt-d4xx
     metafmt-generic
diff --git a/Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst b/Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst
new file mode 100644
index 0000000000000000000000000000000000000000..1d19183cc07a81dfc95682c701a5bfc5f953a93a
--- /dev/null
+++ b/Documentation/userspace-api/media/v4l/metafmt-arm-mali-c720.rst
@@ -0,0 +1,40 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _v4l2-meta-fmt-mali-c720-stats:
+
+*******************************************************************************
+V4L2_META_FMT_MALI_C720_STATS ('C72S')
+*******************************************************************************
+
+For details on queueing statistics buffers and synchronizing them with
+image buffers using Media Requests, see :ref:`mali-c720-frame-scheduling`.
+
+3A Statistics
+=============
+
+The ISP collects statistics at different stages of frame processing. These
+may describe Bayer or processed image data, depending on the statistics
+block and its configuration. Userspace can obtain these statistics from the
+:ref:`mali-c720 3a stats <mali-c720-3a-stats>` metadata capture video node, using
+the :c:type:`v4l2_meta_format` interface.
+
+Userspace may consume these statistics in 3A algorithms, including
+auto-exposure, auto-white balance and autofocus, to compute adjustments to
+sensor and ISP settings.
+
+Statistics for the Mali-C720 use the :ref:`generic V4L2 ISP format <v4l2-isp>`.
+The buffer contains a :c:type:`v4l2_isp_buffer` header followed by statistics
+blocks in its ``data`` member. Each block embeds
+:c:type:`v4l2_isp_block_header` as its first member, with the ``type`` member
+set to a value from :c:type:`mali_c720_stats_type`. The available statistics
+depend on the hardware configuration. These can be queried via the statistics
+capability control
+:ref:`V4L2_CID_MALI_C720_STATS_CAPABILITIES <mali-c720-controls>`.
+
+For details of the statistics, see the statistics blocks defined in
+``mali-c720-config.h``.
+
+Arm Mali-C720 uAPI data types
+=============================
+
+.. kernel-doc:: include/uapi/linux/media/arm/mali-c720-config.h

-- 
2.55.0

