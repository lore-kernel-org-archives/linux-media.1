Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514556;
	b=fu/BNVvVGrvjhueFI3eB7jO6BbcRXgFVabw6SeJqclFKJFQCZnykUMrUkuzLIfYrLJoN
	 2CschPttO7Rno7dNLA0rsIj74ietwPH2IQ4m7ELMQGA2m56A8Zb6PaRaUNAF0Ul7XN/el
	 L4UnUXngTgAArY7hgQZkrPEDwxjeFR8GcD9iyZi3PVMLygFcpaTJNUs9ncVJgQPcwuClv
	 I53DPrPYUnQs7Udb9fGX0+zBYS3ioJJCgKfoiRq3J3KVl3azc3QZBlYYFrJ0fATafmVYE
	 j1+2ra6FpZPiONuqQkYBpUKBMzP+RHjffFY6gzOw+jNzfCES0mOPH6l6QqShM8EiRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
	b=C1Ls/9ULpjtQ5uxib0YdpqKzr/uqDv4VzpWDRASbBBi1ZmWEfFsjIXflzjoBn7XjGYSA
	 Bf9KWTBroADq9fijHJOW+0BvpsGkXWZ/8GMLK/gIvtZREbtzfEZzZxOvY3DssP7Q0QTEb
	 wGwGwjzqbSKA4KyW3gFtxN0GgQDHqAJsQROfZvo/jTXua6Qcrh2sdJj8HWzBZ/ZOF/vdL
	 jM5YAimiK6qjxks/wT7AybRmefBSW40SK4z/dNS+Q54h60J1+wUrMtRzkMKjG9ycZCK9Z
	 r421jCF24bkFB8BPtV4q1qvJsKrsM3FJVhQtdStroaUunZIKu5Bmtvp/J5qpd6o/jBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQ8rTjhN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLFb5M1U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4BA606A32F
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQ8rTjhN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLFb5M1U
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQkpO3289896
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=; b=PQ8rTjhNxbjWJ2o/
	SQ+An0AOCB5rbQSgJqLNa+bIX4DeCK1CCZXdOm80Yzq02j/5gU2OJV1nofdxO//p
	sLHWF4hL28h3+a7cEU1AZ8H24imYW3XhhSCv0zhRkUMbAaxQQvn6KEVSCj6dV4y8
	BCLsB7esD1UFBMbYwF/07QkurLrihJkQpHTFSMASioOYmc/SAwe6RhTsiTNPZSUJ
	aIQVq+t5f4WALwPmJJFyISKdq8PZ3TBlZJANcXOnkti81WWE+jxID6SqU6biW/Az
	kkgfrzKz9frnCz9WZXhezV38BK9kpDMxnBcqRJ/iwWGPohDkQfsXDjEB3dlvjohT
	4AfJpQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhdkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 13:35:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso158860985a.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 05:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514554; x=1798119354; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
        b=RLFb5M1UK1PszE5/LIzau6Wsz38/fCGjc/d2rVR8Sj73b6POnW1vnkKEXtUrMZzcOR
         RitQoedMBh6U1xFJPmnnN0IeMcZtwVP4ycOjrhpm84dro9yWgeT8i+FlhI69cjtxfxSo
         tcNt/gG/OMPbG03DcscrFQBKSgGFofGqGf+cqUfQVWr05+gyLfGHzA0Hw8O3C1+m0d14
         h07Ou34C036CloyytT6y7hXzTBp1NUHxjkzUL6U3uCXctY55vBpgapycti6l3CImFftc
         Nl1angP+G1cvt2Ukv9rgm1K8XK1oFBkZK8kZmRIPTdaLR5qHx5GrwA0aVXDeyHXCYcIp
         A9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514554; x=1798119354;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YOCJmvfPFoXvWX7seWa6ZAtRNccyYIS/z5Dj7ihPaM=;
        b=PJt1A0uiNikgaGLtkVK/dLyLb6JKZz2KEbQmFR/s7YrrNwUclPxH/6svlwOYEWf344
         fKuPZw+m6EGzmMcIJzO0Zq1BA0m4QSEFyBespZh8xnSWDfMVxmQ9+gJAupcyjiG5sp6k
         wcHJhAghg9AikzN3lQAgXVPG3LH+vty97cHy/cPna7OVSaJ6j4+/+rdasFjXgPdJwml6
         LOJpRitPZRD9IirqSkhXwvpcExRz1XZsqyWF+QXDHM0b0yiYDVsOW6F7cq9gNwgjxQjE
         QXlkKcOgDXJFZoZVwj5YSLJjNHyBUzDrwjWPYO/Ym3JBefJHqcXRThv3yGelLENfoYTZ
         jogQ==
X-Forwarded-Encrypted: i=1; AL+hErHi7KHShXTQO2Ob9WhmGg755Mx1T+oPrmgVjxJpy71ptvefq4oK0z/yFWkgvrGsufn/WXdsAW4JHeBABw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeKdbQIhVV5PRusYArmN6X8VVO5VKvmMiHhl46EWu2nH5rCWwz
	0CRC8cdu3Y3vC0kWvD7hR3kpViw6hQtwlPYKO8imqrhmNoY7GbTByCQMBCZI8qv196s2lTngYz3
	4m79klKVwlURJS+osIG706Ww0YAbubqo65exC41AaiVsEEuRUIzj4QNV2f6YW1xwAXw==
