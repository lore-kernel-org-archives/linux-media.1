Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264646;
	b=fytth56NLmzoAzIsNbWeB+Aqg1RVFnA2bhNJPVQDjhGk0U/BmORv+Z0XZvrlTVuZ9hct
	 nYxspXjFeSx/B8BP8zumjHVDVAFgbvApvvKYcclEttV4URzThtFsKaNQzLEzG821lOa2F
	 rdeBU/jemFsghxmEDXc0GHeqpThHZStesv+y3TzJFhGW2Q5PlMZiH5ZiBcE3w6JSP4LWX
	 FwE8nKnBStvRyIGEKAGxZyqoU01T53L22+MmXElCu0ni238BCaBogV14rgyWrlGXE20t/
	 IIrwehuF9KnR013H4Jf+n/tT9cXhb579W+H5nkdhGWLYNmRK4peceVmd3ZqA99k9Saw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264646;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qu2nKTnGvv9p3wRHNg7XTDrH6/kzqiNboBg3aRI6HZU=;
	b=xaYwpjIDE+G+Q29Z3bfW1nriXx7r2fUOz45txVdJlaIU5e2FXtqB0qRJIAC1Ow11ErQx
	 xYXCo/QWisIZ+C0NVYCiSFCCurFOguUHjwGP2/wwH7299KskEUW3cO6+jnYuCRtRUDghq
	 DrxFMk7FJ9mzgLbNLvdxjWDylktmk1J4Gbkf+KC+R+PaE2VBMU4LkpAY1cjtZavihSbQ6
	 Jo/XItwelqXoHLTaUjllCYLUBMHgbmtMJ9BWNGeJDaHb20xOk6wfEA9FqvGGZ7w/vfbyC
	 kJkJGBmmEYX6vJ70r7mOXxw1zAH8YNfJlItyNcfdt1GweV3TceMLJBJRvEQuY5AK92w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEppotOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B31E606A322;
	Thu,  3 Dec 2026 02:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEppotOw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264645;
	b=iiLIQOeiEAvmn6Fnp7gAZpHM/IS6Uy/Qe4uEBQGHV56Hfn/ZaxLlqv7JMpypZTquw4Qf
	 B8SJrtqlDwu6cyKrj0TekOST499tFcabzNukUzdbbc0UtzKY15i6iFCY5a/SmYjJ0HeDb
	 kWrVmTH52UeKLL2PtKwo+79vKr12Tlxl0Mt2W3ty9Dp9qpJ6eE4/2x9rQJvqhrK5954XU
	 KSX6gtxKkek6WIlmpZ2SVReBIF0eOuCQLpRf8ik1F8bvR8pPPji4KoUNmwE4GgmB7FdXB
	 2jboI7NZxhU54Al1UXUBmp6ubMLZ0IkIny27i2V4U2gqGyCuQUy5YX7U7ZjiVOaWWsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qu2nKTnGvv9p3wRHNg7XTDrH6/kzqiNboBg3aRI6HZU=;
	b=FJ+lF2dIYRoqzRNGvtuA2SS3mQNg8KBJpUPCsKCeUqXPQs6ukQdrI12bx7O5zRmf6Z6V
	 NB1LpEiDo8TVijek1jECd1L/cB4ourAOziRKnz5SryS5tU2MwU3BBHD0tIAvaleUdddfE
	 M7abKCo4dgaTvwFBWWUtiKGcrByoh1FLQIvLlwQDnkJz/WiEPpo+x4tOXmJItXjXvlGD6
	 hXqSEWZRyUZyYnb9MTaZ5WokBp5H6OX6X0AMtgnYHVP0Fv0AdvM47KJVcxw9V5O9DJ+LO
	 EELHWQARDUuUa0lBHHAT5vMYfnpUrQEso6NGZ2Wajaqdrqd7oDHWANarXOf0oljQFEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6247E1F00893;
	Thu,  3 Dec 2026 02:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264645;
	bh=Qu2nKTnGvv9p3wRHNg7XTDrH6/kzqiNboBg3aRI6HZU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZEppotOwviFXxf5pQMUDneupVRv6x1WVSVqaO0Nz04cLH8+r3Sn2w5fTa4Q1o25D/
	 ysBwewyDumpRGlGt3y+nc6ay11Z1w24WgqtSe5Q2i/hUMZ5qZNOrV4fE9/nvGj6MZL
	 FlKY+1KLVKcAkf/fEBKalS1Mygptq7Umefzl/HIGm2yYhd5u3VieW0gKMKyA1yDcSW
	 HUjE8h3nENF8Q5Fq3W30+4YPkfFqkIQeOrZ3EJG6wHHDdOwA/pt+CG8z/c8Zodl4eg
	 GNU+fe4xbjMMQTTB5GNffM+uC5ZO6dG38H/aMq4lzMEfKTZtNuFWq6uC/itp2ln6X5
	 M10UTbEF2ohtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E64064F74B;
	Thu,  3 Dec 2026 02:24:04 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 02 Dec 2026 20:24:05 -0600
