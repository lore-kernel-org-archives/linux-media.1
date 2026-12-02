Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205143;
	b=Zo2KfSLf9yvsTEh+bU+3OSTLbAkPvLAmXEw6PwKkTcjR0+nfEt4hyBQxeO5TxIaadhzq
	 BvBXJxpT1Yr0TAYybv7lOzH8HgRx70lsnb1lEHy7Kso5DOj7OtGMoIvEHS2EBoREPo355
	 z+oaqTm4ZLT8UIlFRcpZ8vomb4tNSi/gdEUqIa4KP4PbRasvTLnSBSwExh4P72Jq6CX1U
	 qSKMnWKXGCc9g7hg+kWGCVLi0OG2Fz7kzLO+lRlLDlQ/F4DnGW5wzIxZmQz5Ijvb+Ipt2
	 kWH6cCcUzSqTKrw+/QD9KZio8GHmP124oc5tcbc8M3coKxDo/HiHZ/oCswPTMWOLIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
	b=cgLElPB12VFHLZR5CLFWSVVvzsNcGP+HPROX+9qMCNwuGhomt7r3AMIocqkwsWeByr64
	 fBGJFoSo8svDkiPtxaw5eS88zEDWp7x7w/NQBHn6tQmE7TTaMqY+RKqsS891G8EaD/ORf
	 xVV2PR3j1X+DGJ4v/iKLQ6UfLW0COcsLTx8okqyrynRf4bEBiC4e9scHAkP2og8VMIRWT
	 x0bOicL+di+yIKXi9vxN9AkkCXZ4DKs/vJ9jHpwsOqEjNvPfCBXNJB/5hJtNBDIovupiG
	 QgzUPkZ6zyTkE0WGIUGAGgPbhUvoYCJe4kZ7S/ewHF3i4/t47u1JN2hliUNr5cCLOlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ux06giPE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE55B606A689
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE55B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ux06giPE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119469535e9.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 01:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205141; x=1796809941; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
        b=ux06giPEThS1XwxUmle2f6BvdYMyxtA8rTASEJZofgOCdV6kPT0q4JRBa4Ech1irRx
         9VKKjH5Hpf3VRx9UfUlk4Jz9+kjVKNHeHMc5zDMCXzVfYPgYiaiWBggegAqSdjv+JbkF
         zgxBkSdoabUDtHWg57nC5e6KkcE9CYy/PRSges0n9bDVugiCVeZ17M7SLPjxjwUpouXj
         ICqJzma5Ayll+BBBsJac/5d7jrljn1sj6Zl0ZtW4URoD9iu6LAOGN4U+UY7j6hW69nkz
         9tDZWnT+nzA9WgjHkHFz4dZbLgTxajxncYih7MdwpN1vjR0AjxDQMBor2Uv9GnHkZSti
         evOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205141; x=1796809941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
        b=c1aclDVrfxdMVqt5ffz400nnO4gHpaH+4mj8/P9k0c2D3ub8HEGZh3lthaJjaYIbWV
         /M0o33jqVd+/j4fNqNQNTfyKYzxlTIk6ynaQWVXXW4kql1fYdu8eVbd1ZZemuVMyv4A8
         ne4TG0rXXEXa+/6JF0CdBTU6vPY8fq63Y0ssHwwuGmcO6Rbzda1/YGRvySWJ39ARweop
         HCmLISNLav05F+cZ5Lz/230N42Pgly42h5yVzfEv3L02JnlRXZV/8mbwwM39DJEpnNkp
         wSq62KeWkQwi/5YUIAx/GIy89XGDfT1/4Iw7IK5fr9kMewE8PN1MDPxgzx1487ofBlp0
         hI1A==
X-Gm-Message-State: APuU4Z+aD4LYTI9dn9Kjs+9ovgJSSWL8+RhbHdwy0gQ332MSt49vh0ze
	Y4MlwooB+GogolET8bd1DqS3v40xtdDkFLgf+CTFJjIlcmm1Z19E2kErskzpY7gET6lUkSePm6F
	xi+cCfsw=
