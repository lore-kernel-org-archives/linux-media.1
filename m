Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082528;
	b=TYhO2Bl37NY5QxogVxTnVdd4VgCDQDWCwVnTifHSG4FWMOypswaACr3BQRVFDBRUsVTr
	 8XrIJyjarTlUnUXRfOH82ujR0KHdGnPmcmR9A66t8VpPu3Wy3hWjmSh9sbYKGeeeUTjyl
	 z4fIEtZayNdRBlZLM2kPtWJ3ZWc/M1R754PTQ/+YT4WHfterx2onMwfaZoqhSmkq0Ivtb
	 vnoZVf7m5b9UXKa7LIuWZzVptHBb+xDUsnf1Moi9EYAlO8g/qXnsqE3s4HxiYqpziIeg3
	 E2b6dhC3LO4r32YbatbZLl2AoZOhif+dxkty5qhfZoLhKfwprgU31wN5ZGq7ou6d/3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082528;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VWRnOXOtFirYa0MeUMaCiLtX3a9woxoBFsUIBHWYnKs=;
	b=g/ei/jJ6wMNQ/jKqumaE/19rj16aBw/XVgBuYV1nAzT8kAFcZLRLx61IyoHuh2ZZK7b/
	 lGA2pOtgBb7xS/CxWhtlttypGgU8Zi5w9HBKKZ3swJVcIF4fNOnLNJkhS8dl0WIxycWUg
	 aSvS1MBtZ0R2Ow8GI6HAv+Ye2bq793qMs10xkiPd/6yrqsljuC4DE+n0ehChTnhEbJn2P
	 1tD3SER0L3/L4mjY+yIXSvcMx4g1VADQUdrvp3uK+ESa6wgCsIUNrD3uMP3LXGKs6E07M
	 xMDL3In46JU3ibyMRi8juBaYJDBKA23kxWpNhrtD+W6yNBnwhuzjXxD6HFEsBE51FDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrrjF35E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074CD606A685;
	Thu, 24 Dec 2026 03:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrrjF35E
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082527;
	b=PHAA4maMs+dasctKi7mezCwKGALWVxHT4zZdKyiE84C0d4Vir/+a7ZmfzH6gpjoZzFyS
	 VyqxS7HG2FCvqSCkyjoruRf/xhuZqOLvot5CrTDoFmzkhP+GFP2MKayfzWWSAJkPrUfnV
	 6yd3Vaj1l9R02KscfuPeLFwOJKm+gl/FR4HhEKZAj16O/Tq/vrvuhgNUJrFxDdzzCibHF
	 v/0kIcrbC40UXj0CsFonSfdRMhfGKrsxfoNeotSnjbTT+r5sX5PaX1mTPyFOyq5WsCr3c
	 bgQiF9rgHJ6IhJOLLw3d3+Rp+L8stBE+obGwt4SYunUiNzE75E7cbZqN6z/c8M1m0vA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VWRnOXOtFirYa0MeUMaCiLtX3a9woxoBFsUIBHWYnKs=;
	b=WOcyerZqCep7Nexm5dtNv8jUJ5qQBco971r6n7sLQ2kW9aHVL71g0+f+dn06cipfwGe2
	 /KSHSMfw87cJ5YBN1aKP/eJJ/ImAnWP4sKrH+2oGuzXhnZLNtK4uCKqaBuo7FOxpgHddR
	 c2E9CXTkYW42rIXzMC2NxnyX8XOQp+fqEFnlw7X+FSNApKd1VGOSGLBza/hU/QirUlwZx
	 QEWyiPRS3HANOzRCn3zbDDNpawBrShghatna+h4tphfCdfbrbaWTCJPPiKsp3u070Rk2e
	 rq26DenvMa8T1ha5CHXwXTJL4r2ydLGCuWfQbV1tLAWDQQv32TCqvARsmNJ1WxvvIzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 504161F008B4;
	Thu, 24 Dec 2026 03:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082527;
	bh=VWRnOXOtFirYa0MeUMaCiLtX3a9woxoBFsUIBHWYnKs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BrrjF35EQs9uHmP9fFE9Ts6sBLl0w+0+P2WVlZN0C99kl4R26qEMayS4114nRMSaJ
	 hm9gMrfZU348Fss5pdN6akih4GPoIXEyfPP3VKENl/wqsC5KmfAYuKsQaHY9wX2kVa
	 Q+QjGEQXCDg6NADc++74+RFtp+d+QtmT2Q1rJM7XkBldmQkjNw2QgLwwDiWUiq12Cg
	 B0kgTAC2pEXEwQUofqXBJcdf6BTqCWrzE2y652sErE7di55VUqUmb7ckjMHn9Ubqm7
	 ddUzLVrAwbqiTmf4OWQGrIKlABgTI3yN2e1z54k7LbUFtqMWWUmksJerj41hBqluOJ
	 ajUF1V2BujPgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D172C572E5;
	Thu, 24 Dec 2026 03:22:06 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:22:06 +0000
