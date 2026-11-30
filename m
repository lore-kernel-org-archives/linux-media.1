Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018286;
	b=pDL41L5p4W/3Oj72vrVVvd4AO6obKSFHZgaXMmulpDqEIgkhkfkHexMttlbfCFz86fK0
	 0PdzTIK0LWdkxOgp7EPEsL9cYYtYdlLbGLy8RSJziShh11/q3YTWZH4IGGHvYMgdzyzwE
	 Uvzq60KLb1+bdlQsbw4Y5tUXXmpA0tX43NpB3f6rTwTVaMtZ3rUyJ0ZZnSmxfP6aSKaey
	 VBzx0P696TLzNvJdgTdb13G9udMloxtziAbxRVG/GzxTVc/ywzIKb9psopf5buK9WSH5s
	 8lokdtFGFKxaWqAw/izmILIu4DZy7F1It8UO8KL8AkikyGxPGbEnzXg2GQbdKwEhGhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=;
	b=Y9zgLAmZAfWt4a3YQemuXn0oaiNt3nd3r6vznPeJ/24XLz1zC47N/FfAEBuC5vOyf6YW
	 +7NO97a67/pYHGgjpMflGRe796yaL9zAUkGgKsc1TGfeGZY4UcQ9+BamWlO8dhyAAye4R
	 Uzfmi/zFwzcGiyEelUB+zx76se+Y1Jm/a0VqKugLgt6G+Dpx7qP9aDqc25slDmEju6yWu
	 y2dt3YtMSgkIBaSrNTQDkSu0wklhuywSudnqC8Nuep+saxdniztD811E2ddTAxptPMRVR
	 02FoxlyYrE0u2hHtomFfwfqkPwf2w9o4InHFqR9um/n/joiVzSSenxjy6xMuqtsv8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hi3hfpwA;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9F6606A329
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 05:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9F6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hi3hfpwA
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b3b4944a0eso7186154c88.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 21:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796018285; x=1796623085; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=;
        b=hi3hfpwA6FXqhGrMB0SJOjHee+oi3nptY7PDa+gc16BrxnL2+liIF2JHRitQz3929w
         ZsFrdyMYNnPoveYSqNqeozmpL2WxMW8sKnwRO+Vx99BeDrUCz6ItGRXd8r2itHpg1Ne4
         lwUhibj6UnNXpNfXjVDesLE0JEdPMsSRLuXGg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018285; x=1796623085;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=;
        b=w9g8o0Im3MtViDc7S2yEgze4yORvFXGXxblIZbGwbaliCkEfSf+LVN+NYhIRLLzZLi
         DYQftpJsUPoY5a1WyMQSZ6/gT2d5t2lTGGKwrWC67pTyrBEc48vDOmIFWzwNjzwf2ddy
         XApvqn7YCIJ66vpsufz+rZI0cyCavPNlmv7tGMFJ4MDtzUa4KaXi8H/PfNwRAzd1w0mq
         ygGho2GNhreTyxTdbVpO+8SzjhOggtJQuTU6p9JpdFmBBL1ZI0Ow3fAGWOop7Kcj3puJ
         RmfxDeHHZxeuhG1uSM9WGBd1g9cxDeKLrqTebb333MlohqfXoV7iJL/GEipiqOCH8Efu
         iJPw==
X-Forwarded-Encrypted: i=1; AL+hErGmcnFbCr94iwnXavOy/nGeblvfHeg5TYyGuj8e01I5SXGbWVG9SlCGEjuZZ9z6QmWMopsOZ0bOL3wk/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZAUQebgk0OfJEC3qdLS9KjSWKKi2s1zl4oDsWMA1HS1xuN0QU
	1g/kt5Ihg409TPrnX1esznqms9qBw4pY+YyydmZWRaxb44GNAUHZx77xp6nEsXo7Kw34giGrcXP
	pvsk=
X-Gm-Gg: AZFdTZfZu+EPzbC3uxi/koYivKqLS7agTbVj4lMNAAS3havMZxCD+9Od1ljivUGe9s4
	VigPOQNwHpytvlggeHpeOiJOoX0YgHMVArOF1cFr6m54YryM5QjYAQtPm2Cox7wzQO0nud9vsR/
	BlOjGAngwAmiUQ9ZRwXIR4WW2EgHKPpydOI8PEPSKASNWHmIOiuS3iwGfumLoxiMpRRZfzILgjI
	gGUS7xzZMPyKJxwklnL4+ovZ6aCr1MJxwFJrPUXkK+4BZvQP/LVcAJilrQj/i4qky5DDcLhaceo
	Kfcvj5/+jOZGF8JWaVcQ9ani7cFbDoyE2IMAGmLGBKwq2pxQMuwNM7GukB/gCy3Ualb0+i7mlKI
	db55WIlBLmfCo+/s88H/YBq3g3lJColx0WXdx94AjT4jGszPjn0lJygHvAs8VnBH/B+g8rTTGQL
	8oC1zO1j1/9N76rMpcJIZqd9T8IgwqXqAg1MEN391DIm3MT31kudgt0bxGvMDWph4RuIEo1L6F6
	D2jgM7rSASkthO+WLoEbq6DFlHRaxp6KCsLyJaYXJd1H4X7kLNzwmLZJr1SwDrauKqjGNC6rheq
	FmeDqzgFiBOL8q8tHj/Sut3QzhtrjuipAkzz4tSK8RDGYU9fRA3FIXK6xhkCPn/QqOgIGiicW5x
	OiuRFru3RcqqxowQHEsD6BrI1uH0ygnQ1hhlZwrCb5KI=
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr45583301c88.20.1796018285174;
        Sun, 29 Nov 2026 21:58:05 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm111914927c88.14.2026.11.29.21.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:58:04 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 30 Nov 2026 13:57:47 +0800
