Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733840;
	b=nPM2ji+Wov5SrhsA1sayIDSZOFOWv+xfAIVEYRwv8SBkJ/UBfSzFenO752J26Ir3gqcw
	 bZ+BaAA/+o+DwAeLKcfhajPcczlvdE7k0cPtdPnj4WyxP292VLnKjfAn/FpWpoCVo0r/y
	 TM9m+2TwucP8VRcJfiJvIH9kYlrCB9sl2Jd0Fqm4gNYwSbGqrZJNV1xLa2cJwI2LP5dBN
	 TURN2PjO1aMHUPsE0FC7D7eudyExA074C/zabkzY4ti04if+rnT9uuDh88BIXaz1UgrAM
	 xlUg8rFRvZWu8Qq13hMb2s42986epPdZRDM5hBWgYEAiIlgDZZRIoooL8s9v+S53KOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WvOKgRfUyN4D8Iu2/365fFDJuTmqj0YF/zGhzIx3KEo=;
	b=aSOoVBYF3CPh20+vljrwL9VRM8CQkZdupTERRJBlStDzFTj96QYO7ajGddKkZ/+dH81j
	 8TFCgLaGRvS1NbTOkSduzHcLuEyzqDn+veY0Hv8JkPD3pSKJHFG86D2qvUcIoYq5+kjvf
	 KrhgqLXRIYcUy4zeKy/QbziO6oBS2tKqvhQjM8d1a3WsDuc35MaGsCMEH9MJXZO62rsiL
	 07pUV5Hk4RN+6aYYHfeFak+FMNbPmrrT5KlqVL+MdbkjXqS9hUi+uQ3lMjvD11uJYTTym
	 jjBbgitcUewOxu0+jUTVr8jjezTnZkBhasn0mkqdNzsfK4d14wHWNN3tYIhlGmoaoKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsm5y36j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6CE606A33E
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 12:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsm5y36j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796733840;
	b=QSTaosIBJXLUXyP6nQ+0pAP4qdSxxw/b6sBEcOq5sZePMMFC77Rub9odcIXobO87Ijzb
	 yQ2ERPX7ScZ823JD/YtlEWxPmcjzUDqw5TplEoPiTt8116G9a+ybGpppZ/10hcPgz4Icp
	 CS9bJzf1v1obhG6uZsIn/K2qG8Yb6PxjYunUp9nCbNG6mT4SgNCI5yOzBQ4V/uWDpbw62
	 WRh5nm5KR2ben5E98QcMt8eIeU20wtzcKyStCYZMGZdxBt0oms2W0FgYwxeOf7HBOBe1/
	 CBLc7p6kjMB3K5VgZYh13GjegsKxF4MBybcHMAofRJusXUR8WKYNhnv0uoy6Z1uKo0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796733840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WvOKgRfUyN4D8Iu2/365fFDJuTmqj0YF/zGhzIx3KEo=;
	b=DuUvwjlykB0qR1CnvGlbLbcPjGfPDJREq3aMvlWzUVykF0d7mBDJcDrI2ul80OFFV+J1
	 2HiJvOgxwDa/UmtBXoYAw9KG1P2hy9nfvnrWam7fD4YVlc4Mv+k5dSTHkKwApLis2WZV/
	 fN7KxSMkwkhBySWzgb+kSqeQGQHuDUMjA/4MZP8CKNAXKH/ov2JPCPoAPLVcK+2OQpQ7N
	 JXoE3F3Jvfn04N7D/dbydGLTUXn8M4TrLK9CFSxmxKaHcJGB5uUoDvkrbuKz3FQDH2mQZ
	 Y37Tsba7lrF778utYz7Zc5BQItoCTtBaql/pOmVgszuZafYmXs8n3MykVdOHnYArXtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBC101F00A15;
	Tue,  8 Dec 2026 12:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733840;
	bh=WvOKgRfUyN4D8Iu2/365fFDJuTmqj0YF/zGhzIx3KEo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hsm5y36jgEJFLgYiCC6Q0+YfL7pjqkEFnv4xKvpm7/R1lMSaPUCETCqlc64OyEu4Z
	 4Kmdc5jqn6Q6K94qy6Bpa93+aWckByP+QHlnsGiYU03GnDnSqUsSFUDXkthhIikd1a
	 orqtd1sjF7JuzWoGCW8rQxXnfdJjF8zNGG79af4+cQLJO+97XcaV9K2MIFrLMtPlRi
	 wPCDJ165azwkqqrIQ7+LNUVyrStSKaaAB7Ajnf9dXWX2n8boKcQ7OXBDjbBT7q/vmt
	 vd54DQhRZjtvJCDDYEZFrpYWsBpraY4N2bfW2BchD6dBQdbv79FvAEhXxLqAnEGOTL
	 Rk2qvdspVj1xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79B865134C;
	Tue,  8 Dec 2026 12:43:59 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:44:00 +0800
Subject: [PATCH 3/3] media: chips-media: wave5: Check the decoder frame
 buffer count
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
Message-Id: <20261208-wave5-fw-values-v1-3-95e26d68152b@gmail.com>
References: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
In-Reply-To: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>, 
 Jackson Lee <jackson.lee@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796733837; l=1900;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=JIQmCTbZq/j06D4ds/3ho9KoMB+/EEfJgTTqXkpcEjU=;
 b=zmId7nVNWyJMkIbXiGJvyjNGJT37pR/bD5HCBfvJDfTF2IJnh32dj0inPttS/sfxirhaDG2Is
 hmqUfflpwjyBlsKrJ9c1hkTVBjIKtcsw6D1ZSezWwslV6TNEy1+UJho
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

wave5_prepare_fb() fills fbc_buf_count entries of inst->frame_buf and
then one per ready capture buffer. It checks both counts against
WAVE5_MAX_FBS only after that. fbc_buf_count is the firmware value
W5_RET_DEC_NUM_REQUIRED_FB plus one. With a value of 32 and 32 capture
buffers queued, the second loop writes frame_buf[64], one entry past
the array. That entry overlaps frame_vbuf[0..2], whose buffers are
later freed with wrong addresses.

Check both counts before the loops.

Noticed during an LLM-assisted review. Reproduced in a userspace
harness under AddressSanitizer. Not tested on hardware.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260604021903.328321F00893@smtp.kernel.org/
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 86bc36ee17fd..c915277c3489 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -1027,6 +1027,9 @@ static int wave5_prepare_fb(struct vpu_instance *inst)
 	linear_num = v4l2_m2m_num_dst_bufs_ready(m2m_ctx);
 	non_linear_num = inst->fbc_buf_count;
 
+	if (non_linear_num >= WAVE5_MAX_FBS || linear_num >= WAVE5_MAX_FBS)
+		return -EINVAL;
+
 	for (i = 0; i < non_linear_num; i++) {
 		struct frame_buffer *frame = &inst->frame_buf[i];
 		struct vpu_buf *vframe = &inst->frame_vbuf[i];

-- 
2.34.1


