Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140900;
	b=a90o2but5z7MyXKW14PI1aJQsebOOAQurzVqz1+Q8lM2y8F+ueIeih3REUiOHmvtcwQ4
	 bQY9EohtykF4CezxZUxpnQVhKadN6Fft4G+VvefVC/9MJk0m4/wn60oQ2dxlorstlCVwF
	 Mv4zLWonAe6ZhR81EGqm9hi/EWiDkfFbgOQ82N4OsGxRbT2mj61JhoX1bdyvoinSf0CWf
	 zJarxnXAiHpNx0fcuXcNFGHGT7hc/++jeD10Qdo0bWHL9sw9UgOsvEujG/yOu6lviy8Vl
	 QN61nOh9ufEMP9d1PndIout6mRI9mpGWvxsC4ibfAqMMQAMDJk0CnY9UH1ZYwmVzzdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
	b=LUxAUyyng+1xeLU4pL7blEZcCfERSTocuo3Zxr9y3HxCPtrhP5bdpBymvFXwgMhjCoVY
	 /Z/oJzA030AY0ihHj74nC8dgAZ2D0qYOQMQk4NcVD4gBd1bfGMJrVkF5mT5cOHYmzMWXK
	 3DSzaUYw1fbLQ+nds32M2oB/gtk0DpuXu3/lmZvwpEtM9410hznebRcH62kZNomWDRrQS
	 G0JTQzgGNMWilj8uqKLvnIHKlvYwzijBDOTDN50Ps4guMRkEcp1+wHShG/IsRjOy6nb8W
	 0nikS7YXv3OP1GDoEpRAZY5UvAxW+wUcnnyShYXihMSvexlpwe4HjNsynwiOAN5X3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="qV/Ludj/";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31241606A688
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 16:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31241606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=qV/Ludj/
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso16990615a12.3
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 08:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140897; x=1796745697; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
        b=qV/Ludj/n5tKlw1LghRhXwR6XrNaDbT+y8u482pwxBWFqbQBw3P0G6O0NnHYxhtHPo
         m5puSvfcwdKpMyRrj7aJjQFHoCp95lSOYv9aI+w7kfIZWMczYqwuAXHS23H+OYQGLTpR
         HNcfBEntIIJ6KNmvXnvvgA+TOkD2qrkhOsKYhwzXu8PQhFU+cDOjgicDGOEnS9dcZ9Fb
         bYyna0/7+ZQptg9EdNGfkKtuWP5sKJtQJtnSzQ75fIpp0bjDtG5pTSADqLflDRMyQy8B
         uiKv6hJUxOHZ6R25Z0UgIOF3vTjQkcUtfdMsHkOcE2NAHCkLZ0NIdupwjZpeps1OHOEK
         dxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140898; x=1796745698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
        b=WOjrlcnIB/+CmM1pfDums/AJwBb8ojk4ic6VSrnrjC8U36Q0SAqqKf6ZMyIfjuDoar
         udiaG8FCr2ys7Qx9MgVNvLoNIJp7ZogfELfz1BU7Kw+3UrlIMlEz3wmxIdhLXYuqbbc+
         7fx1WiFu7MVar/KB7Qj8PEFxapl8XpGIbEf63ysNhVQ/e1SA1rUIMgfTpeSStdF9GRp9
         ig+3lohM3X+s0MNTkL/Erv7ymFAq9ykHe2NU8Pk7kRD8KqwkyK36yzFJw9ebTYu6KfOD
         ubq4AkZgX86p5UkBU/SHMK501D7slZH4+VJ9PTud+gkPBIf1hA3Ft9VEcIcvQL/xTPpS
         jG6g==
X-Forwarded-Encrypted: i=1; AL+hErGC80zLHzE2DMAUIx1LTLBYkpgNruXnX8F+BrOdTokDoUAUIqIMkxNxxWFHF0vkFKJ8wQ11rhpqKlpVEQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8e8nQO/t8sjD1kFxLhS5j9VRuYVaSGMofqvhZV/LDwkRgZMffl
	64IVOAPV1IyuNyR79mw5TUwGHIFWEcFuCZVjAd0n39wupQdIqbhGme9IUQ+Dg4SJlLs=
X-Gm-Gg: AZFdTZfzScUa6RDYpyh6h3z7xDUqQ+tV+ghsM2AUmV5ROjXKpVIF6UKS09rABoHEP2x
	Mb4szr8+r7rmV+EfdHHD6pX1nfRBRmvGvYqXWVHu+KFGjlby11crIXskPjvQ4Zgcbm3jRSqg2Uy
	bsnOKVss5r1h39fZUrcbrdsNquhRXX2cJ7hR7hDtU8xigmivj1nFB4dTgIm+cTyiDX50j0dsZXy
	nkQKIAxgr2E4KX/tA/q3UPh5UkofuutK2qqw/75K8MWAHnubltUEbOd83psAnBcgrdPEzBEh8hI
	1wH0ktI/fWdzyQQebDNf8KC4Kgfl55qqU6RgUQhMmXwVpKVpLkf/p16lL80VJm5qavdtJJeU+AJ
	mULbWlgo7+Cv3U8tqIeSYgJkJFtfiGofDgzXQ88V8TWGskMi6V6p42+zsG/n/X/w0WJLwV9krF/
	KonbxVRoXmDFa2Wih4Qtnd79hDiekSIQthymhaVvOd+yzJGwOIl4BKOwLGojfzIG++yfinOUh0L
	oTTEWRdM4YaW2ZJ8dujSYAqMoKbpKYUdSe4v1SOio3yO1dkAI/ofoKO6bfKYQ0RonJaCCql0F3U
	uBXaCDU7RUueBAbQlr8vC22aEmhqrB6dI+ZZCfSGpPbRq4u5de+Ongba8GYJ7t/VvOl9
X-Received: by 2002:a05:6402:4001:b0:6b7:a357:3761 with SMTP id 4fb4d7f45d1cf-6ba37ec0a9fmr27155826a12.31.1796140896558;
        Tue, 01 Dec 2026 08:01:36 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:36 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 17:01:19 +0100
Subject: [PATCH v2 2/2] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-sm8650-camss-clocks-v2-2-aa78a823751b@fairphone.com>
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=1843;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=tSbYgEYxZBWeMO6AZMBEY4sZuSvK4h3xuBWp25b21lU=;
 b=P3JwKl1c4dDPAS3CqDw5xN9706uTdlbpPR5nNL35lT0Dc2fltaO45Zmx+AQMJ9Ao+qQ54Miq7
 LAEn8j37KEgB8YI0JRCoNBm6DPaN+EjefeRe/qoGULgZnxEwVCeXM7O
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Found by manual code review. Since in the current camss driver both
clocks get the same rate set, I don't expect any changes in behavior.

Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Not tested on a device.
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 86fbb0fd6472..bb771c95c3bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
 				 <&camcc CAM_CC_CSID_CLK>,
 				 <&camcc CAM_CC_CSIPHY0_CLK>,
 				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY1_CLK>,
-				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY2_CLK>,
-				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY3_CLK>,
-				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY4_CLK>,
-				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY5_CLK>,
+				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
 				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
 				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

-- 
2.56.1

