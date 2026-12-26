Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285320;
	b=Pw0OT8ltgSTatgys/4xP/fl1oUCjzXWPX3Q8CuYc7CJgOylgccHde08JzMt9TIYyn/4c
	 7DFEgtzxznoE5zn7dmxPz6WILbPhxgkQw6kKPDtJ+K3tEuHK9dJbaNt/UUPRazgGHqvJN
	 Yg/gsiFuDmmgTqU+nRWMaxVU44VML5NXHaXzujzuMiyTi6mI3F+uTN/wAn2O7cm6fwNKk
	 niS8HI/yW+rmvIgW0UmK0zEGOZT+EsnxLbS4slwOX2MtTRVgBeyCFK7MZzTH9LcQi+6Ji
	 CgODt+ADZsK8LLwgi7DMEJ+UIRpWTfukFglQ36o5p5qICdYySIJFfbIUsTunrvtmCNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qbT4R5FuLon0lfktEYWNOzhw3Na8zqwDSHc+H/gkHpc=;
	b=dL5QzJJTMvCFGfHZdsBy8lVj5WkSdks9aAFLGZ5NUmLAnrca0bMDbGOYnIIS1ffi6bQo
	 cUm272rKEadO3lw4DGUKopWj5gnts4phcoxsEIGm7uIo/7+NmwAlA+iym6KKsxIw5RjFr
	 0AhR5t/SspYEv3qAfsHoj/1nyAuO/oa0AWQUnuN3iN52YXnTrB5PLzjd6hfSGp662nBHx
	 FOKwldy8qUxMjHgxigjhqoFhFI/NFyVVrccMlBTmkWa+jNHIx2P1gYX3irCbExqRSjlh3
	 jaS3DaKw4EkjIwgB7QxeTz0Fcr/F7QU6Ob2SQ5X0Au5TiJaCEc2C1+yRXc9QmF8GqJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EIutEvqZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3dgWdAx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF03606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EIutEvqZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3dgWdAx
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7amu22980069
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qbT4R5FuLon
	0lfktEYWNOzhw3Na8zqwDSHc+H/gkHpc=; b=EIutEvqZp8LPifSZyhp+pr3ZgE/
	WY2MhP4qWou0Ku9fogWCDFr4kLFg6s0eSrvSXo5ESS/VKc028N+GJWyiko1UYXLt
	p9rhxxvbeByml9mxrh5xTwN4l8IgSc0zfr6IjySQo37PqUMqlXadHWTCeb2sU2Hs
	XGrbm0PxcOIHNZcCL0ychQSqOy8SiM9xCsq8rxk1wOLD65IWmL9KsBXYwpbxCA47
	d8StvEqrUo0fs/owYibhxZ7ZX5ERXdBbhEDpvrpBD5NP6ArIW1HXi2nS0hrbq1tq
	XYfMBymWh46lAEL2YObI+KrVaYaxM/mSMsOJtRKBMxO5g5zWaM/3cz89Lpw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp0tvh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9531f865af0so759146485a.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 03:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798285318; x=1798890118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbT4R5FuLon0lfktEYWNOzhw3Na8zqwDSHc+H/gkHpc=;
        b=U3dgWdAxXvMMdXi88wE2uj9pWn0LqQPHVYjtVbLd3rsnJiRrn4zcHXMRNdSwmQN9CI
         jwCu4JMNU4a8G+3B/3rE6wHN5mgtCW2QS3ve3UfhuZt+wtStz2aTHNSbGl/sJXoAQ/zW
         TKNQCiHgKv1c5JQN7T0MVnm+RWDeaGIDHUmFIWatmsneHFI9sNnZyhZ7OmcFR9x9CN4y
         tiejdBy+XPuD5rSJ9DvWmetF+FVp5h4YHQdqEOjfVxxpflGp3L9Fcm4VrPilh7+TcP3n
         hPZM2xFn4+h0LNLe31MUzKRiCUa4srkIMt6hF1KKHzEyuMHynhwZQJ81mtQLyC10zhDf
         iIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285318; x=1798890118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qbT4R5FuLon0lfktEYWNOzhw3Na8zqwDSHc+H/gkHpc=;
        b=VI9mg88K3qQqHXXL+JTFHpnWACMF9Vnmi0pohsM9dDcuqdrhMQko0DHwpsan4LJ3af
         eYy81HwvmMdW+h1h24m8jvws/OhWO8Psz7wx5eGTaYr3mBw2GEZSmewtH71l+3DciLsh
         vO7gDwa+16jfp+xxf7pRsRKTtvCPU3dXa+PF2firbW1GeWAzMZKQ1qSUlPAo3RTOElaU
         Wp/twnGvkfHA1SnL73ul6uSYd49lJoUz88FffCjkRbLo9llm/lP+1UjpOkR2DrEeFZ+o
         WDC6hZtozMpaNhKhcJEFxgTZNuQ4XM3jSy1LChGDwPMbmgZeyf2pdXgjmxZ+Yzc3As17
         jiEQ==
X-Forwarded-Encrypted: i=1; AL+hErEJI2q0k59tm2buJJPo7M+Cwnw1wA80B9Por7XOliUm5rbXAAl+BR5JfB+Z3cSmyKiExu5lTpkVaRxFuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPo/IwkP/4f01TloqosLG3HytPFk8l7ygJbX+oNL1a0SlaLoYz
	cji3JMzjy/UUYNMUNeowAPxxlFsmgybCHfzj0u/DR3njVKaZ7H9gjZLKj6xyHRombnLF3wQpXMn
	PPQTScu3oCN//rOSPUwIpcUlCsODtITNomZ9m2vigtKXegakZTNyC2xq/kunOTe8Orw==
X-Gm-Gg: AZFdTZdeCvV0KA0jmsllSLd7XL76a0glNrMGmAbfHCI+7x8qc/2Oo3fYBPfbchY3kDM
	P4cxlELCUc9jqf0W/Kh4lLzS5Cj1ZxR8qaTWygEmvWM3Lh9yJA3EejkFiKfnsvlobhwawZchrOL
	dGpaSzcnFcPRvXxkS+8cD48ETGQrZrssyC5qYDXwEm0GFJT1EQUr4BKVryts1fLR+H13/x8HMlw
	qMN+yRCP9BTJBoYVjkkd6BDEgWx7J10//ySQ3Sx+4yB8xlukSVCUFGUo5CNpq2dU/FOePKgZKe0
	pADekmQ/tcrzz+QZQYxTayGVFPm1Y4bJnTIMKbB96OpYlZY1xxkBYkvDm9g0pjB7IF+t6HBHLsZ
	twWWdRTFqyDm2fGmYFPqifdMCf0XykTVsFoWCALvQRuGcAcf/vsDC+R5uQY6nPMXCNY57jEw28K
	w8jNVSKAoLiGjhfepKSRryBbl44IA+J7SMaByGkkbqdlVyuMsSrtUHQCu2/llzOyyijP/oRLkf5
	oSCWrfTn67TZHTtnUfRT/68Jg==
