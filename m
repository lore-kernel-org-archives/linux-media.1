Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797144335;
	b=Bg0jgjHsgW8dPcmukG5hsvbiGZhHzS8DJMjdtKq0I7rv1QAbNw8xHWmHcCAzuYDkIzA1
	 2lrqhl02nfHXy0OBpbwL+QpRWJj0YbwUFZaEaHEJhZuRwGQWdhZLzsq48yOD1GVPXOd7a
	 u7SehV0NyBb2sCfvW5sxLs97JbBRU+0WC0om7KMSlsVHTlF9bh3cNfC0UkJeP9vBeiUvu
	 3fAC0CGUrTcjqZy4exozzVZpZVpz5r4/G/Cs78+G8FxQn/JZ3w5N9RSzGDYkN++HxjO3h
	 JNzNyCLqD0uusGYITlW1vjBLppati0b7vEaKWuBEBVUM9rWXjAlVKVr8L+iG+FZasUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144335;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2c47BorS1erR4hHH7g+FUg0iAvgyUcXv/a3/hsd+pEI=;
	b=PUu1Y6DhLjvk2op/ChMqQTF0wgvbMIA6Ts2KJnniuAihpJenMJW6Eu6yjqid6mQcjDzE
	 h6eDtWulUxX5JKN1tCcbFVPrWI+BW8iqJcFp+Ul5QAX8uFwO1YjEbDFUCbW3ZFQ1g1dZy
	 g9dDiNEhAiDHH/MtcXuqly3gKXI3XO/cxaLsr3bRGdwaHth4luuJBEqrppLVDXr3XB/vX
	 8Ocy1uAldhJyHOjVlEzW2f15aD+sSEd8PmhGLxKLX+/ERhdAUR8cUw9spNoYkSkzO37pc
	 qxJvYMcr931GFNYSR09FsWERb7J+Q5MRMtF//EF3ldm2hrZOD9Tibf6lSMTWVEMEm5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jS49iWch;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC5E606A32C;
	Sun, 13 Dec 2026 06:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jS49iWch
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797144335;
	b=jjaDNf8qQJ68/2FJoAoK+0kD52b/NxTbpTOFX8/BidMn+nSGQwKDFEUqzoxNmu2kwWCq
	 mYTgr0WAwPX/sdlXF1sxngHbklCm3v7zfnmMEfXwWGM+DjvYlQ/tlQpVE+s7hT1C4fCBa
	 XGHU5lN0ccxyko1P3lEFhByqrZl3FQLzmyvbH77oVG9wVJfc56P99k9OlnHtmdLYOzdAq
	 d30OsgUoQBwW0YkNdYZit/hC8YGWG7ThSNg+JdfwuRHCdWA1cOgRPpS1Z0Gsa+om5U8nj
	 bKysAqerFUP+tYjRgf84lzS8a9nL7buMOVr/CQ4db4QCNqcXOgDqmQQKSP/aRtg+EGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797144335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2c47BorS1erR4hHH7g+FUg0iAvgyUcXv/a3/hsd+pEI=;
	b=tdq5lv4O4o4FFoxylWiESyNbs6KFWkRftyotZ8Qf988hdh7RTqMXcl/gE68X3FpRWwff
	 GGiTPZebpn99TUtg3HexBsvyRzXQEchapr90HWByq2wlSM2myXlK/y/plTthYFYORra3X
	 ESFEDg2AiVIKuy01GCyzwsBFdGlpErUWYJC7HbxYtlxbF6m/1Fgx/N9e+GwCmcXXSNH1g
	 rAcbaUIPW02TP9s31TuNd5949qrSWwLe6LQ0vZH7s4l5PNYoBr3Jnc5xwqAdJAPHo0e7n
	 t+ik8SiIzyRpb7+lyOOHXL5FqRyjNQzNxHCqucI2HiR2RkXLvRhaykzr4OtZ7jNrFOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D94B81F01562;
	Sun, 13 Dec 2026 06:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797144335;
	bh=2c47BorS1erR4hHH7g+FUg0iAvgyUcXv/a3/hsd+pEI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jS49iWchHu1zLph21CwCr974h7KJG8xTZu92P/c9yFXbbxC45LKfwM+pihrkKLxrp
	 Us+srotGH4wKQvZMPUdb6ZPQv8qalvLI0hOhIl98+YM2f85/PzIbSKpE4L4fi4p72U
	 nBDXyZBANdHLk3Ugw+4bQWEdcZ4QN/9X3t912mVSgrTk9cwf4ncDuy8F+JK6hl6w8+
	 W51eOKV+++FMMNEf26RIxA7Gm2K0Y9a8G1gxXXHgC7hMMxHhl4gGyqIDDtgVVcnJ/s
	 TxNeUcNXGcexkMuWCzZ/hO+yoE42hgkHEeqH0GF4ted7wNrZMlg5Ux4UWbmfz5aSPg
	 e5Y5KrHr2RCZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69E6F5322F;
	Sun, 13 Dec 2026 06:45:34 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 14:45:33 +0800
Subject: [PATCH 1/3] media: venus: hfi: cap the SFR message to the data
 area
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
Message-Id: <20261213-venus-bounds-v1-1-3e2c1921ffad@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797144332; l=1551;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=mhLm8qTI4muPTq8I/7qTmOcSuQspA89lFWE1OlEQb2U=;
 b=A82EPzRZt1cuGBo5Ih8VzfvW8vt+Ct/5X/ykyLXUV6swucyl0AWTstMxFt0WHbZSnrFMPC8Sm
 ja7rGSBZAhpCeh3D7UG/+zsz2+PO1mwwPqcIdZUh6EkArbXx5gKwG+p
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

venus_sfr_print() caps the message size at ALIGNED_SFR_SIZE, but data[]
starts after the 4-byte buf_size field. If the message has no NUL,
memchr() reads up to 4 bytes past the SFR area and the NUL can be
written there.

Cap the size at ALIGNED_SFR_SIZE minus the header.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: d96d3f30c0f2 ("[media] media: venus: hfi: add Venus HFI files")
Fixes: f4b211714bcc ("media: venus: hfi: add a check to handle OOB in sfr region")
Cc: stable@vger.kernel.org
Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/media/platform/qcom/venus/hfi_venus.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/hfi_venus.c b/drivers/media/platform/qcom/venus/hfi_venus.c
index e7e4e78a186a..bd3a290270e9 100644
--- a/drivers/media/platform/qcom/venus/hfi_venus.c
+++ b/drivers/media/platform/qcom/venus/hfi_venus.c
@@ -1060,8 +1060,8 @@ static void venus_sfr_print(struct venus_hfi_device *hdev)
 	if (!size)
 		return;
 
-	if (size > ALIGNED_SFR_SIZE)
-		size = ALIGNED_SFR_SIZE;
+	if (size > ALIGNED_SFR_SIZE - sizeof(*sfr))
+		size = ALIGNED_SFR_SIZE - sizeof(*sfr);
 
 	p = memchr(sfr->data, '\0', size);
 	/*

-- 
2.34.1


