Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678858;
	b=XidSEwQISC05W0JytP4f8tRginPE/2gziKr6jU/wFni2al7TmIgEbCBWF7eQ3CnLcHi8
	 5LWNr7o8pyRzMxpb2GW5ECPM3NVTif70AMbo1SOU/Rv0XXZqRbSIxmmqLDX3ave+GsSq9
	 pLUTea/oA5BuGFY04WLS1hbUQN6FOohga9NuF1G+WDxuwN43sC1LBMTvQLYv8iRnlinX3
	 mZU8P4HYusZZgt3bUL654qY/J3qhQbDB/nH+FRJc43low4GDtRCzaA2Ym8Lu3NMDHAwyl
	 YgzffwkZ48OtYhz080z5P4Pbj+dMGLmO/4WGQkX+DpEbdCMOTMGx65X3h9Cuyp4Zsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WwSLIJlc01Z/L3Ejzp+RkEUWTLYGu+mfKFQR/VMu1hI=;
	b=l88O1KdKP5YN3rA9gEDwG19HD3/4wgeNEEYooWnLfvGm0Y6DPrHoskkSWWJ4ziD2HAXV
	 fJjC2x73nQGeUQRk61eO6KDwNAKnUGwDDyDYhMelAtYrcy4X1ScBe/2nHsRGxQszW+i0z
	 hyl4YLFo0ALW5vG/ojLI+Lh9sr5RA0TgYBs1wUvx59WG+DkhQsSSuvn17/xURbGjC9K50
	 78axGm946/AZO+z/vyuzV9kg2UcN9wJqO440BlNz0v6yxmt90TlcdCeGgek2E7Olem8oG
	 Wahp/GOeh6yr0BNhkvRSKAwR5XWhZ4MtV9u5/V0neg4ADNWRyLlLvX/vfiWl58aQ7VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EDqAVhTy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sw1xjQDa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90F5606A69D
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90F5606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EDqAVhTy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sw1xjQDa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u3g3802303
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WwSLIJlc01Z/L3Ejzp+RkEUWTLYGu+mfKFQR/VMu1hI=; b=EDqAVhTyzdiZ/fxx
	XKd817zwm6eLIoWw9RB7f3C/OJYmVrajOUNIv0lYedcrAmb6G63OBRfEiMXZMsVS
	9UOQ2nJwkIhfT7N6O8DhVtabO27I8rG0Ht4DbFhQ9uFH6VPBwT0iAezXPHcLP/Lv
	3I2adEF8XSw+GZ/PACMBtPpQZUfVBA2npwWaenuotv1v+IJbsuii2O6i/9L2DZWx
	Hh+GGnF1/hAPPFPv3uwIs8CYjjcH4Lgl1rrBjfl2hugK9AcSJ8Z7dvzbyeQd5K1h
	KT/kzE4lTOPNhXMCOaL8hr5Xe4v0Le5mC7SxxY+xC17k2Y6FUzW8h4JwhW4LcwRq
	6vd7NA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gxkh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so511850985a.2
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678856; x=1798283656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwSLIJlc01Z/L3Ejzp+RkEUWTLYGu+mfKFQR/VMu1hI=;
        b=Sw1xjQDaDT4a446cxxVzMKId2i+UMEqHeP/Hac3zHL6iDmjlP4NW7ge0QyhHxjlMXg
         SN/tRiFYwIZ3hBTTCYhLj4RV+4cWfstoFuz2IcSGS1iJ2IuwU2/d1UTDlOciyibggfo4
         ajs+J3px3v8q7SIteT6bxEhVt4jQwKVbu2mRaP9RvS1ht7Vv5cZGCuFSyqU/3cj8bD0h
         j9mUlCK3YgZIr2/2oKKqydR0MOL9alGon0Z4mQIrx1AUD8CaSciKaloqSL+0k/PzXafe
         304jJre9/7jcf7nZ8s5Jjc7p7I+up+DtC4ah9OfqAXLpfPKZrWENUfSfEG8RzjrUrIBR
         8y2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678856; x=1798283656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwSLIJlc01Z/L3Ejzp+RkEUWTLYGu+mfKFQR/VMu1hI=;
        b=Y1CecM8RImna1BCj2yGr+rY6Cp3ZhA6f582FByGjtrgR5LIj1bg6FBINeSFQMR6J7E
         yhI1POWpylLLMf2UseyR4M3frwjC1Nv0MoSgDeouId0wywPlh0Wr7bs0FkyLfxJ0s7xI
         uLVBYA7Gs+OD3u9EPkIgSntTvjsc0M7FNo2BgE9zY+oa8JxEYS9x1G16GZ7Kir0FPNB1
         zFTWC34Mz+PP3xgf3x76sBeI+Ov70XGslVHsNzu+8glyM4jlCyuSoonQCL6EHS2Ne4wn
         atVr/DTHU57dth7/QatbAAl45AmL9uXpe4cnkpHdEQ2TyoWEyWpgkTtJo2X40MkDj2ux
         p9cA==
X-Forwarded-Encrypted: i=1; AL+hErEwg2dalP1Hm0vaQukzThb0L8qwJbrrYcE2fPZDFOzN5svfy+BRRk3Z8/bR8icD6UVO89O2HGzMlPpcMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQHY333DDVxruB/Y+D+WkWbw8vAvLj5Uj25+rWNpjNdG8UjvXj
	Tex5Hhi85NZrNnCSG3DOcXCpzakz/++xqqjbccPeTBi3wrs1jsk6ZG834RtoguOwhOVEZdx5v8M
	1bWOVhU2b4+co2+WXENziygB3tQOpos4nDk5bdD0bvAUeeR7qX826oN8LOBIYuChh0g==