X-Received: by 2002:a05:620a:371a:b0:954:cf6c:c9bd with SMTP id af79cd13be357-9562b3656e4mr2580608085a.48.1798285317912;
        Sat, 26 Dec 2026 03:41:57 -0800 (PST)
X-Received: by 2002:a05:620a:371a:b0:954:cf6c:c9bd with SMTP id af79cd13be357-9562b3656e4mr2580604485a.48.1798285317242;
        Sat, 26 Dec 2026 03:41:57 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm602717366b.21.2026.12.26.03.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:41:55 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 5/5] media: ov2740: Convert to use v4l2-ml-sensor helpers
Date: Sat, 26 Dec 2026 12:41:40 +0100
Message-ID: <20261226114140.45586-6-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: ai8qmWIs9BDsO-eRfSRC8LWkL_H-7VB-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfX48Uf8esLFrvn
 /w199tbV9f4tqxHvnebR7AHlUSn3uJaYlyiR8zeEmUrJ3uA8d4iT+ttXmSVEEuf61mbgS1X3Z6r
 SPsgkbz+flVRX7j+dXC1PRSTovj5kdlTBIqChcD5bZKH3ft77zPiZ3PzmmB3d96Tvwslw4TRWr9
 d6ULlaPiU1+/Fz+2XS3jG7iZEffgW5comgfsyXaFJtykexPNs12wvhCXOmXMogv7Rbb0bT7FJ19
 6cm04Uiqof28GYULwKaGdojamxGfCv22P0xXqwB9QWzFF7DXN3lyrTFHpoE++z+8g4U0p3lk5WV
 M6T0W33WMzFn53T5H58RsYvdNxEGLgJna8ZZBfNtugQ/3ewMxi6Pk0s2X0EDc69cz1oZQlDXS2K
 DejeDD7330ugRYhxrP9EtOEHgO/w4O1nZebMb/Ir6ukomcs4rx94lWI6MfHoSqGmEJq8NCM/zqm
 AbwMLBp8+IA3jfIyTdw==
X-Proofpoint-GUID: ai8qmWIs9BDsO-eRfSRC8LWkL_H-7VB-
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b2fa806 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=X9PB-PyDNIIGYjXkPbkA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfX87P6bJ/VZzGO
 KM2X9GFLfv44kygsPtvVlyRSWbQijFJV3wjf0l8OKRS+zWtvkZO09Vy532yjpa9eE9uKWt+w8co
 BTZtQtavBosef0yGKobiMGf7kJ7a2qU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260046

Convert the ov2740 driver to the new v4l2-ml-sensor helpers for mode-list
based sensor drivers.

Besides removing a lot of boiler-plate this also results in the following
for free as result of the conversion:

* Use [en|dis]able_streams ops instead of the deprecated s_stream op
* Proper runtime-pm, with 1 second autosuspend to avoid needless
  power-cycles on quick stream stop + start
* Add get_selection support
* Fix bug where the sensor would not be turned off on unbind/remove when
  runtime-resumed at unbind time

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/Kconfig  |   2 +-
 drivers/media/i2c/ov2740.c | 739 ++++++-------------------------------
 2 files changed, 110 insertions(+), 631 deletions(-)

diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
index 4e7fb399cdd6..dfffcf035e6c 100644
--- a/drivers/media/i2c/Kconfig
+++ b/drivers/media/i2c/Kconfig
@@ -614,7 +614,7 @@ config VIDEO_OV2735
 config VIDEO_OV2740
 	tristate "OmniVision OV2740 sensor support"
 	depends on ACPI || COMPILE_TEST
-	select V4L2_CCI_I2C
+	select V4L2_ML_SENSOR
 	help
 	  This is a Video4Linux2 sensor driver for the OmniVision
 	  OV2740 camera.
diff --git a/drivers/media/i2c/ov2740.c b/drivers/media/i2c/ov2740.c
index 68cca630c114..da13d41205ca 100644
--- a/drivers/media/i2c/ov2740.c
+++ b/drivers/media/i2c/ov2740.c
@@ -16,13 +16,13 @@
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
 #include <media/v4l2-fwnode.h>
+#include <media/v4l2-ml-sensor.h>
 
 #define OV2740_LINK_FREQ_360MHZ		360000000ULL
 #define OV2740_LINK_FREQ_180MHZ		180000000ULL
 #define OV2740_SCLK			72000000LL
 #define OV2740_MCLK			19200000
 #define OV2740_DATA_LANES		2
-#define OV2740_RGB_DEPTH		10
 
 #define OV2740_REG_CHIP_ID		CCI_REG24(0x300a)
 #define OV2740_CHIP_ID			0x2740ULL
@@ -44,13 +44,11 @@
 #define OV2740_REG_EXPOSURE		CCI_REG24(0x3500)
 #define OV2740_EXPOSURE_MIN		4
 #define OV2740_EXPOSURE_MAX_MARGIN	8
-#define OV2740_EXPOSURE_STEP		1
 
 /* Analog gain controls from sensor */
 #define OV2740_REG_ANALOG_GAIN		CCI_REG16(0x3508)
 #define OV2740_ANAL_GAIN_MIN		128
 #define OV2740_ANAL_GAIN_MAX		1983
-#define OV2740_ANAL_GAIN_STEP		1
 
 /* Digital gain controls from sensor */
 #define OV2740_REG_MWB_R_GAIN		CCI_REG16(0x500a)
@@ -58,8 +56,6 @@
 #define OV2740_REG_MWB_B_GAIN		CCI_REG16(0x500e)
 #define OV2740_DGTL_GAIN_MIN		1024
 #define OV2740_DGTL_GAIN_MAX		4095
-#define OV2740_DGTL_GAIN_STEP		1
-#define OV2740_DGTL_GAIN_DEFAULT	1024
 
 /* Test Pattern Control */
 #define OV2740_REG_TEST_PATTERN		CCI_REG8(0x5040)
