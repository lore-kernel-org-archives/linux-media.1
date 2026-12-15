Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345439;
	b=TtVHRwD+9JXkXE6ekZ99ylsxyiFD9z3qhR/B/DJTqpZgffMpOfb3tHfcNxx1aPvY0kaj
	 IMvZFUXdTIo1xTg8HMo+jexUtMJXRBy50a7fYukjnccTxlBIIXAGB4GhDrMsxlMe1TUOl
	 GwR7htNckAHCaZ4D9R/FmiEF2yikoIuGMKx3y/NfeJz5R2qfgUX9na2izfIJCANATiqPO
	 fUV1chuvX9CT1vaNb/YrVEaO1Th9Hsy3HIU0V9UFrWPdzCLcOMZ/1Wt0xocNbzJCSb2Fx
	 9ryFQbeiTAxgs3y6zyNeTPhcuQnMi/RFxg98TWiIWjL3qEKM2CbPPM8KucbZiOBV4Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345439;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ZohoMailClient;
	bh=gc3s7DyH+yRmzmcy1z1pNinIP1p98W8YG5mZ38vXJmc=;
	b=2tNzPA7dIoBQpRJTKOECyGbxunuqQ2p3tcovWE4Idu6Rddf16hOBULaots9n9tYSt6qH
	 JlDix49HSVW/a8kmdFEA2Od4anqvuU1udzsIRQ/QrYnhE9wdZJFn4Xej62o7hJtEzqeBc
	 mZmrM4niZrtfDnqH09KjknEYMZXZENuIntxGrY5oAfPjEnXeRqlvi90leWOqfbVlNUrOQ
	 Fs01dT0f7i2VoVrcfEhKgBJj0sb5NjAcI0JoLAUgD2eNuYWpvaJYS4KaP4kbEsC7W6st2
	 NbiXx+0HCm8lPHqr7i8iX4YOgW9HuzoANH3d/EgxkEOmwhojMt7xCYnkPbogMXuL7UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="g3Se/+4T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3699F606A683;
	Tue, 15 Dec 2026 14:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3699F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=g3Se/+4T
ARC-Seal: i=1; a=rsa-sha256; t=1797345407; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=j+Bmqth9xNR9XpBXLcyboknXWXpSU+zQ+9+JKeZ5Y8HG48kNnM9L1JMufRjdq01gYPPFLDVctZwZ6x5T3yUJ15dY8ojDp3BbT5gVOqeUVTpGAhkNZEPHx/jE/NxWmXEg2gTjr3VV+Fhx6jsmmqYiPTXn6fOQs5GoVk6TH+OKU6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797345407; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=gc3s7DyH+yRmzmcy1z1pNinIP1p98W8YG5mZ38vXJmc=; 
	b=HSca5epPO3gKQQkgX0wJI036iOrxhmpvbNQcdE60fp1aniNeDHI5/aBWAhgTqWHV3GXXpzUxdq8bZsWx+IXJmEhdkClDQk/dCbOf2ax/U2nfeK8Vm66GXnWiNGoHbC9ciXm8lE5OraTya3+wt4NCr+QoCOlWXpL/74/9vFZb4uQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=g3Se/+4T4ylkQ7vkFVmeHHE1IwDIfgvbKiDf+aITt8MJteIBPO6RQZdITKnabmhEi8vQ2KXyXucnpiqVPhegfHnitKnHVbmLCQMeUeZyTvGMJ3tmdXwO7jyfoRdDvZY8m8R+zceVN/XsbsAKnVr2VYbOwYgaFXJTgJDuX3ctLoc=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=gc3s7DyH+yRmzmcy1z1pNinIP1p98W8YG5mZ38vXJmc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797345403848619.6695153806319;
	Tue, 15 Dec 2026 06:36:43 -0800 (PST)
From: Michael Riesch <michael.riesch@collabora.com>
Date: Tue, 15 Dec 2026 15:36:31 +0100
Subject: [PATCH] media: rockchip: rkcif: fix yuv422 packed capture support
 for rk3588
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
Message-Id: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
X-B4-Tracking: v=1; b=H4sIAG9QIWsC/yXMQQ5AMBBA0avIrDXRSVm4ilhQMwwJ0tIQcXfF8
 i3+v8CTE/JQJhc4CuJlmSN0moAdmrknJV00YIaFRp0rN1lhde7BICq2GbPhzrR5AzFZHbEc366
 qf/u9Hclu7wPu+wEfQo7AcAAAAA==
X-Change-ID: 20261215-rkcif-yuv422-fc0ff4fd4b5a
To: Gerald Loacker <gerald.loacker@wolfvision.net>, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>, 
 Mehdi Djait <mehdi.djait@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Collabora Kernel Team <kernel@collabora.com>, 
 linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@kernel.org, Michael Riesch <michael.riesch@collabora.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345398; l=4465;
 i=michael.riesch@collabora.com; s=20260428; h=from:subject:message-id;
 bh=ZeJY8ENeXAP8mZ8IiBTlY1GrU6LFon5SvsruOK/CcHg=;
 b=86qOABdjqcLHdwClsFn7CC0Knrky9VFnHXOUCIQW8PBW+ZgYPpPR9t2ESRx6WOrQgs7L9F4nN
 y6JZi2CKrDKB/LUfjBWTEtpQ5Cv4UA3XSBw3AUAP4MqRQhjm1dqdHB5
X-Developer-Key: i=michael.riesch@collabora.com; a=ed25519;
 pk=tAbmpPTE1MELYweXqqDU40fa18uCO6s32GJL/RzyW2Y=
X-ZohoMailClient: External

From: Gerald Loacker <gerald.loacker@wolfvision.net>

