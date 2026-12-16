Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448570;
	b=2y5UWan98jg+VfCBe4HFV4g9SMbqSOG0ptKQYBjGVlQR4kc3tmEL4p26wx/oJcs5jhio
	 MtHcP6BpECZur/QzMqhIm8aJaJIRtS7fTU8Xn4FNUrwB9Xjn+2MQ6xBZE8TGzvAvIjE7x
	 JjcJg+hphXgh5N2yNr6Gies3rRwkMbXE7TwRVxu6eYrdNSMuv2L1Ld+llF54vPCa77Mmg
	 qTSyULkCK84jRn37AfIKwpGBYXIn641K3WRbTTBCvjOEWlYbL9ctwkyPfvppWwhMArRvD
	 5t/kqqS1Q2WAnOfkPttcxVi4+IEnMikBxu0pXfPSyxbiWL4O8fWshPVMzebKSBLm3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
	b=cywqIh5Ypxu8x792LEZ+M+ltStRIcHn1u9jYK5YHVxDUXyNMLCbPUcRtdUl9xNsUk/WO
	 MMf8fyy/EPkvQvyFUHi3RSQd6NksUlIoeF2tQKkXnFATA033Vebor9WYOjz6Ffq2lwzX8
	 rtc9YM9sldJnaUCGGbXok+PwcmhuvwBN2iMMLfc9ml2ShvgTF9997jfB9wG06QgIqa0wW
	 FMa/aHWH7Yvv1TV5f9sowly00dmVgSRedtOQv26NZsPpDRhy1P6SZgZ/3F7x5nJX1Wes8
	 293jvTvizhKIKqIWzg+jHA0iNTNmBxWZjw9Nomq3Ln/Zqu+FEwtLSiFNBeBtxdahNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LP5MVx1M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfafgzUc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF12606A326
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF12606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LP5MVx1M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IfafgzUc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH53AM450767
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=; b=LP5MVx1MvMXDiR4Q
	6BumAqe+qWEqaz51Ax1KUIOefJPh2F1N6geF8e/j5Ppb8Lb5Lo2h6PiL9PeDBQlE
	jvfSm9P4aBF3O2TAVLZufXpIO841KS0+BkcmzIQO56RxT1fBp0P8P/v4vSMYKvmO
	6wAAKiL1AZv4NiwVH80Ver2F5521gB3c4PChcOplFijCgy/PTokt3SlK+3MG7Tse
	3POLHYvS0HZOrcujqdd/K1jwQ6cgJZOatwZs34gowzF+1/IUUzixk1s8TRcNFeZ/
	CBpEHgDEkRnDmfPD8dn42pwpWW8Y3MwUgB8eY6I9JHb6PfYfYsYn0OPa4yoruRFz
	+Qf0Uw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxgksp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a603517dso245530eec.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448567; x=1798053367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
        b=IfafgzUcvdZGMtby81qhlqClXQZ0PycgEl2XlbEstf/FBIXK7g4P8jq+yMr+fQarRd
         xHwFtR17V7iqDnIlcOEcWRhYo2nZeoECwujEQ2SeGRM0PeDPxeYXBRAU/Y4MGNJ1PhVy
         V0oZKSm5LWBCptwArGIIP6VOVKAQyjWZFnZlP/Of1apZDg/Uy1+KstbSKwR9t+QMUEDO
         AemY9Hnu+o4oF/wjnzVX6zicZIa5robVGBYQ4Cx4VzMkh+3vn9JNeRStdV8XodRH+iL4
         nDZMRoTiOWU2ZeKICbnqBkNKNUADla4Yn9P5NDE04uHZy0ciRs3Uj8Y1TkJRQrWu7wYW
         +dvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448567; x=1798053367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ArgoXV+cTDugIOP9cB2fLEVRG8h/BuWYGSpDVRIV5U=;
        b=iu+gbw+XSjf4ynR+Jd5o+ertIchraYW5vh9AI70LpHMi0xC65IjJUeRkqJJkG+5NQL
         3L3R2RaS82M6Vok+5qyyFGcWBfbPB7cdDHmMxLm73w+SXcu2XmWrpFmVvuWl9XGHKmzs
         ay5qW4+rTY2YNPh3ynMQkXRnGG1BhbTKsriidUYmCAErrxGlXdO71pjzS+aAMJPs8sb7
         U5DyUe+jBmyWpybx5Jgx7UZB4L4EOmySjToC1hEWh4txG4C3mcSE5KSSRLD2IOOuyod/
         dd5MknQaQwFb5v21i5SKiguNPwLDHDEFEqj3ksH8iu95/JXPb9MIkXpIIwZ87Lbn9s6/
         zkGA==
