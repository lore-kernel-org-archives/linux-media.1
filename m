Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751239;
	b=qyXYywWDUreWydvuAKmITVW0dvYu7eCGQcgdrJ8LM8Vl7ioiaxFz/dG+sg0A/+aAhAqz
	 9FV7RiMjDcEgV5Uy6TDWQK5rsTKGAGKtMWUYfUtebTo+5TJbftqf0RNVS8Tdhs9Re4xrW
	 y4K5WhlQLXPfM0jvG6y9gE0NoJWuOEVUiun3oRe4tU0/RHitLqTD7JIA6eVat1sZSpJgG
	 w66eFYJhwd9aoVveL+rKClYO2iQXTGk8FWPOkXT27HcpOZNhurmN7FGFE5TeJq2ukf2hd
	 PvdKrSV95U1Iib/KHyycaq4H8jrZA2OazS/AQH4zDvIgNzIVnf+ocMal4Z1q2k7m9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4sUwcNJiBUnuT72iwvrU8y9IelottleAHkXRSgghSNo=;
	b=vNM9kzmTj4JU2mbXG/JWPX+7Mop3t9EEDNfEEmVhPTxAc++Gdph0dv4If7Jc37l6yn+F
	 41Mck0PYZ4T4pR8kezxb/swMO2ZOnrpwWqF0NCS5P2HAFDUIt7LTKP9zWjKZxg9NarZV+
	 HZ/kaX2fP2zFL65jS2XFhPrs55GoRexyXIcdK2kTHvTiIIBhOK2Qi1TAR0LeY3hncn37K
	 uL5lvMf1GthL2NtNoslHxSTbQgYoGbv9b7W3WMz13/C/0QkVo2s+1KAPwoNxy0nOmeGTI
	 zznq/f585otI0MOkD6CKdFLXplvn7x8AY0LRksH90gQvsf3mKLPqlRwpCqwkQ2j188Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=facra1B+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsD5XfXA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABCC606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 17:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=facra1B+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsD5XfXA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLcag2325539
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 17:33:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=4sUwcNJiBUnuT72iwvrU8y9IelottleAHkX
	RSgghSNo=; b=facra1B+M5YViOfncbF7szUZJIg7Ecf87p+xUo2+Bk0dUK5ajnW
	E1bAvO382gy8X2OEiw55+3DV3MzEKGTVzgyAye34ysfyzznALTIytPOIQNt8qPIx
	fQXO+RipvZjmOiWhCPVZQTXQy2jqOzrBLJz12zMEVys6Sqz9Xa6ZEkPIKEr7iUej
	pApHvMepvwn6CXIuFEx/gew3JBVIwJMj8rBu22YFbIeA4ErgVhQhgeDyOkDvXJlG
	mXYVrLG3Ku5jw4CASM3xKMWCiiADEQ5o/JjjAHmkcmGqmpvxipvNq7G4CFbWljvD
	GsLZDfdS1aUg64yOwT2XbO7ClN5StJWUM0g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fm507-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 17:33:58 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so13424085a.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 09:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796751237; x=1797356037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4sUwcNJiBUnuT72iwvrU8y9IelottleAHkXRSgghSNo=;
        b=UsD5XfXAf8sQ0XcoNsu+MKHhJnblTHIeCB1seNG39Tw5bPToHV16Q6tcpemIKSWYh1
         Tq0vzsCZ1QmxbnUHF+ZbEJy0WGoQmvimaGEYvDQhEzyiZuXgQ9ECq8JnhYOQIzraBu/5
         sMor/kVh+DmaovVKaaYky+mUIPYNg7KGxCotnsg+RpuyJemWTb7hH9YT1Ln7dkrGcPVw
         yb34ZW5Flz2YajQ2Ok8ihFF9wzR3WvWUK1RAg4KjHkYHD2ZjkdtBsJwIhETRMUgt+7uH
         +lslnEEGywpZOAELQJKGG3MyDYqPygNnv3kzz3h8/n/Hq6zmJQQPwHLhsXc3MbikFf+z
         yJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751237; x=1797356037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4sUwcNJiBUnuT72iwvrU8y9IelottleAHkXRSgghSNo=;
        b=fIlqUHT01dPC/AdigQjh6VxVpdsiJ4f+Q+gZfG98bW+hFkAYxXIHuOU1XXcc4p7dE0
         HJt8IcjR12fdpNlliF7TUqq2PncEc3ZTcDlMzWjPCAivuzTswx5Xa+LnbJEGm2mbGJK2
         FDNlNYL/2QVYVJq9+pRZnTYYf2g9imA7SZnIXfNv6NdX1HEw7bI/o8XD8/1w00rw9G3p
         YqDiqKcqnvFF0k94I7wmTXSiCDycqjeX4HbPnZjx1hZT5z/OVFg92xRrTeXCSELad4jd
         VpTCTF6t7KmbgmcgdWkWGN2l5kfhkygTIAhgS7u/5tupm25qO+vIoizWkNz1HuH/SzYR
         iIkA==