Subject: [PATCH v2 2/3] media: qcom: camss: Vote interconnect bandwidth on
 SDM845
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
Message-Id: <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082525; l=2095;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=w1cLEiUCuaToOVcIgNeXC8pwmHx24d/HcWjGWGQeado=;
 b=KtGqNPhQLI8lyuD0FJThfhNvlHz+jaoL4GW9Ixj8+jXGUxfOwBe3KA1FXr5ppydqQA7EXOF66
 V5McLpy78A6DzzDvI8YvqqhsZdKM9J0OLxeiIrMx5XpDpI6UyWIhvU2
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

sdm845_resources has no icc_res, so CAMSS on SDM845 never votes for
memory bandwidth. Its camnoc masters get whatever other clients of the
mmss_noc to mem_noc path hold, in practice the display, and with the
display off capture stalls. On a OnePlus 6T (IMX519, 1920x1080 RAW10),
ten 100-frame captures each:

  display on:   10 of 10 complete
  display off:   2 of 10 complete, 8 stall after 0-1 frames

Vote on the AHB path and the first HF port, with the values sm6150 and
sc7280 use. Like sm6150, the binding also describes the second HF port
and the SF port, but capture through VFE0 and VFE1 completes without a
vote on either, and voting them too doubles the DDR bandwidth CAMSS
asks for while streaming. As on the other SoCs, the votes are applied at
runtime resume and dropped at runtime suspend, and a device tree
without interconnects gets no votes, as before.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/media/platform/qcom/camss/camss.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a..0009ff6e5bd8 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -1758,6 +1758,19 @@ static const struct camss_subdev_resources vfe_res_845[] = {
 	}
 };
 
+static const struct resources_icc icc_res_845[] = {
+	{
+		.name = "ahb",
+		.icc_bw_tbl.avg = 38400,
+		.icc_bw_tbl.peak = 76800,
+	},
+	{
+		.name = "hf_0",
+		.icc_bw_tbl.avg = 2097152,
+		.icc_bw_tbl.peak = 2097152,
+	},
+};
+
 static const struct camss_subdev_resources csiphy_res_sm6150[] = {
 	/* CSIPHY0 */
 	{
@@ -6323,6 +6336,8 @@ static const struct camss_resources sdm845_resources = {
 	.csiphy_res = csiphy_res_845,
 	.csid_res = csid_res_845,
 	.vfe_res = vfe_res_845,
+	.icc_res = icc_res_845,
+	.icc_path_num = ARRAY_SIZE(icc_res_845),
 	.csiphy_num = ARRAY_SIZE(csiphy_res_845),
 	.csid_num = ARRAY_SIZE(csid_res_845),
 	.vfe_num = ARRAY_SIZE(vfe_res_845),

-- 
2.56.1


