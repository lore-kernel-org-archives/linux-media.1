Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630624;
	b=2sU+No70mi8SKO/n90qgTz08ZcC2oS0led+4J1dfAezVmQJ/tPF3W4Ree30yXobeUzdz
	 16B1jPjTuagZrQBdpTrfRRmPIeUCoUVwQOYv9a9lBmqyVHZURKXlz+Ji07q99X4MQEy1E
	 sMyDuLDLEhajldkPBW0uHQJAGcPbn461Jgl/8LyVHsurTcMARM9jtFH3G7X4cd+Pha90v
	 Yi1dQfserKQXCNfSv+VyzpUR8r1lWM27aOyUY4mBxBcLC6bm8JvpcKI5hTQAVm4bL0jVL
	 6FC/h2c7x+jv1P8YqDfMVm0AMCusNow7s8lOKo5Eejd1kLPxHMqKjI84Y3E0Uo4Xy7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=;
	b=R1JyJ2Enmm1QgfnuiSO9EWSILsRlL1vStmPD1JN5CHRYdn6cyKg+3HSrhYMEFne7ARzi
	 sr6GtyypmhK+YK3LaUUKjPqKHPuLyL72jqx1EJZ4rxmpvWDDrOy/8YdNm9OK0ALR3NUXL
	 whMbCpZDjHrcNThmI52IaOy0kvCEt3KrWeE9tTu0cLW72FLcMRmBoIaAVLlUejsZrsYnl
	 UYKM16yKF56Jm8UdcisAfngX40u3vhZ7IlglflDbMzci5k8pnuVUrXcuiyQZ8es2laCeD
	 mSJ2Yq0Pu3EhZR/kDwLRDw0yWOwQTVpB7Znr8adV6+vZ6gRb0WVdgQOXZmuRBqTZn8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnXNtm3b;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDEF60A2628
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 11:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDEF60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnXNtm3b
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso66779395e9.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 03:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630622; x=1799235422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=;
        b=ZnXNtm3bxfYHiG8Ndp6ZaJHh3s7JovWrL/V4PWfpt11eA1rqrB2xM8KcglZMvGJgZB
         Yhnk7ESo8SoUN0B8FcIUT9qknMVJBCOtlguvEc5M/Jhi9DyrQTK1mHJiRY4c7A/v95v0
         pl6DEXGG4hheohryK0gm00YQ30T1OxYElVm8iCMzTT+P0S5MdQgRMOVLKO4kxv99u80I
         XvwRj2DChvmxIvRWxAGB+CF8+4p8eWnFj6P4AEQPDTC09R4eOTvSv9khiCCyRGf0w/IY
         f01PzUGPzNWscZFPAlRXX1JeRxe/c8QdYKvIXN8EBYQtNeqkIUaZzDp5U2TkDI1w2Zr8
         7+lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630622; x=1799235422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=;
        b=xYzdMzK0T+XhZrOz6EVhr3Yq/H6IW29R4H/yPiYGBGOYG2QpmsxjcxpCswXUhuHWXk
         frYXA7cSB9jc0WXC6yoi/DOsMq1fvsqpLtl+ph/U2gIIVIxVHNDl0DSGuGAvalr+ciY1
         tkhLctELXa3amrgeaU6fNeIEVTkub7Sq47iTCpHG9t3uX/CkEKHgmcmRI2R+VJ8JeJo5
         DLRergzcgSymL5bR7NhW1+Zdu05LjQGycyR6/JiozDU4GRXp3vw8tup/Gw7ADUrqdr5B
         mnF+RPskes1hz7P3FFWPb5F1CGZHLTbnFzjN+T3cpC6HP8g9otb4NRRq6OylV8alaE9S
         IV/A==
X-Forwarded-Encrypted: i=1; AL+hErGOFSGXHlNxloP8WPyx48xu7REETEFE5IK+/jgbe4rW8MlB/5NAa/YW5IXEJVk38AtCnNpctLNqQ5Z6rA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpzB47G9aDVgEyO6JsJ9ufr0ifaXdlIE39u1VTAAv7hIIwXCxT
	O5+x5Bh4SYIW1hvV1fYIzf1mW7fIUvCRPZF+C7cKbmgsXq3cssv19SVu