X-Forwarded-Encrypted: i=1; AL+hErED/bs2mr8AlbT5HD411TUfPecuqTgcJqTsZ52aLUvSNmnWeGD999nxkSWQhM611sFvejpuyf0uBwWUiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/a+xZDACX/2MOf/YdhD977x3naq9vh5SryFtMa9R8nccJDH6ON
	YlxHXQOWOoYNe7/kd1aGbfPEZsogs2FrmM9X3ro+nnQAKjiTJ/e1S/BLG+McB7gMIeNp2NRMaPP
	HKsYVutnht1uqu8zkC5nErexi9A0/D8nOFIXCvAIquTzYBT5PQ/Nc9BaWKuswYyZmGxZXSw7ADC
	YwLk0=
X-Gm-Gg: AZFdTZfp7CY3fQ5/tAG8JCNRb05MxkEuARkY5zuDUz98TjiaVjSef4+Nrx6sF8WZrYx
	fi6tfHLTRIJ6hZX0oOTsgOK//aQDtV41Ob5OJdwanpMbLqDMRpdLeeh09voSCbKf6UPNU7QwuZZ
	rAHCsrFUykNKtjLC3BZxEAgvkQ/xt5Fy/JVXu4qXanH2LvAmXaPEZ+JZTJOqrcFQ5Wd4P8C2Fkh
	3hD6sjta+UbARY9o6fsD0JKPqOE1SQ3v8BpzDRsgZV912E2u3nTi9cA0GnQWEJvQVZGw8RG4vTa
	prlL7HRlRuaLrb46f4eFa2DTqhD/nfg8h9kvPY/OuxRxO3lyPHVi8PNKFJISJIfCOEOmZGuK2ca
	O3Z9TVYG1Y64TbJZVD+/YbVbTj4vgcSjuJC9ow3Bt9oZ/e9EMnPCaExLi6S/ZmjzUwVs1orPi3+
	l96redW8BS3zxg1p6YiNlpCyK8yWKE2E/MxtenILy7u1yT+Bs4usqdcwNmAi1Ng+1/oAAjlqSeU
	dXmgwl5lEtZ
X-Received: by 2002:a05:620a:6c06:b0:93f:2f37:2e5f with SMTP id af79cd13be357-94ac2f0dc0emr39092585a.30.1796751236836;
        Tue, 08 Dec 2026 09:33:56 -0800 (PST)
X-Received: by 2002:a05:620a:6c06:b0:93f:2f37:2e5f with SMTP id af79cd13be357-94ac2f0dc0emr39085385a.30.1796751236087;
        Tue, 08 Dec 2026 09:33:56 -0800 (PST)