X-Gm-Gg: AZFdTZdduPBUMP34kk5ffGoRMMbrStpEbHOe73Dh2JzXcWE7wa+KhcB3CHhmyJhbYqb
	prm7Ho9Gij8Kr52fpFBKgzgdRSyAgABkwvCz9uMzD1dt3bW3X9yo1odPnoyYbiEyZynKN4ak+QA
	KzdSVQknqX0gucbqO8Z/qOEQDCwdsF6GQmaj4qKpNFPEC/GFSFoFxAufEBLLquQJYSf5VUmsIrD
	LK93amq6fZsEautXDFrnLEHZ0VywA/Kq7yxdJIKyV8pu8mUeQ1qQi/XMAfnRUnw5tkBTH6i6QKK
	R1i9hrJsHqJ1FiJfZTqsReR3lneSUTDaYT8Cft0ZHQ89D72AUJvde784xVbbOxjHkBF7ni8DZjY
	nwUwzKSy4TZ/Hzfk0qCwlh4tYYykRDfB2jgth2SbSjd0oMVAx+7MSJXkHSJV9s4AXWEEdkAQdIO
	1QDaELsLDO3QV/otw78FBLNC+11miP9mEvtzcd9GjuMeB/WkIi+vZmVBVM+nJtAdTerCZKaTWu
X-Received: by 2002:a05:620a:5391:20b0:94c:9152:66c2 with SMTP id af79cd13be357-951de76c26cmr158354585a.57.1797678855985;
        Sat, 19 Dec 2026 03:14:15 -0800 (PST)
X-Received: by 2002:a05:620a:5391:20b0:94c:9152:66c2 with SMTP id af79cd13be357-951de76c26cmr158351485a.57.1797678855436;
        Sat, 19 Dec 2026 03:14:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:59 +0200
Subject: [PATCH v2 4/9] media: venus: vote the CX corner from the venus OPP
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
Message-Id: <20261219-fix-8996-venus-v2-4-ad8a4f82ac14@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1737;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=S2EtABjghNjZjUYlz2aHsmMDXKi8D5YfnXnZvRUrXXU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb3z+GuBH7BN/vnWzoURmf5yrxgxPW2lO8tk
 Uft/6kSB/6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9wAKCRCLPIo+Aiko
 1XekB/97oVoFeaihzF2x5pplj+y5akujBnY8U2wyopLGfERzuUnz6PXVF7I6nDk2jXkvXdVtnQA
 T45ChFWaK8N8Gapsc/FPsUkO+SGH2EKtX1u/4JdSeF9DSRPFXoFqx3ODmZTytZ6dl/OPxP/VZSH
 kbX9YPq/3cTX8z4aeL7sP3BmurfLVJ1epMsZommvhjN7ehtn4SH4m8PFIAlx5FF9fpa1ZI2R93+
 1cbqg4yVgVO/0ZcJ3PfNC4NOQOzkzBj7BwVYxKEsa12uUJCythVpSBagbrMh0laVhT+9HLw8ub2
 clrh+EI6Jj0SmKOmDO6tNMP+VZ/PTMfI0D6NPQ93K9lz0aWv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/bczyDqBjfZB
 ddL381CYEMzq91DE3Od7g9ebh9NpIdaQzve8c6atljR+7y0LF1KpyUS5smwFsbndCHMwi9hKBc3
 ByQutx3A0yiGWKBamsgfyADr1enRwKrXCRNWSiZ5at0M0jEB+DmXR1ZwNYG9W9b1JnFTHXkVDX7
 nKtsFOWZmKwqk670U1FLESuEhheMW4NMdp7+j/E6IvohNJF8Y1//NPLdtPwjJ5IJtvMTzbQ1BaA
 RnVruFnwEK7KwlKHrHiMJjq2252xeEWB7BQPf7ec9sGx3wc6JeUXbLY0OE0cW8FFQlmbsveWSwO
 znGI8z9Bl2hs4pZoyzMXm80KtDtsEHKghRdsIB9QnlB0E64Sy1rewCrDjqXy9iPRfjRMoMqIIla
 w5b7fQdaNvG3qM97Ug18jXV55DCz/Kog5T3Frxqg9vlpSsnFPjZy9SihhuzEoywWWnz441HG7pV
 B2swDQJsVgneOFUVG8A==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b266708 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=OD9OQa2TYl_rHOvSf8EA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: bsBM8P22JLV895xw4W-UGP6r4b5EEtrR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2Wmni4e73N+Y
 yYP4La+Vyul6UWg0KwK16MAU3cOmwKCjHVh1ztzaDYnH0Xvv/LnNwVuTHXXB4rU+8LMulhc2Lrs
 RdNcSaGF8pEmlSvsLYHp/cE6zTqUlFs=
X-Proofpoint-ORIG-GUID: bsBM8P22JLV895xw4W-UGP6r4b5EEtrR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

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

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e1a2e8e24428..d50426b58072 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -350,6 +350,10 @@ static int core_get_v1(struct venus_core *core)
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