X-Gm-Gg: AZFdTZdyk1Fz/ffuW70p+aDn76OtLYZkmxX/ZmnRUUc3JO1J2wuvYTk5e+SY1U5K4vs
	uUQJt9ljO2zFmWI8yOigwlHpfDjHHmLuw5o6YbTf0r9/Z0EsJxoge+mRWfqfI1QlktgyueBYkUJ
	p8JopRP1Tr7ONzuSm61GUtZ5OrJnord48SCMsK/Wrq2veAB4GhbYXUi+IJR1U3A0r+doE8B8mV/
	iQ6+6bmf+EulGRbBVohDwQZ2fU47uXjV8e1Kd9+6SI3K70qCCQ7YWkzcNTAbCqVEblZ323d5Tq+
	NA0Ux2qckvKgMlGudnfZqFylyXCrGcp8tEazd8OLoIfgzWg7BoSItbviU9dqt5LqF7wKbm/hdiR
	DP/FS5iTYDyd6GJqW6H8E9UHOTovrXzW+kxmXlcsodluCj7x66kyihGTvbbYWd2e45lN2MlcbWo
	dpoAhS0FOmOM38DozrWCjBtzbgKXsLwZFYCyezj94m+VxAczmH/XC5GLPmVQYbMAXBC4hjxT6L
X-Received: by 2002:a05:620a:40c6:b0:94c:8f72:5c3c with SMTP id af79cd13be357-94f11b00925mr315522785a.23.1797514554210;
        Thu, 17 Dec 2026 05:35:54 -0800 (PST)
X-Received: by 2002:a05:620a:40c6:b0:94c:8f72:5c3c with SMTP id af79cd13be357-94f11b00925mr315517685a.23.1797514553732;
        Thu, 17 Dec 2026 05:35:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:52 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:24 +0200
Subject: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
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
Message-Id: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1676;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NZLzug1AtdiWzmA+gc6jcl+TbIlN/C7C/+IYeSVHRtI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+Uurg+zEFE6Pettwgp8FidImxkmnHaP7iogM
 Tf5ZdcyMU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLgAKCRCLPIo+Aiko
 1S/ZCACqPAJOBhLu6gaGCG4owJKbHdb2bbvFmWFJ4PXsFsjyoH2Hbqb5OZupd/hbVPxCRd9udx7
 jLO3Mx2Af8HrmEei93g/24xDCJQvpYyFpCU6ssh/Hn9tSx97nvRD2eN/6813dhoWdEOWAZtO7a6
 /0v/sOneSPKgYlHMxgy4OK4sNuJT2Ro9w/oW3ORDon2vlZpJxNosPI5M08HP3YDTlHFrQIQB5eZ
 oQ2dwXstttjgcfLaEO75+AtUOZYMOnc7ePW4vIHLHN36EBTd6EIgBmtgtt4DT1e9EmGNA0TaiOa
 Is8BUVxae8NX56QYeurJ4OtYHWUHlS1R9h00NU05ujQ7Cutl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e53b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=OD9OQa2TYl_rHOvSf8EA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3ctIPugi+UJc
 P/q18Hzu9Y0Z4OLyunWSHi1GZjM+ecrowDsWj14D763C/jyS/o9SP3aOnNp5VOjDHTY96dxNoJi
 qDhFg9YOkqvGVToXl0uvuSapF7VtsQc=
X-Proofpoint-ORIG-GUID: M4P_tvRFNuPS69q3m2iVBOuoCXI3G0fn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXy4c39h19Jzd9
 XnaKsl9z3sI0hr8oQsd/0vmurpzsjIefAMsAkCti7MXeCOe8rhjE9S56MyFfkyRmeksOyAXCOr8
 uNXoRoRJf24dPEwXDzWKNILXOF+vNMGhq6pQACKK1anXl0bTIOrzP/TSKDeJLDYipSw8m5NCnN2
 pe1+G4SGQ5WdJjSb7L2tIz287dSA+niI/ZNXHz64+SJcQFmFH8VZduiyrVaWZcSzZnxBcna3zgw
 rKmranfGoyjsU2bB7OJsdOgrjtTZ5oFImn4F51WeSKr5TvQfZOOBg9WIyyMRCeGDwp9pNy5ZZgS
 y+bJOX1E7DG4VPWRhIG2K+Cb2BFW17QQUinNtKqPgwswmwVUWL4ScGvSOXa+bU88NvK2Q4yvBnz
 sA2puZm2Ijcdclw2wzpkBBcTQMdWhX3IQOV4CMIgi93xUvFvoOf9tOmhZIvrpp1Pq02+S1Mk/3D
 uWRjsRefy4SMwS4Tx0g==
X-Proofpoint-GUID: M4P_tvRFNuPS69q3m2iVBOuoCXI3G0fn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
devm_pm_opp_set_clkname(), so the OPP table stays empty and
dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
clock is taken up to 520 MHz for 4K without anything asking for the
corner that rate needs, and every genpd in the chain reports a
performance state of 0.

Consume an operating-points-v2 table in core_get_v1() so the OPP core can
translate the requested core clock rate into a performance state.  With
the MMSS clock controller made a consumer of the CX rail in the device
tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
a performance state requested on the venus device propagates
VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
MMSS at all.

-ENODEV is tolerated so that platforms without an OPP table in the device
tree keep working unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4f6d..9e1b10063fbb 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -343,6 +343,10 @@ static int core_get_v1(struct venus_core *core)
 	if (ret)
 		return ret;
 
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV)
+		return ret;
+
 	if (!res->vcodec_pmdomains)
 		return 0;
 

-- 
2.47.3

