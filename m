Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285881;
	b=3cfrvTQ/a9ycxanLPppHQ4in6nDm1A8fh5PjbsYuqRcrWNzenu1DOQBf8cCxWkRHyFvl
	 4mrtn0Mh0REV4zKZxCqR5nTjO3kvqAMBAT4DNU4WEeP8Y0qMBYVPW+fVEeERKazSFnpUR
	 XKwsRerY0h0KX3ThoeLzQrGNqFGlo3A6ivqoz37JnTBcCIv3OTSbdwO/Q+SIFEf0QqGSz
	 KWnvdPbkFtaHaYO58Y06AlwNbNXEsxG5gcFYpm8dqBJJtVA1jo6FaaC6HUi6iVQJgng0L
	 D9KNPctIBCjwY9HmVqBu+KrUTmg/bxrEnT3SnihilQ9cAq6I1CIQ9mhF4rjmyZpMaQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/3cpfhuqrYrv7Vd3IcLc5R/RiYnz4JAHwBfecKVYF24=;
	b=keQ+EF2XDbWpJN8CDpzROjT2btk/UJdg0S5fwK/Kr+8dG7iSW9Ny22cGm2Y/YoliHyjU
	 BT/4I1guq5eUiL84VmhVKCoFvEyMD4ViR+16BdetZGLjvfvR3968vZxQIDOan8GVtEdpo
	 FEnMx33Alx0ha4NtXOex4yt9iGG4N8kRTvyjcgbmzvvocS/9TcY2G/uldZzrvAxBTOQg2
	 1GCKjQHL6INzEZEM2tlH0P88jceuDQ21jszNrgpsqajgGo7cUH0SSbOCmS6A+c1LHS5lv
	 tpkxfP7xmPeeqZyp4lycJ/Bscuic2zp7MNVKgPtT9T8mfYi82mZY7WXmD3lqIhTZWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="C44wzhk/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PeGMOZfn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BCD606A335
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97BCD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C44wzhk/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PeGMOZfn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jugg2837689
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 08:17:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/3cpfhuqrYrv7Vd3IcLc5R/RiYnz4JAHwBfecKVYF24=; b=C44wzhk/a7ec7GGd
	qnxM5nckdwZrmbwtE+CVEABuE3Cum/8oeZhLZVqXhqzqNhmQTnJj7zeGXbfM2gcr
	CGFJg+6/Pi6ypGD0rf/vKSW3b8nsGw8PWvAkbucYk+TemdIMgoXkS53W+t963n2k
	jnniLj/neExK3iG/h6M4lT0shsFaj1XYAEJigN1rHhgzSO+ssRw0FVkqoeUh3dC6
	YqrfEQuAUzFs+1pZ6w1B++ysEvSQJcoEwZGcHTs8T1pksOdccjwYvvaVx9XzNmP1
	K0oEWWnW8CZyOLsFDbxnySeok5rKcF4FIFn8aB1qNNI8FM0CPYPQAhiEBLgeLJGx
	qhAzlA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78rpd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:17:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso5964999a91.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796285878; x=1796890678; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/3cpfhuqrYrv7Vd3IcLc5R/RiYnz4JAHwBfecKVYF24=;
        b=PeGMOZfnknWR2KCkVuWCo7XpqNOfIbWreGS3VFNtQ6+Xv2pU1No6oPwZKGl2YuCgtU
         okLyBuECEl0JmkWhFb44ONPTE0h4K6N3CqPMN16MJ5S2UlRw0QP2InDQvyEqOD2goQ6u
         bU38L5/3K4OTV0gtLZtZd4NsYVDCnsxRDrCV6VMPWb5TsDljfeAfHLduAuxeq2Yv7BZ1
         WPFt6B/lq/PplXCg4ZWSQ1X7sawcy2Kf19pgLABfFZr8FC8ovql7q7kTLptC2dut98H9
         ErPb1Gpy/d79UxPaUa9UAd9NH1UNRuntlrhTBVkYt8F/CxTKRL4X21d4KHogOS2+Eeg1
         6Vmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285878; x=1796890678;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/3cpfhuqrYrv7Vd3IcLc5R/RiYnz4JAHwBfecKVYF24=;
        b=RMH3d+Eyoo/G4woUvRV3ux2vkXM3QNKF2NGZDbjXPymwdrACBRPl80BCu/plHLqf4J
         uT1I/mi9IKZe4X4TDp+x07Jkq8PVXJeQwQMyL/yNxbs8Qtb6mGxaPKPFxcxGbrQOHHC9
         kavABHOnwJgg5tWev9wAm7wMWI7VIgbVze5XUpHVp5JH5iKAMw8LfxxrKy5tPolHzPvN
         TO5jGQ7+zOdoBrwjKVApTrXdlIhiXLi3ukn4RDBLoincglvNmb3cEaCH8mdlNIlHLUrD
         Ka58YKXy6gpbIqHCwWFfAtJWgZH0dNMDi+1naeOO8PoyVo00VT1NuOtOAfbyrIb2CCT8
         PV8w==
