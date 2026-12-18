Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575297;
	b=Xrc5HujkpN7aXSjmZWYuHHUKW6MQ48qNkqondzrpMQbmP0c0j4YLphCdTWM9OCToQiAb
	 YfFZqufFzKqUtxc1dnGhknRMfY+P5WogA2eIBGyt8KLWKrUFX/NcZu2wuN4VqJlc/A0E0
	 lOU1CExTB/lFuvialzv+chqPaxHjG/H0oZm9qDGBbzB87eA0k4z353AB9Y3E0ijxnuW0R
	 iDK3tTujOi0IY5dXrfByUBm/w6tiLo5h7c6t5TZOAfmaIoulBIWOQJuow8jaXQukxIpqY
	 sjeC7RcjqbjomCXMnVgb6UCfnn+7wd7ztLLEFFFizB/nWK5xcP7b/eklr/49j0/J18w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575297;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aAktBSYdsZ//gntg2vnoR62KPdj9sRNw4xIhjtp2DkE=;
	b=5FmvNjpwDbhSBFlvbVEdaYs8q0Bs8PFkWiOyEFbRaii2s3mF+nSxNzdbAqy7ONb7dRRd
	 ypBaAc2Xd9kBRu91LoCV32+w50+xPrMMz3ErenXO5aA8kjuknLO/NqGw25W8/w4IrM4pk
	 QjSfHv4tKI6C1uWwtbw9xHikkDrTe1pqneAkrp3An4NtECdm5b80L1CDXajLvVhgaGLxQ
	 6M+SESypL9zhIpuSk/MYfs7D7WSrfrJf9/bkGxiTqdp1WHY+8ovpjpJwbY6c7IxyeEttB
	 KocDkArdjb9pUg5V4P5xuUPqiEQKOdB/lXfpx8mtnBCcxKTPVDpWdsIaKcNoAjouPcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ApG+ninL;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB41606A331;
	Fri, 18 Dec 2026 06:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB41606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ApG+ninL
Received: from mail.ideasonboard.com (unknown [IPv6:2401:4900:1c31:3f3e:cf6e:7423:f24d:a1ef])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E79627E1;
	Fri, 18 Dec 2026 07:25:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797575122;
	bh=edutS4HdCH+IR0F20Z0VcD7TcmVOHbS588Rfnbl/pqc=;
	h=From:Subject:Date:To:Cc:From;
	b=ApG+ninLbpsh2TMjwFt4mwwsbsF/fT3SkqCUZnLwhdKMgN2TKHaiGB/WSaUCcTYjI
	 4RDmcOdpFYDPAbm+Apft7BTgcLYjXpy8u1pJ5rTx5YGJI8krns+mofjI2cFRx7wW0Z
	 zRAbVJDMErEfx5m7zdnjxpoUtaggcCcAPuOfsD1A=
From: Jai Luthra <jai.luthra@ideasonboard.com>
Subject: [PATCH v8 0/5] media: Add support for Broadcom/RPi BCM2835 ISP
Date: Fri, 18 Dec 2026 11:56:21 +0530
Message-Id: <20261218-b4-vchiq-isp-v8-0-0d3c6d1cefc5@ideasonboard.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XQy26DQAwF0F9BrDuR7XnCKv9RdTEvmlkQEiZFr
 aL8ewcilQiV5bXk4yvf6xzHFHPdVvd6jFPKaTiXYN6q2p/s+TOyFEquCUhCQ5w5wSZ/SleW8oX
 paDyRJ6PA12XlMsYufS/c+8czj/H6VdTbc7iibTWTCByeJMs9871lndKkPW98INlOcladzZH5o
 e/Tra0mfRBs9FjP/inl2zD+LO0nXA4UVQHipuiEDFi04DiA6zpvjilEm4ezG+wYDgVfvIlWgxA
 2BhVDCOCNECipizsGXw2NemPwYnTOEJcRpVd7PcRqNKg2hpgNpcrrAbXTYseQr8a2hywGBWM02
 BDIw46h/gxEpI2hiqERnTBcG670jqFfDbMxdDGc8QYDNty67h/j8Xj8Am4bxU+nAgAA
