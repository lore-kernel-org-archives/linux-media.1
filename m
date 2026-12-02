Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205723;
	b=Zbhu/zZvG8WgvoyOLNHlNZSQfWh/y1aBfwhOKfaYlxUD47k1/3l20K6KL3qV6genYSwx
	 0+opBP510hWHxGT1qPryRlAJsElmWO+de41Jc35XuwGD2Ck4Z9maL5U4Omp3l3HBVK5m2
	 45yIfj0VJfMleqx+horjOONkVDHmN1ne6z+BIybn6UO8M0ce1/aluc0hkWh4jyrS1x+IR
	 JbIwfsqrPFXW/+epkJ0Usg9l3dPimzzto1sVE9kRlOYdUFZ7wAsS2CAwTnAhdKABNBzfw
	 XdsxYH/55TZ15Vzfc2ls+hTESEiSnMi9tbBNxK5F2x1jkp2FeyBc/Yq7sK+SPab/vCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=;
	b=PvO7X50vEEYP+t+Z8Ua+3yZJsdyfHJzehTNQJ/iNDpnMP/HKh97Ik/hHwMtIyyMIo14h
	 iZPYRHXWb6qssuHGHtWcqMFg07NBBKh4ZO4HAe7x7fH9PQN7xIYNe2W2fcjDpV9woDnqn
	 Ptuv9v2MtnEbiPNYM0AebnRMacJUlFaIdogsUk/apxrTnLtIM2dbdWtExOLiA5KGY9b7L
	 BmyVF+2EBkelIZySWBlBjFa2U17KxKJL/QNqWmP7VMagJCrOob7K2m/bYjBzy2Gy7HJ3p
	 PdIC3itFQRu6M8S6wLqmb4dC71RqSA2pOFRggPkZbZY/Onyg4cBlWWsCujtpTsO7e3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bO6cBu/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDo8+MbE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B72F606A325
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B72F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bO6cBu/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDo8+MbE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2jn854615
	for <linux-media@vger.kernel.org>; Wed, 2 Dec 2026 10:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=; b=bO6cBu/qiO2rJbPS
	ZMrOunPOZrWjwuVBl1AJ1LH5r2vi+DZ0RzWG2J4JGd0JWQvzNzF+O7Zk/HbYTUtQ
	4eO1nXJP1zBz2D/ICizOVR6hhAYBDR5/u+DD21aoEqnFdApMdU+ByvGobWkN1Faf
	FSqmah7Ogjw/zHywaCaaorIUHCwGcI/Hm4CbiyfqoAYxhe/dVAe0uFkPauI8dUQo
	HYfe4aBkynDXvDwIKhu9mezc8ksviFQnZLBVkQbOWGPqm0S86MgKCMGmxJXTquth
	gSCkD6i2v8R+GAigUnuVxbAzqB3IzS/a4zs51vFMkMC3v4Mc08A2Sbf/zMnvfPOc
	KYQdBw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb229-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 10:02:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso2173615985a.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205722; x=1796810522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=;
        b=TDo8+MbE0CkZkP4iSwnOOBiI0JbiO8BCRuh21Ygizic3yK4QfAL0EE0ysWx/vEMJ5u
         cZPoX/4WqoaQYjQ+5MHFW2k/wgLm+wdexVDI0Nrs8cHaAnQ5aDbCJ84Hq/AV4E5iMHJc
         f3ymhldOSAh7rP3krJqSk8mG/e7NWp4Did8cwxd5z2yayd5Y4wb/sm8g4pmCYORmpoEa
         7j8wL/OqYXseKK6tuXx7KAmx1hbUpH2pMx2yNHvAfdL/isuRjcpNiVDRgQ/YGNTTWijo
         TgLWENOFlqi7s1aOBU0P64cXM+U5jrMoK8ODQwfmWhArOEfc4wpk2+mc5m+7+ubd7Q1U
         AwkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205722; x=1796810522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fj1z94JxqSds3r0vIaXv+xtcm3CZF+MADHPaOLDAc8o=;
        b=cjyWdlFy9kn/WYa4DL3m7Sc+0iRYhnA+3IrwYhll6iUSr/hwdeNAZto9gfvWWSVHeS
         mX6/SUVjatWePJCXHWLXSG2XKICImrLbNpOt/2u5TlHQYi705zo1GL84j8zQvsYpDgAI
         r2PZX65qcuca6wYAeAv6l9KZVmq+H6jdx7yaKupIHswqDnquYr2q4xlOKAknpf/S/dwr
         cYz/IgV93EXgZJz7PHKSktWyhAfmWv9utKVvwysjDCY4m4XE6Kk2GwxhsamwscqSRaFe
         Kx0rN0W/Rm9jR52S6ln4cpPQrd3YCVYx/8FxQKmAQpGD4zA1ZDZCzllEbWnum8BZ+f+f
         INPg==