X-Gm-Gg: AZFdTZde7YbL8d7xlIx51X6LfSfnH/gckR910wnq9m9wENvT0cVxeDLZsDxEGIM2jP8
	o8aP3CYpW5Qn4UHQ0tXvEHgen/9i8XguUkwzuxItrWsxT2O5/VtDI/LtpuPFq6o3DnGWHDV1z8D
	dqluxBOjpIdH3Xy/Pq56qcT9t65IkzD6BoQO6WKwBcdK5vzC5GyFh/VuN+x5p6vyBdqm3DFqV52
	4BMvV3+y91o89lHrC+tvzho+lmsw3U0bCOhDPUxY/GfHcCzzYpYqlHWmZCbvWAnTOf1P/z4D9ix
	UPSxG6ON4LPCSkiRD3Xj/R1lkkJuh2LsDvZCDiYHUAAGba6wVZJ5vE6kld02I9eTH1xNJMvJFgs
	+UfpEERAq5UHw/Q8f4jL4ajM2YvIQIHJ1Z4DqhYsZb2KQdMWKkCd/PX6bOR+isRchzo0XVhwCxc
	bjrEmzxml4O5LwYm3Qn0kftsEgBiym6xKAh/xJElKkCMMWn6VKcl8Ed9DyamxnIr2FMiWOjagE/
	7oKJGrAssuEZzS3jpxd/guxMvIlfQJaPvhNCfgsrkc5z7oW/Xsd+uNhr0o7v5mmw97a24kv/3wD
	ZeCasZog+6mpNnpWlLeWsTyq2kmDwqYLe8JHhQhszodpva9ZJ6LHAG3mxR9LwEG7wu0HkFfetpj
	cl1GT86gDFQAGqLjmXneeR4BNu26OqMwQX3hFAQWT0p5lLx4CBQI=
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr258187585e9.29.1798630622349;
        Wed, 30 Dec 2026 03:37:02 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm998510905e9.3.2026.12.30.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:01 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Gerald Loacker <gerald.loacker@wolfvision.net>,
	"Alex A . Mihaylov" <minimumlaw@rambler.ru>,
	Daniel Golle <daniel@makrotopia.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: Fix packed YUV422 capture on RK3568
Date: Wed, 30 Dec 2026 12:37:00 +0100
Message-ID: <20261230113700.1816990-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
References: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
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

The VICAP of the RK3568 has no mode to write packed YUV422. The data goes
through the RAW8 mode, where the hardware counts horizontal positions in
bytes, but the driver programs them in pixels: only the left half of the
picture is written, and a crop window starts at half the requested offset.

Rockchip's own driver doubles the width of these formats on the SoCs that
come before the RK3588, for the same reason.

Double the width and the left side of the crop window for these formats on
the RK3568. The RK3588 has a dedicated mode and is not affected.

Tested on an RK3566 with a TC358743 HDMI to CSI-2 bridge, in UYVY at
640x480, 1280x720 and 1920x1080, and at 1280x720 with a crop window at
(160,40) and at (100,20). Without this change, the right half of the
buffer is left empty, and the first window starts at column 80.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Cc: stable@vger.kernel.org
Reported-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
Closes: https://lore.kernel.org/linux-media/26f99fad-d71c-4389-bb1d-a46a860d8072@rambler.ru/
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---

