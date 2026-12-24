Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098621;
	b=uNQ4l/AKAUH8BuX0QnSBgiLz7JXpQWx65g/S2zs0RrkuXKsI88XmfBsViYF1TUjgCKpb
	 /7vxsaqBHbNXDy9Iwxl1LhVIK+vIwPKdPAxwSkDmLF89FOtuqt9pWkqjeRpJfMN/nQnE7
	 YvU7eMUF06ImKCK1FJoI2WKEliXxZXf2BEmgUj9jPIpBulYts7FDJFMkYgskfHQTQrcv+
	 DCtKzhK5Y7vdA+GASVeoQzKy+M0Te0gjSTmmg1yKdT9HYQb+0WFCCeNi+smrLBHxinvTU
	 WQR8KJoy2Ptrdx+0bwY+yqM2RDr4sBNuwuphGoQyorCcTNoVVdmvLwMG0hv+w0JXy8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098621;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qGbYrNuZafdjQIg3HoHjeTP2F60XGs0jtRYfePxi8Lc=;
	b=qKq6y/PLZJtzjzdCYqHDXZwOMiuKsevL6oXm5T8QfXCQwMbZbEsl3npS0j0gYUjy4Ig6
	 upDFrWvJecvojO+8dtZ8tgvc3HKRA/VyIfD/8fA344lDWrYeZsdrO2L2NJ36V1hdIBB+N
	 fX6Ljj0sxRVquKdvOifULkIhkvJgTAU0eqDJB2+iJ5CrqOVr4MsWvLD3F18N4IIBxHEme
	 ck/APuLqQqLa3s+YtXdwHVvVOnoKQN44pb0n7dNWtu0FHip4nX4qE32DDOP+MPlZyRyqG
	 rQIrys3THtIvIK30Gk/nwNQaA9uhXeXS3tSaP0bwTQQpqSxfsGucBCN5ZGNmJjt3FTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKZHnibw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD976606A686;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKZHnibw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098621;
	b=ez63Eex3n1NToSzwU6t9Sw7lqaRgpG86VX8lF+Gbxiifchm7lg3XmDDrOykmktCJHixh
	 VGF/1HkZ5lJfprS3K9zadXDwYPg26/3u7wzHKdBX9fwZGAOC+Jrzw11/Fy7A1oRBajyBJ
	 UyxeikxS0OLkJF31Lr0zWFdJLulbNCtZaNg18RIrgYklX0qXRExZ0ERcD9EBo2KTyIGn+
	 yx29DixmrdmBKF9MA8gYx0TLlDWHV8s8awlBByKIBdiQu0A+VHuXL09EzMGdQwZa44CXc
	 lBY9tPSUeE3VCC82a2160CQl8GYc8KzSg5ntLDRDS9lob1vNdEvDlEIVDNOpLkTAvjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098621;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qGbYrNuZafdjQIg3HoHjeTP2F60XGs0jtRYfePxi8Lc=;
	b=hAFhvJuVpIOGSfnO2lrwprbjnF1BoGbQMWDWSN+tDeo/Ajp85GjhrtuFck+VFdUhf9bG
	 lmY9BQfR0BvRINElv6y+J7iO0Gv02Ujj1bR/Yy57Llxph40n/D8pMbR4zC6oBJIBN4SQU
	 0Evy7i5g/+aYTyf/MggpuE+EC7gYloiwhQj7GqZK40RBFv8PNQZTX4ktM2cs14yo5Nguo
	 ZuNhj543DM0HBnsbtYlxXej/WleLr6D9D08C7mjfeqNLyFeOPqIBJyD4dh4+YF609UN9r
	 0OYsH251ABxR+iUjDvt/6VR+nbY+UC2YRxeCrscWIit4y9wURUslw/CT5oRCLZJnzzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07C721F000DC;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098621;
	bh=qGbYrNuZafdjQIg3HoHjeTP2F60XGs0jtRYfePxi8Lc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DKZHnibwqgLhky9iVxIkLzzTlvv4oXNl7PYSrBc6j1M/e/5D75wDkNmD2pOkgpTAJ
	 fzbYWdLuzmYwjl7YE/qgw741VOZtSzcAGrpdH4bAvR3nXJdDvpziREMqXUpbdL1iLU
	 t72CMgXSmpg0MJZpeFY+QJF9uCesWWLptVvOeO+H7ZML0eMrAsmZY+LLWesnwkP40V
	 cNnQXlbZ9wfi6nF0baxWorEA7ahtyrzh7GpomgnC4MCwTUb5CYZXzx7O0BOiz7NjVX
	 5noCllBTtEP6JhWjNG9oEFcHCEam70cW0dUooXOWdpvmT2aKF0yHd4/3M4FKDOZmH7
	 3fU0g54ChYD+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8331F573F7;
	Thu, 24 Dec 2026 07:50:20 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 08:50:20 +0100
