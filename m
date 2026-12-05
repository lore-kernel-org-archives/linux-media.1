Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796510915;
	b=b0PLeF6misz1nWDZohSbJ6rOTS3qMoETxWYfXY32YRFDA8/z5MZ7qJQdIBaqzH3zteln
	 aXmBsL0zbR9mPm4gI+qMfXxF3gzuN17gwg+prfOrC6GnmDhwe86uNjGUfb6hx/mt7JlQb
	 +21Hu61QZW6yAUKK18SowTsy1FTu6NANL9ryJuvI8Q9vNtOi6y7BIo8iFwcADGP34UZb9
	 37QPPxfEJ9vDy1hnzrgKYUHJHd8JallrPLJGMtKQcSb8AwgD2xQsplqY6ceuH0i7u3kD3
	 wa2SAH6HZ4Y9ad8BFBba9H8hC53FjGblHpoVU8kxpbgywpO0KUz4YWZE7VfquXPyn9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510915;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GERoLhztK756zojdQDdQysNQ1K8odjojGs81vKPW0/A=;
	b=lD05fxC+1YZvvjL3zTks2sC7tQfG4cinQFnX+TQ7Me1AlJOzgV+OWBnygQ0A9hXECotX
	 kHHCfzOVBIEExNYk/WX7+L3OV4CIHlmgYierP0b5Xfj4219UpsSdFUUBPqxe1N1kbihK2
	 luy991LJJPnyxLdIPYd6i6HuyLPwBe6mNyC8q1SP34JKgaf8EMCebep50ZdMwjlDXHWKL
	 D55qE8USD1dXrsuYXjxhRZl0dBDjjzuxwxmppx1mLgbzdwKUNT3PgzmUskL1YyjiVFdYd
	 EOS5u7xrqGANcMp/zx4UCEEnLBfj43LxtulL7vS9bglaAPul04jx7rz0imbLOd3ae4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAACQvgp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44804606A31F;
	Sat,  5 Dec 2026 22:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAACQvgp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796510915;
	b=toiolQV1QlewaQt4XRbDFJiPHL79N6QqKclqaJgYq/4BIclWINgZoI/ArNGepot6v0fh
	 QYNCzESygiXc2wJ78axEXpkmfqyAt4HHKGsz5eR2G9LFCxTAySBv+dYNP87MmsqGm5oRI
	 cEzScXjbfePWttfFsy3lFZxdoMWLqpaWEur4+BpBV7PZb7q5RYVLLFxpaUavnkXmgbjzo
	 iS7bVjDJD0OwlVrMKD7hV2WmeGlNXgZwPif2X72nMFsjYZPD8a8gyN04906RqmQN0lYXm
	 9WqNIOqXRsSqerbhLOtDtMatecv0zHVxcBhWTt6hXAYkRQJQrFBRu03v2f1En73pd0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796510915;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GERoLhztK756zojdQDdQysNQ1K8odjojGs81vKPW0/A=;
	b=1iLmTT0dumQxDLvk1fNhtMAreyf06qw/KukFTdEWI7Pg2lW3oQ/h8KXAbVTv1q3Cn72A
	 dHVo82kklxUzPs2DQ+O9lsPdrzrroFhZZmyzuFAvqoRUtcu42w/I5mseWVm2xhyWnxWXt
	 leN4YUN9vOwoGkHX844k/gZQj3selo8S06f20TCN4ZatNGrzzweIKSvV9KglCp/5UNb4I
	 2CI1liqHqARVMTvwVDqbc+p0XPh3tVW8Fl1mCQPgALTRj1zchriMawaDxGvl0jKASqXbL
	 RhOmKZiJRlCXElWQ54hAUZatZaYW395K1ee/akcnG6F/dUE0bCG9S8ix1AEnUKv2HQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 969181F0092B;
	Sat,  5 Dec 2026 22:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796510915;
	bh=GERoLhztK756zojdQDdQysNQ1K8odjojGs81vKPW0/A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FAACQvgpexhIzCa6+qf6rXsaPH+FZaVPHfOhkT7ozeyp4i2nJuwi8OH5bS8zKP3vm
	 0SLORcwH3reo8dm0RG/N5YgrKTLtlcCckji48xZd74HJPBBTE8VqeIpDdXkiiBMOxw
	 w40RN1FsUKmPXCtAyGafkdX28y/F6dLzqAcP9gMndub2S1Jh+TSS1bxxBBiQnsrUXg
	 fL9c73if9WFGq+R76D/qXo5XYremgMwMmGARJ7EoLJnkOwS/ggRZqBkihWA4H7Ouu4
	 zerf7U9qQ3vArzLOYQ4pxjpuZH9OuiU0lYE+CIG+Oh70EUGXbnOrWJJRCBNHvtU7cN
	 FMpWh1U5cIxhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EACEA504E4;
	Sat,  5 Dec 2026 22:48:33 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 22:48:34 +0000
