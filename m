Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678861;
	b=T3z9l61ED55mDECbX+Lf1Ral5GmTd/S7hpTgpQfCSEqrKFExsJmFDsHUNvQOWQKzm8MY
	 yfEBOAbcGrQJzHhMgaAcz3PgRpblZpo1mupaCDm8H/8aOqZAIC1ciaAGVyb2JJ6B0i6H9
	 qqdjK1k8wuy6lFoWp9THktYxSaFe6oB1LZVSjlChs2sBn8UC41fuDPbyY2zvRtsyTg+dT
	 F1HIG/XUyyayPreQDXJNxeqQNsgO1iGlisAIGKqaefPIlhdyraf5erYg3eGnrMgtS87kI
	 kVg/9DcJebJnV0w2DEf4I6PKVpRfQOQeaPHkxrGqf2zAIcvmBEe38lVxUMzRN6rWjEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
	b=xK2cP5dnIA6hCiltGUhCI75C9QWYheBljCPSrwdy5avmglGVXkV2gox8onhfXi6Gsv8E
	 IifFibd/gzyolsOhLlg/EL3qIGSsB1sJozXNYbDusIuRvbTMf8jCQwwln9xnjRDXdyP3q
	 mB4L6saWaq8qTtxVqGkvAF7NT5PGe5550QAAPtOrfqbjTUv4jlhtlxJtG19EfMPtcmfk2
	 E4yWmht3tNrkTonU/NFxNrjWosX79hI/2H8viPpvLMLRIecRTnpRd7daBsGvf+LtQezwo
	 W24Vzrfaab1bApUR0asoH5HIfpAgoAItTXfDLj7aoS40wgoUa3/AWTCrXtzzfW1y/Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wy6M1fEn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JIqpWrGL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EB8606A33E
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EB8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wy6M1fEn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JIqpWrGL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uL622135264
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=; b=Wy6M1fEnzO6XQeeI
	UZKotDxEgRVrwR730ydv1ytIM+yK0g1wEDnqrNWMCSnY/FtwOurUatWwoC7Q58Bq
	IxNWxJFM9uJoEfNyGRE4NdZcDaQhFSL41GAGYI/zfhFMsJzJRxeCQ2Uk0/v+ZfKA
	R/ZRFWhrfZPK+sy8eaPooZxMV4aO1tQJl1UqfKf6nMk6ElYow2z0oMTa2M9hxSPx
	ysVZ2nd/21nCcccrjDdaWsV0x4jWEzubc6L0ttATwjn0ObyBe5i1TbcSFq1rnce/
	NpqhL5vkWoWvGTdabkxqYqClB4NgjlAZobmbZ+Zall7CXrsxZrCnl2tuUJXph6a/
	TUm/nA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9ns64x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so531076085a.1
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678859; x=1798283659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
        b=JIqpWrGLgH3tQOHiWA1HiazlcN2+yxVYYdMNGkIK0+tXJvak63B399HwxMuXCqwsNk
         mqqXeQJc9CcsVxBafGOctelJj9NCZ5OiC2h8+BOBBVMO2cOBk1Eq7opigBS/cYDKZFek
         iuPNshhtoW5zvTSCX3Zcmsv8QdcD35CBwVS5OFZkJ28x4RdgDOkwqdiwvYWO3SJUf/t1
         76CAaSJFWzvq4hlqX5jpIzYKhu9jhqgJMXjwYAiWicwCiSrwF75QMNtOIu5LYA3hnBZI
         j2H4JzmOgzkGxJgPbz+DFGKWnzAKeisnpBxs/kyE9bTJ5TTza2iDT5cRLfkIgjRFe1pe
         HRgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678859; x=1798283659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
        b=N9OYga49OBBWW7yudhNH8zQp3MdTDsNp8rXzajwdbd+/VEiOUOALQysfrusVpf/30m
         56uVAKrXcJT7lp2M7zj6IGrwvwHUrk0VQTsw9JbobBzw/bfsVjVgZPDh5NTMgRGdafSh
         u2qc6MFyH+xDzhlZG2sx7ad+FhFU2L4W9SHfy7p+4OmvAlimCwIEdV/aNGVEj8GzYcoH
         K082fHv7ttCs91JsXLKaj4JXR4jhvflgNVJ7bLmrGjlOpbstnXJKIJ8ojvExf7AYQgbb
         BHPhqBpdbeztcezZNHsuNHWQD11hon7r2pHRbIbAOyDaN/629TZMe9rS3nDE+DgFLlkV
         +vcw==
X-Forwarded-Encrypted: i=1; AL+hErHJHyQcL8gjVsT6LyGOBcq6DZfauwfYpKyjZieF4UUIHBQPZl7Exyqes+bZPkx3rHMMHUe2aOyVYA0Vrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0vaeXvc7rTtcGvqwcysPf6vKLK6pKVPIFQ2PfOhH9KKu60SDd
	C9wgG1VIVa4gcYLF3C4/xdQcEjYRhhRRkUoUFqCnQ1QkZ7zeaDZOdeZyzIpI4Vjdt7Vkzc63igM
	G6tuMNsQSfySJFGuXkLlQPnZuC836mk9Yuieekab0poYlLVdmG8MvMDvcr+SKPSmmlw==
