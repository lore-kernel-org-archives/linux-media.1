Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268283;
	b=RRgBil0T0aODdG1a/cXifEa5bvkSLPw5OHne6FVo02J7YBsltGSF9nHC6iiBz9itmgCN
	 Gt9SKyKaZ5ohCM/dJxVaoPFXm587TzQecq9kFC2c/hJNKRMhDeDYP7+RCc5lLCW0vA4TK
	 3UhHtpZVdd2Z2qyAuJAmU2/AImXn5zGM3/QQ/R9xrQr7fxQOln7Qxmit5gxhMVE8Ljj36
	 QsJjvEQn0iOaLGsqPITCWW6cUrBeyR7imBrC42J3MfNBlcZzTQ2ZBfhKXXTyhx0Zcpn9m
	 tZA+LoLJOWWj6nQiNhTmm73maIQz6bmQca2jAQBCFPUZ87GMQTYab8qpynpKQkn9/qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268283;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HD3JUYhrKsmL1EtCidktSf1jDjlcVYlk+IyFEQsdSLk=;
	b=hqxGWg5y4NDcgbL4rUy3rbAYKnW6FuG/Jldj2XHG7+2oKksxu6TRUmZH6pJ5Wb3jcZCF
	 ZR1wGbrYDu/uJ9ur1vtYZPaBZS+eABid8uPpoPf1tmQBGB4Exq8zD+79ChAxNVEo8D0ok
	 HpWHSlQmme8xZmmYZJOAabrzOI90MupsHw+XEfy4wwY8EOQ01XRmkKRTinzLO7ZTzun2M
	 zuzR9thVkEWfM2xJDgfjWcqEe7M2grrU4o5+Pi6oGK0CxzPfmnYcL0q5WkAwNaVPEnuBd
	 utJ1fAsMfBHj1Hhv8RZDERbDhhSODnSmHwmJwKgHOdRUGbYE8Qc82QkJUej61ai2e/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDKS1iy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226EE606A31D;
	Mon, 14 Dec 2026 17:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDKS1iy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF2B41F01564;
	Mon, 14 Dec 2026 17:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268282;
	bh=HD3JUYhrKsmL1EtCidktSf1jDjlcVYlk+IyFEQsdSLk=;
	h=From:Date:Subject:To:Cc;
	b=eDKS1iy23wAY03cWS8wGHffszmwtRQrFBfPbn3uaqJn6GupS7PPuBNh2pCayOy0Wl
	 RaHFXdTxrp0YkzMwtY+LoRa5nqyq8bX8IkQlSJndx9N9zhQhJgCKwTIqTkgHXW24A1
	 Hr4KWwmO00jSzUw6aFFa5xYi0VjBDMD+9zI8pQV0k3CCJ2S45GcmkO7qpSBhy0Py4e
	 MD5ZDfh7UtxARlpvpGtvi5j+DRa2YyrS2XKJBUUkPofv+qm+bThShbnqeG5Rs3mj2z
	 Lhod7ckPgDFWNhT4GHg53uXctb6+jitZ/svJb5zAoIc7OFs9eGjkdxG0A0qmnY1wXh
	 LNahAjRsDL/dA==
From: bod@kernel.org
Date: Mon, 14 Dec 2026 17:11:06 +0000
Subject: [PATCH v3] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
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
Message-Id: <20261214-contig-buf-fix-v3-1-3a6a297ca6ca@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ7CIBBFr9KwFtOBtIgr72FcAJ22qAEDLdE0v
 btQVy50+Sb/vVlIxGAxkmO1kIDJRutdBr6riBmVG5DaLjNhNWuBAafGu8kOVM897e2TGoNdXQN
 vtJAkS4+A+bwFz5cPx1lf0UylUhajjZMPr+1jgrL7GU9AgaI8SKEUa7TqTjcMDu97HwZS6on99
 1n2Tc8kVwIEtvjlr+v6Bsfud7L/AAAA
