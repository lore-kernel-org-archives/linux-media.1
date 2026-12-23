Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024482;
	b=yqU7TyNZ2Z5cvJYpwrMDbKhbtOjKTqwW77VkmxOW9MZa3HzUtvF5swljFD0+CqL/TZmi
	 Q8Own5zdKvYHwS7q9h8rDTL+FJxgQM2qF8rcs3kmJlOGd5TZVjkdna5WKBOLAg/lF9Uf5
	 zZpINuUZtfX90zmu3YNnEzNfuKJ+9EuM+C8gnNC8xJEDGjBEqHI2rP45AzV9fMqUO8xr4
	 m782t12t5t+eenUYf+d4+7Kc+vpXA1iRHAUhUcBjIfeMbJrFun1fB64LXAEfuw3WnXivq
	 6pP7mz0gcuAz/CUBZ1JFHgtO2WR/At984OoFzjO71wN3EacXE6hy0c7FzoBzfZ0eAzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024482;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JrmG+SWTQUIMNRiFteFXqPqUKGAh/eIe9Q3QUCU6crc=;
	b=RIscFb5Yfot9d0tgJQp4R5AuSO6ykCpO6QOKg5znuzNzWUCSpizrlN2M3cLgEINTCeul
	 VMUJ+FFCAkZWHivy/gE+55WD5QeCqlIdn0ypETXr/odWKqLQFbxtk4Nb0d/uM34pmuos2
	 dGKebva4IclQ4l9F8DPasRlfykbRhsKk8LzQ5NtALwCkpmTB0W/76jT5SEi27Qy1FkX67
	 0p97zWbcW8cQgYX04SSQFsbMGKLZZnvsXuL1Xkl0m7IgyVYa0rPr9hNOu9gWg04IfzVnf
	 FVzUQYc/6OytiRhoHYxe5NzpLHqQ+3E6EWA7p/agixBc58eobycLBUjKdfBk6WWiefw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bWYOSg/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96969606A685;
	Wed, 23 Dec 2026 11:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWYOSg/2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798024482;
	b=M5nlSP+Plrbqi8rroGBLTMZxOABvlc0W3K+0RiQeMjHgwIw0rmDVhNP/jo6ifAMG3Cqj
	 PIYanXr/DVa/xdT7GYxVQePz6laJTvcMgtB8OPmzpevWybjjfyLcVDThQonom/9mWZHrh
	 6JFtuikK7eKFhWow4Sclbv+L/ExQ76k62nvJWz9zK/E4a+tidgs9XnzBmuxk0Zf6Nd9x8
	 t1C5+PoHBm9YD4rJF+0pxNGfF2/JwoCzzRu4xgsEKASQsmXjy9QUJ3R1/Ph88q5CeJc47
	 XYcQJ/gurQbJaoC1ux4qmtthDKIUiHgVdDJYK9PHPCVaAJSs1TBTffYihRtxMy2k0gA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024482;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JrmG+SWTQUIMNRiFteFXqPqUKGAh/eIe9Q3QUCU6crc=;
	b=2jOWCn4C7TW/ebLb9N+Y4PJOo304NuaCIPM+PJJRUbMCOjrvuqggf84r7rGdlhYLiQEv
	 L4pFO7VJornWf3c4tjZkBF72YEFigw9FTYklp8ifPlpqWe4zcjUFEgWYRCE1Mz0h+EPtI
	 POKlVGPBDJj6Lq1gFIefsVLrWp5d3C17n9Me023T9QjxaUKXLVJTxUFNwHxqOax//Zy77
	 tC8+VMucpTjF+fgKGVmOpwcFtdFIYwUcTXIV8tz7Gn+F4tp6SGo4uEHGRBBBRjHJ5WDdO
	 qxrAH7vj+1kOQ17ng+1ARi1RNIWSVkDca7x23WFCUH/AnTJFcssVnjZ7JWgTVRdemMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD33A1F000DB;
	Wed, 23 Dec 2026 11:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024482;
	bh=JrmG+SWTQUIMNRiFteFXqPqUKGAh/eIe9Q3QUCU6crc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bWYOSg/2Q8l8CfA/2589efO4HYj4dlYJEH9ESV50qtq3gtIW8x8oBP4+hEkfG32WT
	 jToWVll0hWDig39IjkzgLyFxA31NoJGHeG+OpUWWh9RCKiLksBJg513+GoUzIzQ9c4
	 oSNrh/21M1/KdcKi0Q3SStVD7tRGhKrb/8R8djPO98YNEZj7eCqjkWisfVuRTUARGi
	 7CyRQfwwpRBvECEpTW8jyf87kzWOI/6bSDKkzGiO7Mqr8uOEHeEzBpuoZ6DE5N624Q
	 B/A8QEcgfQwCUd9M2+8HG38Q2JuWisqIqFv9lOwl0AKGlwfmC7ftFszWi7ac1Qt5Kd
	 TjTGraSdjIfvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3949456F51;
	Wed, 23 Dec 2026 11:14:41 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 12:13:24 +0100