X-Change-ID: 20250923-b4-vchiq-isp-7e8c22c2860c
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans Verkuil <hans@jjverkuil.nl>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Paul Elder <paul.elder@ideasonboard.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=10441;
 i=jai.luthra@ideasonboard.com; h=from:subject:message-id;
 bh=edutS4HdCH+IR0F20Z0VcD7TcmVOHbS588Rfnbl/pqc=;
 b=owEBbQKS/ZANAwAKAUPekfkkmnFFAcsmYgBrJNJrVfPeGeikPl1reLrmRQ6qDYY5WDGh+kTzM
 Glbp6Tq7iSJAjMEAAEKAB0WIQRN4NgY5dV16NRar8VD3pH5JJpxRQUCayTSawAKCRBD3pH5JJpx
 RS15D/95zVk8qAyuWv5B14tSanHj0CSLkTgllklINQJ2qNeRKZWlE+02oQJQ5K1LZ0YlQXDQeaq
 08hsOJs3xIRoHPc2x/IT192sJbkb5eJcBMp4q8Kmk3x4pYfiP3QxDx3oYDmuTgTxcXdvRfHQgya
 85V3Svqhhl38/u13Jo9w1/5gvUSscOn2lewsvy9BmtblL9GwReZZ9Gqy/j05ib35u1dZf2BFS0M
 EruPccGlqpROX9H0Y3bk9FVyZ9fDrkQbkoavxZWDlf3ata6rKJ3gcEHItSiT+7dfOQSCu9Cmvz9
 9PI35Sf5O8pE27lk2WY9rmr6Tw4W1FJJBHRtPrpjthW0fvVhB6a2XJ0laHqdMb13169juv3zrh5
 EKWBUdHGCkkG4ri5zmSqVOXo7ZEoDsblvue9T9/DOHQq+JpqOKuXgwCvtGVNnVqSMFWlQIpsJFy
 dEIMk22bMkR2FvLSQrBtV+XLj5sTnVktOqc2yoxJdQ7ikSyYGESU/3Z3BX6iZNve4sqraCBXXrZ
 7mdRtxnnjZYZbvfUsp5QIq2umn2l6dksEJwUsWl4MFcSX1UYdIPiXuSVMmAauy1ZMswLpj8wZqa
 6m82Hhb1PXNsgTzLfjNZaAU5qSehZ8bmKgxiwkREpESLYxO5alq57zSTWStvbIdgaCGPhlIqvUQ
 +zzRGvKXkKj4UbA==
X-Developer-Key: i=jai.luthra@ideasonboard.com; a=openpgp;
 fpr=4DE0D818E5D575E8D45AAFC543DE91F9249A7145

This series adds support for Broadcom/Raspberry Pi BCM2835 ISP present
on Raspberry Pi 4 and earlier. The underlying hardware for the ISP is
accessed through the VideoCore VPU, via the VCHIQ/MMAL interface that
was recently destaged under platform/raspberrypi.

This series depends on the VCSM CMA driver for shared memory support
(for lens shading buffers) which is picked in the linux-next tree.

This series along with dependencies is available here:
https://github.com/jailuthra/linux/tree/b4/rpi-isp

Libcamera support is under review, available here for testing:
https://github.com/jailuthra/libcamera/tree/pi4-upstream

This series depends on the latest raspberry pi firmware present at:
https://github.com/raspberrypi/rpi-firmware

---
Thanks,
    Jai

To: Florian Fainelli <florian.fainelli@broadcom.com>
To: Tomasz Figa <tfiga@chromium.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
To: Sakari Ailus <sakari.ailus@iki.fi>
Cc: Hans Verkuil <hans@jjverkuil.nl>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>
Cc: Naushir Patuck <naush@raspberrypi.com>
Cc: Stefan Wahren <wahrenst@gmx.net>
Cc: Paul Elder <paul.elder@ideasonboard.com>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org
Cc: linux-rpi-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Jai Luthra <jai.luthra@ideasonboard.com>
---
Changes in v8:
- (Laurent/Jacopo) Use BCM2835_ISP_ prefix for uAPI symbols
- (Jacopo) Various comments
  - Rename video nodes to match data flow (output -> input, capture ->
    output), wrapped node->id inside node->name
  - Remove enum bcm2835_isp_param_buffer_version and update the uAPI
    docs example to V4L2_ISP_PARAMS_VERSION_V1
  - Prefix internal functions and macros with bcm2835_isp_ /
    BCM2835_ISP_ as well
  - Fix implicit padding reported by pahole in uAPI param structs
  - Document that .enabled must be set for each block where it is
    present as firmware reads it
  - Convert to_bcm2835_isp_params_buf() to an inline function using
    container_of_const()
  - Use goto for bcm2835_isp_params_register() error paths
  - Remove redundant helpers and state
  - Inline functions instead of macros where feasible
  - Fix the num_streaming race by using atomic_dec_and_test().
  - Simplify control flow with early returns
  - Minor formatting and comment cleanups
- Link to v7: https://lore.kernel.org/r/20261118-b4-vchiq-isp-v7-0-b8c81d193abf@ideasonboard.com