Subject: [PATCH v4] media: mediatek: vcodec: Validate source buffer vaddr
 in buf_prepare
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
Message-Id: <20261130-vcodec-null-va-v4-1-7a488076979f@chromium.org>
X-B4-Tracking: v=1; b=H4sIAFoQDWsC/5WPQQ7CIBBFr2JYSzMMLa2uvIdxUelUMFoMtERje
 ndBF02MG5c/+e/NnycL5C0Ftl09madog3VDCuV6xbRphxNx26XMEFAJgTWP2nWk+TBdLjy2XHc
 A0NCmF1KxBN089fb+Fu4Pnxym45n0mC250Xt35aPx1C5iQAl1pUospKpFAxUXvA+mdTttUt1O1
 8L5U6aNDaPzj/feiPnKX4Y8KcoF+/FRlAklLCsU0ChQ+GWY5/kFIZB7PDYBAAA=
X-Change-ID: 20261127-vcodec-null-va-cd0008e9f136
To: Nicolas Dufresne <nicolas@ndufresne.ca>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

If an OUTPUT buffer has no kernel mapping, vb2_plane_vaddr() returns
NULL. Both the stateful and stateless decoder workers only peek the
source buffer and finish the m2m job without returning it, so the buffer
stays at the head of the ready list and the same job is scheduled again.
In the stateless decoder, the media request is also never completed; in
the stateful decoder, vb2ops_vdec_stateful_buf_queue() also passes the
source address to vdec_if_decode() without a NULL check.

Add a vb2_plane_vaddr() NULL check for OUTPUT buffers in the shared
vb2ops_vdec_buf_prepare() instead, then remove the late checks from both
workers. Unmappable buffers are rejected before entering the queue, and
userspace gets immediate feedback.

Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Decoder Driver")
Fixes: 7b182b8d9c85 ("media: mediatek: vcodec: Refactor get and put capture buffer flow")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
Changes in v4:
- Return -EINVAL instead of -EFAULT to match the V4L2 spec:
  https://www.kernel.org/doc/html//latest/userspace-api/media/v4l/vidioc-prepare-buf.html#return-value
- Split the OUTPUT check and CAPTURE payload setup into two separate if
  statements using V4L2_TYPE_IS_OUTPUT() and V4L2_TYPE_IS_CAPTURE().
- Link to v3: https://lore.kernel.org/all/20261127-vcodec-null-va-v3-1-e24521086062@chromium.org/

Changes in v3:
- Consolidate into a single patch.
  Validate OUTPUT buffer in shared vb2ops_vdec_buf_prepare() and drop
  the late checks from both workers per suggestion in v2.
- Link to v2: https://lore.kernel.org/all/20261023075642.3671805-1-fshao@chromium.org/

Changes in v2:
- Call media_request_manual_complete() instead of
  mtk_vdec_stateless_cap_to_disp() to avoid dequeuing a capture buffer
  that may be in use by the core workqueue on MediaTek LAT platforms.
- Link to v1: https://lore.kernel.org/all/20261019060825.4163770-1-fshao@chromium.org/
---
 drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c    | 7 ++++++-
 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c     | 6 ------
 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c    | 6 ------
 3 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
index d76e891f784b..45cc73f7bb20 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
@@ -811,7 +811,12 @@ int vb2ops_vdec_buf_prepare(struct vb2_buffer *vb)
 					  i, vb2_plane_size(vb, i), q_data->sizeimage[i]);
 			return -EINVAL;
 		}
-		if (!V4L2_TYPE_IS_OUTPUT(vb->type))
+		if (V4L2_TYPE_IS_OUTPUT(vb->type) && !vb2_plane_vaddr(vb, i)) {
+			mtk_v4l2_vdec_err(ctx, "failed to get vaddr for plane %d", i);
+			return -EINVAL;
+		}
+
+		if (V4L2_TYPE_IS_CAPTURE(vb->type))
 			vb2_set_plane_payload(vb, i, q_data->sizeimage[i]);
 	}
 
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
index aa9bdee7a96c..fbd5791e78c1 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
@@ -347,12 +347,6 @@ static void mtk_vdec_worker(struct work_struct *work)
 	buf.va = vb2_plane_vaddr(&src_buf->vb2_buf, 0);
 	buf.dma_addr = vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 0);
 	buf.size = (size_t)src_buf->vb2_buf.planes[0].bytesused;
-	if (!buf.va) {
-		v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
-		mtk_v4l2_vdec_err(ctx, "[%d] id=%d src_addr is NULL!!", ctx->id,
-				  src_buf->vb2_buf.index);
-		return;
-	}
 	mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=%p DMA=%pad Size=%zx vb=%p",
 			  ctx->id, buf.va, &buf.dma_addr, buf.size, src_buf);
 	dst_buf->vb2_buf.timestamp = src_buf->vb2_buf.timestamp;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
index ab1894fba0d9..3d5f9e11a49b 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
@@ -342,12 +342,6 @@ static void mtk_vdec_worker(struct work_struct *work)
 	bs_src->va = vb2_plane_vaddr(vb2_src, 0);
 	bs_src->dma_addr = vb2_dma_contig_plane_dma_addr(vb2_src, 0);
 	bs_src->size = (size_t)vb2_src->planes[0].bytesused;
-	if (!bs_src->va) {
-		v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
-		mtk_v4l2_vdec_err(ctx, "[%d] id=%d source buffer is NULL", ctx->id,
-				  vb2_src->index);
-		return;
-	}
 
 	mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=%p DMA=%pad Size=%zx vb=%p",
 			  ctx->id, bs_src->va, &bs_src->dma_addr, bs_src->size, vb2_src);

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261127-vcodec-null-va-cd0008e9f136