X-Change-ID: 20261213-contig-buf-fix-cced00135b79
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Bryan O'Donoghue <bod@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6326; i=bod@kernel.org;
 h=from:subject:message-id; bh=NVafH5Byfg01pGG8t7A2aKCUoHXev27ITpG6WSmHCyg=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrICMxqXrzcVcB9viurpCwbe65iu236pd5irjcE
 ogOQLWL7xSJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCayAjMQAKCRAicTuzoY3I
 OnrPEACmirke2GaXh4nyHjY2/qeV2jwVCsl31nbBH5/AYOZhl6rcy1LixOwsz3IHnbcE5QKNLsV
 efo6FOjwuUmGGW28xM1KaYnUWF3CH7vflBCr0BVRZEpcxpL5vsC6qsyehR/Nykdkz6QWvKTxXHr
 HyH9gJnGqR3ghzru31RlwXHERsFAcyhvbo40y/BP3IRJyb06ERq8yIMO2ujtRJyBp27XjsHNRb2
 Zj8rupQSfBX/dwhb2HcMxz3EaOUEBuNblWZO74Yrkl35fY3LmEn16TQpgX+NZuxhrqdefv8COOd
 hlVIDe0dXSqggS41mtl6rViY+TEN2t0Ud2KVw/9kNt16g5g1ssfi8QmUXRv5HzFOuOGubvE5ezU
 f97zcjV+KGpy3ysD3Kb4BRg/nz8d/bge5KRlsO7TJblVYlwgs72ZVfoq7rclp3RfuwCDosQG7yS
 CwnVI/TEok5C0dqUne1ZtUiTrCZmH21AGX/vrX8QSUp1NhQ1DoylbU6XkxvlJ2Z6bs1IcIZ44qo
 T1sDAcjmJA9SR0nadhLIliX4vOb+xQivcKed1TR04E+90lBwO7MbPoUZJdXRJhyTZPYS7BKCy1A
 Tp+KvhCnNL3dpuVQN0VvC0XhIBa7SQh1BRbpLm5xhMDZNsVZmM+/WYqnce8dapqTVKr7FnyXxw5
 2crDgtDomlDhiBg==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

A previous commit moved all of CAMSS buffers to use contiguous buffers.
This was done because on systems without IOMMU we need to guarantee that
addresses supplied to the upstream writing bus-master are physically
contiguous.

The problem is contiguous buffers derived from vb2_dma_contig will also be
uncached. This causes a massive performance collapse on some older
platforms which wasn't immediately apparent on newer systems.

Revert to the previous method where IOMMU is available. We want to retain
the fix for non-IOMMU systems as the over-run is definitely a bug, but for
systems with an IOMMU which is literally every system since aarch64 we want
to keep the existing cached buffers since the IOMMU handles physically
discontiguous buffers.

Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
Reported-by: David Heidelberg <david@ixit.cz>
Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz
Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Bryan O'Donoghue <bod@kernel.org>
---
Changes in v3:
- Takes Vijay's suggestion to use iommu_is_dma_domain() to determine IOMMU
  presence not the DT entry existing.
- Link to v2: https://patch.msgid.link/20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org

Changes in v2:
- Adds note in revert about relying on IOVA contig.
- Drops Cc: stable as the relevant patch is only in -next CI complains
- Next kernel cycle will add a check for sgt IOVA contig but this
  is not for this cycle.
- Further work down the line for cache_hints may allow for userspace to
  request IOVA contiguous cached buffers with the kernel automatically
  handling cache flushing but that is not for this nearterm fix.
- Link to v1: https://patch.msgid.link/20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org

To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 drivers/media/platform/qcom/camss/Kconfig       |  1 +
 drivers/media/platform/qcom/camss/camss-video.c | 21 ++++++++++++++++++---
 drivers/media/platform/qcom/camss/camss.c       |  3 +++
 drivers/media/platform/qcom/camss/camss.h       |  1 +
 4 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/platform/qcom/camss/Kconfig
