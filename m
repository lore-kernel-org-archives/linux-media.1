Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678849;
	b=noTK77zkHCw3GssjnL9wDGMwTl162EShkfF/Wl8W8PACH7bqLG+J72xIlPpd7a3sNZaN
	 dNOHMdn62bQvkC7e/9T9wubCWb57I/FENbSzqNnHAvJuaZ22mh4mIefhJgbVzsyA7ucpo
	 ZfILz5MMlggkzWySgP4K/PdUbrv6LntzoLvRi7GIV0xytfc3hTEYM7V6K6h5Dd+CQ1jI7
	 1w5fXL37PZtDejdOTpCjzmHPOZ3BV26dO2cq+qefB3ahwgrDcG++tyktI+HSpyPTbUvGy
	 EtJCasu6qmJ4PtGAXgSvIc8eu2Kr15qvSqK1xWqLyvmsmA4Fm+/ZkhwtP2oNZrBpzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
	b=0iSJ/kJYCJrhqWMpfWMw96knHly89GmlPFH+oNsVUlXWo98aUeiRV7xUaQgw4AQd8uLr
	 ByDgZ2rXeFE42UUsNawGeg5WB63QO77zzFibkwfJOlKaooPoonDcJnYaAJPEt89xIRi6C
	 iOxX/PVrtJrmCeEIo7BQgVSkRuetR86nflYe2P7vcaJ/W/1mWkeiZTo2rRzVnuuwYyT4g
	 CuYHJ53vRjitH+IEIsqOFedPisLAoIoM+gjHebucLpwJeju1GyF/P+pUiKi26YaRBk69e
	 Cg2a+SRV7StTPECBmGDtdC6TX53gUvqUutOc4SMYP+qN0DzrGuVI+pEKHJ1OPKQy5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcVW6zfa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBbr6TLE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04331606A680
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04331606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcVW6zfa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBbr6TLE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u0XE3611612
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=; b=CcVW6zfaW+eergjW
	8WmZ7lUc9HKJ4eiMBfdJAkU6elxjmurED93eETUWQusssfA/XzMh6cl9X7bhXOw0
	FmspKG/u218tTrBALZeBSXu3Oa5RxE6Hf9fvEJ5ThDaONZ/6c0e8Cbmt+m7J45KU
	xXG4bRR/BQzYnqPn8DANCG7zi3UEWAePzCpRehnwVQ/yC/jRcX3h9IPAH30sJUKR
	bw+xAqxYAD4gTxDaUuryAZ1VGI69Eb5zJHZ4Qu+YDmo77nr0WArfT21VLb18mQYw
	2ncnmFWYJc35FonoiiDRkxwQWLikTfrWVZLvqZYaYwIVTcj14wNAjYWT8QmOcj1/
	6c/6QA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8grah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:07 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so480760985a.0
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678847; x=1798283647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=fBbr6TLEbK/NOQHWK6m1wht/PjvWGvJNZiRZlPfAQu+7FEJd4M+04P9jnsu77pyzjO
         EFY0QFsVtSPpVR+vVQmzH1Nh4CKcBoeb0H7Y/k5NukRhdlqhnAX4xDiHtrMreFBFZMf2
         dQZrFroUo3fneLxQk1DB6/cWr1fRaCgSRCiWdcVUR/T/PweLz/9MKjbWB0l1TkljnNOm
         y6oer9q1REZK2SkjkmaeOB5YLItCogiBTgHQJy+M/GqeNwzjliWP6144XZbk/353iLhj
         ORo/WzflJHSaIErzV/5tptR8oMOfx+trovn51Q9Jp+CcpfECa3v2TIytmg58w2UaYSuR
         I0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678847; x=1798283647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=FcZ8AmOcbWUoODZi266tMa2v/AjkxJJu2hzPNNAQcdLX48FlDnHg3g7ISDXY/6Frax
         4bw9m/elwLaR/FPJBxzHcTGZlQ2zQH5k8sPOkJ+oOKbED2CPGd6PuSfDIV+7rSAkUvZT
         FNYrMDLYnZ0Z/5bWSOVHtKPhHStzdrN0n+lm1q0DnOq8Zk6tyyPexYXj2C86Nzna00vo
         MS81v83tfTUEoyK0Z/CPuNYrKyPW0+Z3scAKCLw7JTZ4B/9UQhQITxpTXC15zffOGgrb
         zLUvmwAMCKsghjJNFpVV5lAepKGQrW85XLG5gH7iiVBQHKsxUaLNVry9Qb7wr6kLKbh4
         t9bw==
X-Forwarded-Encrypted: i=1; AL+hErHXDH4TlX+gSrN/rABQfgT8W+HPVmUzJznSwbUqAV73qR6NY1Xd/OOzMD1cwzxWDX++s3i/ITYizSAtYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0iuf9Y5kcpVSIijV/hfsTfHA5uerQ+t7mWo7dU8G2XOZR7w5i
	OlOsXU7MPV3sBarIbdIkt134cALghxDtZCmXGrHKdwkmi4oCHcMzHcxLAAyR2NfRaL0WuecwFvA
	mtA2UCOhKK0hAi0faRU8VSn/ask/4RJ1V3ojcHOdV2nm5OboLk4RUnE125j1Yq2jrBQ==
