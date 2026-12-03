Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314925;
	b=IWu3A1vqs2L14e4I/1RttIyHKd1ALOrOUHi7QXv9APdnhbosstNvMTRSHha1KSimCLki
	 oXot4Zk5z3lPjpV79a8A2FKSGju/bNGhzerHmg+n04js848NddAPRYAkjM2gamctkNBhq
	 pW7uCq9A1Ke+ODSDnjTDRkUI4uPvINcpTRkHf2zmyBHxCg1JkTQVv4eNvWvG4VPg7ivON
	 NLcJWMOMJsCrzi7HSl8qGkD3JGEeshb2+/liW/eg/dW+eL7WWZvB34QB12Qaur6NG+9Xu
	 cHGMWFZTocPJuAIjMLx6Pi1HpWRpAQxqoyk5Bp8cSVtQoByJ8rB04PFqVBX0DOmU4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
	b=PDV/QcdL/cwLQArN0GRvVb6jqTitdYKzNKRqzI1mlDCD/iepUJ0Am999itP8qDJUkKBG
	 G9Q9uMh1nAGES/E58bykjLdWEF/AEwtc5V+fmJmVokzMGHF7ZfQuMjK/eoADFMfTSiT5u
	 gDafOlHjWbRww7h7Nv8h1+feFNaNPkmai1xCnVyGCdh3kDzVuz3GEx6kcP9nGt+vDua9w
	 +rx0zFQAEia+dHYNj3Wsg8MB1oGashHIIocsCROUMoRZAEKpT4s5XCMNbequY1EsoOAtO
	 UbHRqIeMMO0dQOYFojcMA4XUIKsBvXrLXz7YR1RPkcuEuCdZhBS+tsZDdXj0fFF3Ydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gynpSEJ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Il8PK0v+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AC9606A680
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AC9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gynpSEJ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Il8PK0v+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmUY4953821
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:22:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=; b=gynpSEJ6e6cV0v39
	XqH+70bc1daAahJrk/D1dsg6uENdv64Ty20K1x+I6vpQ7iG92xa0Qv5K/W1GaJvj
	fdB6GzaDmWuxyxC1QlA02tMlmN4PA8b4sdMgXKZUHSzfsg9F/KJxducHeOnGbIv6
	THEyqzNIfkJCniGB0QAdmEfCqllG3Wzukc0/0S4lfrNRlBvaoaxjw9p9aNoDdVpn
	YMeqH9+ay7gqzZSPf2D1nk/EHOJm4/BpDqXQnniNXCf6DmRz5wOgTFjvwretcAlm
	n264tCL98Myrmm3ai4TYz7L/1MKiUHawipV7GUPMkv1Rt5osUYGrsnLdxuuT/as9
	VlQlIA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnskb0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:22:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a064f294cbso11542282b3a.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314921; x=1796919721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
        b=Il8PK0v+v5nKVlUas0jfB8rj+a+FqxgJxS49G+n/9iDdcnJARQgFEIjrjg6oKG1vR3
         xFnV7VOxxQwpqNyTh6w9oo3htk+/+70Ipw/dTm7/vcw8WvCaJ0c5cmJAIoCqmx2/Vbi0
         xBuJU9c7dhW7uHQ/uM/MW2ttiDt0+n5uY9YdY4yvGOWKiP4pkpam1qT3d/mhLcl1QMw3
         vux5ZtairszoLTagWzyQqQkERkPsC7mtVlev21KRULj8zRtCHoPcK8nEqehfo8qUK0nJ
         pZdvLoW2J4UYRLKT+9To1v8CtOsIWXblT7BzOPnpWMKFL7ZWgZYMFfdf9JeWbdoeRD5h
         dmaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314921; x=1796919721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYr/PPBQMyXbBan/Ev2SQeU9S/40712D/OafRcClwpg=;
        b=YGqYAo3QOPYGAYPnU3Z42Am+Lqevd85fUPjyEtiu0xcW+2MDSsZK/+PlGfh+7IywhO
         1377kpVRvL2B4BSEYPbOlP3iAnn+n+aPHxs1W9+vpgLQdLEEa/KvrUy6aLpN6FFYgHPc
         sCxtbGYNOiyHzrFk+t2RNwJvr/ufTFaWHQMJF+H/cYO+DDYYbt6Zm1CbSIm0jAPUxdqc
         wwVOvHNRXidHKysmc/1hN5bYZ3m9v7CeG+IiYIgGI0qsO6ecPmWYFFjsbQx7LXS0wHF6
         CRdvQ6BHV3hIvIeNjRHX8cGsCBdLHQnQGaDVuTNMEnjWs1s9WWhhlrYnxLjJDmfr6XWV
         Z+DQ==
X-Forwarded-Encrypted: i=1; AL+hErEC2o7m4nnSFCKo28ZMBYTPUuZz4nCo4JsWpD9XuLejIwuiTvE+gjqI1VNLcN1gqvAV1TD+c+lcvYq1GA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/QPpcbVItxsi/7X1t9W3SxSYD+9uWzlPpvdp08u1Hi/7k+8SWx
	mSW9+1+RGGqdw/F6ADY6M1lRGQrQm/QtWf/b9ex9P6E/DdFYWsYmZuuGIPNG2a/TlOLAx6U7vv7
	WGMookq+6AQ99K590CgiOR40JRjl1pNMkqDCme325X19+8FyrAtH0vlg+/I9EMFvCVM/eszMvfg
	==