X-Forwarded-Encrypted: i=1; AL+hErFBZuhRE6qgXSr0EzDpRBC/1XwInH0fn2wWbjmBMHdevuAB5BBjgZ3PHyIY/rAkPB49LenUdmHqMrhvLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+zYUJrKRF+MhkVJryMSTXV6u4YEV7RCgOI6cnhaC8bvBqhxurq
	UbyHA5ZuVWVTldyvKuyqC7EFGGSXd28ytQ9klJMJ4+0vsshbkUfQbSPVPsNyRWIO0SJXdQ+H9hn
	qm3WWRDBYymNYMfsrHEjw+oDuYsvD0w/8JZr073nscOHFY6IqPpoWAta44+Knr1Ot5w==
X-Gm-Gg: AZFdTZdf8OU0DKyxwROeGn34iIPPopmS3sxTMHq7Cg68G+Eb0orTkIeTVvecgO30TRK
	S9N+9pvSAtCURmRRdqh9jxUoF3sYVoBTSwhEhxeULpEe0Q5HMSXPGAPjtE7r2Y5UmIxrq2kkRdh
	iOIGmeNgjVN8R8vPH+kk4TiNSM28sFjjN1VruR/6FL84MaYrDM87eve0PtG9pfvqoz0toRmXM4g
	Xf0x00BKEIAkGJAnyEqSUXR1o0043Q/oXupcBxlih0/e86BRHBQhsdsmu+npHddKRZkQ0BCcc+l
	b1jXCcVO5bR96/ZWHeQtgVItKQLb84omEAiGix3a4thKOg8qvqVJuRCDvhjEKOmm0pRnHGcBHz4
	Cu1mSNqwEaHSIJB/44Gx+y4ih2HJPVgys3WkOZfvsfBrqHtLebFm+rv8yUCPWtLdQaBKHOr3h74
	OF6Y56ZxbxT0OK7eE9wr5S9L4aH+mqmL09/KrdcO2a7A==
X-Received: by 2002:a05:6214:acc:b0:921:1b2d:39c5 with SMTP id 6a1803df08f44-9212e0785e2mr685334496d6.8.1796205721838;
        Wed, 02 Dec 2026 02:02:01 -0800 (PST)
X-Received: by 2002:a05:6214:acc:b0:921:1b2d:39c5 with SMTP id 6a1803df08f44-9212e0785e2mr685334006d6.8.1796205721353;
        Wed, 02 Dec 2026 02:02:01 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:47 +0800
Subject: [PATCH v8 15/23] arm64: dts: qcom: sm8750: Add camera MCLK pinctrl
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-15-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2166;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=opL002I7FM5Ze3Bel3zEd7kxXzinmfJAolEl00WY87M=;
 b=yDlsuG0su+kNG85agKGh3be/3qw9LL9dfP6IzIZ4gLJ7LdI5shrlc4aHXZC3xhRhq+bh5J1NX
 7oz8lW88ZKMBa2xZPcdWuUAJLuL3n0zHrfE6RF1AnlI4yaJTWvAXaMP
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fec9a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ZY3ACuDlzNLtHqm84dYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0RQJC66nSDQh
 KqPalz4bpFFI7Z/bAyBhAH6638wRORNCqAqND3U3NSj14ZljIeLxLo6R620vfl3aPGhHq4VMG1Q
 DhQbTSqf1cMMajjAmfkq8wT7HdgO4RE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX86vmFP+vu/Tw
 YvYmy/Fip7bpEOw4eA4gJipt7V/+ZhHFh82t/hXBJRFpcUm8BMmKzN1QROX51VYED/wHDpMDVR6
 HNvXHuMWTt/P6auy7S4USxLnm4Be6j0u5UPJ0zUjtwWmKXU1mqRHByLgnei+lw6mT0j1ySu/5xv
 AGhyT2iN2VszB3I4EMBBR9icLGFZm7fnqgmfzaLs1NzQo8gNDYaT+74DTJLkdTE4P4g8BCenrRH
 7+6EZitjztyxK0GR+Galj0rEOelg30hjPUJJ0+BtdZHowE0cSdqECo2fJjgdf+O/eB33hOnbbZl
 jLniXCAIIWu6CeEFsiGxkGD2eAN3vVk/3hRmZXMicGHE+S+FT8l6uk8Kjegjm1x6b8TVHhbb5Un
 1KYd5SGTIkpz/pyJBxLzhOEpzr5YNE1q2VQAgUIV6iU0PB9gfYtBZhJDlJuAVyLI3tSdL07CxWp
 KVU3RfgvAm4d24qtrkg==
X-Proofpoint-ORIG-GUID: OldgFzTcd4KupZm8Iqb89EU9NWx0kF80
X-Proofpoint-GUID: OldgFzTcd4KupZm8Iqb89EU9NWx0kF80
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Define pinctrl definitions to enable camera master clocks on SM8750.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 56 ++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 91358e5d1406144b762176e584d14ab56bddc8a4..46622f392c7f4cbb5d4b28f673167218c42e45ce 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -4428,6 +4428,62 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio89";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio91";
+				function = "cam_aon_mclk2";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio93";
+				function = "cam_aon_mclk4";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk5_default: cam-mclk5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk6_default: cam-mclk6-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk7_default: cam-mclk7-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio113";

-- 
2.34.1