Subject: [PATCH v3 3/6] media: venus: pm_helpers: support OPP power domain
 on v1/v3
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
Message-Id: <20261224-b4-msm8937-venus-v3-3-9e01cb0176b4@proton.me>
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
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098618; l=3027;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=6zvrxuoP0d0tKQ29uHupCsPQgXf79rlv1n6JSZLOOnU=;
 b=vX2pOoY3KpiCh9dX3dpYOMctdAF6HfZqH3FX+0EK0c9e0cg0UIPppam/RafGOBQPEWOsCaJcW
 O6Cac6Yx40MDmwVeOYyWwSkSV98Wc7EO9/HPVgpqfCTYczS2U05/+Gw
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Attach opp_pmdomain (with PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP)
and register the device tree OPP table via devm_pm_opp_of_add_table()
in core_get_v1() when res->opp_pmdomain is set. Because
PD_FLAG_REQUIRED_OPP requires operating-points-v2 with required-opps
to be present in device tree, no dynamic OPP fallback is needed and
core_get_v4() is left untouched.

In core_power_v1():
- On POWER_ON, restore the lowest enabled OPP vote via
  dev_pm_opp_find_freq_ceil() and dev_pm_opp_set_rate() before enabling
  the vcodec power domains and clocks, and drop it in the error unwind
  path if bring-up fails.
- On POWER_OFF, drop the performance state vote with
  dev_pm_opp_set_rate(core->dev, 0) after core_clks_disable() and
  vcodec_domains_disable() so the power domain voltage is not lowered
  while clocks or GDSCs are still active.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 40 +++++++++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index 6031c3670..8f9ed9620 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -343,6 +343,23 @@ static int core_get_v1(struct venus_core *core)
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
+		ret = devm_pm_opp_of_add_table(dev);
+		if (ret)
+			return ret;
+	}
+
 	if (!res->vcodec_pmdomains)
 		return 0;
 
@@ -425,9 +442,23 @@ static int core_power_v1(struct venus_core *core, int on)
 	int ret = 0;
 
 	if (on == POWER_ON) {
+		if (core->opp_pmdomain) {
+			unsigned long freq = 0;
+			struct dev_pm_opp *opp;
+
+			opp = dev_pm_opp_find_freq_ceil(core->dev, &freq);
+			if (IS_ERR(opp))
+				return PTR_ERR(opp);
+			dev_pm_opp_put(opp);
+
+			ret = dev_pm_opp_set_rate(core->dev, freq);
+			if (ret)
+				return ret;
+		}
+
 		ret = vcodec_domains_enable(core);
 		if (ret)
-			return ret;
+			goto fail_opp;
 
 		ret = core_clks_enable(core);
 		if (ret)
@@ -451,6 +482,10 @@ static int core_power_v1(struct venus_core *core, int on)
 		}
 		core_clks_disable(core);
 		vcodec_domains_disable(core);
+
+		/* Drop the performance state vote */
+		if (core->opp_pmdomain)
+			dev_pm_opp_set_rate(core->dev, 0);
 	}
 
 	return 0;
@@ -461,6 +496,9 @@ static int core_power_v1(struct venus_core *core, int on)
 	core_clks_disable(core);
 fail_pmdomains:
 	vcodec_domains_disable(core);
+fail_opp:
+	if (core->opp_pmdomain)
+		dev_pm_opp_set_rate(core->dev, 0);
 	return ret;
 }
 

-- 
2.56.1


