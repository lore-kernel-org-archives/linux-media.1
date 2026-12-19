Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678863;
	b=XocuLwnOzei7H/A59cxTwmnmVmuGXkE8lcLhQ9BPG9zrQfLin15wl6U1hyVSNQLYlX0v
	 1U7It3kPvgYtrLAVRMDaayDlhW5O3LYIZzKKcGhVxo+ggVpbpCYkDGk/qMQyBVH8UPSJA
	 tts8H3nDKpMaI5dmIoeNdzjJXTxhDoDP5o1kq2NvxQWQsP4G8S5DgKV3EnxiXgzhTTu2a
	 vVqiT4lJlM7ObZJDzbF/eUwGa4F2C2QWMEmdqm3HFfTot/jI+/cNEzOQy6uKilEGWEnbU
	 Bz1y8fXhQ+khK4OUrhWyjRAM8FPxOLMYWOEXS9u1E+03dL1nAeBenEXi4bPqOfz4vuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wuvKCMQCLdQO4+ZhYumoQ0Yy6OjxzG7Y+R9zyGZ90Kk=;
	b=IfMOiFf2YWbtkwYIUfeIzjolt+6F5DJc0zXR4MmxyWfTEc7AVeb5SX/q7t0s02DM1rqM
	 q9lYUCUaczuGyEMpsq9bZ1YJF53UQQHp/WrUu+TYI77lVF71U02S0nCMxB7+BzCS2y3N0
	 S2w0am2CkvixIRSS/q+1A2Io6SGmisY9/92QA8WsTzhTnhrgOYX7U5b4te8QZtBXDlXX4
	 8T4YFAVhPnHqKp/VjHt55x8GmSQW3FeM+AWHj4S7S09vnidF3LjZ18s+/l34XnM8A+oJX
	 itV3H2YQIafeRrhcR+NLDdYZMlNEYNYRKqgpo2Ua8zGzgVhiliEDbGVtcrzoiY8Pqlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBM3RdqZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQ7o3hiI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1F5606A68D
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1F5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBM3RdqZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQ7o3hiI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tu3O1804683
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wuvKCMQCLdQO4+ZhYumoQ0Yy6OjxzG7Y+R9zyGZ90Kk=; b=lBM3RdqZTiipzRx3
	9PfHzwb3LC16O/Bw5YJL3PKmmqeU1NNZtTvzDEHeqBd6W0LIdjL7TWtwIkI6z3ti
	Kxk503+vFev2E+r1hvAkvR7R83GsxfmBp6HOdpU+cp0BESL6/WYjZL+UFVxtbuNL
	v0q8Gqxym5rpZwq6lUOwsl6t4O7hrwldVyM8ApsUFN1ANRklqW91o2FnIpLnrszf
	zDexWqUUZmaKgr9dO7YWr9iDt9dLeZNLtEAbVqQtUBRLUoltaKPZ48JLlCBCv2y5
	sP/3yXQxTLJ8rgAHLnNkCQTMhSgYAqM7FbirRL/3KU1HEqlfTrKWW+3GwSJQ0N8H
	6LSf4Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugsqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 11:14:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso511403785a.1
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 03:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678861; x=1798283661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuvKCMQCLdQO4+ZhYumoQ0Yy6OjxzG7Y+R9zyGZ90Kk=;
        b=IQ7o3hiIsGBtoiFCczIEwza+PgOWiyD4vIwA/TctD42wOvW97uFFuRrNJtrDUEXDQ0
         uNF6LQSdZan1h0j68/hQsxlwHqqTeBfFlmdW55Ohe0N2xtxzgFxwd2VfU5fHXqPzdKi+
         HGQFElc3WrUWsfN9o/30Q41CHA9BrXAbHpJVl6ZFNGL6swHA3Cj0Rvr8k2mfcDL0/6fw
         fuXHF5OsQw9+qBH6yfOyXi1Xx4Yul92I4FoO7yxT7hRoo8KkiqoaYxge00GG/EGlqDv6
         wvAqSXAhg4/uPXGEyR++ZWLLzFrocL+ljjVc1bHTy06Jd2pL/UwugmrxwLn49BN9bt+i
         hLiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678861; x=1798283661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wuvKCMQCLdQO4+ZhYumoQ0Yy6OjxzG7Y+R9zyGZ90Kk=;
        b=ZR8C1gK2sS1MIHS2IBu5I0q9tEPwAqTZsELJ3aX+nF13la0df2CGTaXvojLgY6ctdn
         aInDp8s/OIPO3GPl7s/zNkZ133Tak8WpCOaC5f67v4wQ28JHjDappxYJt6OxW4l1hgww
         yeM507VJSD/QyWyLUhMSJUftIQ72UH2EX1w4l56+Ed0BI3X2c9D1xSpAbN7eN/2KqwdM
         AVmdkgdUfYvsw0HXOBzRopvtIm5wZKc6FVbB6R9+pAKikeSt1Up5FwygfARl2qKq37tv
         fJAg5ko+10Rl7fRlBE2a7lZJI3vxxYQtzWbSHbJbf60ud/T4jWCNI30X3i2oKQmxXDS7
         ufNw==