X-Gm-Gg: AZFdTZf3LLYBFWVfF7/llQDS811KrECWasQWsMurj/KRY/GLSbcq+NDaKEK4pIsoMYm
	n7v2xphwOH1D3Y9PT3liOa1RqmCtoBlvmsGp50LncStnAkF1cviLttICcgy34zC5qSP1Pu6Io9i
	+O2dwzS0HglJA/zY1JzhjOarcj3CHBPwBAhbPjdNMJ4mjxJRNQ/OIHy5fXzsFDBSQrzP3T+g6bY
	2cEEfKojAFCeg+lNlRLK4akdo20x5YFljL5aLvtnvE6RM4nix5UDO8WxM9QbXpdhO044UAsTNqZ
	rxG0koL7Aky9RXSpIbqAPta9dl5FlS65tX+tRmtSU4s8kUMKgcqy8Idyh0zUkOy50Q+kBr9eg0R
	v+A2vKh10slrjFzY8wsTLn4YTxfvPiMyfM7mIFySoZofYyjy8r6yKhmErPRpT4XWO5kwSEM/P4h
	+T68t6
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr48783289637.74.1796314921260;
        Thu, 03 Dec 2026 08:22:01 -0800 (PST)
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr48783250637.74.1796314920701;
        Thu, 03 Dec 2026 08:22:00 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm24180362b3a.8.2026.12.03.08.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:22:00 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:51:49 +0530
Subject: [PATCH v5 1/2] dt-bindings: media: qcom,glymur-camss: Use linear
 CSI ports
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
Message-Id: <20261203-glymur_camss-v5-1-960a6030ca6b@oss.qualcomm.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
In-Reply-To: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314910; l=1819;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=edgsMakPbb2qQS1x83HbqTU6wDkcRqrToBAa+4dQ1xw=;
 b=b6nu2BHG7BrJTox9zCMgCfClxKwDN/NgNe6/wsSmIK5VVGcJ/qAu+IQuHTldtuvvqYzU/H0a3
 MBhB4siHt+FAORronTfZyrRvE/eCQEHZ59kF8xnqG2ZNeO76RMW8CAz
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: MW_x9cMl76XJYt3Sup0on26bGEHumsvv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX4LMEWs53+fS1
 T73AFYQkzV3kSFdcYgVa9TXlnCnpdtGcKzvRqyX85ZiMAjKg7UgZOgDL8lg8ctJM3d0LtNsNNQy
 qIIPStAUA2js0OoNTNXZAiwveO5as7E=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b11972a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=butnsgrUGOw-u3YEFNkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX4FiyvmsrMKQM
 fsP2b7XOBxi4agEqO6g+FRr3YoHYBJ5uLUGsE56cVsMMZOl87i1DFOGJu/jLsOLAg0jRAW4kYNG
 FZzDBAvy/BxGonWFvqHChto68lXBoqkjhvj1HGQ+5yqtCU3pZgeCvtAlcbmbIrZnOvID5OP/sP5
 iLUSiLZoSaTRcmpkZKAQ09KpVYZ5gC/ldd4rBL0jD6fGaNFZ3f4WMRK8hb9K2NA8A0/m4eQ7a7P
 5SYuEosbbGPxd84bY6HKU8wa+iRLE1aor/Shck6tt6e9R+OA4X/TUu9Xe4PYF6eTiJu66MUMg6j
 nxa/5+OLv+Ibr8mDkRe34wsFH6jw/volKsy1vQUWtgLMJhHuz2E8NQpuaGFsP5+X+6+Fv+1o8Nk
 Zql1gaoGXDl3+SdL9wULVezdwSQafmn+7uJPTk54yOgHwMs4x5O70MBCWacd5haWEHfZj0yxyda
 q6PRzFBNEzhq9kfG8Og==
X-Proofpoint-GUID: MW_x9cMl76XJYt3Sup0on26bGEHumsvv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030065

Glymur has three CSI2 PHY connections: CSIPHY0, CSIPHY1 and CSIPHY4.
The binding documented CSIPHY4 as port@3 because the initial driver data
reused the X1E80100 CSIPHY table, where entry 3 maps to hardware PHY id 4.

Fix the current v7.4-rc ABI to use linear graph ports 0-2 by replacing
port@3 with port@2 for the third CSI2 PHY connection. The matching
Glymur driver data maps port@2 to hardware PHY id 4.

Fixes: 1e0c8f82d710 ("dt-bindings: media: qcom,glymur-camss: Add Glymur CAMSS")
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
index a0b77edc212319fad69113f3d55ca24f184d4b23..18a38fc4f9025f6b927780f55ed4fab194091c02 100644
--- a/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,glymur-camss.yaml
@@ -109,7 +109,7 @@ properties:
       CSI input ports.
 
     patternProperties:
-      "^port@[0-3]$":
+      "^port@[0-2]$":
         $ref: /schemas/graph.yaml#/$defs/port-base
         unevaluatedProperties: false
 
@@ -288,8 +288,8 @@ examples:
                     };
                 };
 
-                port@3 {
-                    reg = <3>;
+                port@2 {
+                    reg = <2>;
                     camss_csiphy4_ep: endpoint {
                         data-lanes = <1 2 3 4>;
                         remote-endpoint = <&csiphy4_out>;

-- 
2.34.1