Subject: [PATCH] media: stm32: csi: add missing SBGGR 10/12/14 bit formats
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
Message-Id: <20261202-kbug-l1928-v1-1-29f5428e8cd4@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAMTSEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbnVSarptjaGlkoWtgnJhkmmyckmSZaKoE1FBQlJqWWQE2LDoWwi8
 uTcpKTS4BmaBUWwsA6j92/G4AAAA=
X-Change-ID: 20261202-kbug-l1928-03ab5c3db9a5
To: Alain Volmat <alain.volmat@foss.st.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-media@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264644; l=2710;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=P1Xo8amyXvmHRiegqmynjOugmLG8g4EBTots5RM/NbQ=;
 b=hdf8CjyrPlrCAkF8WImDyjAkcSgnbg6B1Vb7SyXaIFfQJYzZ0XOZmXodouwmvQubeRCSvYxIL
 x0lQ5jOCXzPBBzmAzEa8CHdOSIH5NvsWh1c388ugHViJZcc3NJ87tRq
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

The stm32_csi_formats[] table lists SRGGB10_1X10, SRGGB12_1X12 and
SRGGB14_1X14 twice each, as both the first and the last entry of the
10, 12 and 14 bit Bayer groups, while the SBGGR variants are absent.
The 8 bit group correctly starts with SBGGR8_1X8.

As a result the SBGGR 10, 12 and 14 bit media bus codes are not
enumerated, and stm32_csi_set_pad_format() replaces them with the
default format since they are not found in the table, so a sensor
producing such formats cannot be used with the CSI.

Replace the first SRGGB entry of each group with the SBGGR one.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: dcb0f4c16be5 ("media: stm32: csi: addition of the STM32 CSI driver")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/platform/st/stm32/stm32-csi.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/platform/st/stm32/stm32-csi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index e71142634a17..e7e8b9f22a33 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -228,17 +228,17 @@ static const struct stm32_csi_fmts stm32_csi_formats[] = {
 	FMT_MBUS_DT_DTFMT_BPP(SGRBG8_1X8, RAW8, BPP8, 8),
 	FMT_MBUS_DT_DTFMT_BPP(SRGGB8_1X8, RAW8, BPP8, 8),
 	/* 10 bit */
-	FMT_MBUS_DT_DTFMT_BPP(SRGGB10_1X10, RAW10, BPP10, 10),
+	FMT_MBUS_DT_DTFMT_BPP(SBGGR10_1X10, RAW10, BPP10, 10),
 	FMT_MBUS_DT_DTFMT_BPP(SGBRG10_1X10, RAW10, BPP10, 10),
 	FMT_MBUS_DT_DTFMT_BPP(SGRBG10_1X10, RAW10, BPP10, 10),
 	FMT_MBUS_DT_DTFMT_BPP(SRGGB10_1X10, RAW10, BPP10, 10),
 	/* 12 bit */
-	FMT_MBUS_DT_DTFMT_BPP(SRGGB12_1X12, RAW12, BPP12, 12),
+	FMT_MBUS_DT_DTFMT_BPP(SBGGR12_1X12, RAW12, BPP12, 12),
 	FMT_MBUS_DT_DTFMT_BPP(SGBRG12_1X12, RAW12, BPP12, 12),
 	FMT_MBUS_DT_DTFMT_BPP(SGRBG12_1X12, RAW12, BPP12, 12),
 	FMT_MBUS_DT_DTFMT_BPP(SRGGB12_1X12, RAW12, BPP12, 12),
 	/* 14 bit */
-	FMT_MBUS_DT_DTFMT_BPP(SRGGB14_1X14, RAW14, BPP14, 14),
+	FMT_MBUS_DT_DTFMT_BPP(SBGGR14_1X14, RAW14, BPP14, 14),
 	FMT_MBUS_DT_DTFMT_BPP(SGBRG14_1X14, RAW14, BPP14, 14),
 	FMT_MBUS_DT_DTFMT_BPP(SGRBG14_1X14, RAW14, BPP14, 14),
 	FMT_MBUS_DT_DTFMT_BPP(SRGGB14_1X14, RAW14, BPP14, 14),

---
base-commit: 37760be5a04b538bbd25099000e37d3208c27efe
change-id: 20261202-kbug-l1928-03ab5c3db9a5

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