X-Forwarded-Encrypted: i=1; AL+hErHskSF4MsNGrRQXQ44E+9wEswSOTVGZUCrDg8AJyyGeyz9v/NXSFmWCA5ddbtOCZwnZShh2ec68Unzh2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTZm+BvJuSmI2GKfWN74eTQtUd8VesjcoPMZRtiLXFM41JmgTQ
	7oN43mWupJvvThhMKJg+BY5QpZDLpeGuZozHnCRr950Ktza11ZtUIq4hI/rlNyuOW0c665fJp2q
	BeTPtWva3Ai7w1z7DXnNNCZZPgqzXXUaVRkM9X858AZyHCaQHN6blDIFVlQ0SXp14qQ==
X-Gm-Gg: AZFdTZdSeHfNBZQmWYvf2e1A0PChN9UEAz9Aqo2MommI3ZOj2ipDaBfiRmplnV7F3Ax
	CVnt5yTX1d4l5HktO8dwPHthW7hvIv8wCoO2SCYC522Qli9r40G1xSSPdQtTUJn7bogulaUS1My
	DO1XU4ewMaBx74cK2sb3WJMRC0X6YMwRVePOmIkQ+kmptLRVnn5QpcP+yQQipCfqd67xgPpG4Y2
	jMwP2LTnexZ+fbYb5rbHhaRLmNlDGTAnrBJoFGAQxwsMVVNN9WzwYOz1s6PEV0+O9jg9O8JemsK
	rrWyPt6qCakLvq6pMyW3jIuofS79cs38Bv6+Saf/n3tAGHdbkne+6oHSGNuU9utVAcqSDVnYNxF
	TV57Ce4ZVgb3d5k3buvKoDHwbFruPj0CFBORJHCwP7wstPrRTy9nvg8lpUj31zzvlD4kzUc0Cqm
	YFYbPy98H7JMIuxG1dbrISivONFou6fg+OuLcSlCIHTiRK17Ay0X47/9UVcwpyM8xOZGRINMEa
X-Received: by 2002:a05:620a:19a5:b0:94c:a02e:77d5 with SMTP id af79cd13be357-951ddbab5efmr267711085a.30.1797678860603;
        Sat, 19 Dec 2026 03:14:20 -0800 (PST)
X-Received: by 2002:a05:620a:19a5:b0:94c:a02e:77d5 with SMTP id af79cd13be357-951ddbab5efmr267705985a.30.1797678860070;
        Sat, 19 Dec 2026 03:14:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:01 +0200