All the YUV422 packed formats (YUYV/UYVY/YVYU/VYUY) are incorrectly mapped
to RKCIF_MIPI_TYPE_RAW8, resulting in corrupted data.

Introduce a YUV422 packet type and an enum that represents the order of the
components, and fix the definition of the MIPI capture formats. The YUV
input order is known to be UYVY as per MIPI CSI-2 standard (data type
0x1E). Then, implement the correct CTRL0 register content generation for
the RK3588.

Fixes: 2175323fdf82 ("media: rockchip: rkcif: add support for rk3588 vicap mipi capture")
Cc: stable@kernel.org
Signed-off-by: Gerald Loacker <gerald.loacker@wolfvision.net>
[cleaned up for submission]
Signed-off-by: Michael Riesch <michael.riesch@collabora.com>
---
Tested on a custom RK3588 board with a Lontium LT6911GXD DP-to-CSI2 bridge
as companion chip.
---
 .../platform/rockchip/rkcif/rkcif-capture-mipi.c     | 20 ++++++++++++++++----
 drivers/media/platform/rockchip/rkcif/rkcif-common.h |  9 +++++++++
 2 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e172366f258..e7ca56bc99b1 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -40,6 +40,8 @@
 
 #define RK3588_MIPI_CTRL0_DMA_EN      BIT(28)
 #define RK3588_MIPI_CTRL0_HIGH_ALIGN  BIT(27)
+#define RK3588_MIPI_CTRL0_YUV_OUT(o)  ((o) << 18)
+#define RK3588_MIPI_CTRL0_YUV_IN(o)   ((o) << 16)
 #define RK3588_MIPI_CTRL0_WRDDR(type) ((type) << 5)
 #define RK3588_MIPI_CTRL0_CROP_EN     BIT(4)
 #define RK3588_MIPI_CTRL0_PARSE(type) ((type) << 1)
@@ -62,7 +64,8 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 		.cplanes = 1,
 		.mipi = {
 			.dt = MIPI_CSI2_DT_YUV422_8B,
-			.type = RKCIF_MIPI_TYPE_RAW8,
+			.type = RKCIF_MIPI_TYPE_YUV422_PACKET,
+			.yuv_order = RKCIF_YUV_ORDER_YUYV,
 		},
 	},
 	{
@@ -72,7 +75,8 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 		.cplanes = 1,
 		.mipi = {
 			.dt = MIPI_CSI2_DT_YUV422_8B,
-			.type = RKCIF_MIPI_TYPE_RAW8,
+			.type = RKCIF_MIPI_TYPE_YUV422_PACKET,
+			.yuv_order = RKCIF_YUV_ORDER_UYVY,
 		},
 	},
 	{
@@ -82,7 +86,8 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 		.cplanes = 1,
 		.mipi = {
 			.dt = MIPI_CSI2_DT_YUV422_8B,
-			.type = RKCIF_MIPI_TYPE_RAW8,
+			.type = RKCIF_MIPI_TYPE_YUV422_PACKET,
+			.yuv_order = RKCIF_YUV_ORDER_YVYU,
 		},
 	},
 	{
@@ -92,7 +97,8 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 		.cplanes = 1,
 		.mipi = {
 			.dt = MIPI_CSI2_DT_YUV422_8B,
-			.type = RKCIF_MIPI_TYPE_RAW8,
+			.type = RKCIF_MIPI_TYPE_YUV422_PACKET,
+			.yuv_order = RKCIF_YUV_ORDER_VYUY,
 		},
 	},
 	{
@@ -691,6 +697,12 @@ rkcif_rk3588_mipi_ctrl0(struct rkcif_stream *stream,
 	case RKCIF_MIPI_TYPE_YUV400:
 		ctrl0 |= RK3588_MIPI_CTRL0_WRDDR(0x3);
 		break;
+	case RKCIF_MIPI_TYPE_YUV422_PACKET:
+		ctrl0 |= RK3588_MIPI_CTRL0_PARSE(0x4);
+		ctrl0 |= RK3588_MIPI_CTRL0_WRDDR(0x2);
+		ctrl0 |= RK3588_MIPI_CTRL0_YUV_IN(RKCIF_YUV_ORDER_UYVY);
+		ctrl0 |= RK3588_MIPI_CTRL0_YUV_OUT(active_out_fmt->mipi.yuv_order);
+		break;
 	default:
 		break;
 	}
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index 08a213438d34..a5156f77f3a9 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -80,10 +80,18 @@ enum rkcif_mipi_format_type {
 	RKCIF_MIPI_TYPE_RAW12,
 	RKCIF_MIPI_TYPE_RGB888,
 	RKCIF_MIPI_TYPE_YUV422SP,
+	RKCIF_MIPI_TYPE_YUV422_PACKET,
 	RKCIF_MIPI_TYPE_YUV420SP,
 	RKCIF_MIPI_TYPE_YUV400,
 };
 
+enum rkcif_yuv_order {
+	RKCIF_YUV_ORDER_UYVY = 0,
+	RKCIF_YUV_ORDER_VYUY = 1,
+	RKCIF_YUV_ORDER_YUYV = 2,
+	RKCIF_YUV_ORDER_YVYU = 3,
+};
+
 struct rkcif_buffer {
 	struct vb2_v4l2_buffer vb;
 	struct list_head queue;
@@ -126,6 +134,7 @@ struct rkcif_output_fmt {
 			u8 dt;
 			bool compact;
 			enum rkcif_mipi_format_type type;
+			enum rkcif_yuv_order yuv_order;
 		} mipi;
 	};
 };

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
base-tree: https://gitlab.freedesktop.org/linux-media/media-committers.git next
change-id: 20261215-rkcif-yuv422-fc0ff4fd4b5a

Best regards,
--  
Michael Riesch <michael.riesch@collabora.com>

