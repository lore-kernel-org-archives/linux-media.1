Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083229;
	b=iQCj3/Apim1NyXlocpW3x8ZYf2nH+E+w/cCdvtmj27RjcXRoJnBi7BjCs5hmXRFiq2PL
	 tciYOSxLP04M32fyNpFUqOjAEPrOvTxGUTgQdcBjQu0QNoR6UHyYE55h9LmiLmc/gPbgn
	 o5QPp66F3kVGI46zHjCSx0DadA5VXnlBG14v2LbCZb/UiAHSRtQTmSlG6BJKuLQCTsB3r
	 htY32/Msdj1ngMPNPTy6v4g84OJ/UPbChotabqsipnsxYfjf2V5088apMTgS9I/ssYfXB
	 gHBoaJD8ogfSzoXee5EfxHlH55L8yzwhhFFaShHlbr5/5IFkiCZaFEM8BiZxb/pMOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
	b=WmDIYMdkovpuG4RznTp3wEGvQyv7UacRtMACwZLMVv7jwh+iFLRa6C7wvuIwjXfwSfPZ
	 yFuPlxTA6GSjlAuJp5Zyfl+w1QBR6v+WyJEYshvfWls87fbiZaKEjU41A06lkwLpKEpxV
	 1ul8Y9UhajXRWD8LpEozyY+uwfj2pMbGXI/D5VHgoG6QhfXIW3XqcbVQGM8uDeyTPrIz7
	 GZCcQlTRFIXfrxfKLstG90D8wiGzy48CU5KoLsVc7HMFTROiVvnjRAw4iW7ri4CYG58w5
	 n8GWrNQoyKLhzzBqXd1ncuYA10GWFQmXZy2wIV80X19sbiNYJEogaFwjlzXrillIoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZZyTY4v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zga0Fbv+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA8C606A335
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 00:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA8C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZZyTY4v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zga0Fbv+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQaFq1193360
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 00:00:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=; b=jZZyTY4v/CemZu+8
	dzsjhd1iIHTWVplAsHtiBhN8liFgjbk/ugDlaGZ+BzLfoUiPvl5ZBhZOslCzp21D
	TL+tjKAvCnw3pP3rnT8Mgf1RDP0T1hcX6hYBYEdLfIjZrSzKORMZwWx9PepGckLo
	QF07b7HvpVbmnDdwBzLwhj4gZL3Wk+oDyUtpFAqs5nYPRHvhQfSCLh6rh359k3Er
	ob6DtysyEGFgbEH9m0fnLdzFPINHMganmaGdOcEakGZvSbAFc9rJAcVj7GCdWP0i
	e7smpuJ5BGVPDkc9HgbElebHqRg/ujmlnzwnI5hHTXRMi5m7z4BcOYdQTOjKRfMD
	lT0ofQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphsmfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 00:00:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-313c7315becso996061eec.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 16:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083227; x=1796688027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=Zga0Fbv+WKpyStZo/RUnhaPwO9ryZFDEKrfv0cKjER35OwMFcmjgFYL0lmZlVkR5Sz
         LGFBv+A7QIyZgEx+t87RUn+7V3h1CloyXLOH+VcjIjaytlCoP0W6yZesiTx/eazSskJ/
         qv3wz8uyLFdVlHcwB4z1wR85uIw4djZgqGR9VHSCVxeQQIL/UbALwW4vVU/Dm027md6i
         oWG9hu1hPvx80xjPYIRtcz1gl/M5KXkzP5OqRU92Zgw+PCPeNXSjh3wpOoHlveBIgsVL
         WSIUdjfpIKRSnlQQaAQ0XdLLvc1l4QcGQSJDrBNYqaMi7kLuoYIrDqjP+k7nsuT64T37
         fv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083227; x=1796688027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=pMXXk57DZQvWkVAhduNJtk6vtEO7HAbbUxtP5Mh/0bFfwYssybBdZNP0YdIdbARVIv
         dzHHq09rJxmPOETC5+L2jI0dyd/QT0gvg0iJdppFhHtXdzZp2Z8Gk6BMkcwRtpwKknqv
         pJ1JTZ04Cg/saDn5iMor65naZ+NtTyU4lXDorT0iUIkMvzRq4FJtk6hLbzuTf34fqAZt
         17DO3rBXy/KkiSVJ0lUvTKRC7dBmmvXCV7HALdg50TBoX2SUdyEyHLQ92ChPZzzjDzAZ
         7SPPSQH+jhV7VLGzvOBBkT2K9xJ0x9gTkbioB8ElNX1phk8czTJZYOO1VCWpSrvC+rJq
         TVPA==
X-Gm-Message-State: APuU4Z8GsIBelodksCM9shenBuEkSKxEEnTUMf6O+ouFEoOQHEgSx+Ct
	/Ay10cCcWJ/a0ESs7nEVmPwlRyImIrwyFVYLUhrpNYasZnpYLnB3SmZAr/9Pi0vesZBNn8hBb0j
	kiEXP1sH+rVsyZkVrQyy1cdFNkUatodaI5TijaXXzm5sXWwyjhliHe30a82GgiEdrig==