Subject: [PATCH v2 6/9] clk: qcom: mmcc-msm8996: configure the PLLs at
 probe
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
Message-Id: <20261219-fix-8996-venus-v2-6-ad8a4f82ac14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5657;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=b2yxYltp7xsOQyj9oHuuX1dN7bFhYDWMI5Txsq7KLC4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb46YeZ8uewTAyy20rAMOosiZARM5UnkQtyH
 FDgpHSICT+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm+AAKCRCLPIo+Aiko
 1RwtB/wMnFZPKO+TA8RlGBJO3cxn/K06lHVPdJQCZOFaoome9oLNRhz8mKCcZ3LCLYydRZ8SUev
 o24n0E6LO8KkQaaERH+e52gXN69NNRYS6ekiy5kyh9o38vpXH0AqSI1/R8LLzawzzFz16JQ6cw6
 1/jS8E8MmFKeFoXAYYNmYBWS9bPBP1KZ/mBjDg18GjlTV/0iPRj3zfQTCrMqlsr93VBKknUEBqs
 UydJRI4c2SSTvJx+U1YJySe/f7sNmbn0cDmvddzPD3yYtgEQlWqHrt9Vw2l5IMB8URNaXgjTw1x
 c29OMKFvQvpoo1eQzVClJEXV6kbS88tgxIfV+lvvnK1mW9IQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzXKBbLsfb6+2
 Wo8ENOMcmmKmddajOlL+/zAV0C4UYlaQwGZXmji9ks24L0YUgh6RDg2Ufo2bwxvbU9yWEiF+Q+B
 gNJEpYZydbi4N/l5ppcZW/f6+MCmwsk+llYYn4mQVn8K+ZNGWtMJHedmSY5C2KUAIpr8ai9yWWn
 qkWFmiqmqW5YVD1fJKcIUeFwm+rstpZxhD7r9vGD6Kvc4tQ9QmL9xGtwwShoWe7E4kgXB4GOOpb
 rqBP6gDhOcEmR6t1g8q0egSWgqa31gaHi1KFa3tXOgvwpe5xX/u38JB3+fCMQF8zjjc2SOYgBrg
 oA/oFT1hyOBb5NQRdOSZ0F9K0AXqPXeelt+4QlDw3snRWyjGnOl+Njcnc0DZF7CevxHUWK/YS7O
 fEn2naQnyChYss50weAAj4qhUvwsp5DrZ3hqzFfXY7tn2OVn/ZTwPteCX0YkkVmYyumQSw3idkT
 6/uOSVdbgdsvJU8LDcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwCQtb3HDGaLU
 ZKxh6oiQ06Z7Rb+ctaUOvlT1iDDLUTfQNCbBL3/A3ERpWd2njoW2MnsChnMdqSOUqy9WrY1UgRm
 P5Id79pSa6JPmOwD9wLSngxzznD2yLE=
X-Proofpoint-ORIG-GUID: 2NcJFiZ-H48Osfh3heGEuDUiahWHiXLH
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b26670d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Z9XiR4DQMJZfOkI_vTAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 2NcJFiZ-H48Osfh3heGEuDUiahWHiXLH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The driver never programs its PLLs. Their rates come from the
assigned-clock-rates of the mmcc node and their remaining settings from
whatever the bootloader leaves behind. On the DB820c the bootloader
configures only MMPLL0 and MMPLL1; every other PLL is left at its reset
state with a zero L value. Without the assigned rates the first clock
switched to such a PLL kills the board: when the display driver moves
the MDP clock to MMPLL5 the kernel reports "mmpll5_early failed to
enable!" and the SoC resets.

Program the PLLs at probe with the configuration used by the vendor
driver, which also sets MMPLL3 to the 1040 MHz that the video clock
frequency table expects on v3 and MSM8996 Pro silicon. MMPLL9 is
programmed to the 624 MHz the device tree assigns to it today. MMPLL0
and MMPLL1 are left alone: they are voted PLLs that the bootloader sets
up and may keep running, as on SDM660. A PLL that is already locked at
probe is not reprogrammed either, so that a bootloader display using it
is not disturbed. Device trees that assign PLL rates still override
these after probe.