Received: from x1.space.revspace.nl (2001-1c00-2a07-3a01-f271-322f-26b0-6eb5.cable.dynamic.v6.ziggo.nl. [2001:1c00:2a07:3a01:f271:322f:26b0:6eb5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c527089f2e6sm470298166b.87.2026.12.08.09.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:55 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH v2] media: i2c: Add driver for AD5823 VCM
Date: Tue,  8 Dec 2026 18:33:54 +0100
Message-ID: <20261208173354.296428-1-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-GUID: Zc-S_3FxbWw4Rz6_DVVwi0pzKzyeZQxs
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b183f86 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=vi8PT7XwECVgUs5TjQwA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MiBTYWx0ZWRfX/dlkZFaDkeF6
 BmEswY4VYjwugp6/9+PlISikzPs6SV5qzRWQuUECFuWenszs/XxzGPSEMinlLgwYpPowbxwdFN3
 5UTyatZ8Ifr5Dosv6QvD/GrUCGXYwu0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MiBTYWx0ZWRfX0Y31VlnW/pmm
 zuXWVyUR075g14Xuas3+NKL7oYHl16Wq5XSH/j0QKB6N2VDp0kPmfNSLLjSVqSWhm41HAs8OAVx
 QvdqIOTGnGI9+s3NuM/KInNC0UPGZtF2cab3Xcwh5CqWczHtATyPUYo8zjmu1fGXV+b0oy8k/dl
 SAxDXAe7kbZ7AV85bF3jUfXJUIguf4+NXzX/aGMonPq4IkrTymCRdI7m3ij/0B/PVj8MZKwgFJp
 aVPh+b1gSY3NHhLCg3gX5pYctY0w8CzHTSds6aKH9WpSa0sNaRA44TcDMr3gM+s4jGJ6mrkwHRK
 bl6TBDB7NTCO4Rk8LQx/Cai8i8bNJboBnx6SB8snyWxIgSagoXYdjKPg/CldHzn23OybsFdXhih
 hdoeFK+a2bhFIZTOlWejMWfPclsboyqdFe2O6nniMo5gXoLyfEm2pANz3ow6yb0I97Fu2FZJGxv
 0gzmsdULQHGbVVMeOjg==
X-Proofpoint-ORIG-GUID: Zc-S_3FxbWw4Rz6_DVVwi0pzKzyeZQxs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080062

Add a driver for the AD5823 VCM. The driver creates a v4l2 subdevice
and registers a control to set the desired focus.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
Changes in v2:
- Address all review remarks from v1 review (from Dec 2024):
  https://lore.kernel.org/linux-media/Z2RanjxTR-Km8qCW@kekkonen.localdomain/
- Use container_of_const()
- Use pm_runtime_get_if_active()
- Use single function for power-up/-down and (runtime) resume/suspend
---
 drivers/media/i2c/Kconfig  |   8 +
 drivers/media/i2c/Makefile |   1 +
 drivers/media/i2c/ad5823.c | 300 +++++++++++++++++++++++++++++++++++++
 3 files changed, 309 insertions(+)
 create mode 100644 drivers/media/i2c/ad5823.c

diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
index 25fca08fcaab..0560136b5283 100644
--- a/drivers/media/i2c/Kconfig
+++ b/drivers/media/i2c/Kconfig
@@ -1005,6 +1005,14 @@ config VIDEO_AD5820
 	  This is a driver for the AD5820 camera lens voice coil.
 	  It is used for example in Nokia N900 (RX-51).
 
+config VIDEO_AD5823
+	tristate "AD5823 lens voice coil support"
+	select V4L2_CCI_I2C
+	help
+	  This is a driver for the AD5823 camera lens voice coil / VCM.
+	  This is designed for linear control of voice coil motors,
+	  controlled via I2C serial interface.
+
 config VIDEO_AK7375
 	tristate "AK7375 lens voice coil support"
 	help
diff --git a/drivers/media/i2c/Makefile b/drivers/media/i2c/Makefile
index 338b67feb189..4dc9565c128e 100644
--- a/drivers/media/i2c/Makefile
+++ b/drivers/media/i2c/Makefile
@@ -4,6 +4,7 @@ msp3400-objs	:=	msp3400-driver.o msp3400-kthreads.o
 
 obj-$(CONFIG_SDR_MAX2175) += max2175.o
 obj-$(CONFIG_VIDEO_AD5820) += ad5820.o
+obj-$(CONFIG_VIDEO_AD5823) += ad5823.o
 obj-$(CONFIG_VIDEO_ADP1653) += adp1653.o
 obj-$(CONFIG_VIDEO_ADV7170) += adv7170.o
 obj-$(CONFIG_VIDEO_ADV7175) += adv7175.o
diff --git a/drivers/media/i2c/ad5823.c b/drivers/media/i2c/ad5823.c
new file mode 100644
index 000000000000..0f2f76ad0826
--- /dev/null
+++ b/drivers/media/i2c/ad5823.c
@@ -0,0 +1,300 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Analog Devices AD5823 VCM driver
+ * Copyright 2023 - 2026 Hans de Goede <hansg@kernel.org>
+ */
+
+#include <linux/i2c.h>
+#include <linux/pm_runtime.h>
+#include <linux/regulator/consumer.h>
+#include <linux/types.h>
+
+#include <media/v4l2-cci.h>
+#include <media/v4l2-common.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-subdev.h>
+
+#define AD5823_MAX_FOCUS_POS		1023
+
+#define AD5823_RESET			CCI_REG8(1)
+#define AD5823_RESET_RESET		BIT(0)
+
+#define AD5823_MODE			CCI_REG8(2)
+#define AD5823_ARC_RES1			0x01
+
+#define AD5823_VCM_MOVE_TIME		CCI_REG8(3)
+#define AD5823_VCM_MOVE_TIME_DEFAULT	0x80
+#define AD5823_RESONANCE_PERIOD		100000	/* in 0.1 us units */
+#define AD5823_RESONANCE_COEF		512	/* in 0.1 us units */
+
+#define AD5823_RESONANCE_OFFSET		0x80	/* for reg 0x02 bit 5 == 0 */
+
+#define AD5823_VCM_CODE			CCI_REG16(4)
+#define AD5823_VCM_CODE_RING_CTRL	BIT(10)
+
+#define AD5823_VCM_THRESHOLD		CCI_REG16(6)
+#define AD5823_VCM_THRESHOLD_DEFAULT	0x10
+
+#define to_ad5823_device(x) container_of_const(x, struct ad5823_device, sd)
+
+struct ad5823_device {
+	struct v4l2_subdev sd;
+	struct regmap *regmap;
+	struct regulator *regulator;
+	u32 arc_mode;
+	u32 resonance_period;	/* in 0.1 us units */
+	bool detected;
+
+	struct ad5823_v4l2_ctrls {
+		struct v4l2_ctrl_handler handler;
+		struct v4l2_ctrl *focus;
+	} ctrls;
+};
+
+static int ad5823_set_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct ad5823_device *ad5823 = container_of_const(ctrl->handler,
+							  struct ad5823_device,
+							  ctrls.handler);
+	int ret;
+
+	/* Only apply changes to the controls if the device is powered up */
+	if (!pm_runtime_get_if_active(ad5823->sd.dev))
+		return 0;
+
+	switch (ctrl->id) {
+	case V4L2_CID_FOCUS_ABSOLUTE:
+		ret = cci_write(ad5823->regmap, AD5823_VCM_CODE,
+				AD5823_VCM_CODE_RING_CTRL | ctrl->val, NULL);
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	pm_runtime_put_autosuspend(ad5823->sd.dev);
+	return ret;
+}
+
+static const struct v4l2_ctrl_ops ad5823_ctrl_ops = {
+	.s_ctrl = ad5823_set_ctrl,
+};
+
+static int ad5823_power_down(struct device *dev)
+{
+	struct v4l2_subdev *sd = dev_get_drvdata(dev);
+	struct ad5823_device *ad5823 = to_ad5823_device(sd);
+
+	return regulator_disable(ad5823->regulator);
+}
+
+static int ad5823_power_up(struct device *dev)
+{
+	struct v4l2_subdev *sd = dev_get_drvdata(dev);
+	struct ad5823_device *ad5823 = to_ad5823_device(sd);
+	u64 vcm_move_time, vcm_threshold;
+	int ret;
+
+	/* Any Vdd stabilization delay should be handled by the regulator */
+	ret = regulator_enable(ad5823->regulator);
+	if (ret)
+		return ret;
+
+	cci_write(ad5823->regmap, AD5823_RESET, BIT(0), &ret);
+
+	if (!ad5823->detected) {
+		/* There is no id register, check for default reg values. */
+		cci_read(ad5823->regmap, AD5823_VCM_MOVE_TIME, &vcm_move_time, &ret);
+		cci_read(ad5823->regmap, AD5823_VCM_THRESHOLD, &vcm_threshold, &ret);
+		if (ret)
+			goto out;
+
+		if (vcm_move_time == AD5823_VCM_MOVE_TIME_DEFAULT &&
+		    vcm_threshold == AD5823_VCM_THRESHOLD_DEFAULT) {
+			ad5823->detected = true;
+		} else {
+			dev_err(ad5823->sd.dev, "Failed to detect AD5823 got move-time 0x%02llx vcm-threshold 0x%02llx\n",
+				vcm_move_time, vcm_threshold);
+			ret = -ENXIO;
+		}
+	}
+
+	vcm_move_time = ad5823->resonance_period / AD5823_RESONANCE_COEF -
+			AD5823_RESONANCE_OFFSET;
+
+	dev_dbg(ad5823->sd.dev, "mode 0x%02x move-time 0x%02llx\n",
+		ad5823->arc_mode, vcm_move_time);
+
+	cci_write(ad5823->regmap, AD5823_MODE, ad5823->arc_mode, &ret);
+	cci_write(ad5823->regmap, AD5823_VCM_MOVE_TIME, vcm_move_time, &ret);
+	if (ret)
+		goto out;
+
+	/* Restore value of focus ctrl */
+	ret = v4l2_ctrl_handler_setup(&ad5823->ctrls.handler);
+	if (ret)
+		dev_err(dev, "Error restoring focus ctrl value: %d\n", ret);
+
+out:
+	if (ret)
+		ad5823_power_down(dev);
+
+	return ret;
+}
+
+static int ad5823_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
+{
+	return pm_runtime_resume_and_get(sd->dev);
+}
+
+static int ad5823_close(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
+{
+	pm_runtime_put(sd->dev);
+	return 0;
+}
+
+static const struct v4l2_subdev_internal_ops ad5823_internal_ops = {
+	.open = ad5823_open,
+	.close = ad5823_close,
+};
+
+static const struct v4l2_subdev_ops ad5823_ops = { };
+
+static int ad5823_init_controls(struct ad5823_device *ad5823)
+{
+	const struct v4l2_ctrl_ops *ops = &ad5823_ctrl_ops;
+
+	v4l2_ctrl_handler_init(&ad5823->ctrls.handler, 1);
+
+	ad5823->ctrls.focus = v4l2_ctrl_new_std(&ad5823->ctrls.handler, ops,
+						V4L2_CID_FOCUS_ABSOLUTE, 0,
+						AD5823_MAX_FOCUS_POS, 1, 0);
+
+	if (ad5823->ctrls.handler.error) {
+		dev_err(ad5823->sd.dev, "Error initialising v4l2 ctrls\n");
+		return ad5823->ctrls.handler.error;
+	}
+
+	ad5823->sd.ctrl_handler = &ad5823->ctrls.handler;
+	return 0;
+}
+
+static int ad5823_probe(struct i2c_client *client)
+{
+	struct ad5823_device *ad5823;
+	int ret;
+
+	ad5823 = devm_kzalloc(&client->dev, sizeof(*ad5823), GFP_KERNEL);
+	if (!ad5823)
+		return -ENOMEM;
+
+	ad5823->regmap = devm_cci_regmap_init_i2c(client, 8);
+	if (IS_ERR(ad5823->regmap))
+		return PTR_ERR(ad5823->regmap);
+
+	ad5823->arc_mode = AD5823_ARC_RES1;
+	ad5823->resonance_period = AD5823_RESONANCE_PERIOD;
+
+	/* Optional indication of ARC mode select */
+	device_property_read_u32(&client->dev, "adi,arc-mode",
+				 &ad5823->arc_mode);
+
+	/* Optional indication of VCM resonance period */
+	device_property_read_u32(&client->dev, "adi,resonance-period",
+				 &ad5823->resonance_period);
+
+	ad5823->regulator = devm_regulator_get(&client->dev, "vdd");
+	if (IS_ERR(ad5823->regulator))
+		return dev_err_probe(&client->dev, PTR_ERR(ad5823->regulator),
+				     "getting regulator\n");
+
+	v4l2_i2c_subdev_init(&ad5823->sd, client, &ad5823_ops);
+	ad5823->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
+	ad5823->sd.internal_ops = &ad5823_internal_ops;
+
+	ret = ad5823_init_controls(ad5823);
+	if (ret)
+		goto err_free_ctrl_handler;
+
+	ret = media_entity_pads_init(&ad5823->sd.entity, 0, NULL);
+	if (ret < 0)
+		goto err_free_ctrl_handler;
+
+	ad5823->sd.entity.function = MEDIA_ENT_F_LENS;
+
+	/*
+	 * We need the driver to work in the event that pm runtime is disable in
+	 * the kernel, so power up and verify the chip now. In the event that
+	 * runtime pm is disabled this will leave the chip on, so that the lens
+	 * will work.
+	 */
+	ret = ad5823_power_up(&client->dev);
+	if (ret)
+		goto err_cleanup_media;
+
+	pm_runtime_set_active(&client->dev);
+	pm_runtime_get_noresume(&client->dev);
+	pm_runtime_enable(&client->dev);
+
+	ret = v4l2_async_register_subdev(&ad5823->sd);
+	if (ret < 0)
+		goto err_pm_runtime;
+
+	pm_runtime_set_autosuspend_delay(&client->dev, 1000);
+	pm_runtime_use_autosuspend(&client->dev);
+	pm_runtime_put_autosuspend(&client->dev);
+
+	return ret;
+
+err_pm_runtime:
+	pm_runtime_disable(&client->dev);
+	pm_runtime_put_noidle(&client->dev);
+	ad5823_power_down(&client->dev);
+err_cleanup_media:
+	media_entity_cleanup(&ad5823->sd.entity);
+err_free_ctrl_handler:
+	v4l2_ctrl_handler_free(&ad5823->ctrls.handler);
+
+	return ret;
+}
+
+static void ad5823_remove(struct i2c_client *client)
+{
+	struct v4l2_subdev *sd = i2c_get_clientdata(client);
+	struct ad5823_device *ad5823 = to_ad5823_device(sd);
+
+	v4l2_async_unregister_subdev(sd);
+
+	pm_runtime_disable(&client->dev);
+	if (!pm_runtime_status_suspended(&client->dev))
+		ad5823_power_down(&client->dev);
+	pm_runtime_set_suspended(&client->dev);
+
+	media_entity_cleanup(&ad5823->sd.entity);
+	v4l2_ctrl_handler_free(&ad5823->ctrls.handler);
+}
+
+/* Only i2c_device_id for now as this is only used with the IPU bridge code */
+static const struct i2c_device_id ad5823_id_table[] = {
+	{ "ad5823" },
+	{ }
+};
+MODULE_DEVICE_TABLE(i2c, ad5823_id_table);
+
+static DEFINE_RUNTIME_DEV_PM_OPS(ad5823_pm_ops, ad5823_power_down, ad5823_power_up,
+				 NULL);
+
+static struct i2c_driver ad5823_i2c_driver = {
+	.driver = {
+		.name = "ad5823",
+		.pm = pm_sleep_ptr(&ad5823_pm_ops),
+	},
+	.probe = ad5823_probe,
+	.remove = ad5823_remove,
+	.id_table = ad5823_id_table,
+};
+module_i2c_driver(ad5823_i2c_driver);
+
+MODULE_AUTHOR("Hans de Goede <hansg@kernel.org>");
+MODULE_DESCRIPTION("AD5823 VCM Driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1

