Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796511148;
	b=QLcRvAPImU6C+xGJWdhckyIMDM55GeTDUw5KOibnpDbcrw9JN6JwbYwBDadAdBjz2D+b
	 zzV41ZHsfuJ91mAS6/pL1ANeu5BTyYP3hgq1GUpG3fnFpkNE2QhxMBQveErBTa2Q9aLR4
	 jUf0wQxV5ZVOSIEIqj0VJUT389bDnip4osd3aUMpyYWrZq/IO4d+O76nqbujpysjQ427g
	 96gWWWOGJPL/9CXRQx64Cwr5mIemijP2TdmzjYPMVQqQMNWOcUkZmCF9CLg5MUkS8jZO3
	 qp5ZU6ZfMCEYd8hZmxwDJLHjkSR6kCp5yQNhCITGs17ffKYC7I0Ksmvp+5CHvsncfJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511148;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4CHf87nQ71TkIxcZ3LKiJSNJpUquVZN3KfD0XiZ0VRo=;
	b=T9PwCXydwHlGSkTRzkmYPrJ2D7JuHL4tB4UW1NBU+juIJm3I/EpNxcbmpbOnH+8Z41jW
	 NrzzVDI+nAm6k49T8xjyN1ylhCsHucemcEAnE8QO8adUITsIaYo6ovempgRuEgqCNZLvm
	 YyprQ5Rbjzsdw0yGWZpnLgij3Qxiv7flA8J3sAZkUzviiREYbZy81yvfxrFvQnATEeTdm
	 xqehylaSqbEER9dT8t41Y2EXAQQwyT9Vd2Rv+05sS9s+jjd0DvndX+sl944BUmCllUO92
	 qelYiKXDyZ6+8o8LOuILWLEp5TflNHFZv81XWTo3HNuS1APw/UKjfhEo4WP7vFpOLQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBoeu6cR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90940606A330;
	Sat,  5 Dec 2026 22:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBoeu6cR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796511148;
	b=n7OyhcWs7+g5O9I2w1/pzu8ecGsNnfjURLtbBSroKd4A88F+Qy8ObXJCWDDHEDn+XHtr
	 vEijpcpxSJegBy6H4pedbMwPWxm1O+vbG3zto8BPcT2dHvv7drSGCHCOQg8zD9qL7qAg8
	 /euDOhOMIFBFidz9aN9WzaUgsExM3kri80I3E+/QI7D2DIZC6lXwvU0nQIj7piQOx7ceg
	 lXFXm3aWU5WsJyH3eSeecFHt0YWWriqeRbypts+X1+FYm9J7bv7bgayNb2WR4sAKitHkb
	 Y6Al6UmdM3CA833XflgIf+3a4bUs3skv9iu3Dau8EmAdg2dG8TV1AoOk83IpID6YoPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796511148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4CHf87nQ71TkIxcZ3LKiJSNJpUquVZN3KfD0XiZ0VRo=;
	b=yocyBSwHHiBTZQq4WEZyiuXQfVZV1HC25Rc8tnIlaTZcpru4LD3kV2zNlgVChu0OR8Lc
	 p4QxIvk+kOUZS5llbKStzy0hO1x/p/mtMMgfUnX7CGIMuKWQt9Yq4R97fG8NSPJvrEQdN
	 IIPcN6xx8hdmaozUvmB5WUtycBJDBSxi+yz9cVQ1NU4POueWO5qQVGdtrkmsJE5Vz2nkv
	 O36oLMx/wX64ffMQXRtwptZVvWmu1aB831Dj0R15KyLmcVEKHP6Ir0elEkcWskT1i+MhB
	 bwo0CEXSe0d6x9iGj8FDEYqjaYkn9s8DR1DNbDFy1066LoQYAKpkntXO3I76ZdjjOMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65F371F00936;
	Sat,  5 Dec 2026 22:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796511148;
	bh=4CHf87nQ71TkIxcZ3LKiJSNJpUquVZN3KfD0XiZ0VRo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nBoeu6cR6Yh3l2NHk4KyNS0Byvz/pYfIod4/LM8aVL9TWzu3cVSPx37omK1Umc7R7
	 XltBaszfUTvfpWxqqlotID4oFC6qeiS1Ld14N97Qf03h85K9H4+qfRtyyANkTLTGHz
	 tWaa2qaBGBymC7E9ruZ7GXBxJG5TfqKl9PyBIVGK3Jk/sQPrg84Zl1Wrm1dTF0Y1HA
	 oTxQ81ojw3tLtnyvIHgFrQr5ZVX/NyYYMKbxV7+LX8BahvTNrTvB3Ivb1Cg2agY0oJ
	 rOG6io7WSz8R7xWO6CdIRiJ9vLYM1EoPM6d/fJ/KucX5HTa7exVBNb0Ep3HlXHVeJ/
	 brGOGtGWWoo2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB3FF504E0;
	Sat,  5 Dec 2026 22:52:26 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 22:52:27 +0000
