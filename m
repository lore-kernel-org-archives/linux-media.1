Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092116;
	b=eTgpPy68zLO6TA4iOvCpWVBu1YYb4J4bUFni2/H9NpCKiWJ1y1+OJILUObumMXHpm5ok
	 KmWoWXWA1+yLIL2eN2YtncJgJuM4Xjgp+5qASELeQTrluRgy7EOZSQzNaUpwpsSVRaWac
	 pkIcSJi5YW47prBQj0jcV2RmQue8oNrthmtqOQLH0GQSCsXVg6J9w13JJwZs+p708Fh4o
	 IgaarHpS7xBLBzsWLOXjrXi5SC9A6P4HObXK9tFuP7zK0K/ltip70yeTeGs9YFGL0Htbi
	 B81h0d+lPRpwUIwAUSyExKD4mFgsNewYXfsGPJWOQgmYwmgBwGy/Dj1q4A5iE7sZJSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
	b=JFp/hNGiI+bRU1DzY8oz5fYEmLXj+6DY4N/kZGWaPYVtoW/S/puFMyuyDngOUm/abrac
	 UibaPfsAbcxXmo/Eynn0a11QLjDq61Y8IQSrmr5twKKy5XNvC3XzsTPCaBuWWJHxnMoKz
	 mj7izPU9eF4Ki22EZ3fiDSiXxRqFvuCw2NjK4thNKG0dw8gvbTypAcQEtT99M2Bcn3dWN
	 wOnLYMPk9P3vjRcn5nLWsyWbfy7gKrJubnCTHfJYpT4jcLLoXlOYFUrbsK7Joxe/QInuY
	 aWmwoABEQu3FFJerTIg1ygOCOn77C3agfNjuC6cW4mwFBKr64uJmlXA3IFRl9KoB1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ip2bp/gx";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJnuEIaE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FED9606A336
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FED9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ip2bp/gx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJnuEIaE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SMTp3721818
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=; b=ip2bp/gxa2df+iNf
	06LSlad3TCQbaVRX0ykPCaAnKf05AEBeUctGQMu1Gpn3BycClMC9AthvJ7VaZv1j
	4qb5FpZZ8LNSkGs2opfiuHNhWTf8xo7uxzF1v3ezpxz2O/PVSID3FvfiXGO4k0fN
	0TtUS1FhbvKz7AMoUQH0rqzheRSpIuuuvqVHI6YtmGHqEd09N0ZYCiIXTg1CCyey
	bOXHvjrg8Qc/WmFKOd+Cl46dNBvm0mVm0YtLG7Y3IKPMQGiOUeHrzAP/OzlyVR2+
	IsjayXF0CcP3FFl+UqYsVFWpM1hdISmOY0iP6REm4ixKSw8TtnRgCengmXEVmxO/
	+bCs9g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcth5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:54 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso2023919b3a.1
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 22:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092113; x=1798696913; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
        b=eJnuEIaEIpw1jnKc+hFDiUdB3kZuJiRmHjI61+S4N7jJl/vqffositXI8GvKpm3rKR
         Mk8yaZ0IxvWV9I54eWn2TQtKaDEI3atBo71zt5/JKNcchFj4EDfmVe9jVeQO9KVWpXxS
         5aFN2MEa5/D5cmKTXR8HJGdPQdal/XMsZpV9Js+5ABZ7TF0akHxwM7+L8o4pI8f0qvJv
         38H9kwBgkwOLiLxNIYsOde+tXSQ/yw77AO+B3zwBqj++mIPSuI66j1oY7gqnh+WdL4ET
         YlB0hUOv1lUVTIH/FazTR+zQJRBxsDusD2KnM0yzVJd0EqfZ3m2Izs6oprgvsZSAt6GJ
         Grew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092113; x=1798696913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDvMAGsSM6aLeCll/CpU4XyDf9FIQNhmUslwULGvgKI=;
        b=iwFMaTvlUoYro1RmDOfINXKqCSLcjTOjmE0RY1ElOUYHLjntKPWWJmQaohhE68ijzY
         SrOgE92Yc6UYPSX9zyzAWOZYO5ujoEaoZBFvN0FVASbu+L1Pg1xIrlLB5C/ArAykG4bW
         MscE0N4C0VSYsCbzpEhR+eciCa+A3cgOJOmQZEzW8WvTKMe+Y4i2zc0PM51Lhvv2oVaA
         Gfl826AU5Pyim3NYsJkgiHuDcIyJrd6dozhc8J2cehN2fWiAqU0Nfzdau0e7TEFNJCyA
         Lr/f8bGBfncXvAaW7x0ZTPCZ02vAyIHcjVpZPN3zSH2wyeJaYh6EzIQH4OifoLdwEca8
         33YA==
