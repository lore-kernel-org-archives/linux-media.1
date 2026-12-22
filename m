Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922015;
	b=AdIpzspbtQ3kZ08MIBvQ6w7sW5neNWun1fl5WySaEYlb+48n0JyjPzJ29fxybQGYsc/J
	 Y1mlwOW9GWIm9OzsZQo44lNqVEt2afJTtFAXiYhrCsyotKQfTNeXYtBS3XgLc95qtNCyH
	 klOU+RkI8/4xtiKkqdBcnzXDu2j6kzrfM69+CQ6WetTAI01UhqRH9q6rJ7hQ76Xgl/n6g
	 cQc5QMmJUbgjP0adSkpCt1PWlozTdm20WuAhsPawoFqLXL31CSc3lAd9dmdxfVZvOwTMl
	 6xR+cGOiW3dhsF5ySx0JAhRqhSjH7CDBKeq3d+VxFKFM2ymlb7U6b+1EslGNN8UdRWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922015;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sPmFdV6p8qxBMeTsNo7KdvEBYxGiDfJaZciUeB8Ms/E=;
	b=pEXtIQBd8BwygikMJAOrdOKWNzH/rZlaeYDBTNinLdEtz0n8rqomW9jy/5t4KXLYi5v4
	 P2+T73z68KgGrp0nUWWVHdynuWu4fdsR44pu2thka1LdStfb+YsfY5MibQyqti7O+y/JD
	 8e+X9PF5rFE3kD/xdRlxeiIUU8QBqahN/fTi91VdQj3i+2hlvkU+OzXP1uqgndeMdN1Fr
	 P2WOgy5SYgf/ml1/EkBnkRs1sv3Tr35uvCUH4f00M3PBGEKAE8IkfeBZHxdh5+nuL6ZNE
	 pa6fz6QP5s72gkHt2HnQHDYzrBc6oid9LtHJDub70wBIlqb1ztOlg1KaSvHiO8RRAWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXGCdLHe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5642606A681;
	Tue, 22 Dec 2026 06:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXGCdLHe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797922015;
	b=UTWMCQH9k+wvAeKe4dwPbH46d8eQ6Z8Tyi8C+GAbKOoz0CD8AUEWrQwaYkhu0bE9YHSD
	 CpPE1+gOXVdCRKRusLIivaxQCB7XhEv6BC7sG3lBkzJvym0mNPfdhy7MxkaG9Asaom/Zy
	 j4hLxGvjHmQ0tDmDcviTmp02uI5Vr+FGr3AkjkPt1yCpBcZJB/UMwsSkHOE3E9uZdEdak
	 Nd5McbL+KRaPi6GYSFFh6L1+x3oKFcJYcWkkkdse8iYjyaXTSauMBiAnamJ/ZWvk9Ob3L
	 rQ2kauCO+7pE9D7zfitytasDJ2/GY7zYn4L6fhA+XBv9jQVMBOO54Bu7xK0S9YhboaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797922015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sPmFdV6p8qxBMeTsNo7KdvEBYxGiDfJaZciUeB8Ms/E=;
	b=ewXC19paVwv4/hK3NjmDGu4IxpwsHBY6PT2NpLVEQCUq1LaTgv5pRzrfynhy072QIPBd
	 AadQn9c5PY3B/BhmMwgXhqwNOpwpP7+XeNv2kS5xgaqrIgt5ODpCHUd0LYh9muyX/R5yG
	 qFNaNl9+FgUy32dzeYO2UHQAnNcT4etKhqr8HjiVDIkofsodPvXlU288pQXcrqhRoVajv
	 vN6gEdSI5dJBZ0gqC4J5tCAokM6sLytBz2aIBRLLGx78JL+iLxRDEvSPA99/UWIyr6DjB
	 p/tLiHtZAl0ZpOUWkKP292ZBm6nV2wb90KKLxu/ohzGNQB4pKq/W3++jChPrdAUj7jA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0C2F1F008B3;
	Tue, 22 Dec 2026 06:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922015;
	bh=sPmFdV6p8qxBMeTsNo7KdvEBYxGiDfJaZciUeB8Ms/E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UXGCdLHe3B8qKyJ+2FPFqvRxZW4FHhe8MZGRHDPfmo6UPQy/ZnjFDWeFzrcoYmIf5
	 dBDE/JyRNa7DEnzZNPFhdu+G/zRZWyicIkq5xutqi00AJDLakePqFLz0j0Ndh36SAW
	 8NmGNgQGQ+PGo1U5f5gnKFnh+9uQNCSsEdGG9nwhRNhy1zy/SnRM0ZRWq8C57Rv8dr
	 ky/ENnZMBO5jPAaBzSvptvlWxky7pwZZfQEZDPOqzEcB8LzakVHT1HamWyDSXYY2vl
	 MmgHcIaR7q1daV1ooggvyPVtvOW99LqtmobMeF5Ss1DAMDEV+grlCTwLZCNOECa7CW
	 U/cKZQ/XJhPnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EA315666A;
	Tue, 22 Dec 2026 06:46:54 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 07:46:51 +0100