Fixes: c252659770db ("clk: qcom: Add MSM8996 Multimedia Clock Controller (MMCC) driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8996.c | 84 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8996.c b/drivers/clk/qcom/mmcc-msm8996.c
index b8dd374df2e4..fb29118edf28 100644
--- a/drivers/clk/qcom/mmcc-msm8996.c
+++ b/drivers/clk/qcom/mmcc-msm8996.c
@@ -139,6 +139,17 @@ static struct clk_alpha_pll_postdiv mmpll1 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll2_config = {
+	.l = 0x14,
+	.alpha = 0x55555600,
+	.alpha_hi = 0xd5,
+	.config_ctl_val = 0x4001051b,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x2 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll2_early = {
 	.offset = 0x4100,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -169,6 +180,17 @@ static struct clk_alpha_pll_postdiv mmpll2 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll3_config = {
+	.l = 0x36,
+	.alpha = 0xaaaaab00,
+	.alpha_hi = 0x2a,
+	.config_ctl_val = 0x4001051b,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x1 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll3_early = {
 	.offset = 0x60,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -199,6 +221,15 @@ static struct clk_alpha_pll_postdiv mmpll3 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll4_config = {
+	.l = 0x32,
+	.config_ctl_val = 0x4289,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x0 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll4_early = {
 	.offset = 0x90,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -229,6 +260,16 @@ static struct clk_alpha_pll_postdiv mmpll4 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll5_config = {
+	.l = 0x2a,
+	.alpha_hi = 0xf8,
+	.config_ctl_val = 0x4001051b,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x2 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll5_early = {
 	.offset = 0xc0,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -259,6 +300,17 @@ static struct clk_alpha_pll_postdiv mmpll5 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll8_config = {
+	.l = 0x1b,
+	.alpha = 0x55555600,
+	.alpha_hi = 0xb5,
+	.config_ctl_val = 0x4001051b,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x2 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll8_early = {
 	.offset = 0x4130,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -289,6 +341,16 @@ static struct clk_alpha_pll_postdiv mmpll8 = {
 	},
 };
 
+static const struct alpha_pll_config mmpll9_config = {
+	.l = 0x20,
+	.alpha_hi = 0x80,
+	.config_ctl_val = 0x4289,
+	.alpha_en_mask = BIT(24),
+	.vco_val = 0x0 << 20,
+	.vco_mask = 0x3 << 20,
+	.main_output_mask = 0x1,
+};
+
 static struct clk_alpha_pll mmpll9_early = {
 	.offset = 0x4200,
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_DEFAULT],
@@ -3610,6 +3672,21 @@ static const struct of_device_id mmcc_msm8996_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, mmcc_msm8996_match_table);
 
+#define MMPLL_MODE_LOCK_DET	BIT(31)
+
+static void mmcc_msm8996_pll_configure(struct clk_alpha_pll *pll,
+				       struct regmap *regmap,
+				       const struct alpha_pll_config *config)
+{
+	u32 mode;
+
+	if (!regmap_read(regmap, pll->offset, &mode) &&
+	    (mode & MMPLL_MODE_LOCK_DET))
+		return;
+
+	clk_alpha_pll_configure(pll, regmap, config);
+}
+
 static int mmcc_msm8996_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -3623,6 +3700,13 @@ static int mmcc_msm8996_probe(struct platform_device *pdev)
 	/* Disable the NoC FSM for mmss_mmagic_cfg_ahb_clk */
 	regmap_update_bits(regmap, 0x5054, BIT(15), 0);
 
+	mmcc_msm8996_pll_configure(&mmpll2_early, regmap, &mmpll2_config);
+	mmcc_msm8996_pll_configure(&mmpll3_early, regmap, &mmpll3_config);
+	mmcc_msm8996_pll_configure(&mmpll4_early, regmap, &mmpll4_config);
+	mmcc_msm8996_pll_configure(&mmpll5_early, regmap, &mmpll5_config);
+	mmcc_msm8996_pll_configure(&mmpll8_early, regmap, &mmpll8_config);
+	mmcc_msm8996_pll_configure(&mmpll9_early, regmap, &mmpll9_config);
+
 	return qcom_cc_really_probe(&pdev->dev, &mmcc_msm8996_desc, regmap);
 }
 

-- 
2.47.3

