Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158938;
	b=KepBdE2Ha7c0e8tNR64t+NVaOwRNR+oYFzBCNgKfZ94C4ymr+Nm729JDmb/Ga/4GzJOB
	 MUOmDNrM3Ctyrq5NoWqnohrR/whV4ENQ0mOf1FWK9bcFDpVRn0G3PwMjKq2/EsY2d/RYg
	 ejcoY9IsWDvVd0BdtjLSOWQUZ5xQq8tLYfpVCw+7+bdQqZQop5s3IlEqqMlNo4iorcStt
	 HOyL3OiVkq0q/6H/PDOIj69YJhWnbwrY/MStUY5Dv4jF8mOclr8W1aa1WZoXd6GssjK3/
	 Jk1Oo0pZiT2gNjQDy/0zNNLGjY8PdeyJUJUIYfhyw6h742fQ6fpSovkMd7SLBLruDQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O8LeQbRVDG5zEi3yoTC4xB6kgHSNqLRsNMyLkIyw5aA=;
	b=C7k7GjM27n9Z/CmR90L42uiRwc2hdBFyzXlvr5WABuGfrZJivL5iBWTb8Z05t3H1kjMb
	 cMyPmWuZj/+fboYMWS362F/vOvo+QiQHW0fj1gTvzzk7ycbuc/YMIUSlD3ZzBS8qxvP+V
	 2nr9H3c6wWPug6pcstSCgRf61pBWqYAqFr68qz+soYaOSSe+Vg5orRRyz/3gir1CA8Cok
	 zsuwrPIw2Y0rMJPdZ0eDCKVdfoxvRgkM24i+bMGOQLWlcANWYMk+IsD3RzgSsb0+SxWgM
	 dZSG99seuLknVkPhcQtSiWYiLBi90r0szvivCS0xAz2UX5OWrMrJy3A8pbh6jS0ujdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNrzeW90;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gjduAwS1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67D7606A6AB
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 21:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67D7606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNrzeW90;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gjduAwS1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J166C627691
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 21:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=O8LeQbRVDG5
	zEi3yoTC4xB6kgHSNqLRsNMyLkIyw5aA=; b=hNrzeW901uAhf7jkHhaIVtH2gdo
	J23i3y5OJeKQ/URJUiR1RjkRXlw03/aG5J3EmFwAnwm/Rj0cQbl8UJPevSOGDbBJ
	tordKAFqS1LiMtuFOvmQ+xMruMbZOMu6oe3DvCJvrfRbAPbsLgp94DG8P2tZjojK
	CXFb8HMJmYWeiOkEiI6k4SkacEBhzQpUKZA/G+k4tbDa5xYmJeNvvDA2C89YRvFP
	Br+cnYc0x5GeECf489fIYUtisCIvWEpNDHgr7/8AIYTLNr1iwsQnh4DaooqxGT3H
	zpKehaJw2BSqFO826tfNMMFsYSOI9mJYyYMne1Qyne6XFVWV9b+9xZU8lyg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7ahsg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 21:02:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so17866783eec.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 13:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796158936; x=1796763736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8LeQbRVDG5zEi3yoTC4xB6kgHSNqLRsNMyLkIyw5aA=;
        b=gjduAwS1/pOKohuBuQpo+xSdUeLsx0DbeMuQbUm+ubj8moXSb2fRBcQoYPQQGAHwHl
         +EnaNFlYvPVhavmXcOdVuVc8wm5DN0gmIVB2IZbH/nqTt2UZV0kjz070T9/sr5qH6nX9
         8OqzdYPA9NhuoV7FEHghSjyrVDzusgIu0BzIYXxCFyi4cEM+18bfjh4UlymCHYj31dRx
         d1ZtcVLUUps1KIyDiacTb/DYo28+++zxeLFSA3tMEp3mv9WOYyKQDHkCU2qLw4e5lnkz
         ITxzqjuI0mVhrlqxEnC4QlX/mJT8lQLmRzGvBIs94NsOcQp0jjoT8Dk/2YDRB7OK8m46
         RNKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158936; x=1796763736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8LeQbRVDG5zEi3yoTC4xB6kgHSNqLRsNMyLkIyw5aA=;
        b=nNecT2Mgr+iWUiSzswEMPL3gfF/pvY8I5aH9pOd893lzQbVUenvedFGzIzT3tK6xj6
         7mKnEZEPwc/vJsZqkx+JcPwU8IcReXmwb6x+xnY7zTitysdGUbM1oKhaUYY1DqhK1eQw
         L0W7E+v+T6dwqqsQofkfIq1oAA6/upFj2H4+r/fRFrm8SSl37vdBaL+ROFhoHKr1971O
         hklo9e4uCZv0g9vI/f19rc7qJzatNe0Nna+OCB7/sGtXPkVZk3MS4Tqm9SVol0RdE31M
         yX9f5DjrGMTI/6b+l3R2sliwsJlEr4uOqGIRbk/PwkHg0lLwB44c6j4aC/j/5MRguChC
         dQXg==
