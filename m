Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098621;
	b=E/HamO4H+3UWCIs2JyhaJwEtwdUEOOF5NSRz7LUJtdf1Gn9OckhQWMYLgtQ7kwL0B8vE
	 oGSOv5DNpEK8BpSgpjSCekuYJal82iXICpn1sJgRhrCFUxhLMfyaLEJ9+xafLv/dOFk4h
	 H1XXCZC9CV0KnEmb8vML/k5868iQNC/lM754xexyH3OdiR+4yMgg/0Lyez5KoTh0fwZMe
	 +52xyK9uXPv8Kr+QnnlkKGwPUToXHdONosxjcMB57vE2Bo5BoAtGKKFFNwJdVTAPnD84k
	 XD5rHwleUCldJ4Q24xagDnPIPtCvsCCos1fuOSeDm93eo2wF6yJ/OoQIxtd2jtiLVoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098621;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=epeTnAO7pVXJoInEnRfCKU6Fye08BIoT52mmgOKajbY=;
	b=BTxmFokkf+rhO3T+Q/zromfCQFYtNEpAOBvJOYxGxI3hwSmYXBo6tBUmlKayx660cboM
	 kFlPEu6O2H6aRDse+Vc3nst2NiFsQp5eQ28kypXudqTGbONcOZkzsf82q0h/avewA3f1+
	 j9OKQCnXtmGGaWvn4zmbk3CRpjthfxofm/Tsx8OTk4Em208eqTePH59fTlNidRlkKYfGo
	 GSDdyeoiXYahGe/E0TfwL/xDhomgB1W7+OVoCpaWjqIhD1hXk/wUGSi3juDufdDLRX4ZQ
	 n2a6aTPulomwfVG4VSmiaLwYYtwJF9Qfr4FfwOAtetD8gIC35bN/ZAEN65Iv17wVW9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAq1n7+3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEFD606A334;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAq1n7+3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098621;
	b=BtfvP+7ezhPaGVoRfaEiEYiPei6C8ynFKAFFOUuWmkDeZ1J7cup0YQHEYEi/hzeNaj+6
	 85ObE2c9CO09P5ZKnwxPKs5f2EBMlIJziK1yrU01PXbopsaetddJoJ0D5CXXW0zP/+Q8l
	 H1i20BLZjieH0IOv9iohgeQXCB4DqfDjlsUTI7kyPXy7Ky8S8RDunVgsFFZ5qiCeloMgg
	 ba0GAWKbK2420jScmRs4Q0Nb2XMaWvuchq+aAfuCZHkRoBsJb02nbxSUjK2oCUpiskl7Y
	 GnQzWx/OmoMsyFXUmqQpc/2a7TIeHw1hHUMq04UvtBakFq2KPNcaDnEHDtzLiXEryZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098621;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=epeTnAO7pVXJoInEnRfCKU6Fye08BIoT52mmgOKajbY=;
	b=wS/zmhT72z/D0fSqkTNNE+hydQD4THjp+Tg0g3PQT3E1/P970+Qz9mtP7EEtM7RrXMDo
	 PFDUSQdKdsbazfFH0obzSOA9Ud1qMYh4srAaDDOmdb5vGyWPcejTlVhwjClm+0JVxp75e
	 zaF2Qb8XLe93EFx9YUbyDDutF9Ba3+/LAyz6bs6ozZoHIoSlmCE/9I+AeWHTbC4ZkPbP2
	 e4imoW/dbPO++3RRhn+RGT9MFKvLdE3Qqj35tjk6ZG+oJr6CCz3i1GB3gnRKoayfALX7W
	 VH0vPQMO3oJAM3G4ZTHueko827ZXAnfy3DpI2BTMYvotCMQA8z2zT5NMRSTA+ABiJ7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B284E1F000DB;
	Thu, 24 Dec 2026 07:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098621;
	bh=epeTnAO7pVXJoInEnRfCKU6Fye08BIoT52mmgOKajbY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iAq1n7+3I2lT+QrVg43tkQmD5qew5nTMvmwO9kCPXA3Yvkn7oasFNtT267tdanb/Y
	 sc9NeVvyASx2q6pFmDCzQsKB5xpQtVylSqwwM54rZAUZxQs1AXjYeT6SW4reCuUTTQ
	 hjHRFiCPxzj8b2muceJiLy3vhJ2wGxOBD4lkjxUysoGB5CjMezT9u26b9uTQ35l5Ef
	 hMCCZFHrsws5EeCAKxuZ6Ki26YfxgKHx5ekqPjccYrNb2zBW0zYP9X8JdLVJzCZR4Z
	 Y7tTDZiDxFlsR1zyfgDE4SVwvIOxswKPbvtfdHJU5FH1gQVPy/AZerJ9IMOsp+oEP1
	 Eg3BgI7By6Hcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C1A2573F3;
	Thu, 24 Dec 2026 07:50:20 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 08:50:19 +0100
Subject: [PATCH v3 2/6] media: venus: pm_helpers: guard v3 vcodec power
 control when clocks are absent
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
Message-Id: <20261224-b4-msm8937-venus-v3-2-9e01cb0176b4@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098618; l=1411;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=TZNru8KATeEmZtgVzJs6OZ++TQUftkfnF9q9gk6Qsfk=;
 b=JiBwLDaPvIdmp3g3w1dtygG8WyoEjkaasHI/0y9CS3tyF6GOq6nd9Z8fFvGID7tgF9Wkw+a9A
 gsTb/UvTrArDNCJdxlgGJanau/HcS0MraID2qdJaaEmVxf+fHfPpPzb
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Guard vdec_power_v3() and venc_power_v3() to return 0 without pulsing
WRAPPER_VDEC_VCODEC_POWER_CONTROL or WRAPPER_VENC_VCODEC_POWER_CONTROL
when vcodec_clks_num is 0 or vcodec0_clks[0] / vcodec1_clks[0] is NULL.
This prepares for single-core HFI v3 SoCs (such as MSM8937) that
declare their core clock in vcodec_clks rather than vcodec0_clks or
vcodec1_clks.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4..6031c3670 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -500,6 +500,9 @@ static int vdec_power_v3(struct device *dev, int on)
 	struct venus_core *core = dev_get_drvdata(dev);
 	int ret = 0;
 
+	if (!core->res->vcodec_clks_num || !core->res->vcodec0_clks[0])
+		return 0;
+
 	vcodec_control_v3(core, VIDC_SESSION_TYPE_DEC, true);
 
 	if (on == POWER_ON)
@@ -525,6 +528,9 @@ static int venc_power_v3(struct device *dev, int on)
 	struct venus_core *core = dev_get_drvdata(dev);
 	int ret = 0;
 
+	if (!core->res->vcodec_clks_num || !core->res->vcodec1_clks[0])
+		return 0;
+
 	vcodec_control_v3(core, VIDC_SESSION_TYPE_ENC, true);
 
 	if (on == POWER_ON)

-- 
2.56.1