X-Forwarded-Encrypted: i=1; AL+hErH+OLjRtst8TazURJ+PviYkyUmhD0mdY2GP1bBg/1o39Wu9mWs0LteQXbEtmOupA7pApahp4Ecr6PAr7Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8WFrmCYLFMUF5ekGTazy4KeHlrHlEDqulfKHdOSpgJm/T6/2Fm
	biUHcBfE01HvSNagXjHjbIdQSd3FmXCyo0zJ07Ks+RTWpbqYysM0G+wdhL4Yup5KqvhV7QZ+CuG
	tAmkJH/BqhqHi8hGldJsCWLes+z0SKRonNLk1XW9kFBiYATl5atnY3KeH/w/Gk9pziQ==
X-Gm-Gg: AZFdTZcRNsctNHEknkmnI3yMZetdQoXNrnf6geX933okhFRnpF5jxlUGBnjW/f/ac5H
	0DhT9b4ZuVadJ1xVuYxXitio3Ks+QyLCJDLYoJH/CngsxgPZKqW6wL8f3tBMyDUvTeZCJT0Cxu1
	8Pmy4hyfHziiOYaJBueGZ5DjxctrnNxBn1gzxuCJr9uD0Trq4UIqeJOzB+34YVMYDta0DgCcqls
	qpljwQFPE1N4UjRVa/NEi3DyYehGj5cdw5P7s+bmKJK0H0IoTY+aVKyYX7el6thBQ3OkUeUh16o
	ICq5pNC20uQDQyuh3rmLkUcMEghfRmGPMSYQE2x3eDTfIynAOB2frGy7t+1WhG7KU0oS5snAJzp
	UgSIFAWVJ+VXR4xlY2AcnPYEeO2dsOBKLvE8scpYbikbU7hIrGUXg5HjAy9lVYx+dYwGQ32clk7
	hP5kNd
X-Received: by 2002:a17:90b:5244:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b4fd8969b9mr27267926a91.35.1796285878195;
        Thu, 03 Dec 2026 00:17:58 -0800 (PST)
X-Received: by 2002:a17:90b:5244:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b4fd8969b9mr27267899a91.35.1796285877648;
        Thu, 03 Dec 2026 00:17:57 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm3245530a91.0.2026.12.03.00.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:17:57 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:47:42 +0530