X-Forwarded-Encrypted: i=1; AL+hErFD1RJuAuKNtCRE8ZuUFuPRFviU2XRfAPpni7LZJry1OL/aUSoxRCGXsJCvcA+fJJjj0Grc/rsixNlYlA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/+4tYK7YnFHvEb6bfgyCMT5hkDZX+t4EkZ/Vh2Oa8u0RbTCdos
	50uPJZP8A7MeHxu0CvxvhlPXZeodlxuLCrzOf6whNoKbRhpNM7KWyCstujkqVxYTMWsvns3ebV2
	MuA2VMDHOdK/qyAYmwjB5VDhELdwisJnWUaXYLgRFMptcjWn1L3CfqNAGGXkyqIkkJg==
X-Gm-Gg: AZFdTZfJjGUtap3Mgvk4lwDEG+pUOH5QbGG6SIHTYfuwQIlDoV5QyRUH7e4tUxz5vFx
	b/OPG9xLTGLIOCqbHep5/0I2UfKyNjEYu/HHLtKn56YFz/lkInNc4W679BwOQg+WPLemONpjhES
	+Q3GqaGYkGbqqEdsmfhPZQ3Ku6Kr3z4exbUDWq8HZpJCmqZRFQ4Em4CEo4HJcKbQLvLLT1UQ+4a
	uS+aXB0KU4QCC9C6OqB0nuoPi7ABVnxklR8uUXMMx0LIlRzm3k/6K18IQVwolTcj7eEii+5QDax
	vmU7eaes7nViQmA/7MuBVBddkKOSP0kG0FGj2wMg4G8+WAZZTGm5PitPXPc8jPwRfVowynBh3ve
	zlnrLjUcc2rsfp6vuwTGtSQNT17TJgL2V/6/ogzbwqD+48OIRTZfOhnOVzYnSI0pl4exeoiJZ30
	3ahgYHMQ8xQ80yGKFMCB9cLnPMLcSD
X-Received: by 2002:a05:7300:51f6:b0:384:7b4c:8564 with SMTP id 5a478bee46e88-3857131a749mr41736325eec.41.1796158935306;
        Tue, 01 Dec 2026 13:02:15 -0800 (PST)
X-Received: by 2002:a05:7300:51f6:b0:384:7b4c:8564 with SMTP id 5a478bee46e88-3857131a749mr41736288eec.41.1796158934651;
        Tue, 01 Dec 2026 13:02:14 -0800 (PST)
Received: from hu-aarunnan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm140911461eec.11.2026.12.01.13.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:02:14 -0800 (PST)
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v4 4/5] phy: qcom-mipi-csi2: Add sa8775p D-PHY support
Date: Tue,  1 Dec 2026 13:02:06 -0800
Message-Id: <20261201210207.1049452-5-anusha.nandi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX8O1RnYf0hZsI
 5ojAxKHgSZ39STVF3R6t4NkfELyMIBcr2/331MQUxk4JXfS6g1VMw9BU2z9qp+laZu9S4CcSDrZ
 lYZTVZX1QeYSAzSfP7nyc7xytHkrzSNTniYQ7h6Drg1SbZY33+xm64aoocWK03nkp0IR+Yar71a
 FIB0RqCyuhTp8k01WSfyTjZLry4U21sZm31VpmmDDM78kMPmp31vna7ePcqjbuKP+wv/d2hCn/Y
 wpQQAXcNI7y24BtfK+GwonmxFyogWDvorAqNR96onxndYfF4BQnieyArs7kctoOVnwmvyzq5xRo
 hq3pvEE58LwRP+XhoZsAu6hxKqh/A1NTICRn5FPdtxAjBCTiWwSW+6IIIWpyR1W9JSAFP+N4SsA
 vkulBNd6LD2JC3JgKdDWijndVFMnJk503DEcV3Abjd3btaAW9eb8m64vf+IonUxqqrhE5mL67Gr
 g/+f1SaJzL6JrnZb6rg==
X-Proofpoint-ORIG-GUID: RBZaUnmCXUDOYo5jlerM9S4VVqk2hC5l
X-Proofpoint-GUID: RBZaUnmCXUDOYo5jlerM9S4VVqk2hC5l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX2k1zIzFq7+ZF
 zcYJs0dz9wnbaW9Odgcy7/QtHuJmy/q8bRXf90YVTwnpxgQJyOtEbjGOGbEn0tduucsuuduEyqU
 9ESty5xCskw9a1Fmc4X9cv8bakhQl54=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f35d8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Pv-C8JnAQS_FgVymWDcA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010083

Add the SA8775P CSIPHY to the generic MIPI CSI2 PHY driver, 
bound to a new "qcom,sa8775p-csi2-phy" compatible
and reusing the existing D-PHY 2-phase hw ops
(phy_qcom_mipi_csi2_ops_3ph_1_0).