Changes in v7:
- (Jacopo) Move the uAPI header under include/linux/media/broadcom
- (Sakari) s/v4l2_isp_params_buffer/v4l2_isp_buffer and
  s/V4L2_COLORSPACE/BCM2835_ISP_COLORSPACE
- (Sakari) Fix unnecessary v4l2_dbgs, and other log level issues
- (Sakari) Improve documentation for stats buffer, reorganize it a bit
- (Sakari) Add static asserts for params and stats buffer size to avoid
  unintended changes to uAPI
- (Sakari) Initialize loop variables inline when possible
- Link to v6: https://lore.kernel.org/r/20261112-b4-vchiq-isp-v6-0-711b48378367@ideasonboard.com

Changes in v6:
- Rebase on v7.4-rc1
- Move vchiq/mmal patches to the vc-sm-cma series, as it goes through a
  separate tree
- Update usage of vc_sm_cma_int_handle() which is now renamed to
  vc_sm_cma_get_vc_handle()
- Link to v5: https://lore.kernel.org/r/20260917-b4-vchiq-isp-v5-0-2d8870add2c0@ideasonboard.com

Changes in v5:
- Add missing note in cover letter about dependency on latest firmware
- Update documentation of return type of vb2_core_expbuf_dmabuf() to only
  ERR_PTR and not NULL
- Fix warnings reported by media-ci (coccinelle, smatch etc.)
  - Use struct_group() around the fields we want to memcpy from UAPI param
    struct to the anonymous structs inside mmal_parameter_isp_parameters
  - Don't use complicated pointer arithmetic and instead write
    mmal_param->_mmal_substruct.update = 1 explicitly
  - Only check for IS_ERR and not IS_ERR_OR_NULL for output of
    vb2_core_expbuf_dmabuf()
  - Check node->id against array bounds
- Link to v4: https://lore.kernel.org/r/20260916-b4-vchiq-isp-v4-0-f668c2017b74@ideasonboard.com

Changes in v4:
- Rebase on v7.3-rc1
- Set ISP_NUM_INSTANCES to 1 until we have proper support for
  multiplexing ISP instances (Laurent)
- Add a new struct mmal_parameter_isp_parameters {} in mmal-parameters.h
  to send combined updates the firmware (Dave)
- Rework bcm2835-isp-params.c to use the above and save expensive
  messages over IPC boundary (Dave)
- Test if the firmware supports the single struct, and fail with an
  error message asking the user to update their firmware if not (Dave)
- Check for retval of isp_set_param() and print error messages if it
  fails
- Various cleanups and suggestions (Paul)
- Add "media: videobuf2-core: Move type check out of vb2_core_expbuf()"
  on Laurent's suggestion
- Drop comment about FourCC values being copied from V4L2
- Drop old paragraph in Kconfig that got copied from previous revision
- Link to v3: https://lore.kernel.org/r/20260717-b4-vchiq-isp-v3-0-fb8235e15c68@ideasonboard.com

Changes in v3:
- Rebase on v7.2-rc1
- Split PATCH 1 to add missing incles before moving the headers
- Update commit messages with Laurent's suggestions
- Drop redundant buffer list and locks for params as we send them
  immediately to the firmware in .buf_queue
- Drop the now empty .stop_streaming() for params node
- Minor cleanups
- Link to v2: https://lore.kernel.org/r/20260210-b4-vchiq-isp-v2-0-4403944152fe@ideasonboard.com

Changes in v2:
- Replace custom V4L2 controls (V4L2_CID_USER_BCM2835_ISP_*) with the
  V4L2 extensible parameters framework via a dedicated metadata output
  node (bcm2835-isp-params). Split params handling into new file
  bcm2835-isp-params.c.
- Add AWB gains and digital gain as extensible parameter block types
  instead of standard V4L2 integer controls.
- Use MEDIA_ENT_F_PROC_VIDEO_ISP instead of MEDIA_ENT_F_PROC_VIDEO_SCALER
  for the media entity function.
- Rework media controller registration: let video device nodes handle
  their own entity registration, removing the manual entity/interface
  creation in media_controller_register_node().
- Propagate colorspace, ycbcr_enc, xfer_func, and quantization properly
  through g_fmt/s_fmt.
- Fold the stats/params FourCC additions (previously a separate commit)
  into this patch.
- Drop the custom CID base commit (no longer needed).
- Update documentation.
- Link to v1: https://lore.kernel.org/r/20260113-b4-vchiq-isp-v1-0-ea0b300bffc8@ideasonboard.com

---
Dave Stevenson (1):
      media: videobuf2: Allow exporting of a struct dmabuf