Subject: [PATCH v6 2/3] media: qcom: camss: csid: Scale the clocks with the
 CSI-2 link rate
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
Message-Id: <20261203-hawi-camss-v6-2-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
In-Reply-To: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796285862; l=9651;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=lKg/N+uk5Stt904kdCoYbKmOT2z+FqkEdDDYM81lpBc=;
 b=aBh/v94roMJcmipGx1eA+KIn0ZLvLe9E/OqGKkGzOnXM7mjFgGB/0IAi7WAyCi2t6L9jWTjhA
 s1S/2UVX69GDnVS4dGsD1GISASlxSINAiAyXOzY58GpNNewN+hbAzjb
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfXyrca2L85xwAh
 Szggd01k5qq8iA+jUlZs+YNP/OsngkTQGhJnAcU8ARYqhvNh7aFtkNo9WdkCirnuJxF/cYcncyG
 OOqLefBKSJqJIort3DU5C/a0bMLlnGzCWn/CyHkUBC031x7KOBaXezFqguDjK8sbY5CZHlWS349
 cS8dc8OJWRTmvD+icYcebppNv+ek+4q8Sn3q6wkHVOL6o4e8RTFiy3zb5y88cYYYjYMWy8InXO3
 +g+89tObOAqJcf1uvzQHgnMwzxuxPnXmKDjcy+wjEQ6Wxm6IM1J4hE4C7fK2gmXFrJYvZ66m8Ih
 i8Mo7bNsQFoLaCuvZEK+dl/wy1l6PRIubXd9S8V+/KhDRVpyU80XOJp23ZRv2Z/OJqhKERFuaDw
 hc+aWgQ/lNisNbeCydeajzzhhBAY9LtqMKEKeBsxz7Oct8LwgwwQB+Xjz4q/hzEUgLg7GKHWgzO
 HSl8ehIoUmlBCvorUQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfX840fJW32F8cH
 qsHeVRQEEVtiijT9irT+1Z6DPGMaJrnXBqU2tH7iITy053KAELMMLvcHF/svz1hvJKSIIV07mnB
 pPLVipHTUSrbVNy3S0GeIhcTSsagNuo=
X-Proofpoint-ORIG-GUID: V44-LovlBc8ryD8-BwHVPJlQwIKq9qUy
X-Proofpoint-GUID: V44-LovlBc8ryD8-BwHVPJlQwIKq9qUy
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1125b7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=1mbsq_4py20XrWrvqusA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030032

From: Loic Poulain <loic.poulain@oss.qualcomm.com>

Only the gen1 "csiN" clocks are scaled with the link rate of the sensor,
the CSID core and CSIPHY receive clocks of all the other SoCs are set to
the first rate of the resource table. A SoC can therefore only be
described for one sensor bandwidth: the lowest rate first breaks fast
sensors, the highest one burns power with the slow ones.

Compute the minimum rate from the link frequency for all generations.
The CSIPHY passes each D-PHY lane to the CSID over an 8 bit wide
interface clocked by the receive clock, so that clock has to run at the
per lane bit rate divided by 8, which is link_freq / 4. The core clock
must not be slower, hence the same minimum for it and the cap of the
receive clock at the core rate. The clocks are matched by suffix and
voted for with clk_set_rate_range(), as the CSIDs of the recent SoCs
share them.

Up to 1.8 Gbps/lane the selected rates are unchanged on every supported
SoC.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 206 ++++++++++++++++++++-----
 1 file changed, 167 insertions(+), 39 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index e8ecac3505b7789f84ecc233ebe62457b6690ff1..c007cf5d5357bb5aa12e071dc5547b9aa8ff2694 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -16,6 +16,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
+#include <linux/string.h>
 #include <media/media-entity.h>
 #include <media/mipi-csi2.h>
 #include <media/v4l2-device.h>
@@ -532,72 +533,197 @@ const struct csid_format_info *csid_get_fmt_entry(const struct csid_format_info
 	return &formats[0];
 }
 