X-Forwarded-Encrypted: i=1; AL+hErEfseqPpmrfadC+KnhijfDZ0862PGNx8kXSFsPNanortV5mKT0LdIwThYD6+7ZGF+CbspyvuIR1wAANyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6QgO+viX1BnHO33kP8F75/Dsn8ECJ7UngbJ53sxwyT4FIHw14
	tCiJCgx39HaDl/NpLXmwXHoJjGer3GoXLGevRRpUzz0yLlynB/GOghvD9J8BhIr5FpINqzWNijP
	70Dyw0Zj1NxpqOsOPRFglp5Umy9haeNy6qTdb9Ga9lDLWegJcWxe8uDgmxGhXptJouA==
X-Gm-Gg: AZFdTZcVUtjE9bRACvcwijo1WNGqRP4/9io2OJmaHEBdEWZLpj4jE2eHyqwEiBRf59c
	SuU8wysSre6/OfxPDAwOJIEtUPU8LNF80uTdGUF6qjrC5YUFCQUzlGDR3pYYmwvBa4qpF8TTsfk
	tRIWFpSUsN4+iqckY0XkrUSSTAKYZape8pn0X2hdEx53jApWV6UoNbiVChYjRUzDkDVUvGYoB1r
	thPE+Ssjl3kr5TWPTO8vzHGWpcmXSygrJXShhRhqY27mzrodC4wXgzPt1hbOCqoyIQEZHFfkQ/z
	dhYa1qQlW2vAf5Yn7T7AiC9ptQezoBvKPTHQSWPetdGT2EfNqGD9IpgfPn45+WczA/YF3Djb2kS
	QXJ1kVJcCWqNxabzhHBVVQTvS2h8K2QEg2ubQewna3XVWmS//6H/3tLIcfAPrbLYxnV0CaSknca
	XYeHJAdDL3Wd9fk1Uj97c=
X-Received: by 2002:a05:6a00:1f0f:b0:8f2:380a:6bec with SMTP id d2e1a72fcca58-8f274d98567mr4123362b3a.10.1798092113515;
        Wed, 23 Dec 2026 22:01:53 -0800 (PST)
X-Received: by 2002:a05:6a00:1f0f:b0:8f2:380a:6bec with SMTP id d2e1a72fcca58-8f274d98567mr4123344b3a.10.1798092113010;
        Wed, 23 Dec 2026 22:01:53 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:25 +0530
Subject: [PATCH v4 25/25] arm64: dts: qcom: hawi: Add DCP support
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-25-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=5383;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=kpPeEJipB8stotueqFlUJFAVJTNiwO2PhIB7ehuYNYo=;
 b=JPWFOfybB2WXqo3Jz0B7KjtXSGYP7fdttrPa9O+heRCOsrXcTdYMawY9aErCMYSHXzT3AFDlZ
 csoW47gyZ6HAtDtpwQynFrn5aRDTCHdrBv1hEla7Pzjcd9907wNPleM
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX6cG8rSSqB2XB
 oGJMItapIqfufGsfxlO66ETcJ03pQegkWkgwK+IF8HWN5EtfUHjdolRnnCMEFwhFGJAK2c5QxIy
 AWTUK73/ZzUTYqkqgSX0a8Y2vS5CC5k=