SA8775P reuses the same "timer"/"core" clock names as x1e80100 (both
are hardcoded literals in the driver, not per-SoC configurable - no
SoC this driver supports uses different names). Like x1e80100, its
CSIPHY core clock is OPP-scaled against the sensor's link frequency
via the shared csiphy_opp_table in lemans.dtsi, matching the legacy
in-tree CSIPHY driver's own sa8775p_resources OPP wiring.

SA8775P's CSIPHY has a single power-domain, the Titan Top GDSC,
matching the legacy in-tree CAMSS driver's sa8775p_resources.pd_name
= "top" and the existing lemans.dtsi camss node. Like x1e80100's own
"top" domain, it is not OPP-scaled, only kept enabled.

QCS8300 shares this same CSIPHY D-PHY hardware and does not need its
own of_device_id entry: the qcom,csi2-phy.yaml binding declares
"qcom,sa8775p-csi2-phy" as QCS8300's fallback compatible, so QCS8300
CSIPHY nodes bind through the "qcom,sa8775p-csi2-phy" match entry
added here.

Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-mipi-csi2-core.c    |   1 +
 .../qualcomm/phy-qcom-mipi-csi2-dphy-regs.h   | 107 ++++++++++++++++++
 2 files changed, 108 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
index 8a89ece01261..54e68f61e25a 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
@@ -664,6 +664,7 @@ static int phy_qcom_mipi_csi2_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id phy_qcom_mipi_csi2_of_match_table[] = {
+	{ .compatible	= "qcom,sa8775p-csi2-phy", .data = &mipi_csi2_dphy_sa8775p },
 	{ .compatible	= "qcom,x1e80100-csi2-phy", .data = &mipi_csi2_dphy_4nm_x1e },
 	{ }
 };
diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
index 2f07cd487b8d..d4a52d014da4 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
@@ -158,4 +158,111 @@ static const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_4nm_x1e = {
 	.num_genpds = ARRAY_SIZE(x1e_genpds),
 };
 
+/* 5nm 2PH v1.3.0 2p5Gbps 4 lane DPHY mode */
+static const struct mipi_csi2phy_lane_regs lane_regs_sa8775p[] = {
+	{.reg_addr = 0x0724, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0728, .reg_data = 0x04, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0700, .reg_data = 0x80, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x070c, .reg_data = 0xff, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0738, .reg_data = 0x1f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x072c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0734, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0710, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x071c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0714, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x073c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0704, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0720, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0708, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0024, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0000, .reg_data = 0x8d, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0038, .reg_data = 0xfe, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x002c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0034, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0010, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x001c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0014, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x003c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0004, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0020, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0008, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0224, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0200, .reg_data = 0x8d, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0238, .reg_data = 0xfe, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x022c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0234, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0210, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x021c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0214, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x023c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0204, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0220, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0208, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0424, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0400, .reg_data = 0x8d, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0438, .reg_data = 0xfe, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x042c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0434, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0410, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x041c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0414, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x043c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0404, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0420, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0408, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0624, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0600, .reg_data = 0x8d, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0638, .reg_data = 0xfe, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x062c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0634, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0610, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x061c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0614, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x063c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0604, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0620, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0608, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x005c, .reg_data = 0x00, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0060, .reg_data = 0xfd, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0064, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x025c, .reg_data = 0x00, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0260, .reg_data = 0xfd, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0264, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x045c, .reg_data = 0x00, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0460, .reg_data = 0xfd, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0464, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x065c, .reg_data = 0x00, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0660, .reg_data = 0xfd, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0664, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
+};
+
+static const char * const sa8775p_clks[] = {
+	"core",
+	"timer",
+};
+
+static const char * const sa8775p_supplies[] = {
+	"vdda-hs",
+	"vdda-lp",
+};
+
+static const struct mipi_csi2_genpd sa8775p_genpds[] = {
+	{ .name = "top", .scaled = false },
+};
+
+static const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_sa8775p = {
+	.ops = &phy_qcom_mipi_csi2_ops_3ph_1_0,
+	.reg_info = {
+		.init_seq = lane_regs_sa8775p,
+		.lane_array_size = ARRAY_SIZE(lane_regs_sa8775p),
+		.common_regs_offset = 0x800,
+	},
+	.supply_names = (const char **)sa8775p_supplies,
+	.num_supplies = ARRAY_SIZE(sa8775p_supplies),
+	.clk_names = (const char **)sa8775p_clks,
+	.num_clk = ARRAY_SIZE(sa8775p_clks),
+	.genpds = sa8775p_genpds,
+	.num_genpds = ARRAY_SIZE(sa8775p_genpds),
+};
+
 #endif /* __PHY_QCOM_MIPI_CSI2_DPHY_REGS_H__ */
-- 
2.34.1