X-Gm-Gg: AZFdTZdi1G88NWqvzXaUciNVd1JlHQvUUKfH9tUUnDcWk2DIV4AdBVgzdrj2HaIaUyR
	aJwMkgSr8CTq1Z8Y48kbCMtvjfbx6+ViMsC0udYk6sjgtbGjNCzQpfyFfFa4lwUfs/ahCLg9crY
	a0I0EYUDhjvAvbujwQCn2GqsdhRQdxXUCDcwjvMsovcNHt6dvLNvdPWfQvwV++YPyXyfsCkxUrd
	Ypo10LUDzQCpBEnpY2+oHdFS7iw6OEgY1gSUral0mxbGvt1K4EUVmEVOlgthPX797LhPhpNtysp
	+3/8Z/Gir8B4dieHlyzCZPQiM81XKeJlPrwiuaKKl9FgoWIeQEt4nJvqIZwNOan23FQeuXHjEx9
	ryTCDSjKD6QLq8jzRTKvuZ2bfRWDKDFO8fDSekLQ9ojtHyyuBrqTkMfFMkf2hVBKTL2ovo+1Gg7
	kit7j471+V/D7Au3/f+uYz+Y6rxHNlyasmV5xLHnA5f+jvUVR2LXM5aTtEnbcmI46QI4rn8qFl
X-Received: by 2002:a05:620a:5409:10b0:949:3066:5551 with SMTP id af79cd13be357-951de27d35emr158258085a.79.1797678847299;
        Sat, 19 Dec 2026 03:14:07 -0800 (PST)
X-Received: by 2002:a05:620a:5409:10b0:949:3066:5551 with SMTP id af79cd13be357-951de27d35emr158253585a.79.1797678846739;
        Sat, 19 Dec 2026 03:14:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:56 +0200
Subject: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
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
Message-Id: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UR+paELsTmXaxuaMVD2Bd+SerFn8h5+QixTWFchmAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb11xdY0seND+EHbXU0aUlHm3jaeMRI1+j45
 UKxeXcEPY2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9QAKCRCLPIo+Aiko
 1WjXB/92Sl11aDplqaCIE+bEw8NQ2vPMMQ3agoq8jq6pB9xcuP1KJdhmAeo40C9toCDcQqnbatq
 g31OFczBNS2Rf0xIE0m7aDvSKwANtc2oYTYSeZB5VP3wJ5kt6esW1dAlB2FYVCNrIAJk9vsW2cw
 8bAjND2dys6ovGfltlL8G6SrWUG+94dScW5mkCEe9zvmgqoyKcEMWKdlc6pidzZfE9BDtOfsbQL
 pRZwL3z+IPV6MvTdBOmttZJreKzNC4cQz4u7vMFkG0bfx8CgbZiCDV6mprZ7Xb/x7fsaByp6eyB
 iyeZalBdU/fxu7ysSSZXicQ6WA1S4A+UJSJ8Z7TN57cfjOQa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: sG9eHt6ye2EkyTWNU3tFPM4Uj3uBTVx0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2UwDegCxjO1o
 /K89NPEVWEg+C2umsBvyCik0LpMD8MTwYLaUwl9+uS89ZUYUrVvajKajLrHKJOOuQsrav3xRbCt
 FrpOL6GHQSnSPPfgU2W8mJ49BTXgDAI=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b266700 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=YF1FUBKCHCoxf4kldB4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: sG9eHt6ye2EkyTWNU3tFPM4Uj3uBTVx0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6EZjAflHcrYz
 QXt22bJxhzhweeTwu7jPdfGcG7GRFpBXYx6FfEwHFYK8CteoQdJw4com8cF6IWW5N2RNpKVfA2e
 AXQH5dn8jhJwxsemDCsXIHwEsVLNy3jzlEEppdZQCUt3cVZRr8XxNMKUch6VKgFF0Q+dE38pEu/
 37OJyyItKuqX2CM+cF5qNmWvIZYBm/N4Op+ARIB/3IMSq4wy1L2oEluIOIz+4UEF5abELC4Cyei
 M425shJ+pqKVA1bF6zWQyQxYBRSRnE0MfZwzyTh+89p2DuzEi3+s4wkHiKIUTzuBhhBx5QjAG1K
 YWEsNV5FOOJOnqbiSqRTEdMl5Pf4FLL9NNfJOjs2Nrf4XTor2VscMZUy5AvKSS2Mp35hCpjr2Uh
 nNpa6xUz8A2PKslh7Gog9Qt8CGMfjeoIXwujYOCrqgwW2MWECDsMurQ//jyDIgwmcD0RvHO0f/A
 lNYHeBnFv9lLFRZLQRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The venus core clock rate on MSM8996 needs a matching voltage corner on
the CX rail. Allow an operating-points-v2 table, as the bindings of the
later venus generations already do, so that the core clock rates can be
mapped to CX corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
index 389b545c9631..84a8cde0008e 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
@@ -46,6 +46,10 @@ properties:
   iommus:
     maxItems: 20
 
+  operating-points-v2: true
+  opp-table:
+    type: object
+
   video-decoder:
     type: object
 

-- 
2.47.3

