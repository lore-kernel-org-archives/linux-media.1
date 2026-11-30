Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079349;
	b=r/YHO6PQGju880PQJixf2Ai+Bu96uLkdj3J5wmxB7A4jCCywxn59ovJdCuBGypgO/StN
	 MkoY/dciwS+bCSXJbtMc/hy2mmvcvG2XoSH2DfW3umicNOL6frBnU7GhOHDd+3GzURkuN
	 hZZoH10g580kf48nQuVRcvS1JFfoCNPL0P/M8eZkKbXi5A38GhV55/hLlH6QTUzSWdB0C
	 ntrjuvlBa7rEHa7Mz+CvI+J32YLpk6RXq4nL7WnRyzdZqMnzKtvERmXXrj1nEwgw+Gg9Z
	 iapy2zzSxbPUoBEyAurqh8qsFytFTWitwFYswssVgwNUciMUYe/16vegkbUZmuoO1pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079349;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hgieZZTvIbhAPS7TI+g1xTIOLUFpWBYl88nEweLiHM=;
	b=V42COAeiBH8u2Sjb64kSyxOj3Gq/HwbFpetDe7HBEQD8y8446Hq4SRhtOf13744AbJU6
	 7To6YxJI5QR5icXhMd+e5O+flVHvXngZ1JYmiM9xR2LOpWnBrWLVTRf5OfHqmv46Pth1/
	 i//l46w2bc8XyfsYv+aP+xX9z6mkQkxA0tevO+pKoGOTm8xrdDC8WFLm8Ovk0aKESBTa7
	 KNjJJG4BaPB2Z75uCpDkMwksYAz/TwQ6ng1y444GYThJw35AH0Yjfcv8SnMiw0FRkl1f4
	 k2ekY6jAsOtaitvcLtrydRnCQhu8tLrSbY/+TOTEjcbOV1htOD4i7q0d7cLZ+quNmRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRsZS3Yd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE947606A31A
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 22:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRsZS3Yd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079348;
	b=ofCUiskCr0MhnG/xRx8UEi+/Ewrmm9PLX3LfIcJKmJRwVW6UbmBaIGsEv/a6/9uefCaB
	 v6HcWypc3XWkCLfTspadqBQT3zvTU6eMHnr+ltPiLaPyC8yHBUAuO4ilOO5TQ7Wwo6tqK
	 ZeKh1crS2+CbMBp7J6a1ncFH+tgglimnTYTvr3RvdQL+YxOfSnEAiP9hmvf99Syhr9bpP
	 1x6SOuQAYDFxSzXVSOsB9lDET5iy9UnVaAPMW1FvaxZ+PtiqSQQPcqdjOO+UUJu0d2Gg0
	 QnqJn7pDCCRixidGdJ6PpTMnBFiM6LOaz8hoW+Ud5LwpAyws/1mq7l+S3EYGr5SBZBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hgieZZTvIbhAPS7TI+g1xTIOLUFpWBYl88nEweLiHM=;
	b=ku/MYpj7c5KSUVUcEoh/dwkJtSue2Uip+8+l2Y2avi4IHLpg4jffXJ2fCx0dAT0RLuSS
	 YHXllvyN8MxgJtURwPPBw2OMQ1UCu6OQP900W7JFkVVnVkQC/79aKQjxWLCy5jg4m9rP4
	 ILquMHxvPZmFXAz1wDyEreX5ZglJ0WubaXc3UTPU/0+HuhVaR554S1iQlVsNtjparFec0
	 uk4FV91Mz8w8sIpQUO5hIO5WJbP2+jKgjqhW+zXi5qJndZ7ZeysDqeejp+AgwOPZxRK/W
	 YOqdKiYKU9GiGF43tw4nz0bjlWCL+gAl0IKJU/POLhGpubsBl9LcmdOLKunrntuu9Gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C7821F008A0;
	Mon, 30 Nov 2026 22:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079348;
	bh=7hgieZZTvIbhAPS7TI+g1xTIOLUFpWBYl88nEweLiHM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oRsZS3YdEZMUmHyFo5rC8dD8hkkJG67Mo7lVkgJCjolvp95RkReHMspGsKyE4R+y8
	 8fHqsd4UPglGLB55sAjL8eV0FvCgi7gPloBzbn4QHUW28sKukS6pcmiAqKZPTBbYsF
	 dyn/Lu/MOnBN75CdrAR3emjg8JRcFhOIFKNjhNDfbpxDZrrV1tGq5bLN/2PXgjWuJM
	 B2+lcD6/jtvh8jiy1R/seL232phG9JELbGyjKSVVLeibFdHAU0LyXa3qqev0qIEcAq
	 yPLSAFi4+yYdT4W2z3mF6zGszPGRJpu6Bfw3UDQ/Ki/r9zN1areNXQdzbLI8LiKFET
	 pPquPz+h1GE3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B974B4EAAD;
	Mon, 30 Nov 2026 22:55:40 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:55:38 +0400
Subject: [PATCH] media: i2c: alvium-csi2: Fix runtime PM put after failed
 resume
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
Message-Id: <20261201-s2p-c05-v1-1-1748d4115378@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3WKjAt1kA1NdQ8Mko8S0lMQUIxNjJaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tAC/OfTFrAAAA
X-Change-ID: 20261129-s2p-c05-11b2afdad243
To: Tommaso Merciai <tomm.merciai@gmail.com>, 
 Martin Hecht <mhecht73@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079339; l=1503;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=GjhbnbuHmoWymt+rxTSlJK6tfWM2ZuHYH3q3QXAD66Y=;
 b=ruL+2VeZu1egF/p//wnsQYCxqIYRampCRUCuPJ0XeUN84zFGPoC+kRLSHNNuIVYUkfmVGfFfr
 2wsKOV7zHEcCc9bRGSfBXRDbMInPOBr04Cg7raYSiyW4AUCN1i9kngo
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

When pm_runtime_resume_and_get() fails in alvium_s_stream(), the code
jumps to the out label, which calls pm_runtime_put(). The usage count
was not taken, so it would be dropped once more than it was raised.

The path is not reachable today, because probe never drops its runtime
PM reference and the resume cannot fail. Fix it so that the error path
is correct on its own.

Unlock the state and return the error directly in that case.

Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/media/i2c/alvium-csi2.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/alvium-csi2.c b/drivers/media/i2c/alvium-csi2.c
index 1fc8c5e8c86b..0afa171456ab 100644
--- a/drivers/media/i2c/alvium-csi2.c
+++ b/drivers/media/i2c/alvium-csi2.c
@@ -1819,8 +1819,10 @@ static int alvium_s_stream(struct v4l2_subdev *sd, int enable)
 
 	if (enable) {
 		ret = pm_runtime_resume_and_get(&client->dev);
-		if (ret < 0)
-			goto out;
+		if (ret < 0) {
+			v4l2_subdev_unlock_state(state);
+			return ret;
+		}
 
 		ret = __v4l2_ctrl_handler_setup(&alvium->ctrls.handler);
 		if (ret)

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c05-11b2afdad243

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


