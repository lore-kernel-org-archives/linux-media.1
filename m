Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098622;
	b=upboNmp6Rx4hDwJYpCqsxF/4I9KmqKEe5oQY7lZyDq4AIvcBNEG8qP42IdXfv1xAmaEK
	 S6AxTZfGbBp1NquJQdjOsVT0ZzxZYt/BXNTbAHuPkrrUEotWXvPGxFseZHF+MTGuwGGXC
	 veQTtY7DPUuzqVc4xgU/ZxC6UR9FJPFZeEowiM/ZIyI3jpKaLN9OKrhPQC/B8IbCbIewe
	 /D6vMfFqytfbAa5OSzOmz7+lsKJPohri63AAaBqVM+vhJewNQMMUdAMB5WmJ+0Padw0pU
	 THWpI31yZiKcLvbik6Nl8zqenPT6V5pplsyHCO/Bpks4nRocYRS73Z0afaNque6TPag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098622;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JGkSH6EB49Is2o3rY9Gysi6JMVTLMf1JDP5y15DXY0A=;
	b=x4SyA94i+GlEEzYVj6Itp8w/fijIspegSfQJgBBnYMnqZXAMw7LQTR0VtSiLfqdcY5qa
	 12i3W/worDxHGpWHrk/va6BDs5L4hw74xt4fEtmLvYo1dd2Nt9kkbr/KR3fuWsFtFw3u/
	 gIXxTO9u33R1MzS2VdkwQW/3AIrnj1qNyE522j96toq+Vr8TdvLat6xxEB5wbG/G1ml3J
	 5dlPlW01tCawgQkZvRtl+kwmImktI2wDajbI9Zlue4fMk4bfN0krrSMPr8GzlOp0rUNeN
	 VCNY9PLaU9owkr6ah8zH79HT/WxYiKX4tWa8L/IsIL2yzomOhxrLthHPTG0imhsc6dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLWf5bbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A336606A6A3;
	Thu, 24 Dec 2026 07:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLWf5bbL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098622;
	b=eqz211Biur0MV0XO/kOA+fzHFJ71YTdMzRwgdckMfZ1R6zToJGV8vvsf0QAcRuEV90Kh
	 6TuLtDYiPT3euhKpVf6Osvc8mDjzmOXOvcb338b9DsPN9TmxAgv6DeFZhfRB294PSjVzk
	 yE8BdZ/A7vyRvDd//DE46uglyp6eK9udU8JFShafGgbN7foHLPBXnPjfsAaw1nJcr7m+0
	 evi5H0JmabxFH+gw2tfHEWmW/E3CJOJfeYDtWBi2TAtV/kstcqpj/8O32CSUdoHu8K7IG
	 9MIbS43sHcRe9lj+NR38+IsrjJFjkjSN59WX51CxxHPmJzOZ4B32ASX3NUP2kIPmVKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098622;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JGkSH6EB49Is2o3rY9Gysi6JMVTLMf1JDP5y15DXY0A=;
	b=VSor+dSU2s0Wp+WShfh3qIT2P0YKhlHKTXb+K3nk+As/y7TYXjg6rgPEg8DxrpQ3jEOb
	 GWIO1EEhZBs6vMsqxGpSY5aFUtq8S9SnSyoZDdfTMFA4e1CdCC3Qc8DPqsupvdBlqWW43
	 xFxS+EURqND2tpKO19tjbIirwI5QG5CyGoQ8fzwyLLnSxrlLs5ODYSM5rGkUZ0tCr0g/f
	 AQNRD3bMalNqh49mze6QiJMAc353CdnT7mt93haZMUnFyk5oHH0zCaTE6g3OhVzeXdrKh
	 Ue/laOljHxXKZjTn0Q9UmCftVI1T6bVagLkX9r/fkQuWnC4Zzdi+iejjwFTjk/gXGhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F5AE1F000DD;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098622;
	bh=JGkSH6EB49Is2o3rY9Gysi6JMVTLMf1JDP5y15DXY0A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jLWf5bbLrMhWLO18MZuShKXQCsYkovk0Dmub8uD+/2baOnuI8f8z1FQ5CqCqtlkSA
	 4dZ0p/5dbhe5CAhbYFyGVNfXLw5uWcMHZuOPS8I0fRMKl0e9gYjo3PqDIQq76zimV6
	 Y5zNJXsW73M2x9eTAZBGqjcFMw5n8wShFtQe+j2b3tjBG1QbTJus4AIJX6RKr0tEj0
	 N4uEv+mmvsp/cd6wMgpWaR6Og2VjxX+oy0jJSUVukN2C7JMzQLXmZrlQWTaovqLznG
	 e6Vqw5Ktde8TYRmefc99j6tzBtqpowJsh5LOeY4ZiE295YSSyUsoTL5FcduxRIoxVm
	 hCgyBPY1sIToQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CBEB2573FB;
	Thu, 24 Dec 2026 07:50:20 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 08:50:21 +0100
Subject: [PATCH v3 4/6] media: venus: add MSM8937 resources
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
Message-Id: <20261224-b4-msm8937-venus-v3-4-9e01cb0176b4@proton.me>
References: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
In-Reply-To: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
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
 Devon Openheim <devopenm@proton.me>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098618; l=4188;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=vSQ6UqPoMMf+OovN9RZNfj9Tn7FCjTalU6EfnErn3TU=;
 b=tntuTSeWQ1O1SHdHatu+7Yo9s1yFrm2GpgsV3nluOA2MbbmNvKyivMaFeJoqrg8CTiqDY8bsa
 LO6YMDrGiMIBjpkfo2AYw2oJ3nri6hWw2tLuTE5fiUCypssseC8ZR6O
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

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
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


