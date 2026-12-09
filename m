Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778337;
	b=bJqdm8R40kdZ6Vx27/wcOOoXPxKCLHH7NVAWVXlZzn2oh4ZvVqMuaItPPV9jTaFd96oW
	 RbvS5TDQvON1kiBiuo2APeBJ7ntggdNQI0tnM0iAexvj2GmfU6Y8z7ORtmwP1d1CIWr+9
	 6jd94caK777RQwInXTFVC7IH1oEKyEJ0HK9rG4LOMsf3SANzCwNAAUF5XN9kJ9P4KWyod
	 ytD5patSHB/mAnLv+XB0cpBLIzxGDltpo/OxZC9KCerggAqdgk3pPVrpHMNvyHgkeJUID
	 hxcXVfUqbMrdBhBXJWaFszRhGQdHNsX0dQWnRI8Ov3IIVvRkLyOaSIB30ge4p5b+cQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
	b=5bbcSnjcN3lMkL8J2Rv/W+0G5dmQ2I8vAlgs6wxrlwFjLyxfVlYUrcZJ9CnLfWPRzUWL
	 g3Y1PJEv5Mgg2Nh5cD8DB02gfMrBi0fra0kbEva2u4RJ1Pvo+NUkVNEwWMq7yiH3SexoQ
	 nHfRFEWUUhp5AWDxVGi8ejPt4M3AejkiJouFgNjLSVdtfTiuVPVs+EJNOLzXFlkQ9azYk
	 H7cNorK+mPKvA+4T1N/dQ1WD3ek5ZSDMCyiFiDm+zgqt4nV4MX1uITRAFz12zx8W42RcW
	 Ijk6JnkXlkp/mmrTNE95RVRIh8vOe5SvPly+o8op45FMVR8nIusyXPuJqn2C5qwIe7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hrw7yHuc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShozidUP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F85606A69B
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 01:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F85606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hrw7yHuc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShozidUP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90Eago2291762
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 01:05:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=; b=Hrw7yHuc5tg0oYn+
	mGyAT6M697k8/kQdgbi2dJXmhnMVxT/s2SmSCeUVQE0GJPTtC53XMv1YGtTlxckR
	Zu89j+YZyovKNQZ8ZIs1kZvnUL1ByV9Y5Q5d86o90+izecBnW8YkNxTas9ogGwg1
	Vp77dJEQocJ7WbertRWDxq5mTQQOYqjv6RgWOBObZ+LfTWlcAlUeaEVJoi/klnCB
	kClY7Y9bIUnj3hHopwJjOr+CVwHLM7M7xJAvC80kukFBFo3qJdwBZ3TOnLm48X3g
	FzHOiUOh3H61nxGcnCOK1HAy/vXSYCPcquNF8slzahxn7sM/gvGvHkbGmBC3C41v
	oB9udQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a84d4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 01:05:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3847a8f4e77so68753eec.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 17:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778336; x=1797383136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=ShozidUP5HwMiHEeJPsQzX6nN+IVbIvQx4VZpi6jtBdx/hr3CW1w9aGk3QDa1W+gLg
         ha2Z2rS7j92qCvoYmyO2iZpfaZk9c1tvuhiB9zKzOEQsNbXAgEWIFbZHanhbARWLHpX3
         Fwe9fx5HiQHcLvEMaw/d4QN3oIKdSd3MO5F0MuiQonFW+ll8tOl34RXlQQEfMdYvseMi
         Li1+RLC9CZKeYYEeJw9aiw3dmk+TRHlKU+2vSdlMsAkpb+AFXznkHsOfaDCZhrPq31sS
         2zDmBNMfzXzW4tI++KL4ARk2HIUidplVOex5sYo04K9sd+pCvMuRiKU4GfOS+HNPSXJ3
         MBaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778336; x=1797383136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=v0CmyhEBBWxOvldeM1wDuSkGWUOEuFJ3ThttdcORxbq1k3sJ3+UkbVDuqpPY2n3pjb
         +aP80gUst9y5gZTyH1Bla4FcysI3rysaDXmjgiBHLfewHpocfl/ymcTk0/dlJkuDwtNc
         muFxe/02ZmjqEEc5Q4sddKWOsAUmf1YjJVwKFGbj5SxU25ZlMy5oHoidJrSNqxNkNkCT
         wqfUTDgZzrlOIZ0Ua0pKlG7G7UJ1Cy5t6c/mvgyv3q9RAQxQFJPhC6L/LxW7J2O/wN6w
         x7KLw6iE046juLVNjrkZgA582eqijIvp1f9Bb2b78Ez0n6eM333o5wNmMUROuxRkXDy5
         2PJw==