Subject: [PATCH v2 2/4] media: venus: pm_helpers: support OPP pmdomain on
 v1/v3 and guard v3 power control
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
Message-Id: <20261223-b4-msm8937-venus-v2-2-f29e4eb6e7ec@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798024477; l=5072;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=hV71rMQCcCDRn1FzPXFvZIG8jjqrYGTXFyalllY7NF8=;
 b=IYLxGj6IuIL4CM90A0mVvjEAP8Gb1o5E/7hF9oJgLdc53dJsLBbXnbT+EMb0dAOQXVND3nPia
 vbCeNyaoOLPC+y29SvSlV9Xm9GcFfGRPxh4wB74mZGjyX4gujQ+I5vC
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

On HFI v3 SoCs with a single vcodec core that declare their core clock
in vcodec_clks and use a separate cx power domain for OPP voltage
scaling (such as MSM8937):

- Wire up opp_pmdomain attachment (with PD_FLAG_DEV_LINK_ON |
  PD_FLAG_REQUIRED_OPP) and OPP table registration in core_get_v1() by
  extracting core_opp_table_get() from core_get_v4(), and drop the
  performance state vote on power-off in core_power_v1() so
  dev_pm_opp_set_rate() properly votes on the attached OPP power domain.
- Remove dynamically added OPPs on failure and register a devm cleanup
  action via devm_add_action_or_reset() calling
  dev_pm_opp_remove_all_dynamic() in core_opp_table_get(), so dynamic
  OPPs do not leak on probe error or device removal while
  core->opp_pmdomain remains managed by devm_pm_domain_attach_list().
- Guard vdec_power_v3() and venc_power_v3() to return 0 without pulsing
  WRAPPER_VDEC_VCODEC_POWER_CONTROL / WRAPPER_VENC_VCODEC_POWER_CONTROL
  when vcodec_clks_num is 0 or vcodec0_clks[0] / vcodec1_clks[0] is NULL.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 84 ++++++++++++++++++++------
 1 file changed, 66 insertions(+), 18 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4..72667ee72 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -325,6 +325,42 @@ static int vcodec_domains_get_v1(struct venus_core *core)
 					  &core->pmdomains);
 }
 
