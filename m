Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024483;
	b=PwF10r9ShuhkMMz/OJviOlRZ8hpuMZZfuY8/jmvptqmNS32mUa3k/Pv8NTozvGdu5C9p
	 0s2ZyUDSK4cXLEfOOCDr9kfzuLOeuFhlLc/YUDbrLdoTlJzImtWVses9f3nEJUUtwY+zA
	 KiIvkpWvluFwSmqikBtaWUh1lC9dcnJsxUSJMoZv6/7hnbQmRDdtxYmSCSTRURLKai//3
	 qhGVaIDLHVuxnOTnIb2vn1BmPn5tQres+kShhWBueWViG3V4orboMyhqjlPu5yufAOE62
	 Xd1dXrtAMpqRu1wTRALnpzSzkyLP6z1kS4rbvdMT7BxDi11MpTVwhCZxzWpcJjSGgDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024483;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AkTFvBFY1enYDojli5l9v4na9XxLgQQionwjhIoq0pY=;
	b=hW9RlTwBKhctXx2gS3g+Ut0dEjNzjCqDjeoEXb1ABQiXDWmLGKAgA5TOOmVSps6V5/02
	 vE94se8fFDbvDqNPt4oi+t0F1OFpzDA4Rfm9swlrE+fhVBzWWOCFjzft6aJfS+f7roH3q
	 Nnk7m915Bv3hvZygsOVLZPzH54HpFUJRA+DY0uZZHdNLd4i94o64a18Q2jcvJW0+Zth+P
	 rzesQ/0yrIqiH8W1kEed6yXOKB+bKMnf20faIXUrKAbj7q8dvrZNcxcoXMNiMGIOzc1bb
	 ASB8dKL58DCoOhPZyUIa67mFh5AqL7ahFHpRYLnY8+UyQEodhQRnErFhCp40VTVm0ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZ0Jbaja;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B35C606A69F;
	Wed, 23 Dec 2026 11:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZ0Jbaja
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798024483;
	b=mmlKfFjYNtgS4fHmyrB82o5eHiyusAOIye09vX5vAWqEAJLzerfr2cuYEDF17iezSItg
	 dDOGGIRr2BOBQ1Ajv4OGvlem4EGZa+ibmHPQFs3J7xKn7UAFa0zmmx59QO4ip2MWRVa26
	 jBofO1Cgf1eOoFkFrhPBpceRZWltAsRSCPZsMPRq3rEnpkAq/fiziHxTCCLjhzEP768tF
	 4DzJFr83ZerA5EZ/wDqH5GEJHEapX438BMOhJRce9PNNBg2gbdALLjtu3Vo9Sc4ZHRhFu
	 glPpNeu0XT2JOr2jWL0R9K9lfYye9S9/P48BU9M/xvzrXnDLKFcIh2+fCZ1FkSYp8kA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AkTFvBFY1enYDojli5l9v4na9XxLgQQionwjhIoq0pY=;
	b=FaFuxylQJD1vh/8AxZMpP8Q93YsIIFMYwg1h7Lwuod6REEfxNi1ornCNwCDWHyZ2Df6U
	 CaSMf7VoZCxrH0j/WgkOX+Xp5s1J/FP7yOb1hOpIz4HDgRGJuvvNmxPmHuB9MPgo4BZkL
	 KbF/APvpDYzC33iqEcYIS3BBJX2H+k4mk0g+/pEWc+2NoBe14IdEoJgCZXqYoS03UBRSn
	 Q/TDupA3T33URKDPPVNZKzSJALhL5OxzYNKzweZZzjK9zT4na5kLP6pfFA4erYN6LV4EZ
	 n0eB0/vb68cEbfD6PiQLHegXGB5x1a64aABML0/s3h8MWNHCvKUz55ed7/f8J0zlPIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDE371F000DC;
	Wed, 23 Dec 2026 11:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024483;
	bh=AkTFvBFY1enYDojli5l9v4na9XxLgQQionwjhIoq0pY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bZ0JbajaEZZr8H3uM7Mon0J5GWZw7mqM7XSAradnTIEhTY0SQSfcKIl70kF0cAXDA
	 EkOQkVFFdo6nZlBZiXdYkdKjnM+9/gXbdwbaTEXlRFpecdUhjKDnTs3+5Q+6DZiqTZ
	 Pya11iGgoh31sxO3rCtQITp9bv2S5vC1DoORNF9/uhvQtoAn1iCqcb9oevw3QWRe+0
	 ylqMFzneorbvYzCs/rpVFRuqrsgC5VsuI37+mrcTAKY7mdgZKxthzBLolsIcribLPs
	 0cbr53UHEHrE5SLD3V74SjOCYkzTDWQIB85ptlPU5hvHMQe3MwhjVI+1tqXmeOvvFX
	 FdTIaBmiOo4Dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78EF956F55;
	Wed, 23 Dec 2026 11:14:41 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 12:13:25 +0100
