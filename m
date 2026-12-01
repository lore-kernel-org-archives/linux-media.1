Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140897;
	b=YUD5oCuB8ipqymkYURuvyKZ28nIUDEMZletbKVHscZJeXDJBkWfd144J4QefpoTS4ZFo
	 DtvqJ467HosBabXMl0olEmPXvs9CBv23pO8+pZnz64y7RkYZaPyr1eLxgIjMLLbP3Rex+
	 lV+ck6oTpJqKB9QRH/q0Tka7am8BFbTjJUlsvqeCvwUKFK7C5CkFlfOUnZ7l7pU03j+7P
	 Jvse6wOdYB9jVVJbsToA0y67YT3wW3w6r4BhE6nJ5L7dt1vLsM5nMzsxU/oEf/7F+6n3M
	 efHzCV063HOqJLLQkRX9ELETCLPz+hmdbsuHhTvz/AWrLW8f+fX79lvfyD2uZXvfNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
	b=HzJHJEtTSnhwNPr5O3VC6y1fKsBMgFWWC1i3tKdqjwIhoxvcs9u6bOL2RFt/Z3P64uNK
	 yxnoDGDxO+A8fwVsVPHAcolsWrvXJYPC2Rb0MWtOa1DO/SV6tVEhcwx74sx9Uab3yIJjI
	 sy/67jZ12XyhotT6E7WhT9IkYx2ckDwoimunntbPRNCQ+iFlh1hybn9ouPgOwuUhwabYx
	 eaUoc6SSACBGhP4LPJLKzV1bH7NQF4E7hQyKpALht3Kxry1MTf+FupkAFX+N3KEA8cV6/
	 +1p5uPZFUX3wM9EPzx4PnztwVpEcQlzf8vjteIFsbdX4UXuoPvumUrufjUVVgQae85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1S8NK+3n;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600CE606A322
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 600CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1S8NK+3n
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso15824030a12.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 08:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140896; x=1796745696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
        b=1S8NK+3nhzA97rs7xeRQFaFl6HRfnmQyhqHRWo+UyVkUzzvgjSLxbWGfxsiTbOWpNz
         LOXX7oIQXcKygG6O/qyHXB6FiRuQHqPA2nsvmmtX/aKpv0JegcDnayq6h3ZHfVyirsaH
         RCnoLZ6nQzuXq1F620VsyU9PemKZvo3Sdye7hEXJjqLGmS5oKdktBCWxwYyOEY12wvB+
         tXmwxq30p7efZDgIZkrYOwcqHo3DmfJ1WqqjBRFvgjdZtTQklXhZweiy5M1htEAAzN0l
         NmdkAzcw1GfocqhBKMXs2rK62s0E4doKlqe2TYXvY1yewF0D7TVky7gkvL3vZoCVXlvB
         FYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140896; x=1796745696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
        b=pQfaim882h02Wuai4YsBifOeF4a3R+7B+LWbU7CsuGfLj4C7PUMa8S96BQSPXw4D0N
         tI1ms1YST6hSmd7Oqk8w+Ods3sfm6Mb1pVguLt+VSxDFq55GGl4pLC7HRdwuR0bNHM7R
         eaIRHA+2RDj4DEbiQosehY7OyV+lcEP49TGiUl9Nls6jYMWSK1H2Z2b2gkS8yzVbMFmf
         2Qg1iSSqwDK5aKn+2gbaEKCa74H/KT+2uTsKaWMdYhHVHOEwWPU5i4SwbHZ6ZC5ahU2j
         sXJ2HO9URr7ghHn4Nd4+kG3DmXH7LbKgrFjfU82WCwv226kv1YU1aWzkiPoXbH/88og/
         lryQ==
X-Forwarded-Encrypted: i=1; AL+hErHcsCGlFoZ5nPepXO3QeQAB7AJbhRguYX+4nDHYE7L7ng75ZH6CnSpPcIl5KyMhAuAGaIVRZplSlvDPHg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/irBtiN8IQLTIkLgqLU+dRcx4JartJOozOvmSm5zkwgqnHRMG7
	l2DAIQbuFxSYkU/09D/6CcJlZdl2bocGy5cQPkwL6/pkCOTwsLkkZQwsD5wVs5TmvBI=
X-Gm-Gg: AZFdTZe6yH8jquIBd9OH9032IXjwzJcSyOH6nFRvkStpFVDl24gNDt9mneBlbmAp90D
	LrG9ZoIdnXF+zZJb745aSy4de2gg7BuH/A2YnXNqM0Y9GtN1nU0zeMVuOEPHhBlFk/+XXoD+ZbD
	zo/0ah4ASy2qNG4I7+F5g6b4X1/9P9aQ8kU7OElmaf26Yd6G66bsrUvzr2AmgbdD5fISRRXsD9u
	NqJZBwGh353eJG9lSOviTHGg6m5m+UOfdx3JS3EIz+tRKYznrPqNplnrX70aNZyNGFHsolkHJl7
	i2unmoFQAx6yYGlgYkP4l4SkTJFIPVpmsIDSiyrM67BjpdDARXHwB3FoFUWtwIvdS/+A0v7RNBz
	s6vju810vd3l814950/tfzjfuFcJse21KiJeS4Fg4HtaSd+N99O/9PcLkoha3+tRJRTEtMw1Bfu
	af8O1A/bKe9x5Q6kPitjDsfmSyG1rHPVsMLH3rkqkfGI8uktRtqeVAIbUNxmgTD30fGZSf7hUmI
	v44BUSKG4miGj3MbNZFAmYKqaAO6TN2HQGVLysVo5dzrqHT2wtfrp+UsB3CDisGpJg0ZHrrsYOP
	3fRpVkbUdBnfFEIPRZIEnZ6LgR+eaJxgH022hYWmb7dHv+mp+ffnaufFv9AniPiD8+3CEWa4hNv
	47tmUXF8=
X-Received: by 2002:a05:6402:1813:b0:6bc:4863:5704 with SMTP id 4fb4d7f45d1cf-6bc48635b62mr1293522a12.31.1796140895917;
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 17:01:18 +0100
Subject: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix swapped
 clocks in example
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
Message-Id: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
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
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=1920;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=H4QjsnvIbg9JkMc4Cz5Mkrg1qyb1fGwXrk0DnzQSSLo=;
 b=4DB6+6Crf8BDzdh7NkSNARwlXJsc5hP1z32Rpo2at30+4oxuFYgrzH/l96upJAv9zKltWTEnN
 B/xZarxqKCnCejgB6QCHyhu22CExxGd3WD0N2Kxp10jmaPGyh7UKKzd
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
index 9c8de722601e..4d9f37915196 100644
--- a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
@@ -254,16 +254,16 @@ examples:
                      <&camcc CAM_CC_CSID_CLK>,
                      <&camcc CAM_CC_CSIPHY0_CLK>,
                      <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY1_CLK>,
-                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY2_CLK>,
-                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY3_CLK>,
-                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY4_CLK>,
-                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY5_CLK>,
+                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
                      <&gcc GCC_CAMERA_HF_AXI_CLK>,
                      <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

-- 
2.56.1