Subject: [PATCH 2/3] media: venus: add MSM8937 resources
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
Message-Id: <20261222-b4-msm8937-venus-v1-2-269c86b48b28@proton.me>
References: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
In-Reply-To: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922010; l=3196;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=q6ADNBSoYHdOHHXF/7xDKbTUI2+prNGeNcwV8n0Jeo0=;
 b=Yf4x/yAKg9KP30Oaix6QPlyBYZ46C+gprVqeFr1sHE0lZti++VDtgeDh/3cwaYXEztpt7HnTX
 Ku3SNZWoh11CQVToUpOMJevqmatTop1f9aAMj8bhVmon/3MW3WJ4Mir
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add MSM8937 frequency table matching ftbl_vcodec0_clk_src_msm8937,
bandwidth tables modeled on mainline qcm2290 (1080p@30 + 720p@30 class),
and msm8937_res using HFI_VERSION_3XX and qcom/venus-3.0/venus.mbn, then
register qcom,msm8937-venus in venus_dt_match[].

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/media/platform/qcom/venus/core.c | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ad10d9746..6d877d148 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -753,6 +753,54 @@ static const struct venus_resources msm8916_res = {
 	.enc_nodename = "video-encoder",
 };
 
+static const struct freq_tbl msm8937_freq_table[] = {
+	{ 352800, 360000000 },	/* 1080p @ 30 + 720p @ 30 */
+	{ 244800, 320000000 },	/* 1080p @ 30 */
+	{ 216000, 308571428 },	/* 720p @ 60 */
+	{ 108000, 240000000 },	/* 720p @ 30 */
+	{  36000, 166150000 },	/* VGA @ 30 */
+};
+
+static const struct bw_tbl msm8937_bw_table_enc[] = {
+	{ 352800, 396000, 0, 0, 0 },	/* 1080p @ 30 + 720p @ 30 */
+	{ 244800, 275000, 0, 0, 0 },	/* 1080p @ 30 */
+	{ 216000, 242000, 0, 0, 0 },	/* 720p @ 60 */
+	{ 108000, 121000, 0, 0, 0 },	/* 720p @ 30 */
+};
+
+static const struct bw_tbl msm8937_bw_table_dec[] = {
+	{ 352800, 597000, 0, 746000, 0 },	/* 1080p @ 30 + 720p @ 30 */
+	{ 244800, 413000, 0, 516000, 0 },	/* 1080p @ 30 */
+	{ 216000, 364000, 0, 454000, 0 },	/* 720p @ 60 */
+	{ 108000, 182000, 0, 227000, 0 },	/* 720p @ 30 */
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
@@ -1232,6 +1280,7 @@ static const struct venus_resources qcm2290_res = {
 
 static const struct of_device_id venus_dt_match[] = {
 	{ .compatible = "qcom,msm8916-venus", .data = &msm8916_res, },
+	{ .compatible = "qcom,msm8937-venus", .data = &msm8937_res, },
 	{ .compatible = "qcom,msm8939-venus", .data = &msm8939_res, },
 	{ .compatible = "qcom,msm8996-venus", .data = &msm8996_res, },
 	{ .compatible = "qcom,msm8998-venus", .data = &msm8998_res, },

-- 
2.56.1