+/* Match the core clock of the CSID */
+static bool csid_match_core_clock_name(struct camss_clock *clock)
+{
+	/* "csid", "vfe0_csid", "vfe_lite_csid", ... */
+	if (strends(clock->name, "csid"))
+		return true;
+
+	/* Named after the CSI port on the SoCs with a gen1 CSID */
+	return !strcmp(clock->name, "csi0") || !strcmp(clock->name, "csi1") ||
+	       !strcmp(clock->name, "csi2") || !strcmp(clock->name, "csi3");
+}
+
+/* Match the clock of the CSIPHY to CSID interface */
+static bool csid_match_phy_rx_clock_name(struct camss_clock *clock)
+{
+	/* "csiphy_rx", "csid_csiphy_rx", "vfe0_cphy_rx", ... */
+	return strends(clock->name, "phy_rx");
+}
+
+/* Match a clock whose rate depends on the CSI-2 link rate */
+static bool csid_match_scaled_clock_name(struct camss_clock *clock)
+{
+	return csid_match_core_clock_name(clock) ||
+	       csid_match_phy_rx_clock_name(clock);
+}
+
 /*
- * csid_set_clock_rates - Calculate and set clock rates on CSID module
- * @csiphy: CSID device
+ * csid_get_min_clock_rate - Get the rate the CSI-2 link requires
+ * @csid: CSID device
+ *
+ * The CSIPHY deserialises every D-PHY data lane into bytes and passes them to
+ * the CSID over an interface which is, as per the CSID HPG, 8 bits wide per
+ * lane and clocked by the CSIPHY receive clock. That clock has to run at the
+ * per lane bit rate divided by 8 at the very least. The link frequency is the
+ * DDR clock of the link, i.e. half the per lane bit rate, which makes the
+ * minimum rate link_freq / 4.
+ *
+ * Qualcomm recommends clocking the CSID core at least as fast as the CSIPHY
+ * receive clock feeding it, so the same minimum applies to the core clock.
+ *
+ * C-PHY maps 16 bits onto 7 symbols and needs a different ratio, but CAMSS
+ * does not support it so far.
+ *
+ * Return the minimum rate in Hz, clock margin included, or 0 if the link
+ * frequency of the sensor is not known
  */
-static int csid_set_clock_rates(struct csid_device *csid)
+static u64 csid_get_min_clock_rate(struct csid_device *csid)
 {
-	struct device *dev = csid->camss->dev;
 	const struct csid_format_info *fmt;
 	s64 link_freq;
-	int i, j;
-	int ret;
+	u64 min_rate;
 
 	fmt = csid_get_fmt_entry(csid->res->formats->formats, csid->res->formats->nformats,
-				 csid->fmt[MSM_CSIPHY_PAD_SINK].code);
+				 csid->fmt[MSM_CSID_PAD_SINK].code);
 	link_freq = camss_get_link_freq(&csid->subdev.entity, fmt->bpp,
 					csid->phy.lane_cnt);
 	if (link_freq < 0)
