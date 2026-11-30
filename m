Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043799;
	b=Hj0YqrzeNHMxB27MH4GlLXPMHwf75WzJW2q6+5fKWkLXBg/MsNT3F3EC5B5c/YaUMZyD
	 XcWq9QiFOdSMfiONEb5fnyhDNjky5ZmqdXfmqJX1MZj7ivOZD3S5D0BtxMiaXaQSMrs+J
	 57eCH6v6AodeCYZgZ4+ai/dzeDHESKQskTc2bi8fmQSlJLBlzJjm+XZrIdRxQMQVkn6JF
	 4/yQKzBdXlyDj28urnqX8Lp+nt7TdsKlXpT/pXMHQ4Y8UytcmouIL/FLzY4bDXPLbwGEK
	 8ZN1O2j6Cmp3D12LvfaNhA0q7+jkUl50Eks/m5dV+5ImNWMf3Q9MClUSNrojPzmZYRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043799;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/vTCcmP8wlqHRKwSDALKXGxW75R2Auc8I8S9wPTbcrU=;
	b=vBvwCw6bnlg66VMd8QE30kuzTyRKlgc59xr+ILlZ0IAgIbo0EF7brjSzewzYT7zGPQ54
	 iuMLi4nYvnxexVKY65RJdjFcqfWJR9/yKnynOxx2zmSP+T82lIFbaQsaJSsAtPerJN14L
	 Abxp/6YSCI6PID1gKLZDfdQXI+VQ/EFVIFLWcYRSy6XsA6We0t0nZTTDOK+61tQwCf1fW
	 uR7+1JtElz2/Rgi1gnJm2lzNrKh3ep/CGZbQ9GK/stkpvq6Y6Wb3PfAdgqJetT7Riwplu
	 G4ITu625WNMzqSnOrYQ8wIg4v4L+qWZnrlS7M5hKgVF9ZPFbpRK6mafzZbpfKqx/OJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwijRsy7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A712A606A320;
	Mon, 30 Nov 2026 13:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwijRsy7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043799;
	b=nSUE8S/STjXW6V3I9DBioZf7WbGokQjS7F0N6Q334tfK8nSSvD+KUF6i9woyFwcfndcR
	 oqltebMFE9S3SZkPPkPtNNp9rHC3Lj9fGf9MdNJ5vYGV1xPUpQGz3ccnp1JyrNTGDGuU3
	 LSJgK0HDOeIEtCiT4L06N4XL+jcz03pfTofZ6rWTp2SLRczB+enxPsX0Gcd6/+B5iT3nB
	 LZRMD2cuyjd+b0svucLOnZVGSTvO2D+qihojp358MubtKritslu4aPT5i66hKr0OJwUUO
	 EXy37pXM2eSnUppLLek8GU9Zw38qgDo3/jmSr1yR3gsSK4LZr4MM2sMvlKewc4Tsuxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043799;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/vTCcmP8wlqHRKwSDALKXGxW75R2Auc8I8S9wPTbcrU=;
	b=dNqWNZqbepHpUYtZfE9g/vEr/h6jNFRrZtdObPaFzpZsNEIlP6bv4gzjAXpyY7oCVUJn
	 VrjVmbuLQAKpgUIfZLlL8Tk10lxoBUmzyt9XkjUJ2++E05W14F7BtvBym5jAvlrEuVVOI
	 MgrwAyDOzO2yRxJaFXQJfH3tLa6LreH4lXHNJZB9qfqqc0bAXo23nNH3pxtZr8uzJ+a9I
	 9j5Y2GmENPMh4GV1Eu9yyPyisV+1f82eUD1PkbQdmkZzUQBIafDMfVfWXyDTv0DNut8tl
	 d1rS9F1ptWskX4uOnZ+l9mtHt0ykcrtsDFN7B5QakXWxMl9de6XBPS/KmJK+1zncbHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C17CF1F00924;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043799;
	bh=/vTCcmP8wlqHRKwSDALKXGxW75R2Auc8I8S9wPTbcrU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TwijRsy7Z6JULPY8Tna7CkvAP8pN431XjkKMzkk0Af+DdqfhSzPRtg89CnnDscXkA
	 M5kKUran9fmMUxmezQMMzutlT1pSokhag0iCTWYY8TFuBUC/MGByAh6OGZOMrkeI0M
	 GGQ2gYgrXRwEdk6u0vktLbukn2vUhVGjJ8E2moDU2nBlZYifylpFTNu6naMF5kcMCw
	 qTtOnTPAN8YsoSrgrqTahRkuFErv8fo4F71qVjxQAlg5n+/6l7T1YE2HFzVafP5EKP
	 9qNkYe0+sxpfBZkcj+WgRKXBkTQgwzFG8RMK+T3qJFBx3C6odRFN9q6JAb0GnGqx3H
	 vWpUsweoa1DuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E1914E884;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:34 +0900