X-Proofpoint-ORIG-GUID: MXAfwzFnDMtmXmmHXvlwyK6lfBSFqGMe
X-Proofpoint-GUID: MXAfwzFnDMtmXmmHXvlwyK6lfBSFqGMe
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cb552 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX85p2pMXx/ZI0
 lY8bX2Kzp2IFLs8YTfgjbQkCrOzipvQddEE00cW99Ov2++ssuR1P7/Dq2lEyCsvvefhwRE6qoqE
 sk+Q17LoQ2gFxiA58Ys+loDVDpa1Rhg8woR9fECBmOIN4CakzP9KAP43fAjzXWemj6kx6wXYdpH
 FLiHDU70aX9gAPVBVTA/qIv91hUm6ienpMESExQQR8VLaslvzh9uX/y/A4+uOAbxySUSFL5d4uk
 3eK/MQC27j24sZtypTaFNpeVufbwD8vzbc79b979z8mDQyFS6W2ihO6+oRbAsSa9rcwmuN05O8Y
 f/fCq5f7OWV8OnSLmQzDw392/XMMQ5gTuN8liU1gR2REPvJ1xMrIXpKSgaQwoO3lIFEj2w0Mwgw
 LSgQH1JOebpQMkIzxIJhOwnXDdrO2LLlZIamVIU9812RaaaQcpRTQUqQt0IFSTBCqlHjz59reFb
 qfbQdIh9j1XtFp2eGQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

Hawi display hardware is owned by DCP firmware, so the platform device tree
must describe the Qualcomm transport wrapper, firmware display subsystem,
power-notify channel, IOMMU contexts, and display graph used by the MSM DRM
driver.

Describe the Qualcomm DCP transport and its VirtIO-MMIO child,
the IPCC power-notify channel, IOMMU assignments, firmware-visible IOVA
range, and DSI display endpoints on Hawi. Enable the DCP display device on
the Hawi MTP platform.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 108 ++++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi    |  54 +++++++++++++++++
 2 files changed, 162 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..50484d006db6 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -34,6 +34,18 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	display_panel_vdd: regulator-display-panel-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "display-panel-vdd";
+		regulator-min-microvolt = <1100000>;
+		regulator-max-microvolt = <1100000>;
+		gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-0 = <&sde_disp0_vdd_active>;
+		pinctrl-names = "default";
+	};
+
 	clocks {
 		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 			compatible = "fixed-factor-clock";
@@ -995,3 +1007,99 @@ &usb_dp_qmpphy {
 &usb_dp_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in>;
 };
+
+&dcp_dsi0 {
+	panel@0 {
+		compatible = "novatek,nt37801";
+		reg = <0>;
+
+		pinctrl-0 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-1 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-names = "default", "sleep";
+
+		vddio-supply = <&vreg_l12b_1p8>;
+		vci-supply = <&vreg_l13b_3p0>;
+		vdd-supply = <&display_panel_vdd>;
+
+		reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel_dcp_in: endpoint {
+				remote-endpoint = <&dcp_intf1_out>;
+			};
+		};
+	};
+};
+
+&dcp_intf1_out {
+	remote-endpoint = <&panel_dcp_in>;
+};
+
+&pmd8028_e1_gpios {
+	sde_disp0_vdd_active: sde_disp0_vdd_active {
+		pins = "gpio2";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <2>;
+		qcom,drive-strength = <2>;
+	};
+};
+
+&pmh0110_d_e0_gpios {
+	sde_mdp_vsync_p_1p2_active: sde-mdp-vsync-p-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&pmh0110_f_e0_gpios {
+	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&tlmm {
+	sde_te_active: sde-te-active-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_esync0_suspend: sde-esync0-suspend-state {
+		pins = "gpio88";
+		function = "mdp_esync0";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+};
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..ca4effff845c 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -6854,4 +6854,58 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp: dcp-power {
+		compatible = "qcom,dcp-power";
+		#power-domain-cells = <0>;
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc 13 5>;
+		mbox-names = "dcp-power-tx";
+		interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "dcp-power-rx";
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&dcp>;
+			iommus = <&apps_smmu 0x15a3 0x0>;
+			iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+			dma-coherent;
+
+			display-subsystem {
+				compatible = "virtio,device34";
+				iommus = <&apps_smmu 0x400 0x2>;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@1 {
+						reg = <1>;
+						dcp_intf1_out: endpoint {
+						};
+					};
+				};
+
+				interface@1 {
+					reg = <1>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					dcp_dsi0: dsi@0 {
+						reg = <0>;
+						#address-cells = <1>;
+						#size-cells = <0>;
+					};
+				};
+			};
+		};
+	};
 };

-- 
2.43.0