Subject: [PATCH] media: verisilicon: Refuse MPEG-2 sequences below the
 minimum size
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
Message-Id: <20261205-hantro-mpeg2-min-size-v1-1-dfeb36b9f397@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0Q5EMBCF4VeRuTZJddMGryIuisFIlHTsRla8u
 +LyO8n5DxAKTAJlckCgHwsvPiJLE2hH5wdC7qJBK20zrQzGcQsLzisNGmf2KPwndM4WxuYmLz4
 K4ncN1PP+dKv6tXybidrtjsF5XiFF9g95AAAA
X-Change-ID: 20261205-hantro-mpeg2-min-size-aa6956858930
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796510913; l=2595;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=UgwLUWAKo0jOg2bjsgb/UunUPnDHquGZL5ysSF9iwRE=;
 b=PEhx4KJVx7ZGaILV80C8ZPuzRLIH/lra+ngtu1OkuM/1jfJdqiUx8IgolbRHU2XcSr377gVgt
 /7u9lJQE6BKCoGbOZD9SyTcAjajklkzKlj5rqSLh0NZkWW/EZbZEpLt
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The MPEG-2 decoder programs its size in macroblocks from the CAPTURE
format, which is clamped to the 48x48 hardware minimum. A 16x16 or
32x32 sequence thus decodes as 3x3 macroblocks into a garbage picture.
Without the clamp, the VDPU2 times out on such frames.

Refuse sequences that are smaller than the coded format minimum.

Fixes: 879dee56a40c ("media: rockchip/vpu: Add MPEG2 decoding support to RK3399")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S, VDPU121): 16x16 and 32x32 MPEG-2
streams are refused, other MPEG-1/2 conformance streams decode as before.

Developed with Claude (Anthropic), which wrote the code and the commit messages. I reviewed every change.
---
 drivers/media/platform/verisilicon/hantro_drv.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 5c962847fdf5..890af2ca27ce 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -276,6 +276,9 @@ queue_init(void *priv, struct vb2_queue *src_vq, struct vb2_queue *dst_vq)
 
 static int hantro_try_ctrl(struct v4l2_ctrl *ctrl)
 {
+	struct hantro_ctx *ctx = container_of(ctrl->handler,
+					      struct hantro_ctx, ctrl_handler);
+
 	if (ctrl->id == V4L2_CID_STATELESS_H264_SPS) {
 		const struct v4l2_ctrl_h264_sps *sps = ctrl->p_new.p_h264_sps;
 
@@ -305,6 +308,15 @@ static int hantro_try_ctrl(struct v4l2_ctrl *ctrl)
 
 		if (sequence->bit_depth != 8 && sequence->bit_depth != 10)
 			return -EINVAL;
+	} else if (ctrl->id == V4L2_CID_STATELESS_MPEG2_SEQUENCE) {
+		const struct v4l2_ctrl_mpeg2_sequence *seq = ctrl->p_new.p_mpeg2_sequence;
+		const struct v4l2_frmsize_stepwise *frmsize = &ctx->vpu_src_fmt->frmsize;
+
+		/* Refuse sizes below the minimum; 0x0 is the control default */
+		if ((seq->horizontal_size || seq->vertical_size) &&
+		    (ALIGN(seq->horizontal_size, MB_DIM) < frmsize->min_width ||
+		     ALIGN(seq->vertical_size, MB_DIM) < frmsize->min_height))
+			return -EINVAL;
 	}
 
 	return 0;
@@ -465,6 +477,7 @@ static const struct hantro_ctrl controls[] = {
 		.codec = HANTRO_MPEG2_DECODER,
 		.cfg = {
 			.id = V4L2_CID_STATELESS_MPEG2_SEQUENCE,
+			.ops = &hantro_ctrl_ops,
 		},
 	}, {
 		.codec = HANTRO_MPEG2_DECODER,

---
base-commit: 52fec895d81d2b587f1b2c43e661509c1276096d
change-id: 20261205-hantro-mpeg2-min-size-aa6956858930

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