Notes:
    Hi Michael, Alex,
    
    I see the same half-empty frames as Alex on an RK3566, with another source.
    This patch goes on top of the RK3588 one, and handles
    RKCIF_MIPI_TYPE_YUV422_PACKET for the RK3568 as Alex asked. It also fixes the
    position of the crop window, which has the same problem.
    
    Michael, feel free to fold it into your v2. Alex, could you test it with your
    ADV7280-M?
    
    - Of the packed YUV422 formats, only UYVY was tested. The driver does
      not reorder the components on the RK3568.
    - RGB888 at 1280x720p60 was tested separately on the same board. The
      last nonzero column was 426 (zero-based), both with unmodified Linux
      7.4 rkcif and with the locally patched driver. The RGB888 truncation
      is a separate issue.
    - The RK3576 programs these formats as RAW8 as well. I left it as is, as I do
      not have the hardware.
    - The TC358743 also needs fixes in its driver and in dw-mipi-csi2rx, which I
      am sending separately. In rkcif, only the RK3588 patch and this one were
      applied.
    - With this bridge, the pictures are also rotated vertically, as the capture
      starts in the middle of a frame. This is a separate problem.
    
    This work was done with AI coding assistants: Claude Opus 5.6 and
    GPT-6.3-Astra.

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 24 ++++++++++++++++++-
 .../platform/rockchip/rkcif/rkcif-common.h    |  2 ++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index e7ca56bc9..7d9e87559 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -431,6 +431,7 @@ rkcif_rk3568_mipi_ctrl0(struct rkcif_stream *stream,
 
 	switch (active_out_fmt->mipi.type) {
 	case RKCIF_MIPI_TYPE_RAW8:
+	case RKCIF_MIPI_TYPE_YUV422_PACKET:
 		break;
 	case RKCIF_MIPI_TYPE_RAW10:
 		ctrl0 |= RK3568_MIPI_CTRL0_WRDDR(0x1);
@@ -459,6 +460,7 @@ rkcif_rk3568_mipi_ctrl0(struct rkcif_stream *stream,
 
 const struct rkcif_mipi_match_data rkcif_rk3568_vicap_mipi_match_data = {
 	.mipi_num = 1,
+	.yuv422_packet_as_raw8 = true,
 	.mipi_ctrl0 = rkcif_rk3568_mipi_ctrl0,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
@@ -902,6 +904,20 @@ static void rkcif_mipi_queue_buffer(struct rkcif_stream *stream,
 				buffer->buff_addr[RKCIF_PLANE_UV]);
 }
 
+/* Convert a horizontal position or size from pixels to hardware units */
+static u16 rkcif_mipi_hw_x(struct rkcif_stream *stream,
+			   const struct rkcif_output_fmt *active_out_fmt, u16 x)
+{
+	const struct rkcif_mipi_match_data *match_data =
+		stream->rkcif->match_data->mipi;
+
+	if (match_data->yuv422_packet_as_raw8 &&
+	    active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_YUV422_PACKET)
+		return x * 2;
+
+	return x;
+}
+
 static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 {
 	struct rkcif_interface *interface = stream->interface;
@@ -920,7 +936,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 		goto out;
 
 	height = stream->pix.height;
-	width = stream->pix.width;
+	width = rkcif_mipi_hw_x(stream, active_out_fmt, stream->pix.width);
 	vlw = stream->pix.plane_fmt[0].bytesperline;
 
 	match_data = stream->rkcif->match_data->mipi;
@@ -995,8 +1011,14 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 
 static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
 {
+	const struct rkcif_output_fmt *active_out_fmt;
 	u32 val;
 
+	active_out_fmt = rkcif_stream_find_output_fmt(stream, false,
+						      stream->pix.pixelformat);
+	if (active_out_fmt)
+		left = rkcif_mipi_hw_x(stream, active_out_fmt, left);
+
 	val = RKCIF_XY_COORD(left, top);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, val);
 }
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index a5156f77f..45d71bf85 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -212,6 +212,8 @@ struct rkcif_interface {
 
 struct rkcif_mipi_match_data {
 	unsigned int mipi_num;
+	/* Packed YUV422 is written in RAW8 mode, with positions in bytes */
+	bool yuv422_packet_as_raw8;
 	unsigned int regs[RKCIF_MIPI_REGISTER_MAX];
 	unsigned int regs_id[RKCIF_ID_MAX][RKCIF_MIPI_ID_REGISTER_MAX];
 	u32 (*mipi_ctrl0)(struct rkcif_stream *stream,

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
prerequisite-patch-id: 581c7998698d82d1767b1c8b13e3c9c1b8dd9180
-- 
2.98.0