@@ -93,43 +89,6 @@ struct nvm_data {
 	char *nvm_buffer;
 };
 
-enum {
-	OV2740_LINK_FREQ_360MHZ_INDEX,
-	OV2740_LINK_FREQ_180MHZ_INDEX,
-};
-
-/* Use v4l2_ml_sensor_reg_seq as name for later conversion to v4l2-ml-sensor */
-struct v4l2_ml_sensor_reg_seq {
-	const struct reg_sequence *regs;
-	const int len;
-};
-
-struct ov2740_mode {
-	/* Frame width in pixels */
-	u32 width;
-
-	/* Frame height in pixels */
-	u32 height;
-
-	/* Horizontal timining size */
-	u32 hts;
-
-	/* Default vertical timining size */
-	u32 vts_def;
-
-	/* Min vertical timining size */
-	u32 vts_min;
-
-	/* Max vertical timining size */
-	u32 vts_max;
-
-	/* Link frequency needed for this resolution */
-	u32 link_freq_index;
-
-	/* Sensor register settings for this resolution */
-	const struct v4l2_ml_sensor_reg_seq reg_list;
-};
-
 static const struct reg_sequence mipi_data_rate_720mbps[] = {
 	{0x0302, 0x4b},
 	{0x030d, 0x4b},
@@ -462,23 +421,30 @@ static const char * const ov2740_test_pattern_menu[] = {
 	"Bottom-Top Darker Color Bar",
 };
 
+enum {
+	OV2740_LINK_FREQ_360MHZ_INDEX,
+	OV2740_LINK_FREQ_180MHZ_INDEX,
+};
+
 static const s64 link_freq_menu_items[] = {
-	OV2740_LINK_FREQ_360MHZ,
-	OV2740_LINK_FREQ_180MHZ,
+	[OV2740_LINK_FREQ_360MHZ_INDEX] = OV2740_LINK_FREQ_360MHZ,
+	[OV2740_LINK_FREQ_180MHZ_INDEX] = OV2740_LINK_FREQ_180MHZ,
 };
 
-static const struct v4l2_ml_sensor_reg_seq link_freq_configs[] = {
-	[OV2740_LINK_FREQ_360MHZ_INDEX] = {
-		.regs = mipi_data_rate_720mbps,
-		.len = ARRAY_SIZE(mipi_data_rate_720mbps),
-	},
-	[OV2740_LINK_FREQ_180MHZ_INDEX] = {
-		.regs = mipi_data_rate_360mbps,
-		.len = ARRAY_SIZE(mipi_data_rate_360mbps),
-	},
+static const int link_freq_lanes_mask[] = {
+	[OV2740_LINK_FREQ_360MHZ_INDEX] = BIT(OV2740_DATA_LANES),
+	[OV2740_LINK_FREQ_180MHZ_INDEX] = BIT(OV2740_DATA_LANES),
 };
 
-static const struct ov2740_mode supported_modes_360mhz[] = {
+/* From mode_1932x1092_regs_xxxmhz registers */
+static const struct v4l2_rect ov2740_crop_bounds = {
+	.left = 4,
+	.top = 4,
+	.width = 1932,
+	.height = 1092
+};
+
+static const struct v4l2_ml_sensor_mode supported_modes[] = {
 	{
 		.width = 1932,
 		.height = 1092,
@@ -486,15 +452,18 @@ static const struct ov2740_mode supported_modes_360mhz[] = {
 		.vts_min = 1120,
 		.vts_def = 2186,
 		.vts_max = 32767,
-		.reg_list = {
+		.crop = ov2740_crop_bounds,
+		.lanes_mask = BIT(OV2740_DATA_LANES),
+		.link_freq_mask = BIT(OV2740_LINK_FREQ_360MHZ_INDEX),
+		.lane_link_freq_regs = {
+			.regs = mipi_data_rate_720mbps,
+			.len = ARRAY_SIZE(mipi_data_rate_720mbps),
+		},
+		.mode_regs = {
 			.regs = mode_1932x1092_regs_360mhz,
 			.len = ARRAY_SIZE(mode_1932x1092_regs_360mhz),
 		},
-		.link_freq_index = OV2740_LINK_FREQ_360MHZ_INDEX,
 	},
-};
-
-static const struct ov2740_mode supported_modes_180mhz[] = {
 	{
 		.width = 1932,
 		.height = 1092,
@@ -502,84 +471,42 @@ static const struct ov2740_mode supported_modes_180mhz[] = {
 		.vts_min = 1110,
 		.vts_def = 1110,
 		.vts_max = 2047,
-		.reg_list = {
+		.crop = ov2740_crop_bounds,
+		.lanes_mask = BIT(OV2740_DATA_LANES),
+		.link_freq_mask = BIT(OV2740_LINK_FREQ_180MHZ_INDEX),
+		.lane_link_freq_regs = {
+			.regs = mipi_data_rate_360mbps,
+			.len = ARRAY_SIZE(mipi_data_rate_360mbps),
+		},
+		.mode_regs = {
 			.regs = mode_1932x1092_regs_180mhz,
 			.len = ARRAY_SIZE(mode_1932x1092_regs_180mhz),
 		},
-		.link_freq_index = OV2740_LINK_FREQ_180MHZ_INDEX,
 	},
 };
 
 struct ov2740 {
-	struct device *dev;
-	struct regmap *regmap;
-
-	struct v4l2_subdev sd;
-	struct media_pad pad;
-	struct v4l2_ctrl_handler ctrl_handler;
-
-	/* V4L2 Controls */
-	struct v4l2_ctrl *link_freq;
-	struct v4l2_ctrl *pixel_rate;
-	struct v4l2_ctrl *vblank;
-	struct v4l2_ctrl *hblank;
-	struct v4l2_ctrl *exposure;
-
-	/* GPIOs, clocks, regulators */
-	struct gpio_desc *reset_gpio;
-	struct gpio_desc *powerdown_gpio;
-	struct clk *clk;
-	struct regulator_bulk_data supplies[ARRAY_SIZE(ov2740_supply_name)];
-
-	/* Current mode */
-	const struct ov2740_mode *cur_mode;
-
-	/* NVM data information */
+	struct v4l2_ml_sensor_data *mls;
 	struct nvm_data *nvm;
-
-	/* Supported modes */
-	const struct ov2740_mode *supported_modes;
-	int supported_modes_count;
-
-	/* True if the device has been identified */
-	bool identified;
 };
 
-static inline struct ov2740 *to_ov2740(struct v4l2_subdev *subdev)
-{
-	return container_of(subdev, struct ov2740, sd);
-}
-
-static u64 to_pixel_rate(u32 f_index)
-{
-	u64 pixel_rate = link_freq_menu_items[f_index] * 2 * OV2740_DATA_LANES;
-
-	do_div(pixel_rate, OV2740_RGB_DEPTH);
-
-	return pixel_rate;
-}
-
-static int ov2740_identify_module(struct ov2740 *ov2740)
+static int ov2740_detect(struct v4l2_ml_sensor_data *mls)
 {
+	struct device *dev = regmap_get_device(mls->regmap);
 	int ret;
 	u64 val;
 
-	if (ov2740->identified)
-		return 0;
-
-	ret = cci_read(ov2740->regmap, OV2740_REG_CHIP_ID, &val, NULL);
+	ret = cci_read(mls->regmap, OV2740_REG_CHIP_ID, &val, NULL);
 	if (ret)
 		return ret;
 
 	if (val != OV2740_CHIP_ID) {
-		dev_err(ov2740->dev, "chip id mismatch: %llx != %llx\n",
+		dev_err(dev, "chip id mismatch: %llx != %llx\n",
 			OV2740_CHIP_ID, val);
 		return -ENXIO;
 	}
 
-	dev_dbg(ov2740->dev, "chip id: 0x%llx\n", val);
-
-	ov2740->identified = true;
+	dev_dbg(dev, "chip id: 0x%llx\n", val);
 
 	return 0;
 }
@@ -611,29 +538,12 @@ static int ov2740_test_pattern(struct regmap *regmap, u32 pattern)
 	return cci_write(regmap, OV2740_REG_TEST_PATTERN, pattern, NULL);
 }
 
-static int ov2740_set_ctrl(struct v4l2_ctrl *ctrl)
+static int ov2740_set_ctrl(struct v4l2_ml_sensor_data *mls,
+			   struct v4l2_ctrl *ctrl)
 {
-	struct ov2740 *ov2740 = container_of(ctrl->handler,
-					     struct ov2740, ctrl_handler);
-	struct regmap *regmap = ov2740->regmap;
-	s64 exposure_max;
+	struct regmap *regmap = mls->regmap;
 	int ret = 0;
 
-	/* Propagate change of current control to all related controls */
-	if (ctrl->id == V4L2_CID_VBLANK) {
-		/* Update max exposure while meeting expected vblanking */
-		exposure_max = ov2740->cur_mode->height + ctrl->val -
-			       OV2740_EXPOSURE_MAX_MARGIN;
-		__v4l2_ctrl_modify_range(ov2740->exposure,
-					 ov2740->exposure->minimum,
-					 exposure_max, ov2740->exposure->step,
-					 exposure_max);
-	}
-
-	/* V4L2 controls values will be applied only when power is already up */
-	if (!pm_runtime_get_if_in_use(ov2740->dev))
-		return 0;
-
 	switch (ctrl->id) {
 	case V4L2_CID_ANALOGUE_GAIN:
 		cci_write(regmap, OV2740_REG_ANALOG_GAIN, ctrl->val, &ret);
@@ -650,7 +560,7 @@ static int ov2740_set_ctrl(struct v4l2_ctrl *ctrl)
 
 	case V4L2_CID_VBLANK:
 		cci_write(regmap, OV2740_REG_VTS,
-			  ov2740->cur_mode->height + ctrl->val, &ret);
+			  mls->cur_mode->height + ctrl->val, &ret);
 		break;
 
 	case V4L2_CID_TEST_PATTERN:
@@ -662,100 +572,9 @@ static int ov2740_set_ctrl(struct v4l2_ctrl *ctrl)
 		break;
 	}
 
-	pm_runtime_put(ov2740->dev);
-
 	return ret;
 }
 
-static const struct v4l2_ctrl_ops ov2740_ctrl_ops = {
-	.s_ctrl = ov2740_set_ctrl,
-};
-
-static int ov2740_init_controls(struct ov2740 *ov2740)
-{
-	struct v4l2_ctrl_handler *ctrl_hdlr;
-	s64 exposure_max, h_blank, pixel_rate;
-	u32 vblank_min, vblank_max, vblank_default;
-	struct v4l2_fwnode_device_properties props;
-	int ret;
-
-	ctrl_hdlr = &ov2740->ctrl_handler;
-	ret = v4l2_ctrl_handler_init(ctrl_hdlr, 10);
-	if (ret)
-		return ret;
-
-	ov2740->link_freq =
-		v4l2_ctrl_new_int_menu(ctrl_hdlr, &ov2740_ctrl_ops,
-				       V4L2_CID_LINK_FREQ,
-				       ARRAY_SIZE(link_freq_menu_items) - 1,
-				       ov2740->supported_modes->link_freq_index,
-				       link_freq_menu_items);
-	if (ov2740->link_freq)
-		ov2740->link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
-
-	pixel_rate = to_pixel_rate(ov2740->supported_modes->link_freq_index);
-	ov2740->pixel_rate = v4l2_ctrl_new_std(ctrl_hdlr, &ov2740_ctrl_ops,
-					       V4L2_CID_PIXEL_RATE, 0,
-					       pixel_rate, 1, pixel_rate);
-
-	vblank_min = ov2740->cur_mode->vts_min - ov2740->cur_mode->height;
-	vblank_max = ov2740->cur_mode->vts_max - ov2740->cur_mode->height;
-	vblank_default = ov2740->cur_mode->vts_def - ov2740->cur_mode->height;
-	ov2740->vblank = v4l2_ctrl_new_std(ctrl_hdlr, &ov2740_ctrl_ops,
-					   V4L2_CID_VBLANK, vblank_min,
-					   vblank_max, 1, vblank_default);
-
-	h_blank = ov2740->cur_mode->hts - ov2740->cur_mode->width;
-	ov2740->hblank = v4l2_ctrl_new_std(ctrl_hdlr, &ov2740_ctrl_ops,
-					   V4L2_CID_HBLANK, h_blank, h_blank, 1,
-					   h_blank);
-	if (ov2740->hblank)
-		ov2740->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
-
-	v4l2_ctrl_new_std(ctrl_hdlr, &ov2740_ctrl_ops, V4L2_CID_ANALOGUE_GAIN,
-			  OV2740_ANAL_GAIN_MIN, OV2740_ANAL_GAIN_MAX,
-			  OV2740_ANAL_GAIN_STEP, OV2740_ANAL_GAIN_MIN);
-	v4l2_ctrl_new_std(ctrl_hdlr, &ov2740_ctrl_ops, V4L2_CID_DIGITAL_GAIN,
-			  OV2740_DGTL_GAIN_MIN, OV2740_DGTL_GAIN_MAX,
-			  OV2740_DGTL_GAIN_STEP, OV2740_DGTL_GAIN_DEFAULT);
-	exposure_max = ov2740->cur_mode->vts_def - OV2740_EXPOSURE_MAX_MARGIN;
-	ov2740->exposure = v4l2_ctrl_new_std(ctrl_hdlr, &ov2740_ctrl_ops,
-					     V4L2_CID_EXPOSURE,
-					     OV2740_EXPOSURE_MIN, exposure_max,
-					     OV2740_EXPOSURE_STEP,
-					     exposure_max);
-	v4l2_ctrl_new_std_menu_items(ctrl_hdlr, &ov2740_ctrl_ops,
-				     V4L2_CID_TEST_PATTERN,
-				     ARRAY_SIZE(ov2740_test_pattern_menu) - 1,
-				     0, 0, ov2740_test_pattern_menu);
-
-	ret = v4l2_fwnode_device_parse(ov2740->dev, &props);
-	if (ret) {
-		v4l2_ctrl_handler_free(ctrl_hdlr);
-		return ret;
-	}
-
-	v4l2_ctrl_new_fwnode_properties(ctrl_hdlr, &ov2740_ctrl_ops, &props);
-
-	if (ctrl_hdlr->error) {
-		v4l2_ctrl_handler_free(ctrl_hdlr);
-		return ctrl_hdlr->error;
-	}
-
-	ov2740->sd.ctrl_handler = ctrl_hdlr;
-
-	return 0;
-}
-
-static void ov2740_update_pad_format(const struct ov2740_mode *mode,
-				     struct v4l2_mbus_framefmt *fmt)
-{
-	fmt->width = mode->width;
-	fmt->height = mode->height;
-	fmt->code = MEDIA_BUS_FMT_SGRBG10_1X10;
-	fmt->field = V4L2_FIELD_NONE;
-}
-
 static int ov2740_load_otp_data(struct nvm_data *nvm)
 {
 	struct device *dev = regmap_get_device(nvm->regmap);
@@ -812,17 +631,15 @@ static int ov2740_load_otp_data(struct nvm_data *nvm)
 	return ret;
 }
 
-static int ov2740_start_streaming(struct ov2740 *ov2740)
+static int ov2740_enable_streams(struct v4l2_ml_sensor_data *mls,
+				 struct v4l2_subdev_state *state)
 {
+	struct ov2740 *ov2740 = v4l2_ml_sensor_driver_data(mls);
+	struct regmap *regmap = mls->regmap;
+	struct device *dev = regmap_get_device(regmap);
 	const struct v4l2_ml_sensor_reg_seq *seq;
-	struct regmap *regmap = ov2740->regmap;
-	int link_freq_index;
 	int ret;
 
-	ret = ov2740_identify_module(ov2740);
-	if (ret)
-		return ret;
-
 	if (ov2740->nvm)
 		ov2740_load_otp_data(ov2740->nvm);
 
@@ -833,22 +650,21 @@ static int ov2740_start_streaming(struct ov2740 *ov2740)
 
 	usleep_range(10000, 15000);
 
-	link_freq_index = ov2740->cur_mode->link_freq_index;
-	seq = &link_freq_configs[link_freq_index];
+	seq = &mls->cur_mode->lane_link_freq_regs;
 	ret = regmap_multi_reg_write(regmap, seq->regs, seq->len);
 	if (ret) {
-		dev_err(ov2740->dev, "failed to set plls\n");
+		dev_err(dev, "failed to set plls\n");
 		return ret;
 	}
 
-	seq = &ov2740->cur_mode->reg_list;
+	seq = &mls->cur_mode->mode_regs;
 	ret = regmap_multi_reg_write(regmap, seq->regs, seq->len);
 	if (ret) {
-		dev_err(ov2740->dev, "failed to set mode\n");
+		dev_err(dev, "failed to set mode\n");
 		return ret;
 	}
 
-	ret = __v4l2_ctrl_handler_setup(ov2740->sd.ctrl_handler);
+	ret = __v4l2_ctrl_handler_setup(mls->sd.ctrl_handler);
 	if (ret)
 		return ret;
 
@@ -856,241 +672,63 @@ static int ov2740_start_streaming(struct ov2740 *ov2740)
 			 NULL);
 }
 
-static void ov2740_stop_streaming(struct ov2740 *ov2740)
+static void ov2740_disable_streams(struct v4l2_ml_sensor_data *mls,
+				   struct v4l2_subdev_state *state)
 {
-	cci_write(ov2740->regmap, OV2740_REG_MODE_SELECT, OV2740_MODE_STANDBY,
+	cci_write(mls->regmap, OV2740_REG_MODE_SELECT, OV2740_MODE_STANDBY,
 		  NULL);
 }
 
-static int ov2740_set_stream(struct v4l2_subdev *sd, int enable)
-{
-	struct ov2740 *ov2740 = to_ov2740(sd);
-	struct v4l2_subdev_state *sd_state;
-	int ret = 0;
+static const int ov2740_mbus_pixelcodes[] = { MEDIA_BUS_FMT_SGRBG10_1X10 };
 
-	sd_state = v4l2_subdev_lock_and_get_active_state(&ov2740->sd);
+static unsigned long ov2740_clk_rates[] = { OV2740_MCLK };
 
-	if (enable) {
-		ret = pm_runtime_resume_and_get(ov2740->dev);
-		if (ret < 0)
-			goto out_unlock;
-
-		ret = ov2740_start_streaming(ov2740);
-		if (ret) {
-			enable = 0;
-			ov2740_stop_streaming(ov2740);
-			pm_runtime_put(ov2740->dev);
-		}
-	} else {
-		ov2740_stop_streaming(ov2740);
-		pm_runtime_put(ov2740->dev);
-	}
-
-out_unlock:
-	v4l2_subdev_unlock_state(sd_state);
-
-	return ret;
-}
-
-static int ov2740_set_format(struct v4l2_subdev *sd,
-			     const struct v4l2_subdev_client_info *ci,
-			     struct v4l2_subdev_state *sd_state,
-			     struct v4l2_subdev_format *fmt)
-{
-	struct ov2740 *ov2740 = to_ov2740(sd);
-	const struct ov2740_mode *mode;
-	s32 vblank_def, h_blank;
-
-	mode = v4l2_find_nearest_size(ov2740->supported_modes,
-				      ov2740->supported_modes_count,
-				      width, height,
-				      fmt->format.width, fmt->format.height);
-
-	ov2740_update_pad_format(mode, &fmt->format);
-	*v4l2_subdev_state_get_format(sd_state, fmt->pad) = fmt->format;
-
-	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY)
-		return 0;
-
-	ov2740->cur_mode = mode;
-	__v4l2_ctrl_s_ctrl(ov2740->link_freq, mode->link_freq_index);
-	__v4l2_ctrl_s_ctrl_int64(ov2740->pixel_rate,
-				 to_pixel_rate(mode->link_freq_index));
-
-	/* Update limits and set FPS to default */
-	vblank_def = mode->vts_def - mode->height;
-	__v4l2_ctrl_modify_range(ov2740->vblank,
-				 mode->vts_min - mode->height,
-				 mode->vts_max - mode->height, 1, vblank_def);
-	__v4l2_ctrl_s_ctrl(ov2740->vblank, vblank_def);
-	h_blank = mode->hts - mode->width;
-	__v4l2_ctrl_modify_range(ov2740->hblank, h_blank, h_blank, 1, h_blank);
-
-	return 0;
-}
-
-static int ov2740_enum_mbus_code(struct v4l2_subdev *sd,
-				 struct v4l2_subdev_state *sd_state,
-				 struct v4l2_subdev_mbus_code_enum *code)
-{
-	if (code->index > 0)
-		return -EINVAL;
-
-	code->code = MEDIA_BUS_FMT_SGRBG10_1X10;
-
-	return 0;
-}
-
-static int ov2740_enum_frame_size(struct v4l2_subdev *sd,
-				  struct v4l2_subdev_state *sd_state,
-				  struct v4l2_subdev_frame_size_enum *fse)
-{
-	struct ov2740 *ov2740 = to_ov2740(sd);
-	const struct ov2740_mode *supported_modes = ov2740->supported_modes;
-
-	if (fse->index >= ov2740->supported_modes_count)
-		return -EINVAL;
-
-	if (fse->code != MEDIA_BUS_FMT_SGRBG10_1X10)
-		return -EINVAL;
-
-	fse->min_width = supported_modes[fse->index].width;
-	fse->max_width = fse->min_width;
-	fse->min_height = supported_modes[fse->index].height;
-	fse->max_height = fse->min_height;
-
-	return 0;
-}
-
-static int ov2740_init_state(struct v4l2_subdev *sd,
-			     struct v4l2_subdev_state *sd_state)
-{
-	struct ov2740 *ov2740 = to_ov2740(sd);
-
-	ov2740_update_pad_format(&ov2740->supported_modes[0],
-				 v4l2_subdev_state_get_format(sd_state, 0));
-	return 0;
-}
-
-static const struct v4l2_subdev_video_ops ov2740_video_ops = {
-	.s_stream = ov2740_set_stream,
+static const struct v4l2_ml_sensor_desc ov2740_desc = {
+	/* From data-sheet, bottom 20 lines are black */
+	.native_size = { .width = 1936, .height = 1112 },
+	.crop_bounds = ov2740_crop_bounds,
+	.supported_modes = supported_modes,
+	.supported_modes_count = ARRAY_SIZE(supported_modes),
+	.mbus_pixelcodes = ov2740_mbus_pixelcodes,
+	.mbus_pixelcodes_count = ARRAY_SIZE(ov2740_mbus_pixelcodes),
+	.link_freq_menu_items = link_freq_menu_items,
+	.link_freq_lanes_mask = link_freq_lanes_mask,
+	.link_freq_count = ARRAY_SIZE(link_freq_menu_items),
+	.supply_names = ov2740_supply_name,
+	.supply_names_count = ARRAY_SIZE(ov2740_supply_name),
+	.valid_clk_rates = ov2740_clk_rates,
+	.valid_clk_rates_count = ARRAY_SIZE(ov2740_clk_rates),
+	.pre_poweron_delay_us = 5000,
+	.poweron_delay_us = 20000,
+	.clk_id = "clk",
+	.cci_lanes_mask = BIT(OV2740_DATA_LANES),
+	.cci_address_bits = 16,
+	.again_min = OV2740_ANAL_GAIN_MIN,
+	.again_max = OV2740_ANAL_GAIN_MAX,
+	.dgain_min = OV2740_DGTL_GAIN_MIN,
+	.dgain_max = OV2740_DGTL_GAIN_MAX,
+	.exposure_min = OV2740_EXPOSURE_MIN,
+	.exposure_margin = OV2740_EXPOSURE_MAX_MARGIN,
+	.test_pattern_menu_items = ov2740_test_pattern_menu,
+	.test_pattern_menu_count = ARRAY_SIZE(ov2740_test_pattern_menu),
+	.detect = ov2740_detect,
+	.enable_streams = ov2740_enable_streams,
+	.disable_streams = ov2740_disable_streams,
+	.set_ctrl = ov2740_set_ctrl,
 };
 
-static const struct v4l2_subdev_pad_ops ov2740_pad_ops = {
-	.get_fmt = v4l2_subdev_get_fmt,
-	.set_fmt = ov2740_set_format,
-	.enum_mbus_code = ov2740_enum_mbus_code,
-	.enum_frame_size = ov2740_enum_frame_size,
-};
-
-static const struct v4l2_subdev_ops ov2740_subdev_ops = {
-	.video = &ov2740_video_ops,
-	.pad = &ov2740_pad_ops,
-};
-
-static const struct v4l2_subdev_internal_ops ov2740_internal_ops = {
-	.init_state = ov2740_init_state,
-};
-
-static const struct media_entity_operations ov2740_subdev_entity_ops = {
-	.link_validate = v4l2_subdev_link_validate,
-};
-
-static int ov2740_check_hwcfg(struct ov2740 *ov2740)
-{
-	struct device *dev = ov2740->dev;
-	struct fwnode_handle *ep;
-	struct fwnode_handle *fwnode = dev_fwnode(dev);
-	struct v4l2_fwnode_endpoint bus_cfg = {
-		.bus_type = V4L2_MBUS_CSI2_DPHY
-	};
-	int ret;
-	unsigned int i, j;
-
-	/*
-	 * Sometimes the fwnode graph is initialized by the bridge driver,
-	 * wait for this.
-	 */
-	ep = fwnode_graph_get_next_endpoint(fwnode, NULL);
-	if (!ep)
-		return dev_err_probe(dev, -EPROBE_DEFER,
-				     "waiting for fwnode graph endpoint\n");
-
-	ret = v4l2_fwnode_endpoint_alloc_parse(ep, &bus_cfg);
-	fwnode_handle_put(ep);
-	if (ret)
-		return dev_err_probe(dev, ret, "parsing endpoint failed\n");
-
-	if (bus_cfg.bus.mipi_csi2.num_data_lanes != OV2740_DATA_LANES) {
-		ret = dev_err_probe(dev, -EINVAL,
-				    "number of CSI2 data lanes %d is not supported\n",
-				    bus_cfg.bus.mipi_csi2.num_data_lanes);
-		goto check_hwcfg_error;
-	}
-
-	if (!bus_cfg.nr_of_link_frequencies) {
-		ret = dev_err_probe(dev, -EINVAL, "no link frequencies defined\n");
-		goto check_hwcfg_error;
-	}
-
-	for (i = 0; i < ARRAY_SIZE(link_freq_menu_items); i++) {
-		for (j = 0; j < bus_cfg.nr_of_link_frequencies; j++) {
-			if (link_freq_menu_items[i] ==
-				bus_cfg.link_frequencies[j])
-				break;
-		}
-
-		if (j == bus_cfg.nr_of_link_frequencies)
-			continue;
-
-		switch (i) {
-		case OV2740_LINK_FREQ_360MHZ_INDEX:
-			ov2740->supported_modes = supported_modes_360mhz;
-			ov2740->supported_modes_count =
-				ARRAY_SIZE(supported_modes_360mhz);
-			break;
-		case OV2740_LINK_FREQ_180MHZ_INDEX:
-			ov2740->supported_modes = supported_modes_180mhz;
-			ov2740->supported_modes_count =
-				ARRAY_SIZE(supported_modes_180mhz);
-			break;
-		}
-
-		break; /* Prefer modes from first available link-freq */
-	}
-
-	if (!ov2740->supported_modes)
-		ret = dev_err_probe(dev, -EINVAL,
-				    "no supported link frequencies\n");
-
-check_hwcfg_error:
-	v4l2_fwnode_endpoint_free(&bus_cfg);
-
-	return ret;
-}
-
-static void ov2740_remove(struct i2c_client *client)
-{
-	struct v4l2_subdev *sd = i2c_get_clientdata(client);
-
-	v4l2_async_unregister_subdev(sd);
-	media_entity_cleanup(&sd->entity);
-	v4l2_subdev_cleanup(sd);
-	v4l2_ctrl_handler_free(sd->ctrl_handler);
-	pm_runtime_disable(&client->dev);
-}
-
 static int ov2740_nvmem_read(void *priv, unsigned int off, void *val,
 			     size_t count)
 {
 	struct nvm_data *nvm = priv;
 	struct device *dev = regmap_get_device(nvm->regmap);
-	struct ov2740 *ov2740 = to_ov2740(dev_get_drvdata(dev));
+	struct v4l2_ml_sensor_data *mls =
+		v4l2_ml_sensor_from_sd(dev_get_drvdata(dev));
 	struct v4l2_subdev_state *sd_state;
 	int ret = 0;
 
 	/* Serialise sensor access */
-	sd_state = v4l2_subdev_lock_and_get_active_state(&ov2740->sd);
+	sd_state = v4l2_subdev_lock_and_get_active_state(&mls->sd);
 
 	if (nvm->nvm_buffer) {
 		memcpy(val, nvm->nvm_buffer + off, count);
@@ -1114,8 +752,9 @@ static int ov2740_nvmem_read(void *priv, unsigned int off, void *val,
 
 static int ov2740_register_nvmem(struct ov2740 *ov2740)
 {
+	struct regmap *regmap = ov2740->mls->regmap;
+	struct device *dev = regmap_get_device(regmap);
 	struct nvm_data *nvm;
-	struct device *dev = ov2740->dev;
 	struct nvmem_config nvmem_config = {
 		.name = dev_name(dev),
 		.dev = dev,
@@ -1134,7 +773,7 @@ static int ov2740_register_nvmem(struct ov2740 *ov2740)
 	if (!nvm)
 		return -ENOMEM;
 
-	nvm->regmap = ov2740->regmap;
+	nvm->regmap = regmap;
 	nvmem_config.priv = nvm;
 
 	nvm->nvmem = devm_nvmem_register(dev, &nvmem_config);
@@ -1145,184 +784,24 @@ static int ov2740_register_nvmem(struct ov2740 *ov2740)
 	return 0;
 }
 
-static int ov2740_suspend(struct device *dev)
-{
-	struct v4l2_subdev *sd = dev_get_drvdata(dev);
-	struct ov2740 *ov2740 = to_ov2740(sd);
-
-	gpiod_set_value_cansleep(ov2740->reset_gpio, 1);
-	gpiod_set_value_cansleep(ov2740->powerdown_gpio, 1);
-	clk_disable_unprepare(ov2740->clk);
-	regulator_bulk_disable(ARRAY_SIZE(ov2740_supply_name),
-			       ov2740->supplies);
-	return 0;
-}
-
-static int ov2740_resume(struct device *dev)
-{
-	struct v4l2_subdev *sd = dev_get_drvdata(dev);
-	struct ov2740 *ov2740 = to_ov2740(sd);
-	int ret;
-
-	ret = regulator_bulk_enable(ARRAY_SIZE(ov2740_supply_name),
-				    ov2740->supplies);
-	if (ret)
-		return ret;
-
-	ret = clk_prepare_enable(ov2740->clk);
-	if (ret) {
-		regulator_bulk_disable(ARRAY_SIZE(ov2740_supply_name),
-				       ov2740->supplies);
-		return ret;
-	}
-
-	gpiod_set_value_cansleep(ov2740->powerdown_gpio, 0);
-	gpiod_set_value_cansleep(ov2740->reset_gpio, 0);
-	msleep(20);
-
-	return 0;
-}
-
 static int ov2740_probe(struct i2c_client *client)
 {
-	struct device *dev = &client->dev;
+	struct v4l2_ml_sensor_data *mls;
 	struct ov2740 *ov2740;
-	unsigned long freq;
-	bool full_power;
-	unsigned int i;
-	int ret;
 
-	ov2740 = devm_kzalloc_obj(&client->dev, *ov2740);
-	if (!ov2740)
-		return -ENOMEM;
+	mls = v4l2_ml_sensor_probe_i2c(client, &ov2740_desc, sizeof(*ov2740));
+	if (IS_ERR(mls))
+		return PTR_ERR(mls);
 
-	ov2740->dev = &client->dev;
+	ov2740 = v4l2_ml_sensor_driver_data(mls);
+	ov2740->mls = mls;
 
-	v4l2_i2c_subdev_init(&ov2740->sd, client, &ov2740_subdev_ops);
-	ov2740->sd.internal_ops = &ov2740_internal_ops;
-
-	ret = ov2740_check_hwcfg(ov2740);
-	if (ret)
-		return ret;
-
-	ov2740->regmap = devm_cci_regmap_init_i2c(client, 16);
-	if (IS_ERR(ov2740->regmap))
-		return PTR_ERR(ov2740->regmap);
-
-	ov2740->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
-	if (IS_ERR(ov2740->reset_gpio)) {
-		return dev_err_probe(dev, PTR_ERR(ov2740->reset_gpio),
-				     "failed to get reset GPIO\n");
-	}
-
-	ov2740->powerdown_gpio = devm_gpiod_get_optional(dev, "powerdown", GPIOD_OUT_HIGH);
-	if (IS_ERR(ov2740->powerdown_gpio)) {
-		return dev_err_probe(dev, PTR_ERR(ov2740->powerdown_gpio),
-				     "failed to get powerdown GPIO\n");
-	}
-
-	if (ov2740->reset_gpio || ov2740->powerdown_gpio) {
-		/*
-		 * Ensure reset/powerdown is asserted for at least 20 ms before
-		 * ov2740_resume() deasserts it.
-		 */
-		msleep(20);
-	}
-
-	ov2740->clk = devm_v4l2_sensor_clk_get(dev, "clk");
-	if (IS_ERR(ov2740->clk))
-		return dev_err_probe(dev, PTR_ERR(ov2740->clk),
-				     "failed to get clock\n");
-
-	freq = clk_get_rate(ov2740->clk);
-	if (freq != OV2740_MCLK)
-		return dev_err_probe(dev, -EINVAL,
-				     "external clock %lu is not supported\n",
-				     freq);
-
-	for (i = 0; i < ARRAY_SIZE(ov2740_supply_name); i++)
-		ov2740->supplies[i].supply = ov2740_supply_name[i];
-
-	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(ov2740_supply_name),
-				      ov2740->supplies);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to get regulators\n");
-
-	full_power = acpi_dev_state_d0(ov2740->dev);
-	if (full_power) {
-		/* ACPI does not always clear the reset GPIO / enable the clock */
-		ret = ov2740_resume(dev);
-		if (ret)
-			return dev_err_probe(dev, ret, "failed to power on sensor\n");
-
-		ret = ov2740_identify_module(ov2740);
-		if (ret) {
-			dev_err_probe(dev, ret, "failed to find sensor\n");
-			goto probe_error_power_off;
-		}
-	}
-
-	ov2740->cur_mode = &ov2740->supported_modes[0];
-	ret = ov2740_init_controls(ov2740);
-	if (ret) {
-		dev_err_probe(dev, ret, "failed to init controls\n");
-		goto probe_error_v4l2_ctrl_handler_free;
-	}
-
-	ov2740->sd.state_lock = ov2740->ctrl_handler.lock;
-	ov2740->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
-	ov2740->sd.entity.ops = &ov2740_subdev_entity_ops;
-	ov2740->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
-	ov2740->pad.flags = MEDIA_PAD_FL_SOURCE;
-	ret = media_entity_pads_init(&ov2740->sd.entity, 1, &ov2740->pad);
-	if (ret) {
-		dev_err_probe(dev, ret, "failed to init entity pads\n");
-		goto probe_error_v4l2_ctrl_handler_free;
-	}
-
-	ret = v4l2_subdev_init_finalize(&ov2740->sd);
-	if (ret)
-		goto probe_error_media_entity_cleanup;
-
-	/* Set the device's state to active if it's in D0 state. */
-	if (full_power)
-		pm_runtime_set_active(ov2740->dev);
-	pm_runtime_enable(ov2740->dev);
-	pm_runtime_idle(ov2740->dev);
-
-	ret = v4l2_async_register_subdev_sensor(&ov2740->sd);
-	if (ret < 0) {
-		dev_err_probe(dev, ret, "failed to register V4L2 subdev\n");
-		goto probe_error_v4l2_subdev_cleanup;
-	}
-
-	ret = ov2740_register_nvmem(ov2740);
-	if (ret)
-		dev_warn(ov2740->dev, "register nvmem failed, ret %d\n", ret);
+	if (ov2740_register_nvmem(ov2740))
+		dev_warn(&client->dev, "registering nvmem failed\n");
 
 	return 0;
-
-probe_error_v4l2_subdev_cleanup:
-	pm_runtime_disable(ov2740->dev);
-	pm_runtime_set_suspended(ov2740->dev);
-	v4l2_subdev_cleanup(&ov2740->sd);
-
-probe_error_media_entity_cleanup:
-	media_entity_cleanup(&ov2740->sd.entity);
-
-probe_error_v4l2_ctrl_handler_free:
-	v4l2_ctrl_handler_free(ov2740->sd.ctrl_handler);
-
-probe_error_power_off:
-	if (full_power)
-		ov2740_suspend(dev);
-
-	return ret;
 }
 
-static DEFINE_RUNTIME_DEV_PM_OPS(ov2740_pm_ops, ov2740_suspend, ov2740_resume,
-				 NULL);
-
 static const struct acpi_device_id ov2740_acpi_ids[] = {
 	{ .id = "INT3474" },
 	{ }
@@ -1334,10 +813,10 @@ static struct i2c_driver ov2740_i2c_driver = {
 	.driver = {
 		.name = "ov2740",
 		.acpi_match_table = ov2740_acpi_ids,
-		.pm = pm_sleep_ptr(&ov2740_pm_ops),
+		.pm = pm_ptr(&v4l2_ml_sensor_pm_ops),
 	},
 	.probe = ov2740_probe,
-	.remove = ov2740_remove,
+	.remove = v4l2_ml_sensor_remove_i2c,
 	.flags = I2C_DRV_ACPI_WAIVE_D0_PROBE,
 };
 
-- 
2.56.1