X-Gm-Message-State: AB4q+uHs2310YJo9Lx2cZt7hB/KAFWrPKtq9JXzUJExeP3hT7V0/CHMT
	h6B3CceFMEjzY5SRmFhFxEo/O9rHjLjW4PkbSiIhs/PGwHkP0V6+BtRGNX74Uob0/0aRYITlIkQ
	FBFhkI8t/v/B18gYOwQW2OAag1lf+wja0fKkE72NgDooFAiPjV4kYAgShBn8gcUFzcA==
X-Gm-Gg: AZFdTZfaFMwi1ePXOgIoCRY6U0M/+ns1mRAl45ffcoyXYLw9AwwyGEDQvRP5TbN1a4f
	8YUDlVm3gAD9uSf9oRgpMYOR4l0a1Y/wjMFrlnXiFVZYzo7p/QzR1qfmCPxYxXGIpRQqpTmEw3i
	+StGmdtTGphQtdwS7hcBVUSJgeyJyNkO1ennGMYNGZAwUL/97eSTeUydz2yw119UFaV+Hni4ulM
	cmL1LZMGjC16AfKjfi1yxL8zhUri80fnasgxNXLsgyrnfIpqRCwMzoFn32tgcFmzUBfsMwoS/8s
	k1DZRXxk1cMvviR6MWntp12bJCJfy7LlZq6uLSGL/o2SHslPDD9O46KX3tnkMi80v9gMhDSW6Q5
	K0cs+1gRYsKidVgsuhuLOiPIFS6ap7qKTbbByII3dhqErBJ5+XCzXezjqYDaZLcyg6axZWveHpZ
	ocbDMNkpex0YeFZpAcJix6enl1JwRMSOhXGHMfv3eAR4j9
X-Received: by 2002:a05:7300:ce81:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-38a545d5395mr4684801eec.2.1797448566458;
        Wed, 16 Dec 2026 11:16:06 -0800 (PST)
X-Received: by 2002:a05:7300:ce81:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-38a545d5395mr4684757eec.2.1797448565855;
        Wed, 16 Dec 2026 11:16:05 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm14919116eec.10.2026.12.16.11.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:16:05 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:15:58 -0800
Subject: [PATCH v5 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261216-mahua_iris_enable-v5-3-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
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
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448559; l=2815;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=WAvi2o9JhG9cfYplv4+YwGiz4CngvSlgLFN7K+GoQQU=;
 b=V7hcdQ/DY4w64aVO2XQozKQHgr7s+ARQjWtvZNdNFOhkar5JUNMornWSjQkueUq+opBCqm8UD
 7b8EMwfOq79DItGHRJblF5/1MJ9yF6lVhcQ+UIlONI1omRMT1OmSgNL
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-GUID: L8jG7hvVT_WOvqJ5qNflPEhVr2Aiv0UR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX6Twcbz3Iifcw
 DdLjgLf5vcsxAV7BNlX376RFWtSeEgKvTMWU7u+TRr3lYJhtKfvuEiVfBiBOfCP/P77IGGEdt/R
 FEW/37L4FESlhz0jqCFa/z50Frk1Q04=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b22e378 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX5Y69yywpv7CF
 /CdS9MnvGz3TDHMgbsqhAGeI+3/fReNhWx53WKbUeq5q0zwD6Tnsiah56KLqWvXS4LhKvvyRa0h
 mTUiUTpEW4+xCGAnDOXGR31uy+qpIceqX5RFd5mhv7ZG0GX9APOBBEmwpRByv7x4s4ned/I7uxA
 ZXT5NHUYjaeS2piuWEy2Kql/Hz/f0R2aP7I82axw4pxhxkvC/a43fYqytYxNG6p3id8ly4DkGAw
 z3RGocjhDZZPtQlVEVmtZaaoFOHYYO1ACpis/RjF52enmk9LV4PMSsb+BKCWtjm+mB20QuWUgzZ
 bM+frRvaHzdPYAOlWIlvhDtPntbSkWYgzUGJ0YyGfB3BXDc/+X07SipFNKM91WPtFmYm0mpi6F9
 vpGBgOOqzRWHOVyMvOwwUQkBTzv3pbjvU4o31LkSvdolTl5Oa7Qs8eMU9A4RItAUD63bHoM5pKC
 nR1E73aM+h4aqicMRsA==
X-Proofpoint-ORIG-GUID: L8jG7hvVT_WOvqJ5qNflPEhVr2Aiv0UR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Add the iris video codec device node for the mahua SoC, overrriding the
fields clocks, power-domains, resets and opp-table reflecting single core.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 76 +++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..cb42db4160e1fdd7b7de5eb6c975b0f0e9322721 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -150,6 +150,82 @@ &hsc_noc {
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

