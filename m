Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992608;
	b=sKwMwQypZUXKHhTD9HdTtcwS09a06Ax/oTvAef1szkBEt2/7Q4cDq6yRE3c6khS6ji9V
	 6izlXr3Inf9XpZ4PWPYLHXHHaEJee78vLhtGL36rTw9hOj+b91L99NX1PJd3LSgXpYf2F
	 4uhojvKxkNMvZnXf7j7WEp40uyaciPTqO8zpWd8ObZsmtaYi1JNpq1M2SE/rZl34y8m6L
	 GJ54j7XaJdHt8XAckLoSp0Wghj0HUcXYZThidx7kxAj/S21XCYBE/ABRDy2DHEguo+iYX
	 imWO0NK47cmBZzsg5KP0zXqg6DAswgdIqSf/NTMkSNTCHqrpcFe/67hNBcYqoXj0Sug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
	b=467D321G2qbkTO2036p40zlk7bsWXtNyqyftckH6yUKpSEjfDTUhcrRYhaVBiLCMJjgD
	 iVkw0p0roTImbEN4Ynv/sxV3rORTVVH8n9nPdI/fsyQCUqMHYptQ8FmBSWdb170HZ+lq2
	 B5iEzdLxUJR+M5aBs69UPvleI175hoaCzS6YnMQkZ6fY1tLiBqLm4WezqncCY8mTFpYQn
	 nMPZ2rbT69hWeJy94H0Tkl2f2UpxLKTkYOHxr0+ezIZKsgTPEiiwyuoKqP10sj+4qr2N+
	 E2WvfTURaVh1FHkNPVfUn1qdG+4ackFOLuds/UIoCocFoEOvW58++YRF9f2Wi3CogpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AC360A263F
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AC360A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9jo3gmv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqwJsU4r
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pFuo3882356
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 12:36:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=; b=e9jo3gmv61amWZXa
	KMU6LnavWDeoXv/m0D/OJRi3nBfEzBoMSN5Sk9S//8/ovPNXq6m8wb8+C4G4uG04
	lVXetgAYqXSm8OdeKNhzzWleAdNadNKXEuP1bCpkRNSWwhdX3iG7mu/TE919v8Pj
	8oDgH+RH6HKu9aN74RqcIhvS1SjePMCGpNg0HhUUpmSEJg++kVRbj5WyzxqUdPVS
	2w7vFRkVEsAWCHGZ/ltZkC6nmp0MOzv0hTbSMwcn2ycVdhXiDjejWh/BWYpv9ijq
	SawgYT7eUWF9HmqjpxFMJ7z9m2BpAFYRosD8QDAKVfTA1wF9vXgvSCMVRvfZu3Nu
	pd/ofg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1a3y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 12:36:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so13377805ad.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 04:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992605; x=1797597405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=gqwJsU4rXv3Mz5CqCeWUSGPxT4QdKmAySLw50d0oKet4fj7iqeOsXzoUJJLZ655xvM
         ULQ7qYRl7baTRjVnEKFMUnJNZEE2hCMgGUr1dZ+cC6YyOgn/WoU7S/3gJ3qwtnCUqdb1
         r9LuLDeLxIjwWjvUSbCGffGW5ll/TqLk2y8FvpG32okJb2h9yR7v9ylZKj9ONMmcoO7X
         dXVb1tFR4iCFzfc83dIsphHwZ5JOFtA18tg64HJl/2a4ZiZtn+0pyiLFLy5eP6GFJVk8
         TUS4zYbpyPlzOxZckH2bcpd7g1MIvoOzEnV7LITB8Zd8L4m6xvfI5hzWXSVC5bIT4PTl
         2U8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992605; x=1797597405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loAHnSCLkDXTcsUK7GgfEoWMWQ3mRt8DaTp+0IsUwgE=;
        b=uyFlThmikJPnmBZQsHqBJUVbnKv5YXMVJNEXxRxVhkOzLifCvr8FAmt5z4lrku02N0
         GRQpYKVrRj37UrpXfmghISn0uiNBs79xFYEcYu7MW8OhJCr33v4B7XLG0M24qDocu/LK
         Bxd3irj6sJear6SzZmjeveGc8K8WyfAtVwF2StccskOkc88NuKFyx4NPYlw4qYPGUArD
         g0y+o8Ts9eGv+ap0ayH+UL+DHO3c9b8qd5kDZzI6BCz3ilKCPS8poJyR+38tqxDrKEyT
         8WZK2oz7v5/gMCoFUi0VWnOTFFLsBHsiGksWIrMnFRwWmdLeAi8YaM4zIHnl/SqKANpX
         ejfA==
X-Forwarded-Encrypted: i=1; AL+hErEtAx+UbYGwrTO8O5tUCCZ7Qb/4oKCfym62fHmuzRSzUtxtZKG9dlXRWj9Yz/T6F1nRx8cih9JpU127SQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOFBXqF6seytAvEfZz4tbeWeHZ9k7AFJz3reE5cJmIyhteH6Jb
	JOJsUj5MxgAchsFsgLlLw8YQg4VaBcZpmfBZtuSZb+d7yWD8PDYYoaaY4JczeBQow+cGfkS8W2c
	FDwvTUvFrmSpJ2z29/JTvJ95+Fsd+fbpGm8IeLKtEbj5xbNghJEk24siPEfzG5WJNlbeBhgZi8A
	==
