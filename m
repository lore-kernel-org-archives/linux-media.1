Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797144336;
	b=OHXv9J88kVuU4BP1VueZ08zdUYTL97AkONYvEE6YjNqmsTuigQn+BpRcC3Q6ylfIGp3F
	 iVbv+syndoUIIPsSUQ602M70wQNHm4sO0l8GJk9CqWLs9kvFW0vcblhR7WNTgcezElau1
	 fPx2I4BHcirF6ZaTDxGjSEENbO7J/QoM+qHRh1pasK1d9FPRCRxiBHaB2MnhxANH37Nh7
	 EgfWamoDeHr/2dpB/RC4AbnKpmZ7HBYhI437oiqgPG+2YLlbhsHQ/ySFwOAiPcdKn6QVM
	 n3HM8+zPtwYHrkhT9OSh4QJ9XGPdpeQEsQSpL69QUn5s7oONUIepdlPUOfs3YX/RRHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UHqZqaGs+8Z0Mmg2uDxHOmPPr/t7j3Oi36zL0pr4DxM=;
	b=JdPPPcI8tIQmnVOWlx1VGzkMpT5d8xBkU4pySXLQGGnrkz0yDqnl9tt8341B3z5xRnkX
	 SK9jYnWOK2mnGgqZM+1uQuO6SIX0V8qyNz+ZUJUwRWTBZqkUQRhZxMAufkoaoqyhomAu4
	 oNv/dZMBgHhr7zW0NRDxfTq9lcdl9tvk8eVANAgTNw26f1d00pyCm3aFiJBPrVY+3c7uH
	 /PmwjBguQQWU1sHgm6GcS6waZnqHnWwgs+xMPp9gp5oIFMQ2j/OpyoXhXFEz+Keu1lOte
	 U9v2Vycdg1kUwLhgPbmt61FF1PsAE6o8D5m/jYAO11kxEIrBMtnfRR9vJYhqa7S/Vlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DueT1L3x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D3C9606A681;
	Sun, 13 Dec 2026 06:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DueT1L3x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797144336;
	b=xC+nUXBOSG0H+IW7SK2i6FigYXmUM1DcsXTm1iTBKBbCc1TW6O4hHF7vJx5LSsnaGa9e
	 qCzbQ+1d7mrY/jd/u362MIDq4DxNBmQABXXb/ZWzRhe+T4+83NuUmWZJLAPLRBr8rupLl
	 I4Wolcgvs6lygRIGs5YCiDKTM1XpVnW7cxEigBG1r7Q0MKGwjSAj/UYXMdiySUH1ogvoO
	 SGSfZ/ObxEAH0atkX7kq8awX8kUfWj9JjsKvIzrvOkuaCj68sK84siMO5TBnW6D8beCTI
	 dLqECs9NBgudY5BZ+nQgJWvv2P0T9HkT1DwJ504e800DjczgruwDR/gsMiEvLmx0PjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797144336;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UHqZqaGs+8Z0Mmg2uDxHOmPPr/t7j3Oi36zL0pr4DxM=;
	b=wQ5/BSXpo0I//BqBBbSU+uDn3qH1cbWbgG4L50iFlQ9h/czxfko2afTuHZjb2fCdPeYf
	 GPuGcX3ihCRJKfECAjS9aLhfi1/9TdjXFhuhWfoL12HT3VDBFsGYGIO0kakynCsiJGeGk
	 gvrd6inACht7QSpEMHMp/T3LcnGqb3DjoLSy5uksxArWPCy9EZ5zIYJQV1ZIVULN8H9dX
	 5FrIxdfKfOXtzGnl5MnxU9Q9DPPXPGE7HJgHew0CfeWq2LRLWjkE9Pzc90yDzoQHQ7+GF
	 CDAK7cp0Kcqud/Pzi7ytPJaZ+cry2pqtL+89rDt8o3DM+Z5ZKaz0sZ6rslgA9CV6jbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 460E41F01566;
	Sun, 13 Dec 2026 06:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144336;
	bh=UHqZqaGs+8Z0Mmg2uDxHOmPPr/t7j3Oi36zL0pr4DxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DueT1L3xBBxEkBfGrIyx2i2RU5+uD/Y8B9Rv3A6CgfLUEq5h0VkqbkEliecbRT7Tx
	 mlzKJjcPgxYd2wuvz8Gezn6EfVvyfu5k30ZqWAmfT70y1AieOQVu3AmpMyq79WYwi9
	 VZ3pvaQd8mhrQGMwwb5wvcAIzp8wapk4zGKo5kd7NfVHVgrkKE1nSsvxxRCPDFWwJD
	 nJGfcsx3EUsnW8ZGq03lNi2Hzo1GpJLrXqvM3T5TMAfJ2ulMOAfwkSAtdXpMxH14sy
	 iCXBwHqQxxLbUKi53a9iaXHjbWmkg5/ELX4w9wWFab6hCfTFL7XBZxM0oQbDfhcj+K
	 WpS6yNcVzqnUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB5DF53245;
	Sun, 13 Dec 2026 06:45:34 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 14:45:35 +0800
Subject: [PATCH 3/3] media: venus: pm_helpers: bound the payload loop by
 the array size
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
Message-Id: <20261213-venus-bounds-v1-3-3e2c1921ffad@gmail.com>
References: <20261213-venus-bounds-v1-0-3e2c1921ffad@gmail.com>
In-Reply-To: <20261213-venus-bounds-v1-0-3e2c1921ffad@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Stanimir Varbanov <stanimir.k.varbanov@gmail.com>, 
 Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797144332; l=1668;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=1QUir+RzOoaQT0qVOBuHQpHy6hVl+ds1Lg2WgpXS4hk=;
 b=tfeHHRN+OjQxuB4vvCznosMUZkIZizmeIg9CHT0d+SDOa0y/LJa/EUFryWioIfN+YSpm1mnoi
 ah3Au0RiC/MB8Liqy8J769W/f99hNC8Osus/sarQxvLYRysaJXXdLnq
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

load_scale_v4() reads inst->payloads[], which has 32 entries, up to
inst->num_input_bufs. On HFI v4, when the firmware asks for more than
32 input buffers, VIDIOC_REQBUFS fails, but num_input_bufs keeps that
count. Freeing the buffers of the failed request releases the session,
and the loop then reads past the array.

Stop the loop at the end of the array.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under UBSan and AddressSanitizer. Not tested on
hardware.

Fixes: fd1ee315dcd4 ("media: venus: cache vb payload to be used by clock scaling")
Cc: stable@vger.kernel.org
Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4f6d..bcd199f94907 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -1243,7 +1243,8 @@ static int load_scale_v4(struct venus_inst *inst)
 	struct dev_pm_opp *opp;
 	int i, ret = 0;
 
-	for (i = 0; i < inst->num_input_bufs; i++)
+	for (i = 0; i < min_t(unsigned int, inst->num_input_bufs,
+			      ARRAY_SIZE(inst->payloads)); i++)
 		filled_len = max(filled_len, inst->payloads[i]);
 
 	if (inst->session_type == VIDC_SESSION_TYPE_DEC && !filled_len)

-- 
2.34.1