index 0ba39ec7fac76..1a879c65ca70a 100644
--- a/drivers/media/platform/qcom/camss/Kconfig
+++ b/drivers/media/platform/qcom/camss/Kconfig
@@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
 	select MEDIA_CONTROLLER
 	select VIDEO_V4L2_SUBDEV_API
 	select VIDEOBUF2_DMA_CONTIG
+	select VIDEOBUF2_DMA_SG
 	select V4L2_FWNODE
 	select GENERIC_PHY_MIPI_DPHY
 	imply PHY_QCOM_MIPI_CSI2
diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 678d1cae8daec..a5bf4b21af3c4 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -14,6 +14,7 @@
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mc.h>
 #include <media/videobuf2-dma-contig.h>
+#include <media/videobuf2-dma-sg.h>
 
 #include "camss-video.h"
 #include "camss.h"
@@ -154,10 +155,21 @@ static int video_buf_init(struct vb2_buffer *vb)
 						   vb);
 	const struct v4l2_pix_format_mplane *format =
 						&video->active_fmt.fmt.pix_mp;
+	struct sg_table *sgt;
 	unsigned int i;
 
-	for (i = 0; i < format->num_planes; i++)
-		buffer->addr[i] = vb2_dma_contig_plane_dma_addr(vb, i);
+	for (i = 0; i < format->num_planes; i++) {
+		if (video->camss->has_iommu) {
+			/* Relies on mapping being IOVA contig */
+			sgt = vb2_dma_sg_plane_desc(vb, i);
+			if (!sgt)
+				return -EFAULT;
+
+			buffer->addr[i] = sg_dma_address(sgt->sgl);
+		} else {
+			buffer->addr[i] = vb2_dma_contig_plane_dma_addr(vb, i);
+		}
+	}
 
 	if (format->pixelformat == V4L2_PIX_FMT_NV12 ||
 			format->pixelformat == V4L2_PIX_FMT_NV21 ||
@@ -712,7 +724,10 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
 
 	q = &video->vb2_q;
 	q->drv_priv = video;
-	q->mem_ops = &vb2_dma_contig_memops;
+	if (video->camss->has_iommu)
+		q->mem_ops = &vb2_dma_sg_memops;
+	else
+		q->mem_ops = &vb2_dma_contig_memops;
 	q->ops = &msm_video_vb2_q_ops;
 	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index ddf85e1b8ceac..dca94808c4e01 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -8,6 +8,7 @@
  * Copyright (C) 2015-2018 Linaro Ltd.
  */
 #include <linux/clk.h>
+#include <linux/iommu.h>
 #include <linux/interconnect.h>
 #include <linux/media-bus-format.h>
 #include <linux/media.h>
@@ -6014,6 +6015,7 @@ static int camss_init_pm_clks(struct camss *camss)
  */
 static int camss_probe(struct platform_device *pdev)
 {
+	struct iommu_domain *domain = iommu_get_domain_for_dev(&pdev->dev);
 	struct device *dev = &pdev->dev;
 	struct camss *camss;
 	int ret;
@@ -6026,6 +6028,7 @@ static int camss_probe(struct platform_device *pdev)
 
 	atomic_set(&camss->ref_count, 0);
 	camss->dev = dev;
+	camss->has_iommu = domain && iommu_is_dma_domain(domain);
 	platform_set_drvdata(pdev, camss);
 
 	camss->csiphy = devm_kcalloc(dev, camss->res->csiphy_num,
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe9..bf823b2bbd8a8 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -145,6 +145,7 @@ struct camss {
 	const struct camss_resources *res;
 	bool legacy_phy;
 	struct pm_qos_request cpu_latency;
+	bool has_iommu;
 };
 
 struct camss_camera_interface {

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261213-contig-buf-fix-cced00135b79

Best regards,
--  
Bryan O'Donoghue <bod@kernel.org>

