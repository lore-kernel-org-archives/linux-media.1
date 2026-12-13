Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181872;
	b=uftfMjTEu8sWbG9lm+a4o9FvoaFkeXFg3CMc9GntI4RR+0Sx6NmUSVtm+pWYDRx0YI5a
	 zimagkup7hdjRnQvefipaGevR0m5OmVfBbNog1Ywy4bJ+YdrkzRWw5s0Tit+W5bDuVjnq
	 TveDJcGn9CbmgOCIVoHKgyfNFkeDUIOsHEPK+sJIXTr7YOOSwxIB2+0owGssYAVYcaOvQ
	 XPIvS78I9BaUmlbR++MjVwBLgH8cfWkchWuM42kZEAWZ6NwMRkOE0u2I+dJCCafWGNHDA
	 7MOarqKfoyx4f/2n6kiD7S/zc77C/r/2Yghcldq06OCmVAF0EjAb90G44sJNrtiFEyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181872;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=17gYcUe7sRETeFdQgG71AVaD8eV21lV8XzcVKR74z7E=;
	b=2C7S0V/AjcPBTZWJZlE8ZnJMkL3Dqq/tagQWgbq6xSz8bJxFEdb0FvBmnVPKcAqzNoK6
	 q78evt5bSqmiZKNtU/xO0efsizAOC1mtfWgOJ/eD5uxi689mZlz5gbKbZ9X96S/R+Oo48
	 ingkXYsTv2fz/C1qHfMRKYk3XvUDzchVcegyN+nxQ017HR1Y91TWh3JpjHC8hxrYBs2Vv
	 HaQs4had3GmTRvAAiBajXiV9+aSuPifQ+PIuEZHGh5+f/Oz3usfPr3/7400W6Ar5CpW8x
	 bTgxGlcoJ6y96wpb4g4jEHo4AEM/GbK35MkOERh0Du3tycYq6IlgLq/XBSctux02MrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdEz1Anr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011C2606A31D;
	Sun, 13 Dec 2026 17:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdEz1Anr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E363F1F00936;
	Sun, 13 Dec 2026 17:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181871;
	bh=17gYcUe7sRETeFdQgG71AVaD8eV21lV8XzcVKR74z7E=;
	h=From:Date:Subject:To:Cc;
	b=PdEz1Anrs3ibIApZyCr8U4awXyShyx+iwENkFiq4Ebg4Kkh2bt1NePVjpDQyUdNvy
	 tC0i2pN317G+leeNHAnkTIApFD6kQgbDNSWOBGtCYFEQyrvUi6fryv1uCwLEh0R1ls
	 WynsAa+S6ZhyJ0XrtN9JVNlNKKWb+7etCWewGg0RGytYKNxah9hcCf+EL4SnlpbNFV
	 gJGMLvlaOGKhsfWrfZ1iwDtWRIMqo4MhQlx8PQo2Z9aSDr5kYUjmp8QeRbsx49HlJQ
	 iRNN/L+EYU3GPc2yiU8DU/45c2D4FZOaIhaB4P6ylg9qo55HM7fxluLAt3hBfCXg6B
	 LoJUi65x+vy1g==
From: bod@kernel.org
Date: Sun, 13 Dec 2026 17:11:04 +0000
Subject: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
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
Message-Id: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNzQ6CMBCEX4Xs2TW0BBFPvofh0J8FVk1rWiAa0
 ne34NnjN5n5ZoVIgSnCpVgh0MKRvcsgDwWYUbmBkG1mkKU8CSkqNN5NPKCee+z5jcaQLUtR1bp
 pIY9egXK8C2/dj+Os72SmzbI1Ro6TD5/9cRFb7698ESiQ2nPbKCVrrez1QcHR8+jDAF1K6QtmW
 kNXvwAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5607; i=bod@kernel.org;
 h=from:subject:message-id; bh=vrzfGbAzoLlGFL9n1WeDC4hWHuzwZafs4Gudvs0HI1Q=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrHtGphwnJgWnoTP+Wp/uI1CHVCrh0N2FxY2thY
 juP3inXV/6JAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCax7RqQAKCRAicTuzoY3I
 OsAID/9g5VbhkLRd57zHSisrLK3ifk1Yv24BIHVrf+JE3mkLoBDt0B37JFP4HxQUifLOQLdrGIj
 R1LobO6BsuUKWU0xpkVGM+79y/6RUG6zVlw074TFi+pIfqzx2v26wq3xILWb90L10alAxJF9em7
 UJ19CZP5auixLSyf18RyCAUqJoUe0cHxKFNzLHpyUO1EkmhYMTx0WVMnaM0+XPPZE2ge3Zpsqkz
 O50iD2uS911F/QgeHaQ28ydRkHweXlqfDee7w/zHzqeHA8fOch+BvPh/WgOBwxaYad+xpO87VyV
 OwsyGtDEedXU0u10RUYGtmJQ7rQrO3IC+5TLLHbVLsxTNLDtM8EnzdwweZ2Co+zWXZ0jirryJbL
 xvd1+892YyKHMpaiTtLPNPvPdrIROIs63SmwYsLsjFwNSaL+yr9GaMujXXk1TYan+GAc4OoeyTV
 qAuJQ6ZvdzfEF4NiEzEBQzCPLIXvasFGojUTxQfFqXu1mdRgci91A0oehz+pOvrgIKe2V1Qkufm
 g63LgJKJy+mdcGd90yFicKbtAxwJWJ0V+chXPAWztEEY/xIqG9TUrwHS/owKvB/fTWd1rUzmyBZ
 q6uXpFmhQPcoU4yqU1gy8Ttn1/avCOHcJWbDyhh/8ak3BXM8ZiIgPR2m5+F36UGXcLb4D17SJbJ
 DYHJbgDXgNWXUiA==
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
 drivers/media/platform/qcom/camss/camss.c       |  1 +
 drivers/media/platform/qcom/camss/camss.h       |  1 +
 4 files changed, 21 insertions(+), 3 deletions(-)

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
index ddf85e1b8ceac..3c47136da246e 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev)
 
 	atomic_set(&camss->ref_count, 0);
 	camss->dev = dev;
+	camss->has_iommu = of_property_present(dev->of_node, "iommus");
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