X-Gm-Gg: AZFdTZe3aefNbuTY1XwGri18JOiJZgLh51Tzpz2JIQ76fahyTRhR0epvenVPIcswGiK
	DZUiVsPFzRePRWUCQIDR3YH2QQliZFcjXUFGTW1gAxfwj/mZFDdwIEy6Kt91ab/w+1+lmQ9MdS5
	iWN7XqBldZf3ctHl/xT+oJqY7X9GFXbIry8uc4mfBuidxGmJMEf4WE6Rhc2z7/ezeliJWxp1FsW
	9rCWea0QLzOPXu3oXpE3N1e8LPWajv8W0oe9b4zcGmj3E+0o6DTFVxVvIxy2Hzz7FRSYuATivnq
	LhNM47p5QCl1X6mby6U59EDhFsR1jUaETvxtzMrvPOctAcZnCk1cGyFygadL70jqXGv5D2g4Hkq
	6vvOFwmk2Ry4H/VO7PBERIjFv69CqZU2p4Zdfv5pH/Qr74HR/GuWNiTR9Ljb+ZzdkgTAnOYvu3M
	oa3m53fcL4NGCuETCYbLPbUXW7GIuql2YuBw==
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-3856e74909fmr54507670eec.2.1796083225053;
        Mon, 30 Nov 2026 16:00:25 -0800 (PST)
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-3856e74909fmr54507544eec.2.1796083223785;
        Mon, 30 Nov 2026 16:00:23 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm94064373eec.20.2026.11.30.16.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:00:23 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:00:18 -0800
Subject: [PATCH v3 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
In-Reply-To: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796083218; l=2765;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=W+5RJI8DRq6JDaltS+rv3VzyXibPNg46h1TA5gJGFN4=;
 b=PXHr3luy6hphn3Aq8zVLl11u7seoBt5TmvEz18c2KKezuORFKTUcm3xqsgTgOVPO0+R5vsTs/
 x5I9ITush9xDzivC/0bHW3muACC57dCvDfuchAZoqGQwiO1BQ6s1f92
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e0e1c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: LBvSDErRqCTQmDIXKmrrpxDn591DmOwT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfXxbwD+TwwiF4q
 77lZjly1Bt54Ixrsjcx5Mun0bDiZ0Y/5hYaLvf8oJmZZFdh0rvdMdxQyWKscUMYoOz/6z9Nf/MU
 +awvm7opTXuQic4Nu2cwEDQAMMXscuc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfXzT+rAfbmFVM3
 QgYea83Tf0Lw0/zmnC1pfOjMLd/UL73GeZs9u7jRxwlJvNKz/aw7Uqoe1+5o7/CJTMUSaFXz7wi
 03jKC8iXBVB8I8epYZv+qkTL/O1jN1r/F9R+rG1lA7+ZPd+DTmBXSbxYIopNxuTGcgTk8BNm3n5
 mtnnUEwDJms/fee6WCsqRl2NIlKTPyz2Wp8XhtgrUh1BnaCGHP2FQOBodyhi7Z0g6msOLDN5ar7
 /8MWnuFycD4wW1c9o0FPKK5lkjUVzLSm/UUyJ8/LFTnR9CsIFJNcr9DWlOzWzeKgNFmGkCJHiyd
 TSfOV1NajXXKOobHevXtPXFbdQVWhspyu3osunMdyyu4728kNpV2LFbZzf+cYx4bT+UgV/VnpEX
 6Xbt/Cvgt3/ebx6z1EY1gNSQrhph8QJnDhzMLDpogUyEMSuqOAUXd4FGMQMOseM6zt5Zg8+wovU
 b08RWWTXWl40arbRNMw==
X-Proofpoint-ORIG-GUID: LBvSDErRqCTQmDIXKmrrpxDn591DmOwT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300095

Add the iris video codec device node for the mahua SoC, overrriding the
fields clocks, power-domains, resets and opp-table reflecting single core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -150,6 +150,83 @@ &hsc_noc {
 	compatible = "qcom,mahua-hscnoc";
 };
 
+&iris {
+	compatible = "qcom,mahua-iris";
+
+	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0_CLK>,
+		 <&gcc GCC_VIDEO_AXI0_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
+	clock-names = "core_iface",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec0_iface",
+		      "core_freerun",
+		      "vcodec0_core_freerun";
+
+	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
+			<&videocc VIDEO_CC_MVS0_GDSC>,
+			<&rpmhpd RPMHPD_MXC>,
+			<&rpmhpd RPMHPD_MMCX>;
+	power-domain-names = "venus",
+			     "vcodec0",
+			     "mxc",
+			     "mmcx";
+
+	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
+		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
+	reset-names = "core_bus",
+		      "vcodec0_bus",
+		      "core",
+		      "vcodec0_core";
+
+	/delete-node/ opp-table;
+	iris_opp_table: opp-table {
+
+		compatible = "operating-points-v2";
+
+		opp-240000000 {
+			opp-hz = /bits/ 64 <240000000 360000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+
+		opp-338000000 {
+			opp-hz = /bits/ 64 <338000000 507000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_svs>;
+		};
+
+		opp-366000000 {
+			opp-hz = /bits/ 64 <366000000 549000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_svs_l1>;
+		};
+
+		opp-444000000 {
+			opp-hz = /bits/ 64 <444000000 666000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_nom>;
+		};
+
+		opp-533333334 {
+			opp-hz = /bits/ 64 <533333334 800000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_turbo>;
+		};
+
+		opp-655000000 {
+			opp-hz = /bits/ 64 <655000000 982000000>;
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_turbo_l1>;
+		};
+	};
+};
+
 &lpass_ag_noc {
 	compatible = "qcom,mahua-lpass-ag-noc", "qcom,glymur-lpass-ag-noc";
 };

-- 
2.34.1