X-Gm-Gg: AZFdTZdjR0cZx8hsaG8UjtZ7l8UMOlCO6mclnwtdUqPg2jKw9skoj4lF6xO74vNsu8z
	P48X3LEHSOdTtTZxWLipmI5PtV8vnRUGofHvFJscAVsFo30ZoEmABx9a7s5MpBO+6v01mmoenJN
	153Q60Y6mzEazZ+DtCUBxB5270kyDcTk04SYSkw2bIc5eQ+5mkQFCwsbpEMgIIx1/8GrLEQZ+WI
	c6PcIdsCWDVeAf2rmko+c/CdnuAziJkGsfZzyteS7a+P7JHl8DR8Qy6udnlwQOVetMbtfu3HbUp
	DX01OI/XJeAW3zep/5Ml4tusS/1EKWCwLc6K9gRK9B0saOAToy5QjX6NzeGZohP86MCo85Ia93M
	jcTB+uKHHqtPBaByqpREnq60hBp/vlH8WYKLDBWBggYBbF/nbJO6c61sICq4erTfH0NIXO9plN9
	fNOdlR
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959835ad.7.1796992605193;
        Fri, 11 Dec 2026 04:36:45 -0800 (PST)
X-Received: by 2002:a17:903:324d:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f47b58acecmr28959385ad.7.1796992604782;
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:44 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:22 +0530
Subject: [PATCH v7 2/3] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi
 and Maili compatibles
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
Message-Id: <20261211-hawi-maili-camss-v7-2-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
In-Reply-To: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1496;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=cI1FVSWBk8T+I+ZVzLNGH3xNE8shXPZ8fi/s8oK1KtE=;
 b=UnbJKE7756dItPX2gFYDu77ZIzFZEFxC+KLKc9300xKb0F6fXv/tRLnw3my07hpDafHx4scaX
 +WgZSBEpXYKDjv8q4iuTiU/eUQn+GKKIHvc+TeqARDdpoPe7Jlq8fiQ
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: ZbmdPe8ivb7v8LDXa1gz5_haK24esGI5
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bee5d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=Qbo-v1IXpRF52dvEqNcA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXzFvOC8BvPYQA
 Dkpwv890h9/oXBqIL4NSB43Lxqndup1d2J+rsFIX7ZoyN43QB1VNsBOVfSKOn6m0q698RpBnWo/
 IaPq+EZVBDpWrDsJtWBR0/Yh5c1igM1ACRdXMOaT3iMsUHJVAUhcvOr6qCq5f6ZYSGWQTvmU4ub
 0fqNxBQg5fG0Yduk4PWO7IEewvqEn20gXzNp+YGxY89kJyI0BFS2QqtQ+ChDGG/ja2M+XdmUGxL
 WJ2L3JGeRs5i+66qullXPZThC8HuowS7q+/JT0bE75Ki/xhdKWR6tMyyd8rJkEqzoKK2Z32xhgv
 rMM4yTcBDYI4lhqhCbFkPpYWGkLoTh2wSqzoLseVZL36Rq3TyFSA68jW5WQCscjErC7PGxdUnfw
 6m+JN1UIPvjNqAh9vSNW0Mj3l7MY7XuKNkpn5mYX0CBYABYo1lhbJTD1RZzS0p43CCm8f4SR55J
 Xrp2nFGS6IHyB6O3Ebg==
X-Proofpoint-ORIG-GUID: ZbmdPe8ivb7v8LDXa1gz5_haK24esGI5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXwaSRGMOPU/vP
 /CRWlEI9Iw9JZK4EmI3TKwA8pl+cfdzq/t3VawiwmX8mEk0+syklHUlQYxZ95w+EZ0mL3EbPg/q
 ebLY6+liUPCA53mCL5/26sf3xA0xAyk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110050

Hawi and Maili integrate the same CSIPHY IP as Kaanapali with an
identical register interface. Add qcom,hawi-csi2-phy and
qcom,maili-csi2-phy falling back to qcom,hawi-csi2-phy.

Co-developed-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index 1f1e2a4993b2aff9a1519640bc4e04ca98fa4baa..6ed28e4466ed7ccc14aadea4f290c194431be1ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -17,10 +17,16 @@ description:
 properties:
   compatible:
     oneOf:
-      - const: qcom,x1e80100-csi2-phy
+      - enum:
+          - qcom,hawi-csi2-phy
+          - qcom,x1e80100-csi2-phy
       - items:
           - const: qcom,glymur-csi2-phy
           - const: qcom,x1e80100-csi2-phy
+      - items:
+          - enum:
+              - qcom,maili-csi2-phy
+          - const: qcom,hawi-csi2-phy
 
   reg:
     maxItems: 1

-- 
2.34.1