Subject: [PATCH] media: verisilicon: av1: Refuse frames 57 to 64 pixels
 high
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
Message-Id: <20261205-b4-av1-min-height-v1-1-52f646349e56@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB3IDDbVXkVcaDo1UzCWREUQ7
 97YLt/i/wOSRJUEj+KAKJsmnUMGlQU434dRUJ/ZwIYtsbnhUGG/EU4a0IuOfkGurWUyzd3VBLn
 7RHnp/nu23d9pHd7ilmsE5/kFxczz+XUAAAA=
X-Change-ID: 20261205-b4-av1-min-height-286621097c81
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796511146; l=2288;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=psg2tgNymHgTbAgu9TslpA9gqOuSgsqBApHGYBcaLRI=;
 b=hJTiL6XJcwCGLrN6nFHEQwSK52fBnENnSxE0LyZKrum6OeHgqyZkIQCZsM1haf+sn48cy1QQI
 VbKWwHRsmIfCE/eb2s6zzOiEOArVa3vF2tsrAFT96jFXKx2IzjxEA8T
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The RK3588 AV1 decoder does not finish a frame that is 8 blocks (57 to 64
pixels) high: 64 at widths 16 to 256, and 58, 60 and 62 at width 128,
with 64 and 128 pixel superblocks. Each frame ends in the decoder timeout
(status 0x00040100) after about 0.7 seconds and its buffer is returned
with the error flag. Rockchip's MPP computes the height-dependent
registers the same way and has no special case for these heights.

Fail these frames before starting the decoder.

Fixes: 727a400686a2 ("media: verisilicon: Add Rockchip AV1 decoder")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 (RK3588S): AV1 frames 128 wide and 57 to 64 high
are refused without starting the decoder (before: 0.7 s timeout per frame
at heights 58, 60, 62 and 64); heights 49 to 56 and 65 to 80 decode
bit-exact with FFmpeg and GStreamer.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.
---
 drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
index f143df99cdb5..171b4088b49e 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
@@ -1375,6 +1375,7 @@ rockchip_vpu981_av1_dec_set_output_buffer(struct hantro_ctx *ctx)
 
 int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 {
+	struct hantro_av1_dec_ctrls *ctrls = &ctx->av1_dec.ctrls;
 	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_src;
 	int ret;
@@ -1385,6 +1386,12 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 	if (ret)
 		goto prepare_error;
 
+	/* The decoder times out on frames 8 blocks (57 to 64 pixels) high */
+	if (DIV_ROUND_UP(ctrls->frame->frame_height_minus_1 + 1, 8) == 8) {
+		ret = -EINVAL;
+		goto prepare_error;
+	}
+
 	vb2_src = hantro_get_src_buf(ctx);
 	if (!vb2_src) {
 		ret = -EINVAL;

---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261205-b4-av1-min-height-286621097c81

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