Subject: [PATCH 3/7] media: s5p-mfc: report the supported H.264 decoder
 profiles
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
Message-Id: <20261130-s5p-mfc-seek-v1-3-6787e278c1d1@docomonet.jp>
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
In-Reply-To: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Kyngmin Park <kyungmin.park@samsung.com>, 
 Kamil Debski <k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2526;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=k0JXthK8mv97YjWggSNsfoq/jkECuD6rbERXzQk686c=;
 b=kwwhY7BC0zivxCXw4B1JRKi/Ed750DV/YopDrob5BxwP/b+//m8hanzFl/fu7+iaIybBnP398
 9H3p1FLOM9ACygOiFG+7v2CHqAOBU+H+IylarkoQZ7hQeh4b5IIEyXt
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp
Content-Transfer-Encoding: 7bit

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

The MFC decodes H.264 up to the High profile only: it supports neither
more than 8 bits nor other chroma formats than 4:2:0. The firmware does
not reject such streams (e.g. High 10) either, but outputs corrupted
frames, so applications have no way to know that they should use
another decoder.

Add a read-only V4L2_CID_MPEG_VIDEO_H264_PROFILE menu control to the
decoder, listing the profiles that can be decoded (Baseline,
Constrained Baseline, Main and High), as other stateful decoders do.
The stateful decoder interface lets clients query the supported
profiles with this control.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg on a 7.3.4
kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index b46ccc0d9f3d..281bb733ffa8 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -1207,6 +1207,7 @@ const struct v4l2_ioctl_ops *get_dec_v4l2_ioctl_ops(void)
 int s5p_mfc_dec_ctrls_setup(struct s5p_mfc_ctx *ctx)
 {
 	struct v4l2_ctrl_config cfg;
+	struct v4l2_ctrl *ctrl;
 	int i;
 
 	v4l2_ctrl_handler_init(&ctx->ctrl_handler, NUM_CTRLS);
@@ -1245,6 +1246,25 @@ int s5p_mfc_dec_ctrls_setup(struct s5p_mfc_ctx *ctx)
 		if (controls[i].is_volatile && ctx->ctrls[i])
 			ctx->ctrls[i]->flags |= V4L2_CTRL_FLAG_VOLATILE;
 	}
+
+	/*
+	 * Report the H.264 profiles that can be decoded, so that applications
+	 * can use another decoder for the others: there is no support for
+	 * more than 8 bits or for other chroma formats than 4:2:0 (High 10,
+	 * High 4:2:2, High 4:4:4), and the firmware does not reject such
+	 * streams but outputs corrupted frames.
+	 */
+	ctrl = v4l2_ctrl_new_std_menu(&ctx->ctrl_handler, &s5p_mfc_dec_ctrl_ops,
+				      V4L2_CID_MPEG_VIDEO_H264_PROFILE,
+				      V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
+				      BIT(V4L2_MPEG_VIDEO_H264_PROFILE_EXTENDED),
+				      V4L2_MPEG_VIDEO_H264_PROFILE_HIGH);
+	if (ctx->ctrl_handler.error) {
+		mfc_err("Adding H264 profile control failed\n");
+		return ctx->ctrl_handler.error;
+	}
+	ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
 	return 0;
 }
 

-- 
2.43.0


