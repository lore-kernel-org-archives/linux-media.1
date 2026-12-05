Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796462672;
	b=xDxLgpxXCpAzwHIkNNZe+L3DT8SsY9UQOfrY27kJm0RGSHmKeqV9UPZ4LBmfT5Ay0OON
	 SwUv5IiV+XtjtkpPA7fKwjHoVBrC7aKIvZ+p0tLCyBpjwwiRQXM7ygEvVHW+synuwGlMI
	 YksyRN7iSxfTI6FgJzaU+jiN39ofjd3w5wETAQtrW2J98qhvIY7sBfeQMmAAKNjGZvbPY
	 oAxuJjGMnnRutLehYzOz8OsYOpQ1nTePlH6WvCKLULVh8cvmWaa2RYyEUpqXozV+vnxY+
	 P3Bm6X0so686ZrwabbDZl2mfdtYkDbO1+xtlzc0UpKyDe9vWJ8uZXzyN2pczeULrrjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OpjznW9JhrUspaCDguSHX7ThQOfg6IjZRj0/QOLB+xE=;
	b=TUp34yG6kBTfpUjW4D1o9DTjqwjiPLvN2kLQ1MDvvEabarp6WvObzWBQXg1LVdBLMjLF
	 jhhMa1lsJo8M9TDLh0QkjkkR28+kHSyTlTJgCfn/aeywaWZn/WbUDcA9HKT3R3rPdtXPW
	 KoiuOHJxqg0yaZqHxG+DH8rKLuUKRANptOWYMsHM01bEvBhqt2TzyRxm6XNbl3Ain9g0Q
	 09RvFR+m0cb9GCXRe7zo1T+/JdugXyEMPv2gDw6Gll6OIBaqhuJgcUQCGmDM1vbC/AWKk
	 l459fDEhXO6k0Y/1QfMqbFWapgOSgKF1B08HzveNglx4+J+nFO2+RwsL5qwgOz7nn9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfJRnck5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6658A606A33F;
	Sat,  5 Dec 2026 09:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfJRnck5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796462672;
	b=v2NyLep/RIfvFTftnkinH0aW8QZVIEQh6/yIpkoGWDg5hTQ67aHotDY2SjrEJBI+Syxs
	 MBV7ijl+ua3CjSrEETofoAqRwhE3TSdjQz4jxeObFlgnD66k72zBExPPJ0aB8mQ98a7Cj
	 tvL/xzmB6LZN1d5D97FADvap5JCCyjxIpSsSQmebZh9GRPGNkAKZ15qR3CHGmATUmGqy4
	 AHyXNdfaE5zTJwWmYwWCv/lNO70CHoDPx2tL/xcXqD0mIkgR/8+fL1d/+OWCODxQoVWAt
	 5bNbroIwxC2SAS81dF0GjiEPxNv/dZWleJZCyTN9Qy6+EZp0MUSie+T1pyk/X3iT8IQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OpjznW9JhrUspaCDguSHX7ThQOfg6IjZRj0/QOLB+xE=;
	b=U7V/aD6C3bLoPpzOu4F6A0FZKEIeNGk5yRNePhiRnoVx7/bMmGaRts7OPy+bpoWG3Pos
	 jGGcwcN8bDV7yTxktZfXDPF+9hunSDXjNgDlbsqA3/8oSkkzNa8rTIiYsBTycenAggflK
	 cTK5Q4b1owlENZn+v1Rv1CcljLiSQXjUwhL2w8MvqEwmP4IP14hfq7rJ8tZ/ObonXaz/D
	 KmLr02v/SrnNw/+pZiAAstVtmnQzoNEktJMtAu+JOlti0aclbyBmv03K45U32xLsTiq+V
	 46FBtKY5024EbSTm6HCdgE+gp8Ll7AZxVcGfli3CO0CUDyhS8ksw9q+TIVCejHTz2Ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B63E01F00A13;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796462672;
	bh=OpjznW9JhrUspaCDguSHX7ThQOfg6IjZRj0/QOLB+xE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JfJRnck5kgB3Jm/4ehvpDMcEqc5Z1FSL0Ps1TZaiSe4yUZYMd9Xcp/8fsGMZoCIoR
	 qxIX5vBEoEJ06XFvUA1dxJPkeB828iPnLyUneuhecBf0mGs1gUcoW2Zxy4z9wAj+ZU
	 SSnS0CWJkoxbqmXsipbKmXGEbTg6WHL80jgBFpFTB1/OsyBMd14lBs8+5ZX229SEkS
	 gWqnAlkXkvrwyEiA485KGcThUEqAfJI9+/UFHRbnl0FO+wFk8W6j8ZpGVMlJCRw5hk
	 kzGJvcvMJci3TxN2fw0u98xGEpt/IbzNcqL6fILPFOuLoWo9fsFHKdHtQnbuD/oPgS
	 /mctR7/h/wDbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 44BCE50265;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 09:24:33 +0000
Subject: [PATCH v2 4/4] media: v4l2-jpeg: reject APP14 segments that are
 too short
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
Message-Id: <20261205-v4l2-jpeg-dht-rewind-v2-4-45a4131c9c7a@gmail.com>
References: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
In-Reply-To: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Mirela Rabulea <mirela.rabulea@nxp.com>, Ming Qian <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796462670; l=1228;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=7OzG51ieONq4kBeq1vecz3IwyN1HcpbWWB+7q/OG5do=;
 b=g3xWG269cI4lxay4fEKjxOoQHFj9bfZl7GqY7LFAiSWfOGDsNQb6HlEKWPR+S1FmenjCBjixu
 tI4zieiITlzAOYNah9zEvL2GRgfVX3l0UAaVvTWY9Iy1Ggbrf5VeWZm
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

A length below 2, or below 14 in an Adobe segment, makes the skip
count negative, and jpeg_skip() then moves the stream backwards.
Return -EINVAL for both.

Fixes: b8035f7988a8 ("media: Add parsing for APP14 data segment in jpeg helpers")
Fixes: 251c0ea6efd3 ("media: v4l2-jpeg: ignore the unknown APP14 marker")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/v4l2-core/v4l2-jpeg.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-jpeg.c b/drivers/media/v4l2-core/v4l2-jpeg.c
index 3951e4b56a32f..e64e8674e0253 100644
--- a/drivers/media/v4l2-core/v4l2-jpeg.c
+++ b/drivers/media/v4l2-core/v4l2-jpeg.c
@@ -577,6 +577,8 @@ static int jpeg_parse_app14_data(struct jpeg_stream *stream,
 	lp = jpeg_get_word_be(stream);
 	if (lp < 0)
 		return lp;
+	if (lp < 2)
+		return -EINVAL;
 
 	/* Check for "Adobe\0" in Ap1..6 */
 	if (stream->curr + 6 > stream->end ||
@@ -596,6 +598,9 @@ static int jpeg_parse_app14_data(struct jpeg_stream *stream,
 
 	/* skip the rest of the segment, this ensures at least it is complete */
 	skip = lp - 2 - 11 - 1;
+	if (skip < 0)
+		return -EINVAL;
+
 	return jpeg_skip(stream, skip);
 }
 

-- 
2.55.0


