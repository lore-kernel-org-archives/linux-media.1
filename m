Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733840;
	b=KxpEsvwL9nsdjevsbwg4etXK6wOKfelSsmjRwbHPsMvC0xtNcGwsdRxRA9/+aMOTXzLP
	 ZHrAmmM0ft2+WJGvkLR8My2npMfEDhRzVdMcOFe+ehBu5Bu4geO+JoqzWRboZHF1hux2e
	 cEbne9NK8WxlhhJhoX6Brundx6i2I7134Htm3hlhaeKIfi8nJRAV0nywE4FFQvXMs7ka7
	 q5eTULepmJZYaaZU0AVRYXXul1obT0XMg2lYoMNHke25eIoztDhMJKONsIfgMfP3KO77G
	 7yY4N3LAVc6LXod4AFkbKbO/bBYVtTP2G1rNb3rWZ6D0sdsKxQUYms0Rtl7Dp83eu/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jwU69+1jxY7NLHbDaPScjB2hUl//KFLZSnflDWf8P6o=;
	b=F9oR1Z29+CbUm8SjHM9+z4gACLUcwNoHQsVpX6fb18Gfg7iWOB9GdXsal2fmMlU0M4Rv
	 6xj+jCMuluMR7x7CMqBlZbjXoKTwGsjAY++qUhyVWEPpbl27ajkMR0pcFI+x0uLxOgSMB
	 ZGzb+0yaI5or6MEV4Pb3Sjbvyjx6Bz7sBxbei8r3NWi6la5gDhcihCshtFJ1xs0QC/Iql
	 8PzXrAM8Vb4wVhlJ4aeowTOk8ThR7DnsKdNNl2IVr4BKkGKp+FEcmsgcja7MIH9Cy3n2T
	 z+r8ZeijXMukqC+4OOZOmSAsFaOGBqZi9k3KVTZ+M9Ela6fJ1LQvX7S9M6stto2yWHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3mR1n33;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2064606A33C
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 12:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3mR1n33
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796733840;
	b=CoSxAIdvsd7dEbDjK7sG5On4uf4k4O8eTtcm68Em0fxh1rS3qYTUDMMU6GnFqX1hFoqH
	 r2greTc5XJd/jAw9WcZuoGCFZ8zpVF3x7kjyuCkRbf1In2DGkO7WYnjunhbHHQptpIPJB
	 jr7vQLkrAkQYNwbcrZwk1C7kKNzXjVZKXbQh2xtYflzoqzRyBMxoBKZ1MaRH2HRky9aCL
	 E9r0V90SeqsiT8d38Xr0Y+H3c0lHvH4LjsnfRWI/7DvJlXTU5Bpi6oIw5C/3ruAJfSuYw
	 4YPKN9mWjlnzobU5+mNjEcE1TkEGbvX4guzXcjxjNmPt80E33TV5nDQjKC5SNobSL+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796733840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jwU69+1jxY7NLHbDaPScjB2hUl//KFLZSnflDWf8P6o=;
	b=yVQ3I4ALZU+dIT8sYGzwbLBLaqIHnUcvKceMk3cG2QDb8h9lzOpcgO34k4o+2bkmkYvx
	 s0+KEu2DuNUz6wJRZ+YwDlc+bsDbpOUMcIUmpb+FrnfQFddSm87ozexl6/xtVoQpLQ4X9
	 lGPFLFiw/SURTwQN4kkCvzYYweN59gAGa2AePxzN+0/mpXyfJ44jqjQRSOrq5O6SyU3wQ
	 Lr8j6CFYL2mpSK0rm49apfgLdVJMR7PUHI9gx7yhcyFXfd6Wd2Y0z48hYIYjbnbVaaKFt
	 qVlMZVB61+qOHpJjH8kqRpZLZkgynQnqbaKCu/IEV/OQ/cIkL3iF8W8d/GyNrSnIsMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1D561F00A07;
	Tue,  8 Dec 2026 12:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733840;
	bh=jwU69+1jxY7NLHbDaPScjB2hUl//KFLZSnflDWf8P6o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U3mR1n33lo04TlG96t0m84/bjrtnf398ydVW3XM4BuRdNMZEEkMKEriqYT4IYZj+1
	 Y9xXkmL88o/HIU38dFulW1P+GF3hKdoRvL53E9wtGtUunkF5o8D9b8BlUDpP32VExS
	 4LU1lv8VR26wr6KDPQQgFviHrLx+pIXG9xLaiGJiLcqY21RYuCpkEo5I5ZiK4dsDng
	 5CJ1Wk0TGStxmnebJ43PGY4/ok946yfEwvt3veoluAAFAmdAOemT9mXgdKgwxQQPYg
	 i8cof1chyciDOKlILyEU1wfBSyhScwBBej0yzoB3UJenL1HUAV5b0cgS6APJFYAdRl
	 hpjL4V6ynNipQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5099251348;
	Tue,  8 Dec 2026 12:43:59 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:43:59 +0800
Subject: [PATCH 2/3] media: chips-media: wave5: Check the encoder source
 index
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
Message-Id: <20261208-wave5-fw-values-v1-2-95e26d68152b@gmail.com>
References: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
In-Reply-To: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>, 
 Jackson Lee <jackson.lee@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796733837; l=1651;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=lKVgLgfQxqIqgyT7w3fRuwDkLkVCdoehz3AsYxyNrLM=;
 b=K5LwIJpfbQRO5Wp/TZsRbmVkEt/Hv0mYxT23MAQNhDibgV47shWZlo/IzVXziG9+jkUHwxsYD
 CRgJcNxgH2cD8raA8660Xws1Wpr1DY3CUlFwJKDMupoL12f1s5KTM7r
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

wave5_vpu_enc_get_output_info() indexes pts_map with the value of the
W5_RET_ENC_USED_SRC_IDX register and does not check it. pts_map has 32
entries and the value is a signed 32-bit number, so the read can land
far outside the allocation. Only a dev_dbg() uses what is read.

Skip the read for an index outside the array. Report a pts of 0 when
the read is skipped.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 45d1a2b93277 ("media: chips-media: wave5: Add vpuapi layer")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/platform/chips-media/wave5/wave5-vpuapi.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
index 4c1842f02c88..1d5805e78931 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
@@ -914,8 +914,11 @@ int wave5_vpu_enc_get_output_info(struct vpu_instance *inst, struct enc_output_i
 		goto unlock;
 	}
 
-	if (info->recon_frame_index >= 0)
+	if (info->recon_frame_index >= 0 && info->enc_src_idx >= 0 &&
+	    info->enc_src_idx < ARRAY_SIZE(p_enc_info->pts_map))
 		info->pts = p_enc_info->pts_map[info->enc_src_idx];
+	else
+		info->pts = 0;
 
 unlock:
 	mutex_unlock(&vpu_dev->hw_lock);

-- 
2.34.1