X-Gm-Gg: AZFdTZee2xRcAGPv+AZW+ce9LEarUrD8GZI5V4QW8GXTBcXxzCk014dhgrBIHOBGaim
	EmkBz4FyN2LKKeM8+/LIJznBO6u8AutAjW4F4Lqfeerkj7l6D9GfMkijpZCac8zgELgA+7/tabN
	ZW+G3/1KS/3877WHlKO32ono3bIxBmYtadazjCalcKppc7IfhLp5rm+7qrNORg4DyKb8i7JSlG4
	soKGTTGUYPtY9pyMBF3i90WisqKLVDr7cvDtUKm8oorikVMRmu3YYPay6zVc299oVKQrm+AHFRn
	lDwRqascPJEjDGrZ1gFlxxX0xCtRC3lQsjf326ntlAWdy0is3L5vDUSI5tVK2O+K0R1T2SjHakT
	b2M6f0ZA4hShVs/2uzM4Gj9BZqwFFGlOpy8tC8jnLsM3oFe3ep8Xcj5FSdRmtVmFDMrd31Pt1Tb
	6MiyQ7dp0/IW7A0DkhV0nWDusM3D0QoDzN2o3/GoP6o4t/+H+gdxsxxu7bsn/q1BzoBE47bPE+
X-Received: by 2002:a05:620a:44d1:b0:94b:b2b5:4078 with SMTP id af79cd13be357-951da0ba37cmr227203785a.4.1797678858953;
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
X-Received: by 2002:a05:620a:44d1:b0:94b:b2b5:4078 with SMTP id af79cd13be357-951da0ba37cmr227199885a.4.1797678858513;
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:00 +0200
Subject: [PATCH v2 5/9] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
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
Message-Id: <20261219-fix-8996-venus-v2-5-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1008;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HiuJUJgMTYHjcMJ5cQTAo1xsoxIurNXP6AcmiYWBgSU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb3zDBQieJHRz49EdRsvbt463uOFzC8ib2LE
 SlZiXML4qyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9wAKCRCLPIo+Aiko
 1SfyB/wKW00ApZ4ZbdrkECpwLre4lH6vAZtzuoX/ThDf/9+9jFH84iJ163GNF5BkRpNPZuZeRbe
 uDGXvdVVWvD+SdzMzIMkKmNkrKCtXKkvuorHXIRcfr3TogYt3JDNAKLHbvwcV+WA51xO6jjgYB4
 Vr7bQh+H8PSMdrsXsu6P8jatQnRn4gwYRvjJshk2u+Pr5m0KgjXJlO3NlIKkvYof15yJTuyyMaY
 gBDyaw0eqC5wIKGC/ySNKetIVKh4K3f9Z+UMeEF+IUX57UlZKRRTGygKK1auVdHaKeBCmzqt8ib
 ObPkE5xis5NLJN/ZDJNxQycp9lFjQuSo9GW0D1VAWehK6Z2l
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b26670b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=ye1-AQZY4pPdSs-6Yr8A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: aaEFBN2beiwd5zt9Pz7cqcagiUhrU_FM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5fhsKl47gp/w
 wmiRmB0feUCM9fFkkq7CDu0AbdR9rKKxEnHGyKEoAboXYQ3AlHcV9hUsdWsIT2/T5oQi2LGSuiP
 ujwTWLsoiRSdeIb/d4Htc0hBqV6kSmim7KsbUx8IikwjV2ehXzP1jw8zd+zRbjkjoq2i3oSbRhX
 IPDa90JWaB8wTNodujKsYuYEz1a/QSrOp0c4XHzl/CMKdjfBh+xZEXV5MtkyyhUgyNQUD24oceS
 CtZNKz4Vk/w8BkkjDcD+/03PnZMx2t8Y3Op74kUmTSoZCO0XIntqAfUCE3V/2pN9heR/KIDmSTU
 kpo+0tCOwPvO4RyP31/o/Q7MLRcpLfLnlZWGfIrevH0aet2eMjCPRo/dRlzyR886KReuOlVg6yf
 6M4GFj/jMqKVJuMVPw7lfxJQP/BxIgfVweF7DWtOILO0X7URj1p5RYpJnvrte64JToHCAuScWN+
 ef20cVV0kb/dsaiEq5w==
X-Proofpoint-ORIG-GUID: aaEFBN2beiwd5zt9Pz7cqcagiUhrU_FM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzNqrQHDSqG0a
 n6SQDOGlIBcNKWmuISeY4a+n7HV8Jv7/XjMPN/Ikq2FlEjoLDzYRzJaJVjtll3TQ8AX1HNiKJRm
 kTO73dkKAVXE4EqNWNs7raf4Kwy7/Hs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The multimedia clock controllers drive clocks whose rates need a matching
voltage corner on the CX rail. Allow them to reference that rail as their
power domain, so that the GDSCs they provide become subdomains of CX and
the performance states requested by the multimedia devices reach it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,mmcc.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
index 53ceec9673a8..d1d68e2cb6a6 100644
--- a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
@@ -42,6 +42,10 @@ properties:
     description:
       Regulator supply for the GPU_GX GDSC
 
+  power-domains:
+    items:
+      - description: CX power domain
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