Subject: [PATCH v2 3/4] media: venus: add MSM8937 resources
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
Message-Id: <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
In-Reply-To: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798024477; l=4128;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=0ZwSH2IywInoKMmdqcBo+ws/Pr7jaL4yhFqpY5Vvx5o=;
 b=U5qEVDk8Pvg9vq34AjJbirhL6XNLWr+4O56N00nrvdFdpIRlbIPb2QkN8rKMDXc4XSFmqTHwu
 82hfrxsVsvjClJmBPjeJ9Wt/7k27vxgg4doPTZsO1pM8GLEbD43y7Ca
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add MSM8937 frequency table matching ftbl_vcodec0_clk_src_msm8937 with
worst-case encoding loads derived as floor(freq / 2316) from downstream
qcom,profile-enc (cycles-per-mb = 2316), downstream bandwidth tables for
encode and decode sorted descending with 10-bit columns zeroed (10-bit
is unsupported on MSM8937), and msm8937_res using HFI_VERSION_3XX, the
cx OPP power domain, and qcom/venus-3.0/venus.mbn, then register
qcom,msm8937-venus in venus_dt_match[].

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/media/platform/qcom/venus/core.c | 68 ++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ad10d9746..ac27ff209 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -753,6 +753,73 @@ static const struct venus_resources msm8916_res = {
 	.enc_nodename = "video-encoder",
 };
 
+/*
+ * Loads derived from downstream qcom,profile-enc (worst case: 2316 cycles/mb)
+ * as floor(freq / 2316); higher loads clamp to table[0].freq (360 MHz).
+ */
+static const struct freq_tbl msm8937_freq_table[] = {
+	{ 155440, 360000000 },
+	{ 138169, 320000000 },
+	{ 133234, 308571428 },
+	{ 103626, 240000000 },
+	{  71740, 166150000 },
+};
+
+static const struct bw_tbl msm8937_bw_table_enc[] = {
+	{ 244800, 841000, 0, 0, 0 },	/* 1080p @ 30 */
+	{ 216000, 740000, 0, 0, 0 },	/* 720p @ 60 */
+	{ 194400, 680000, 0, 0, 0 },	/* FWVGA @ 120 */
+	{ 144000, 496000, 0, 0, 0 },	/* VGA @ 120 */
+	{ 108000, 370000, 0, 0, 0 },	/* 720p @ 30 */
+	{  97200, 340000, 0, 0, 0 },	/* FWVGA @ 60 */
+	{  72000, 248000, 0, 0, 0 },	/* VGA @ 60 */
+	{  48600, 170000, 0, 0, 0 },	/* FWVGA @ 30 */
+	{  36000, 124000, 0, 0, 0 },	/* VGA @ 30 */
+	{  18000,  70000, 0, 0, 0 },	/* QVGA @ 60 */
+	{   9000,  35000, 0, 0, 0 },	/* QVGA @ 30 */
+};
+
+static const struct bw_tbl msm8937_bw_table_dec[] = {
+	{ 244800, 605000, 0, 0, 0 },	/* 1080p @ 30 */
+	{ 216000, 540000, 0, 0, 0 },	/* 720p @ 60 */
+	{ 194400, 484000, 0, 0, 0 },	/* FWVGA @ 120 */
+	{ 144000, 360000, 0, 0, 0 },	/* VGA @ 120 */
+	{ 108000, 270000, 0, 0, 0 },	/* 720p @ 30 */
+	{  97200, 242000, 0, 0, 0 },	/* FWVGA @ 60 */
+	{  72000, 180000, 0, 0, 0 },	/* VGA @ 60 */
+	{  48600, 121000, 0, 0, 0 },	/* FWVGA @ 30 */
+	{  36000,  90000, 0, 0, 0 },	/* VGA @ 30 */
+	{  18000,  45000, 0, 0, 0 },	/* HVGA @ 30 */
+};
+
+static const struct venus_resources msm8937_res = {
+	.freq_tbl = msm8937_freq_table,
+	.freq_tbl_size = ARRAY_SIZE(msm8937_freq_table),
+	.reg_tbl = msm8916_reg_preset,
+	.reg_tbl_size = ARRAY_SIZE(msm8916_reg_preset),
+	.bw_tbl_enc = msm8937_bw_table_enc,
+	.bw_tbl_enc_size = ARRAY_SIZE(msm8937_bw_table_enc),
+	.bw_tbl_dec = msm8937_bw_table_dec,
+	.bw_tbl_dec_size = ARRAY_SIZE(msm8937_bw_table_dec),
+	.clks = { "core", "iface", "bus", },
+	.clks_num = 3,
+	.vcodec_clks = { "vcodec0_core" },
+	.vcodec_clks_num = 1,
+	.vcodec_pmdomains = (const char *[]) { "venus", "vcodec0" },
+	.vcodec_pmdomains_num = 2,
+	.opp_pmdomain = (const char *[]) { "cx" },
+	.opp_pmdomain_num = 1,
+	.max_load = 352800, /* 1080p@30 + 720p@30 */
+	.hfi_version = HFI_VERSION_3XX,
+	.vmem_id = VIDC_RESOURCE_NONE,
+	.vmem_size = 0,
+	.vmem_addr = 0,
+	.dma_mask = 0xddc00000 - 1,
+	.fwname = "qcom/venus-3.0/venus.mbn",
+	.dec_nodename = "video-decoder",
+	.enc_nodename = "video-encoder",
+};
+
 static const struct freq_tbl msm8939_freq_table[] = {
 	{ 489600, 266670000 },	/* 1080p @ 60 */
 	{ 244800, 133330000 },	/* 1080p @ 30 */
@@ -1232,6 +1299,7 @@ static const struct venus_resources qcm2290_res = {
 
 static const struct of_device_id venus_dt_match[] = {
 	{ .compatible = "qcom,msm8916-venus", .data = &msm8916_res, },
+	{ .compatible = "qcom,msm8937-venus", .data = &msm8937_res, },
 	{ .compatible = "qcom,msm8939-venus", .data = &msm8939_res, },
 	{ .compatible = "qcom,msm8996-venus", .data = &msm8996_res, },
 	{ .compatible = "qcom,msm8998-venus", .data = &msm8998_res, },

-- 
2.56.1


