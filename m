Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043801;
	b=o/3S4oxo22mXZUPktDf79pSYyqkBHNy3r01E8DcWePJrPZblyg88oR+8EccsIOIiyfWs
	 MBng9HKZ2Q49RRkx/vPJCmUr2IRyBg7xoUJ+JvDEW/79wPOJzhDUKJxEpRcL0n77fesxz
	 H7WrJGnkVV7JCjDJvUrmCPZ7DNP0yht4Oe745i4sYe9LQvSX/AFECzxI3sxY9h375vsc+
	 ggJdgIZPEQhYetdI/KRRuMbDBMeKZxOgGFpuKcqIyxhdCMOwHNey5F/yPQvCigk2MOSXc
	 MMQuxvbY9eGyooSyoO5+t8JBSNSvZCGolXmx0S6o6gD2+JZhYywftj4fgW/ZGxiZrLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043801;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jN34rmzzV0BSVbvic5FzoS51pn8kS1w7GAs2NjkJ8d0=;
	b=MCWY6L1Xdb6IJsA8cQJK9c72E1cZBEQdCOprY1cb9J+YP8dpirD8CLCp2BthUBCgB0By
	 vtNvqmw/aAe2KIDKrQx6ko4Zq8jd+fxt5ty2ZC068frX/9H2gw9Pya0+UPemGIfzHoS7R
	 XOn9GIaoU1Hy8v1g0TkoVSG2/kRZ0lLBt4AxEr+oxT8TfL8ogQ/XvP1Dl81xZu5ePNoev
	 e+64psXL0hhXJev8D4hfCJtq1kqLidMbQ4s6Hg5yZaxrJBQjLv1D7qCpYFUTgeIvFvzF2
	 tqDt6mJlcLJupi6u5RlW+iCkfHYFvkOjS/oAYxO3czo85MBsRouI5p2c/zgQ/hWsH5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7IlzidF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B553606A686;
	Mon, 30 Nov 2026 13:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7IlzidF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043800;
	b=fQVUuxcaPtlhxQNZfZ/zHDO9tflAB7fqsyFoUOp4UL7WN9zyqbWTTk++5Q8Y9vODa39V
	 z4QxiufU19IrcbgeO6z6rrLatBtzZW1P0OFh/9/LHgoDljoIKNuw6CiM2ADiyQyOTuoQF
	 zXopXBcI/d1Io/7NZFimjhIsbWAO7g1clYvl2CSp+Z8NqHjvBRDVjCEDgXj+H9hD8QE7z
	 aQjULCgnzPtKa+tTN/8fKzC4KByJFnbviJtTi9KKi2HzKOQzZWb5AWnknrpyYpvk4U10l
	 vwaC7ZdT+6nI3o9hVTxJoWSGT5klaHVbh/QHlwWfdq7ZGre4b/1IRVbePwqBb1DMQkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043800;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jN34rmzzV0BSVbvic5FzoS51pn8kS1w7GAs2NjkJ8d0=;
	b=Ar0Vcxr+MClYKQUeNBKW9rFD85uMRpLspsImbb+GTxv15FWvW3bXxdx1xrMCCt04tWMH
	 ncgRLi7aD2o/8BgoFPrFzK4i30fs0avj9q2Nrir3UkogHDn5hWFUp6HJd/MmeiL1pJgiP
	 9L0SPlEadTPn+G+Vz+DRiX5dfEmtj7nrOlxf/RD7Z6cG82wu4Hvhst60S1j+fIoX/iiC6
	 iKISpZ1NYneQ0ahhrjXxZQMOIBp4ZOFExgqTo/5urBn4z+bduakmO6n7RNebQQNDlgvB5
	 kSNH3Slgi2Akd0o0cB2KN3zyLgxX1HdATIfobwRgxtxWPI7ShvDW3aedta6Wh6O596w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F0121F0089C;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043800;
	bh=jN34rmzzV0BSVbvic5FzoS51pn8kS1w7GAs2NjkJ8d0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L7IlzidF6lLCXCPYNTknMZjqGLWYp79SgY7ZwianM6WEzRsYHS74EdlOcd2uyeGwu
	 qkPO+SVPAH5YCNi7/HCeMXBT7uEfPOVHzslvew6GfsX29xDmKOV79gMfbKxw61JzYO
	 UTm2agmnhJobBQegzDpxqPP7nDRVtDyUKnAgoqcn3wWTp0IBX25Da/1A+nht99G2EU
	 /Y4o4p6GS0FmGTrQ1DKglwzCFzOLQq7iFoWfPSRLzt2U5Qg40cswqVZ+gvJPNN4kY1
	 +plEFwh/Epnu/8fSkfFSXkr0UzMX2vUxhPvX2s1H0mkI45U+qPxYotjXNszvDTTaPT
	 HS+Xyx/pMjrig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BF754E870;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:33 +0900
Subject: [PATCH 2/7] media: s5p-mfc: support V4L2_DEC_CMD_START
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
Message-Id: <20261130-s5p-mfc-seek-v1-2-6787e278c1d1@docomonet.jp>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2044;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=wjptus0FyOWvSbLwn6XXWQ7og8ZCfkkJA+CtmAO6x0k=;
 b=0hY30IsW4X+zem2k/mqmRNRF2TPbQ9ILrcA+tYYSmm/xckmMLFsVKD9brWsgV+cIYXlrcHz02
 ipWuRxSK3pvANam+/0VYBc/BRnhaU2G6eZgTxGSP0nMvnJ8xfLfJAuY
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp
Content-Transfer-Encoding: 7bit

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

The stateful decoder interface requires V4L2_DEC_CMD_START to resume
decoding after a drain, but the driver only implements
V4L2_DEC_CMD_STOP and returns -EINVAL for START. Clients such as
FFmpeg issue START after a seek, so the capture queue stays in the
"last buffer dequeued" state and decoding does not resume.

Implement START the same way as restarting the capture queue: put the
instance back into the running state, clear the last buffer state of
the capture queue and schedule the context if it is ready. If the
CAPTURE queue is not streaming, return 0 without doing anything, as
the specification says that the command does not fail in that case.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg on a 7.3.4
kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index 1b6ea99bd415..b46ccc0d9f3d 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -888,6 +888,25 @@ static int vidioc_decoder_cmd(struct file *file, void *priv,
 			spin_unlock_irqrestore(&dev->irqlock, flags);
 		}
 		break;
+	case V4L2_DEC_CMD_START:
+		if (cmd->flags != 0)
+			return -EINVAL;
+
+		if (!vb2_is_streaming(&ctx->vq_dst))
+			return 0;
+
+		spin_lock_irqsave(&dev->irqlock, flags);
+		if (ctx->state == MFCINST_FINISHING ||
+		    ctx->state == MFCINST_FINISHED)
+			ctx->state = MFCINST_RUNNING;
+		spin_unlock_irqrestore(&dev->irqlock, flags);
+
+		vb2_clear_last_buffer_dequeued(&ctx->vq_dst);
+
+		if (s5p_mfc_ctx_ready(ctx))
+			set_work_bit_irqsave(ctx);
+		s5p_mfc_hw_call(dev->mfc_ops, try_run, dev);
+		break;
 	default:
 		return -EINVAL;
 	}

-- 
2.43.0