Jai Luthra (2):
      media: videobuf2-core: Move type check out of vb2_core_expbuf()
      media: platform: broadcom: Move unicam driver to subdir

Naushir Patuck (2):
      media: platform: broadcom: Add bcm2835-isp driver
      platform/raspberrypi: vchiq: Load bcm2835_isp driver from vchiq

 Documentation/admin-guide/media/bcm2835-isp.dot    |   14 +
 Documentation/admin-guide/media/bcm2835-isp.rst    |   80 ++
 Documentation/admin-guide/media/v4l-drivers.rst    |    1 +
 .../userspace-api/media/v4l/meta-formats.rst       |    1 +
 .../media/v4l/metafmt-bcm2835-isp.rst              |  114 ++
 MAINTAINERS                                        |   11 +-
 drivers/media/common/videobuf2/videobuf2-core.c    |   50 +-
 drivers/media/common/videobuf2/videobuf2-v4l2.c    |    8 +-
 drivers/media/dvb-core/dvb_vb2.c                   |    3 +-
 drivers/media/platform/broadcom/Kconfig            |   18 +-
 drivers/media/platform/broadcom/Makefile           |    3 +-
 .../media/platform/broadcom/bcm2835-isp/Kconfig    |   15 +
 .../media/platform/broadcom/bcm2835-isp/Makefile   |    4 +
 .../broadcom/bcm2835-isp/bcm2835-isp-common.h      |   49 +
 .../broadcom/bcm2835-isp/bcm2835-isp-fmts.h        |  558 ++++++++
 .../broadcom/bcm2835-isp/bcm2835-isp-params.c      |  518 +++++++
 .../broadcom/bcm2835-isp/bcm2835-v4l2-isp.c        | 1448 ++++++++++++++++++++
 .../media/platform/broadcom/bcm2835-unicam/Kconfig |   18 +
 .../platform/broadcom/bcm2835-unicam/Makefile      |    3 +
 .../{ => bcm2835-unicam}/bcm2835-unicam-regs.h     |    0
 .../broadcom/{ => bcm2835-unicam}/bcm2835-unicam.c |    0
 drivers/media/v4l2-core/v4l2-ioctl.c               |    2 +
 .../raspberrypi/vchiq-interface/vchiq_arm.c        |    2 +
 include/linux/raspberrypi/mmal-parameters.h        |  162 ++-
 include/linux/raspberrypi/vchiq_arm.h              |    1 +
 include/media/videobuf2-core.h                     |   21 +-
 include/uapi/linux/media/broadcom/bcm2835-isp.h    |  526 +++++++
 include/uapi/linux/videodev2.h                     |    2 +
 28 files changed, 3575 insertions(+), 57 deletions(-)
---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20250923-b4-vchiq-isp-7e8c22c2860c
prerequisite-change-id: 20251030-b4-vc-sm-cma-f6727c39cd25:v5
prerequisite-patch-id: 4fc8cb49edcbe9c8e699b4ab9f6863ac040a070b
prerequisite-patch-id: 0a5fdf8fe23298fac2c6d188e1686dd292901efc
prerequisite-patch-id: d6d9ee5b60f97112dcf1aea01212c724d9151505
prerequisite-patch-id: 3855700b608f20e2a6857a9702838d1e54fc31cb
prerequisite-patch-id: e2b1e84a1e94e7095b964da693129d36dda78bb0
prerequisite-patch-id: 08c61bad2960da29ae7178034560ebab46dc3497
prerequisite-patch-id: 07e50207cc947f44e1d626b31d0ace7e12a8f3a1
prerequisite-patch-id: 3d82a2605799686668729fdc2677c3f6b7c2aa0d
prerequisite-patch-id: b2a6012a5d54ed1ebad4034daa7bc9ca10ab67d4
prerequisite-patch-id: 7038462996eaf42f0bf47e5eda1cf264abfd8953
prerequisite-patch-id: 1898d91213e9bd75be3109180527fb0caf6d7174
prerequisite-patch-id: d0cfc49c673c8c4a4c13d44a547104c24f57cb49
prerequisite-patch-id: 99e2132187c5db1d65d48200255170835a2a302c
prerequisite-patch-id: d1edc04e1689cb05f13e61f1370305d4f959cb5b
prerequisite-patch-id: 1f6521b641f29e85385cd442f347a7745e830a83
prerequisite-patch-id: f366e5894549a0e9142e8eb202e829834f617679
prerequisite-patch-id: a7586b3cffb7e1300ff1bd9ce93f636a2d9b48b2

Best regards,
-- 
Jai Luthra <jai.luthra@ideasonboard.com>