+static void core_opp_remove_all_dynamic(void *data)
+{
+	dev_pm_opp_remove_all_dynamic(data);
+}
+
+static int core_opp_table_get(struct venus_core *core)
+{
+	const struct freq_tbl *freq_tbl = core->res->freq_tbl;
+	unsigned int num_rows = core->res->freq_tbl_size;
+	struct device *dev = core->dev;
+	unsigned int i;
+	int ret;
+
+	if (!core->res->opp_pmdomain)
+		return 0;
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (!ret)
+		return 0;
+
+	if (ret != -ENODEV) {
+		dev_err(dev, "invalid OPP table in device tree\n");
+		return ret;
+	}
+
+	for (i = 0; i < num_rows; i++) {
+		ret = dev_pm_opp_add(dev, freq_tbl[i].freq, 0);
+		if (ret) {
+			dev_pm_opp_remove_all_dynamic(dev);
+			return ret;
+		}
+	}
+
+	return devm_add_action_or_reset(dev, core_opp_remove_all_dynamic, dev);
+}
+
 static int core_get_v1(struct venus_core *core)
 {
 	const struct venus_resources *res = core->res;
@@ -343,6 +379,23 @@ static int core_get_v1(struct venus_core *core)
 	if (ret)
 		return ret;
 
+	if (res->opp_pmdomain) {
+		const struct dev_pm_domain_attach_data opp_pd_data = {
+			.pd_names = res->opp_pmdomain,
+			.num_pd_names = res->opp_pmdomain_num,
+			.pd_flags = PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
+		};
+
+		ret = devm_pm_domain_attach_list(dev, &opp_pd_data,
+						 &core->opp_pmdomain);
+		if (ret < 0)
+			return ret;
+
+		ret = core_opp_table_get(core);
+		if (ret)
+			return ret;
+	}
+
 	if (!res->vcodec_pmdomains)
 		return 0;
 
@@ -445,6 +498,10 @@ static int core_power_v1(struct venus_core *core, int on)
 			goto fail_vcodec_clks;
 
 	} else {
+		/* Drop the performance state vote */
+		if (core->opp_pmdomain)
+			dev_pm_opp_set_rate(core->dev, 0);
+
 		if (core->res->vcodec_pmdomains) {
 			vcodec_domains_set_hw(core, false);
 			vcodec_clks_disable(core, core->vcodec_clks);
@@ -500,6 +557,9 @@ static int vdec_power_v3(struct device *dev, int on)
 	struct venus_core *core = dev_get_drvdata(dev);
 	int ret = 0;
 
+	if (!core->res->vcodec_clks_num || !core->res->vcodec0_clks[0])
+		return 0;
+
 	vcodec_control_v3(core, VIDC_SESSION_TYPE_DEC, true);
 
 	if (on == POWER_ON)
@@ -525,6 +585,9 @@ static int venc_power_v3(struct device *dev, int on)
 	struct venus_core *core = dev_get_drvdata(dev);
 	int ret = 0;
 
+	if (!core->res->vcodec_clks_num || !core->res->vcodec1_clks[0])
+		return 0;
+
 	vcodec_control_v3(core, VIDC_SESSION_TYPE_ENC, true);
 
 	if (on == POWER_ON)
@@ -1096,10 +1159,7 @@ static int core_resets_get(struct venus_core *core)
 static int core_get_v4(struct venus_core *core)
 {
 	struct device *dev = core->dev;
-	const struct freq_tbl *freq_tbl = core->res->freq_tbl;
-	unsigned int num_rows = core->res->freq_tbl_size;
 	const struct venus_resources *res = core->res;
-	unsigned int i;
 	int ret;
 
 	ret = core_clks_get(core);
@@ -1134,21 +1194,9 @@ static int core_get_v4(struct venus_core *core)
 	if (ret)
 		return ret;
 
-	if (core->res->opp_pmdomain) {
-		ret = devm_pm_opp_of_add_table(dev);
-		if (ret) {
-			if (ret == -ENODEV) {
-				for (i = 0; i < num_rows; i++) {
-					ret = dev_pm_opp_add(dev, freq_tbl[i].freq, 0);
-					if (ret)
-						return ret;
-				}
-			} else {
-				dev_err(dev, "invalid OPP table in device tree\n");
-				return ret;
-			}
-		}
-	}
+	ret = core_opp_table_get(core);
+	if (ret)
+		return ret;
 
 	return 0;
 }

-- 
2.56.1