X-Gm-Gg: AZFdTZeUYaq+ctpK8rNoKtpavcX2UR/I2JKINPQQ2PFwUN99r6EVI/j8D6IK34FG2Li
	2s3kDvaO1LHiFBMUv1mU/dJNjj8vJbmfkWhzV6Z/dcXAyg4RzvizsenKEklrGp1NGZRYEvgWSo/
	DxgtTYT7m7qpnS3xjIft9oojTdXMdjVvpQhlh5S4lBYeENQnVwCZa/2wsexYUChaL3Ss1g55S3H
	dfV/H90GsAH9Ut3wIUFDMBUaMAtXtXFY5sYwJE7kfnvQ8ec7cG+O5NfhtpoJyKs7Lc0OEMNkygk
	jDOp60mmvekHmznygYx6rKOA8Dm3FQeyWEHddPxk98fu7PQIyvko875u9/h+b6HDMGkRWSLKY7e
	+4xsiOcLrJyam6f4/2EgENn21PKnJlVwL9Sc8386Bm6IaBNjhQKgnr3hlnRt6AFHBFnVVh+28Wa
	WCmuhtkg/sGuZGcFDusqw/PXcRXksWNTx5gq7pS9ps9lio2IvKbxdWYitm0pXLYVKYTqnZS3hRA
	2FheY2AxXK6fguYwzyF9onvpTC0L9rYVqFeUerO8BVMw4ga93L9JVxFsLXQhI1Y1ib3f2jWLlaw
	aOjWbhutu1FdClZ+mIsGhpfM+9xqzD0FbmDj867t/neJag6TrMVGz9qHpEDMvQn/NG9cbrw=
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1005444885e9.5.1796205140990;
        Wed, 02 Dec 2026 01:52:20 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1201505885e9.3.2026.12.02.01.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:52:20 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 10:52:16 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sm8650-valve-deckard: enable iris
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
Message-Id: <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
References: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
In-Reply-To: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=797;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UoTOQ5a7kN0zU3AjHefgLGxAmngXC4Q76OQs1F95He4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+pSQ7WdF/lHqmv10XlQZ+Puvj2zs0Dr4emmewsn
 TDV1wOKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/qUgAKCRB33NvayMhJ0asaEA
 CBrtXqcno4W2s2w9ISA8sbpFNjkPiXP7UEuQy/chj8naoagOdjCoIanO5LeNskuEHhI6wfLxM5v2OC
 XbTmyvID72lpQ5WPbfkVsHStvZ67JEhL+h7KZeaNNkM+OmalUjlmgiF7t6dQju2mfNtwoRVqk9ZO2o
 su0d+Aq4JJgmAUXX/QJ7rf2cI68RZ9YLw6s3jnRUczLvNdV85QNVVqdX8iIsVnjEScOPfecCCWsmF9
 NDF97a4CsPxRZPxqrzOORULTE5vI/r0wL9AJn1LPeLogjEDqMVs3w6/OOlRm13+tYokbpmsL7yk9fR
 vB1B/mfUr4aUuniQOcmVVuawC3HRnb2fIyBCp7ovt7K5REm7t7HS1JSVkjORoWJNh/rByj9cnM/sRP
 DGxyXGWKSz/2BNC8CEfx5kRbZIQZr71rBtW5ur4OSaO2eW9YQ/7RtL9DjseKRgvEHf7bAZ9yd+9gJe
 z7dHq0ubRcsMZagBg0IL6jLEigZmg4r/i+SOawACzu5yZp0IN9kgK2MnXbJaNBen569F3MkqzPdfRu
 G7+wp56Rvg6k5Xr7PwwnWazvqKzmZF8E079piO2oRSr5cmGaDbUavg9qfh+kOrz+i2fc3O6FFK0q80
 UW7V2srUqQ+8n0MOlHZ/gNgg6k1meLCoIcZzYsd9Ji34Q/idgzIGRzvxO2nA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable iris with the video firmware iommu to allow starting the
firmware from EL2.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 6e7a8606d179..24a32400dd8e 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -1004,6 +1004,14 @@ eeprom@50 {
 	};
 };
 
+&iris {
+	status = "okay";
+
+	video-firmware {
+		iommus = <&apps_smmu 0x1942 0x0000>;
+	};
+};
+
 &pcie0 {
 	wake-gpios = <&tlmm 96 GPIO_ACTIVE_HIGH>;
 	perst-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;

-- 
2.34.1

