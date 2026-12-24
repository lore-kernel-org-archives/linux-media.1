Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082528;
	b=qp5c9AqhNm99DDM4lq/1RZotp6dLet5/n28Z7/uQ83ErShat/vHX+rrBg/AWHKAbWIvK
	 l6gPgf/qqQdkBp34+gu9PEzHtoNWGGJagd17bBkyG+0NHBno5PaoYppEsXmcUv1fB76vE
	 iy8fvRT74VXJDg4eqe9QicNrPU8M+1ephkjK5LnyhyQoVTIA4Zz6pJyfZ/F4UvHBzHYGr
	 pBPbDHP6Jued8z5rIA910eVOzAEICZGmEAs81EmwWVzDVWxgo4ECIGlUmv5yFtyn8Z5OC
	 ukiW9kcMk3B3ZueBKFhnmqu5bzPZHddiUlgq2Vlj0KqTxwcUPhpcsAIAtRvPjzbqFFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082528;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0V0P6OAhaTGSfvDoXgC2N8O0solw3RfQ9Ndb3RXrAp4=;
	b=5X3ZQsYanNDpNVdYT5FDu5zWk3n+GqOY3IV+Y4Ri+sJmPJmAv73W7fiNvXN/5zdWmeyU
	 35eelAm09R4MJPyIhO2hqJ+uusAr0SFq2j7R9vFNYA894agWjUL+E7jeuuHrzJiAYnCA5
	 IYnDCgBfkUfpQg4MQuCkKo4IbhlAIQmhn4b6hemX95EDgMo1IwVjGpWKMGKxxH4g6mewo
	 uFWLp24sw2TMusGrvWUnmKqbKi4UEtCrw7LLp7Spp8wwg30MEAsbzVa+D9YP+6LqS+Tp7
	 hbIBYpilZrlufBWCgwrznfC9nvwRtpw4m8O9nZzEgx+NblKQALFXMuUKd4Kaehc7ctQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JG5W6zuK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAFB606A693;
	Thu, 24 Dec 2026 03:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JG5W6zuK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082528;
	b=2X5NL1ojtacIneAJ78fEICoX1y42igb9FnVV69UYPo8tiqTFNiT1/gmyrrcgQnV7FE13
	 Ui+Hwm/WFN85QOg0m7h+b5LIyYeyYN0dJM+WkQ21Nh3pSOthRftCoFXEkUmp4kD8AnZLn
	 DOrB80QSa7VPmV/ZRhERrUHfyxZf8V/0fvTd6VFNxivLhn1VCL4xJY9ZFZZhAu8P2dnHW
	 3RKFCo3ncH1XrYOYLKj6byqWTRow8RAi2IIIvweXt0BzKQ+DnAO7b1a+IRwzSEz0ZDh+l
	 sDnHApvy4ctTzPfGi87C+Qi4POzK6tzPBBNpm9ogkCex6EezT5I2HBHZBynbD52iT8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082528;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0V0P6OAhaTGSfvDoXgC2N8O0solw3RfQ9Ndb3RXrAp4=;
	b=aLZaRKfXlUH4epcb5T9dCKfGS2OH098W807S1teHWlMzYMAr+Sv2U3FjjXp3f5VZMHu6
	 x8q+JW0ryYgTKDOABHtjf2Xbwvih6k2/ieAOQN/46nU/davDpeEpCoGYbRVmIii5+ab8A
	 YA7twed5mH1gbicHMR3OfV1t+9pJPzZPJCmR29XnaPneiZNxsOsARgUF5GsUb+mduOFo4
	 x255jcShcK7Qgq71U0CgWrM0poYR21MXZlUcBlmnxHbhBxR/OUk/YomApzXsc98nSbuo/
	 BbOwN+rJTku7NX2yqA+FVcZ+Dw430FYJlsq3h0bRmiAtKERQxFJXG4bNtxI7AUF1d1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D4F51F008B5;
	Thu, 24 Dec 2026 03:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082528;
	bh=0V0P6OAhaTGSfvDoXgC2N8O0solw3RfQ9Ndb3RXrAp4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JG5W6zuKqI7UB9rGpU1D8G9jwnOaSmeQ396SguSd4LXzPTuGGKRAw9mlzz4Y3c/tZ
	 TKtv1mwuHIBuEAyXjaQxwQ2X1+qT94YR5wD4ygEUK3E0Dw6jVhyQVvk8RAxCZT91eM
	 dz7onma4xq2/KUL133D04TQnQawH8h6pjEKHfvXl5y5/2CLIaAonjYMGLqmGpssO/W
	 GfUuDN+AYfqZL1qN/xtIeywLJfpnEbWyuV+u0TylN/coYpa37t8GToosbXOj++LXrK
	 wUEc9zgkoN4QKOc4NvqZMlhsA1yz1e56/6cx/wFDe319+vZgZciU4HYXhb0J6KvGuc
	 tFNiv90OoQz8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A237572E9;
	Thu, 24 Dec 2026 03:22:07 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:22:07 +0000
Subject: [PATCH v2 3/3] arm64: dts: qcom: sdm845: Add CAMSS interconnects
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
Message-Id: <20261224-b4-camss-sdm845-icc-v2-3-eecdfc9d4822@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082525; l=1349;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=Ke0a0j3yi05aXBWj8VP5sAtjuWnPKgx8lndtGnp1CbI=;
 b=qBez9hnjxRziC8/0EbR014vu7LM8QBsGb463B13xqi1VG7w91dTfyOEdgjSL62r3HU09rkFwC
 AlqFHQUXil/A77BrQgClliPz5244JKj/gJTJHk5dmu1GqSDvKquWxkj
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The CAMSS node has no interconnects, so CAMSS cannot vote for the
bandwidth it uses and capture stalls when the display is off. Add the
config path, and the two camnoc HF ports and the SF port into DDR.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..9f583bdddada 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -4526,6 +4526,19 @@ camss: camss@acb3000 {
 				"vfe_lite_cphy_rx",
 				"vfe_lite_src";
 
+			interconnects = <&gladiator_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+					<&mmss_noc MASTER_CAMNOC_HF0 QCOM_ICC_TAG_ALWAYS
+					 &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF1 QCOM_ICC_TAG_ALWAYS
+					 &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "ahb",
+					     "hf_0",
+					     "hf_1",
+					     "sf_mnoc";
+
 			iommus = <&apps_smmu 0x0808 0x0>,
 				 <&apps_smmu 0x0810 0x8>,
 				 <&apps_smmu 0x0c08 0x0>,

-- 
2.56.1