-		link_freq = 0;
+		return 0;
+
+	min_rate = link_freq / 4;
+	camss_add_clock_margin(&min_rate);
+
+	return min_rate;
+}
+
+/* Get the lowest level of a clock above min_rate, or -EINVAL if there is none */
+static int csid_find_clock_level(struct camss_clock *clock, u64 min_rate)
+{
+	int i;
+
+	/* Play safe with the highest level if the link rate is not known */
+	if (!min_rate)
+		return clock->nfreqs - 1;
+
+	for (i = 0; i < clock->nfreqs; i++)
+		if (clock->freq[i] > min_rate)
+			return i;
+
+	return -EINVAL;
+}
+
+/* Lower a level down to max_rate, but never below what min_rate needs */
+static int csid_cap_clock_level(struct camss_clock *clock, int level,
+				u64 min_rate, u64 max_rate)
+{
+	while (level > 0 && clock->freq[level] > max_rate &&
+	       clock->freq[level - 1] > min_rate)
+		level--;
+
+	return level;
+}
+
+/*
+ * csid_set_clock_rates - Calculate and set clock rates on CSID module
+ * @csid: CSID device
+ */
+static int csid_set_clock_rates(struct csid_device *csid)
+{
+	struct device *dev = csid->camss->dev;
+	u64 min_rate = csid_get_min_clock_rate(csid);
+	u64 core_rate = 0;
+	int i, j;
+	int ret;
+
+	/*
+	 * Settle the rate of the core clock first, as the receive clock must
+	 * not outrun it and the clocks are not listed in a fixed order.
+	 */
 
 	for (i = 0; i < csid->nclocks; i++) {
 		struct camss_clock *clock = &csid->clock[i];
 
-		if (!strcmp(clock->name, "csi0") ||
-		    !strcmp(clock->name, "csi1") ||
-		    !strcmp(clock->name, "csi2") ||
-		    !strcmp(clock->name, "csi3")) {
-			u64 min_rate = link_freq / 4;
-			long rate;
+		if (!clock->nfreqs || !csid_match_core_clock_name(clock))
+			continue;
 
-			camss_add_clock_margin(&min_rate);
+		j = csid_find_clock_level(clock, min_rate);
+		if (j < 0) {
+			dev_err(dev, "Link rate is too high for the %s clock\n",
+				clock->name);
+			return j;
+		}
 
-			for (j = 0; j < clock->nfreqs; j++)
-				if (min_rate < clock->freq[j])
-					break;
+		core_rate = max_t(u64, core_rate, clock->freq[j]);
+	}
 
-			if (j == clock->nfreqs) {
-				dev_err(dev,
-					"Pixel clock is too high for CSID\n");
-				return -EINVAL;
-			}
+	for (i = 0; i < csid->nclocks; i++) {
+		struct camss_clock *clock = &csid->clock[i];
 
-			/* if sensor pixel clock is not available */
-			/* set highest possible CSID clock rate */
-			if (min_rate == 0)
-				j = clock->nfreqs - 1;
+		if (!clock->nfreqs)
+			continue;
 
-			rate = clk_round_rate(clock->clk, clock->freq[j]);
-			if (rate < 0) {
-				dev_err(dev, "clk round rate failed: %ld\n",
-					rate);
-				return -EINVAL;
-			}
+		if (!csid_match_scaled_clock_name(clock)) {
+			/* The remaining clocks run at their lowest level */
 
-			ret = clk_set_rate(clock->clk, rate);
-			if (ret < 0) {
-				dev_err(dev, "clk set rate failed: %d\n", ret);
-				return ret;
-			}
-		} else if (clock->nfreqs) {
 			clk_set_rate(clock->clk, clock->freq[0]);
+			continue;
+		}
+
+		j = csid_find_clock_level(clock, min_rate);
+		if (j < 0) {
+			dev_err(dev, "Link rate is too high for the %s clock\n",
+				clock->name);
+			return j;
+		}
+
+		/*
+		 * There is nothing to gain from running the receive clock
+		 * faster than the core clock, as long as the link rate is
+		 * still covered.
+		 */
+		if (core_rate && csid_match_phy_rx_clock_name(clock))
+			j = csid_cap_clock_level(clock, j, min_rate, core_rate);
+
+		/*
+		 * Vote for the rate as a minimum, as the clock may be shared
+		 * with another CSID which needs it to run faster.
+		 */
+		ret = clk_set_rate_range(clock->clk, clock->freq[j], ULONG_MAX);
+		if (ret < 0) {
+			dev_err(dev, "clk set rate range failed: %d\n", ret);
+			return ret;
 		}
 	}
 
 	return 0;
 }
 
+/*
+ * Drop the minimum rates the CSID votes for and take its clocks back to their
+ * lowest level, or to the lowest level the other users of a shared clock need.
+ */
+static void csid_release_clock_rates(struct csid_device *csid)
+{
+	int i;
+
+	for (i = 0; i < csid->nclocks; i++) {
+		struct camss_clock *clock = &csid->clock[i];
+		long rate;
+
+		if (!clock->nfreqs || !csid_match_scaled_clock_name(clock))
+			continue;
+
+		clk_drop_range(clock->clk);
+
+		/* Round first, so that the rate respects the other votes */
+		rate = clk_round_rate(clock->clk, clock->freq[0]);
+		if (rate > 0)
+			clk_set_rate(clock->clk, rate);
+	}
+}
+
 /*
  * csid_hw_version - CSID hardware version query
  * @csid: CSID device
@@ -723,6 +849,7 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
 	} else {
 		disable_irq(csid->irq);
 		camss_disable_clocks(csid->nclocks, csid->clock);
+		csid_release_clock_rates(csid);
 		regulator_bulk_disable(csid->num_supplies,
 				       csid->supplies);
 		pm_runtime_put_sync(dev);
@@ -735,6 +862,7 @@ static int csid_set_power(struct v4l2_subdev *sd, int on)
 	disable_irq(csid->irq);
 	camss_disable_clocks(csid->nclocks, csid->clock);
 err_regulators_disable:
+	csid_release_clock_rates(csid);
 	regulator_bulk_disable(csid->num_supplies, csid->supplies);
 err_pm_put:
 	pm_runtime_put_sync(dev);

-- 
2.34.1