X-Gm-Message-State: AB4q+uFFVycQQcLZZl3Ui9/4xl32+IoUvFA64Q6mkl2JkCTit8ghv1Ht
	L7MZHV5+yuPu920l3ct53YbiYVWJdeWiKt+JShkO4+XF1uTf7h/5esCawVHcn8X/T4FVxt/hlja
	EsFeKw6celaFtyeaDUxOBqMkXR8IrzH0D/TLneNkroL4djZc+QYWim25KPd5ieE/Uhg==
X-Gm-Gg: AZFdTZchrNEe1J9qy42DUZ6fQvvM7AuZf5kjCRN5ELg1QrbhpiDQgPJ5gd8UOPitKcD
	m+m93AmmStDlvts1MK0PzjMKhITJP5sOAKFxh4OOug7sC6voz7OhcgkUPtUiec0LimjutM22+a3
	4IVL9tLT2PqqO8PgeYG4xFd9ENIFHBQ6EIXu5ImBNRLZJFBo0qiNsn7n40DczxscptDc7J+24CY
	6htvhJ3+ZbgqC38qjCoy7pe87kLwbmCBsjmeCKlkv9PHUtV+37q9xdBABXtTPZyEsYaksIdoxyo
	i0wW6WxBQo+6jV4XaVfZQil8yDO0pNGruq4/Af9ZGgAiqEWa4GUGlhq7dFjJkqvV6j36dI4M3A7
	3VA/o32nkJqjZROZdamt3dW1zPHCYpX8XAKdomCF3zc/OFol17vPQGFQR2JAnbHkcI7LKhcBSoZ
	n9yzwERBwKFQ65eXCetYWK5ywPxHtNzSDx+w==
X-Received: by 2002:a05:7301:fc83:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389bc938cbbmr1472036eec.0.1796778335306;
        Tue, 08 Dec 2026 17:05:35 -0800 (PST)
X-Received: by 2002:a05:7301:fc83:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389bc938cbbmr1471976eec.0.1796778334639;
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm1812657eec.16.2026.12.08.17.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 17:05:28 -0800
Subject: [PATCH v4 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261208-mahua_iris_enable-v4-3-5ad2ebd6d2a8@oss.qualcomm.com>
References: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
In-Reply-To: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778330; l=2765;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=W+5RJI8DRq6JDaltS+rv3VzyXibPNg46h1TA5gJGFN4=;
 b=vIgk30Utp+36LZN0qDkREhEiP84IOjnTGyHsSUE2HSpUvXWftVkFqP1DZvNFjElJSPs9szcvU
 7CvTIavbioGDDvDwQOb650nO5/lo4N1XrbTm4Xr8ZATS80KE9B4OhIp
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18a960 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: vuSrOicvXGPkN3luhq4uN6gFz9MRPJVp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfX4dkgwL03UpBj
 jWPJgydHf5ylTejSq3WmJH24NSMg/D2FO7hpeLLgI82L9rat2l00nZNAKIw0xQaKJ5yjwTXnTmq
 /H4k3+LHCb6eyrR0CPK1I3GGXOoCw4V2WLow0Ii6dJLjtVXckqsBXVPNMVrtebDgicQpseMX5lB
 hhATGiztXbSzs0ydohXGbe2sLAOJKtZllfScpuD/17ocrb6N2D/bsfVtZ00TM8uN/Hf/Lml+xl8
 v0lesdBMlkik5ofdf/Hjcmge2D7USRAX8X9jv4jRnVsnhGxP4m3i3qlIqbvMz9xjZOxrQNmtZGs
 qO3QXrkbVSEsxNMFbKIB6eI7gGSprO3wkRwfRp0uv9rlXX/LssfGjCQzjYcdWEaiihHNagYG04r
 zWJ8Pj1KQUzuKXcGDpXq+CZIBMiyb8FPBR3gEE5mRPwDVhQL1/4NorkdDRI/ZWU/qsPZxG9wA1j
 6ErU7L12LMZgmD1FrnA==
X-Proofpoint-GUID: vuSrOicvXGPkN3luhq4uN6gFz9MRPJVp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfX5UH/cxxFmfVi
 ndm1rRDaeR6EvJ5AJqQ3GrL1eBDTsoInfoNOug+z4FwkN1FYY6A0dUB+piN0EIw6zLm8805L21+
 J9dVC8g/UA6zAs/vy1IYkDXd2ufXQk4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090003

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

