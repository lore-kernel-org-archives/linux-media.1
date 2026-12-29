Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572207;
	b=OhcGokloFIEBlRYwJ63+ooPAve73G1L5Fi3XWtQ9GlBc66CLA/QdoaoOpW9yuBXrvNTc
	 a4x3vV350L6gCY5ONjuaHuwIS15f3ZBypZkTaFLPbUELaguJoCX8FKModRx14gQkHQ9C3
	 T3hwxFKs1W+EwmMUWRp1vBR4eaOyY7sN3ij8wUC/6GZsVv/LKf4dBdW6veezWle8KLTRU
	 +9HzUhTAAskQKepXA02/8n/lxfTXZ6beVaE+yg+DKWv6JpwotnttCnimqw10672jtUPj3
	 /uciE+KKi0Yly/HvUCv3iLPrb7N9G4m7+BbjaIC969d0++jUQ6o/UNAXJwBydlZFyXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
	b=VCYELmfyrpDepyf47RYhlPkot3CsyZB578Wv/nkcUMxAChtQ+Lb11g2bupYXUOkSWiAt
	 kRW/eLqPH541pDo3xozkpYbww79tU/Kady0thA0xa84NUBTtjJ/WBWnGL1xHll/Ur9CmO
	 xFPrxj5uUEReQjMd6gqbZEUrhYKPGpAx1pQs4Tiwn9bfcLRHVgNDHwRBLfPjw4cqKTcZf
	 aNJhQTwCDomFc3E5H3/WZ1g99tQCk5TpWH+EWSgybAOF7ETnbScaq6CnGc3V2d5rVCoLZ
	 6ldnyuWufZk1zpiXJI82L+0cfBj0F4XpFD48quZxVQ0/ylaAx349F9PCvne/cJxZvEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSMzq3ZS;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E84606A6A8
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 19:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E84606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSMzq3ZS
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-5898b2665b2so2682143b6e.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572205; x=1799177005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
        b=kSMzq3ZSIxAL0nGQI1cWEGlkiW4iqUTS+1zgV/wVGciPc0etrcuds3L19+lRO908qt
         Tv+Aoy3F9e3C2/IRab9HtEIvqBdB9SJOYeuFdwTH+xQlb9MkQ2WDhLOhrXpjSnGT1g1B
         SBcG5EpDCts2M7nvEYS2T77D4y2ccz95urhQVZm22oCPKgtEishR8lyW/mD0xQCXYEjl
         EyVIiEBHad074P+6WYfSyLvdNeCyz3tgLjAk4S8rwnhK0Niog7iGdueitOeA5o5q7y3w
         t0lgbB8ZC+8hoaQ/LMhZd61Woq2d0AmfAeYArRBDcGfW/2fasuCIxh1UwFnUenFCwND4
         Pvtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572205; x=1799177005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
        b=q+dLYKfajPWuAAOtKRgsYgftMEdIuSGnkNrUOcwLy/HCfVT1oAqFuGb87fUMs8gVGC
         TORa56oHaOCYY12qbZ1bomagmYyYcPrjWiMOopr6EzOEhdA5JY6Lw3eQvQ9usbuhFq0E
         TebI7LR0pu9pnIUs4FwHmY4LVM6k5xfdqmhBF2xt1omIBauoSt6vdTgKqbOSQFRMBrYj
         jSKuXFmK1Lsjwtt7r5DmZzDSGbD2FKP6+mCiA7ZWPQAERtf3c4zzr7NbaZfG8ge9tuEI
         D+VR40NdtMvmjF3wtB5dNm9nflDdgyQX2qRa5zvlXfrSQuPR0n/Bp9yUljPk/hmtWyOL
         wFWw==
X-Forwarded-Encrypted: i=1; AL+hErEaOnK6/Ry/CnMYML7YysJkmxl/oAl2iflGEC5zKhGC1TSsV+wunmdGkTRqTxAZoM3OrqjbgZ2xgc6g3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEsZpR+be9eu6drR6NvaEAH8Jvu9+6JTxhFW3PZxHgag/+mtdl
	P9iJs2wiSL6tz3TMjRfvxAyXUQ6J/3tNV4GMHGWY8/sVAXNta0Q9rHUX
X-Gm-Gg: AZFdTZdBauNHYZDkHjKppT6OG0dPuzcoeKQDqEgj/Gtb9xOTbWb7Gh5isVA0MfnBmAa
	/RZ1eZUg7u/cfG1+1Tqxy5N9gLwhpYQcpx3jK78GSNXV21uWP3forJOFs8ZR0Znci3iUmKHXfoz
	wtMhNLw/UpEAxyp2UOcMRm6EaK12TWVPVR9XPtFotOuQ8CdixV0eIH1Pj4XDWh5abVNLB0Hf96c
	TE2KqW+KHOw4X9VY3gv/uHmpwuriTCekp+Uxu/ac3m2YZK3MtNypU6/ZTLdUW7f3sxHb7aP+s8b
	9lu34/1IdJqetqbOl+R51H0NTnQQKO69q3qUGd52fR/FSVSuovlNMW66WW8YzuPsRO1EPNlReQp
	DQfdVNA5Hj/hnLElRHroiUu+NOsG2NG46vhOhyKNdQWZkbC38cvL8ZWDXQRZ+/VD+KNHqcFwuQy
	Y/CshRLGK9nJZQBQ+OdWbVBYgwCZwQhejKn2dW7xrz8/j45DkQQvv/CxGPOu5pBFYuERACg/m5r
	fLB+ksfJo2c7iQumiAzoXCjSJkDUtKRrF17Qh/OljcPk4EgYnnjfPNwL2vh6w/UBCEwsHfXKuOm
	Cw46cZcUWoGizKznbtSkzQN8hucCjcTzBhIryh/7Irn0G26rU9sSi/dcIw38GbnF3H6tfXwfBjj
	IQtnga0pmVZmZiV+vmDadnKfPlTiKFqx+PfaRxc1K
X-Received: by 2002:a05:6808:4f5f:b0:588:2177:92a8 with SMTP id 5614622812f47-5899dec1088mr19377698b6e.37.1798572204980;
        Tue, 29 Dec 2026 11:23:24 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:24 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>
Subject: [PATCH 1/2] media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps
Date: Tue, 29 Dec 2026 19:23:19 +0000
Message-ID: <20261229192320.30-2-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The CAMSS power domains need a minimum performance level to be usable.
Allow required-opps, with one entry for each of the five power domains,
so that the level can be described.

This patch was written with an AI assistant (OpenCode with Claude Sonnet
5.6).

Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 .../devicetree/bindings/media/qcom,sc8280xp-camss.yaml         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
index 354130aba9fc..b52878ac9773 100644
--- a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
@@ -117,6 +117,9 @@ properties:
       - const: ife3
       - const: top
 
+  required-opps:
+    maxItems: 5
+
   ports:
     $ref: /schemas/graph.yaml#/properties/ports
 
-- 
2.56.0

