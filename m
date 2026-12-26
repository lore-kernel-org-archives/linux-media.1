Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285310;
	b=ZYQ6gCwDrvSd1zSVAPHiS5fODptaTz5zf/KYCFOno0GpL9Il/y+q3KLWiMxPJ4EnNhOf
	 Kf4S41BgFdJ7oszSF/tzKdAIONmFJ/XuQ4flu9NdBbXV2EikUNdnnVBHk145haY6UlANn
	 FDKv+wAhIdcUggEPGWxMfnyMMvyYhOyQIdAWCf5Z3P8HnQpC3wB6NHtHY5UAgNLNueAlw
	 wlhCQewkbFhNe7fqXvSADYlIxXFj++3juCOPbvHif0CcyWD9AWIQ4xghXK/rnhJOzkaRG
	 jFj6FChk6liI/RtSWUJLSfq30LHxvpujIrvsgw1u6KcpREnQTHl9czTAJS5rQY5i05Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=z5SCmcXbCD3UwD+KnXQ5L1KouejncyhN9JmBN0auIIk=;
	b=feOl4TLqslFhpIbiBK/NnEnppH1QpK1ILM1YHPVX5XO8ndT6KxsSs0GU3/6ZBMyMwNw2
	 fdgGSVtEhbsZrg9QDEdJa+XXqosICCpDCLSZzqEECk7I/1f82RbG7r1oX8dUhJ2egZK/P
	 rGI4D2S0cy827jCdVNgz4diSEdF//gK1ANXxMDE5mdc884eaytNYLeSegVaVf6FDAc8ke
	 MmFd3BIV7dPvoq1ZKz14tf/yIwNG1bKGMAa2rd0ttC/1Zfj5cnxv3KGHXnKY1XhYslfAZ
	 ChmsXGHtzzDBYwty7H/atEw1UFKqfpKBgkdtHU+oeL4pVnf3H0qNLmF1gduBx1q+PdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPDoZTY2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RL1xG8PB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D586606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D586606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPDoZTY2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RL1xG8PB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7am3d265348
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=z5SCmcXbCD3
	UwD+KnXQ5L1KouejncyhN9JmBN0auIIk=; b=lPDoZTY2x5feRydVJY7a1Ug9t0x
	HpenNLLDEjZQ9a/sT5JSeIPQvyP3rYPf3YqMNI4R9HkmLxyZJzYy6S7JB31wEvUl
	7rS/+my1N7Kyqwm2OmlIFQPYPFB3uhahOEUxzeSkwEicdrYLB7fcqfMb81DnBGX2
	WByF5fxnncQV7m8T8uegyMVAG0QDwgCZNxuJZieWWZJOF9P6bodTwh+KPWxNzJmn
	fROXAA4z5JWhhoUK+b4aD+Haz+hlFD1G6lytWOGmVIgsxfmDti7Vn4drqUTf5Ld6
	b3y6VukJHIUMzyQqXTN5xXqbVRkf7Hpr5yMFIN/H7knGJPP3QpGeeiyqNLA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7gk5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b562a8eso407364485a.3
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 03:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798285307; x=1798890107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z5SCmcXbCD3UwD+KnXQ5L1KouejncyhN9JmBN0auIIk=;
        b=RL1xG8PB0NWAwTuMMiBwYdiVs8/1ra5N/r8d8LM5iYCycNaQWOyGVXaNi72t5kPWRe
         jhdE/FcojZM2ubzlMSgmlUNAjKuUFfGLnsmGXc5wLwOZcw4/4hz0lUdsXEbZYNTc9Sda
         BzwGKY/5oZX0Fj6SSYRwy4vxvLU/O3epbyEWlklGyEY7l70oQFe3wbSg9ksnNoh12PlU
         fsXP2TFZvWh8mj15pCYV3KvFAlM31zj4rrgtvPUFxtichVIVz8QY4LOrKBHN3Wp/aIDi
         7CoEEiCFx2Xm7VAkrn3TY1JwkHmgIdGOQxdeXTiYBlcyePIIb2ER05ZaQjDjcwz9ToN+
         J+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285307; x=1798890107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5SCmcXbCD3UwD+KnXQ5L1KouejncyhN9JmBN0auIIk=;
        b=ePLlSp61tfO2mvj4VI503okUl266yi0F3j8EWefTtYYQwvdFmEUYEBn3oWnZ8g/eJI
         iDzGS67HqrtfB0SMDOalFIYPbqPfXWCN53oFfsZ+GVTbFqdlquuYRxA3Fiunty0NPVXx
         8FOcEfjiTAPMAxxlZUPZAWUQrloYpY7GXWFzbAip39Qo4lkd7UL3s0WvnqgDXTY842AH
         ec//uZ0H/JYhuJhfZUY+cIidCCX+A6NtkGhlUfJgL01svXHVUiXR+4SowQILw6F6L1ER
         cajqba0VUet9R9dMcKKfXHgcCMWRkLxZOL4L+8njZ/Xl/74dQqvvpsMhjsfH0mZYeAEW
         RK1Q==
X-Forwarded-Encrypted: i=1; AL+hErFehY0hE1q4CziHDubGQ6SlEGAOR2yey9BxiLpOyiu/maRJkOrQoO415h8VTF0fysjOBodU2y+0wVLQlw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHji+HDqv/qFp1ghqsKRLlIb7aHx+CIacAGdqNCmFn6S8DgEof4
	kdoAHX9FAZc7jbUtv+q0NpC9iLwPFVb0I7dMVFeCERYLUV222Q8k8bS1NfXvVucV8XyuWPdH7os
	BJ9sSQXfMa3lzTnFPDjuN1HafZfQuXCjOYDkuDUOP1Ze4dVoO1EQ95E3w1VFUpGb8SQ==
X-Gm-Gg: AZFdTZditH6wG7LHd2XuVlP51IfOZptyAJLI6J6Ah3tGWU1bwS+CFPyHIZq5WI5JxhS
	knWfcPTaRgpypavaXWNtzH0rGo5HSmSqPhN+WOja5N2lH4frQolGrDlIYz86YVJhYNpncvINoVJ
	Uemj3suO2gOXyoKYPX5+6J5a89g3fKM/hVTalUsknih4wdtHlt2dzFhpp8BF7AzeS0/GZ/4eL9Y
	QK1CwfvhQpwKfyUhooyc4WpZUvIKG4GgC0rHZGcmdqNjOCgvArl838cZIRQbOJcVlJKvODpx5BQ
	9IpOo0j5MO6SUrCrI9cAdPOBOEZM7A3NqO8N53USa1svQghlVbrcTgOe5OIcHZKhvtX2TFVlH6q
	oDjrjKK6mNeDowVwVLuVMAg7Wd4LXvzClv9Mi0kXk94OqgghhcCWKOZ2ZuLhsQWaS7ntJF197+5
	dlLmUU0aXXVXjHu2O/LoBU0aihuMm+fM3RlW376i1BNZE15BY9TTMNwtrIFBspzg0LaZ17mNK5O
	75G71lWRUq3EYsqVYCBUgSqKw==
X-Received: by 2002:a05:620a:44d5:b0:947:7857:bb7c with SMTP id af79cd13be357-9562c5d1a3bmr2517077885a.33.1798285306906;
        Sat, 26 Dec 2026 03:41:46 -0800 (PST)
X-Received: by 2002:a05:620a:44d5:b0:947:7857:bb7c with SMTP id af79cd13be357-9562c5d1a3bmr2517075085a.33.1798285306262;
        Sat, 26 Dec 2026 03:41:46 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm602717366b.21.2026.12.26.03.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:41:44 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 1/5] v4l2: Add v4l2 mode-list sensor helper
Date: Sat, 26 Dec 2026 12:41:36 +0100
Message-ID: <20261226114140.45586-2-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: KnNqKuobWLyPR3aMMpDQ7zP0HY2HY5Ts
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfX2giurFtXrLjh
 2EBURF+rD3NWr12zTTvnNnUSBEBFTdfPuSyMdejH5IgCH4o8QKOl6jOUVvDw1Gz/VvVbUEhiiYw
 iYD2gFEsAE2ZMm+ABh6cFNkX9sAUR2qnTpBSu1f4BLr+O51frTAZYZhSfwwY/cxPn8nF9yG5Ig5
 RWDAy0aGdtxbKNfx7buayaTg6FFcv890G1lwwaJl07D98XQRIiDny66+ZztcbYM4pxvCre07xSN
 0KHtMcpKAm7jubrt3nSuD87sWq7/6eluqZu7gQdhJpJJRlwhenDPAF9YZidmM6wOuOsqcIL+pHd
 TTl4t5gOP98EOaNWvaxCq+z4mbVBSsrZOejX+ATPfRydKM4j7Vvr8JteVfEeHKROorXBdHSs8E+
 4knyZ9V84lmvng77Y7Oq7gAZTcPtDw+gT2+Tspnvs0bJjALS4F0DWnE/oiF0jdYBOzt+mNH+Ztc
 fXrjVb6GaO6wKZ6IGEQ==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b2fa7fb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=QX4gbG5DAAAA:8
 a=cs5TyMFp2bIYnXe0wdcA:9 a=NFOGd7dJGGMPyQGDc5-O:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-ORIG-GUID: KnNqKuobWLyPR3aMMpDQ7zP0HY2HY5Ts
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfX1qq9VC6NUJkF
 4TVMam4G4WsfiGUATmOa3q9YflkGyawZV4K11WRsLkYjU/RpQFaOD06LsEAu55TcfYNAImkJM2Q
 PQJ+FZZRsy6LmmUK1uRvDdeAkcPkuNA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260046

Ideally sensor drivers should support arbitrary output resolutions through
optional binning + setting a crop window. But in pratice most vendor
written sensor drivers use an approach with a fixed mode list.

More and more of these mode-setting drivers are being upstreamed and there
is a lot of boilerplate being copy pasted and often this is gotten (subtly)
wrong or deprecated functionality is used.

This implements a framework / a set of helpers factoring out common
functionality for mode-setting based camera sensor drivers.

Advantages of this are:
* Avoid duplication of the same hard-to-get-right boilerplate over and over
* Sensor drivers based on/moved to this always use the newest v4l2-core
  functionality, like:
  * Use sd_state + active-sd-state locking instead of DIY locking
  * Use [en|dis]able_streams ops instead of the deprecated s_stream op
  * Proper runtime-pm, with 1 second autosuspend to avoid needless
    power-cycles on quick stream stop + start
* If new core functionality is introduced, using the new functions only
  needs to be done once and then all drivers using this will use it
* Much easier review of new drivers, due to lack of all the boilerplate

This also adds generic code for getting power resources (clks, regulators
and GPIOs) and generic power up/down helpers, as almost all sensors use the
same power-sequencing. Generally the only differences between drivers are:

* Some drivers enable clocks after enabling regulators. Clocks can be
shared so they might already running before the regulators get enabled and
most sensor datasheet mention that the sensor supports a free running (aka
always on) clock. The generic power up helper always enables clocks first
this should work fine for all sensors.

* The delays before and after deasserting reset and/or powerdown vary,
these can be configured though v4l2_ml_sensor_desc setting.

* For sensors which have both a powerdown and a reset pin most drivers
either deassert both a the same time or first dassert powerdown. A few
drivers deassert reset first. The deasert reset first behavior can be
selected with the V4L2_ML_SENSOR_FL_SET_POWERDOWN_AFTER_RESET flag.

For special cases where the generic power-up / -down helpers do not work,
a sensor driver can specify its own runtime_resume and runtime_suspend
callbacks. These are also used for power-up/-down during probe()/remove()
allowing drivers to fully override power-up/-down behavior.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
Note there is one false-positive check-patch warning on this patch:
WARNING: EXPORT_SYMBOL(foo); should immediately follow its function/variable
FILE: drivers/media/v4l2-core/v4l2-ml-sensor.c:579:
EXPORT_SYMBOL_GPL(v4l2_ml_sensor_pm_ops);
---
 MAINTAINERS                              |   6 +
 drivers/media/v4l2-core/Kconfig          |   5 +
 drivers/media/v4l2-core/Makefile         |   1 +
 drivers/media/v4l2-core/v4l2-ml-sensor.c | 739 +++++++++++++++++++++++
 include/media/v4l2-ml-sensor.h           | 196 ++++++
 5 files changed, 947 insertions(+)
 create mode 100644 drivers/media/v4l2-core/v4l2-ml-sensor.c
 create mode 100644 include/media/v4l2-ml-sensor.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 63eb6b796c62..cdc5c0573d9c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29770,6 +29770,12 @@ F:	drivers/media/v4l2-core/v4l2-isp.c
 F:	include/media/v4l2-isp.h
 F:	include/uapi/linux/media/v4l2-isp.h
 
+V4L2 MODE-LIST BASED CAMERA SENSOR DRIVER FRAMEWORK
+M:	Hans de Goede <hansg@kernel.org>
+L:	linux-media@vger.kernel.org
+F:	drivers/media/v4l2-core/v4l2-ml-sensor.c
+F:	include/media/v4l2-ml-sensor.h
+
 VERISILICON IOMMU DRIVER
 M:	Benjamin Gaignard <benjamin.gaignard@collabora.com>
 L:	iommu@lists.linux.dev
diff --git a/drivers/media/v4l2-core/Kconfig b/drivers/media/v4l2-core/Kconfig
index d50ccac9733c..88143e061988 100644
--- a/drivers/media/v4l2-core/Kconfig
+++ b/drivers/media/v4l2-core/Kconfig
@@ -83,6 +83,11 @@ config V4L2_CCI_I2C
 	select REGMAP_I2C
 	select V4L2_CCI
 
+config V4L2_ML_SENSOR
+	tristate
+	depends on I2C
+	select V4L2_CCI_I2C
+
 config V4L2_ISP
 	tristate
 	depends on VIDEOBUF2_CORE
diff --git a/drivers/media/v4l2-core/Makefile b/drivers/media/v4l2-core/Makefile
index 329f0eadce99..7dbe5478ff0d 100644
--- a/drivers/media/v4l2-core/Makefile
+++ b/drivers/media/v4l2-core/Makefile
@@ -32,6 +32,7 @@ obj-$(CONFIG_V4L2_H264) += v4l2-h264.o
 obj-$(CONFIG_V4L2_ISP) += v4l2-isp.o
 obj-$(CONFIG_V4L2_JPEG_HELPER) += v4l2-jpeg.o
 obj-$(CONFIG_V4L2_MEM2MEM_DEV) += v4l2-mem2mem.o
+obj-$(CONFIG_V4L2_ML_SENSOR) += v4l2-ml-sensor.o
 obj-$(CONFIG_V4L2_VP9) += v4l2-vp9.o
 
 obj-$(CONFIG_VIDEO_TUNER) += tuner.o
diff --git a/drivers/media/v4l2-core/v4l2-ml-sensor.c b/drivers/media/v4l2-core/v4l2-ml-sensor.c
new file mode 100644
index 000000000000..94c1da813df6
--- /dev/null
+++ b/drivers/media/v4l2-core/v4l2-ml-sensor.c
@@ -0,0 +1,739 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * v4l2 mode-list based sensor drivers helper
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/acpi.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/regulator/consumer.h>
+#include <linux/bitmap.h>
+#include <linux/dev_printk.h>
+#include <linux/device.h>
+#include <linux/fwnode.h>
+#include <linux/i2c.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <media/v4l2-cci.h>
+#include <media/v4l2-common.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-device.h>
+#include <media/v4l2-fwnode.h>
+#include <media/v4l2-ml-sensor.h>
+#include <media/v4l2-subdev.h>
+
+static bool filter_mode_by_mipi_cfg(const void *array, size_t index,
+				    const void *context)
+{
+	const struct v4l2_ml_sensor_mode *mode = array;
+	const struct v4l2_ml_sensor_data *mls = context;
+
+	return (mode->lanes_mask & BIT(mls->lanes)) &&
+	       (mode->link_freq_mask & BIT(mls->link_freq_index));
+}
+
+static const struct v4l2_ml_sensor_mode *
+v4l2_ml_sensor_first_supported_mode(struct v4l2_ml_sensor_data *mls)
+{
+	for (int i = 0; i < mls->desc->supported_modes_count; i++)
+		if (filter_mode_by_mipi_cfg(&mls->desc->supported_modes[i], i,
+					    mls))
+			return &mls->desc->supported_modes[i];
+
+	return NULL;
+}
+
+/* Return a supported v4l2_mbus_pixelcode, prefering "req" code */
+static u32 v4l2_ml_sensor_get_code(struct v4l2_ml_sensor_data *mls, u32 req)
+{
+	const struct v4l2_ml_sensor_desc *desc = mls->desc;
+	int i;
+
+	for (i = 0; i < desc->mbus_pixelcodes_count; i++) {
+		if (desc->mbus_pixelcodes[i] == req)
+			return desc->mbus_pixelcodes[i];
+	}
+
+	return desc->mbus_pixelcodes[0];
+}
+
+static u64 v4l2_ml_sensor_pixel_rate(struct v4l2_ml_sensor_data *mls)
+{
+	u64 pixel_rate = mls->desc->link_freq_menu_items[mls->link_freq_index] *
+			 2 * mls->lanes;
+
+	do_div(pixel_rate, mls->cur_mode->bpp);
+
+	return pixel_rate;
+}
+
+static int v4l2_ml_sensor_set_fmt(struct v4l2_subdev *sd,
+				  const struct v4l2_subdev_client_info *ci,
+				  struct v4l2_subdev_state *sd_state,
+				  struct v4l2_subdev_format *fmt)
+{
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+	const struct v4l2_ml_sensor_desc *desc = mls->desc;
+	const struct v4l2_ml_sensor_mode *mode;
+	struct v4l2_mbus_framefmt *format;
+	s32 vblank_def, h_blank;
+	u64 pixel_rate;
+
+	format = v4l2_subdev_state_get_format(sd_state, fmt->pad);
+	format->code = v4l2_ml_sensor_get_code(mls, fmt->format.code);
+
+	mode = v4l2_find_nearest_size_conditional(desc->supported_modes,
+						  desc->supported_modes_count,
+						  width, height,
+						  format->width, format->height,
+						  filter_mode_by_mipi_cfg, mls);
+	format->width = mode->width;
+	format->height = mode->height;
+
+	fmt->format = *format;
+
+	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY)
+		return 0;
+
+	mls->cur_mode = mode;
+
+	/* Update pixel-rate in case the bpp of format->code has changed */
+	pixel_rate = v4l2_ml_sensor_pixel_rate(mls);
+	__v4l2_ctrl_modify_range(mls->pixel_rate, 0, pixel_rate, 1, pixel_rate);
+	__v4l2_ctrl_s_ctrl_int64(mls->pixel_rate, pixel_rate);
+
+	/* Update limits and set FPS to default */
+	vblank_def = mode->vts_def - mode->height;
+	__v4l2_ctrl_modify_range(mls->vblank,
+				 mode->vts_min - mode->height,
+				 mode->vts_max - mode->height, 1, vblank_def);
+	__v4l2_ctrl_s_ctrl(mls->vblank, vblank_def);
+	h_blank = mode->hts - mode->width;
+	__v4l2_ctrl_modify_range(mls->hblank, h_blank, h_blank, 1, h_blank);
+
+	return 0;
+}
+
+static int
+v4l2_ml_sensor_enum_mbus_code(struct v4l2_subdev *sd,
+			      struct v4l2_subdev_state *sd_state,
+			      struct v4l2_subdev_mbus_code_enum *code)
+{
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+
+	if (code->index >= mls->desc->mbus_pixelcodes_count)
+		return -EINVAL;
+
+	code->code = mls->desc->mbus_pixelcodes[code->index];
+
+	return 0;
+}
+
+static int
+v4l2_ml_sensor_enum_frame_size(struct v4l2_subdev *sd,
+			       struct v4l2_subdev_state *sd_state,
+			       struct v4l2_subdev_frame_size_enum *fse)
+{
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+	const struct v4l2_ml_sensor_mode *supported_modes =
+		mls->desc->supported_modes;
+	int index = 0;
+	u32 code;
+
+	code = v4l2_ml_sensor_get_code(mls, fse->code);
+	if (fse->code != code)
+		return -EINVAL;
+
+	for (int i = 0; i < mls->desc->supported_modes_count; i++) {
+		if (!filter_mode_by_mipi_cfg(&supported_modes[i], i, mls))
+			continue;
+
+		if (fse->index != index++)
+			continue;
+
+		fse->min_width = supported_modes[fse->index].width;
+		fse->max_width = fse->min_width;
+		fse->min_height = supported_modes[fse->index].height;
+		fse->max_height = fse->min_height;
+
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
+static int v4l2_ml_sensor_enable_streams(struct v4l2_subdev *sd,
+					 struct v4l2_subdev_state *sd_state,
+					 u32 pad, u64 streams_mask)
+{
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+	int ret;
+
+	if (!(streams_mask & BIT_ULL(0)))
+		return 0;
+
+	ret = pm_runtime_resume_and_get(sd->dev);
+	if (ret)
+		return ret;
+
+	if (!mls->detected && mls->desc->detect) {
+		ret = mls->desc->detect(mls);
+		if (ret)
+			goto err_pm_runtime_put;
+
+		mls->detected = true;
+	}
+
+	ret = mls->desc->enable_streams(mls, sd_state);
+	if (ret)
+		goto err_pm_runtime_put;
+
+	return 0;
+
+err_pm_runtime_put:
+	pm_runtime_put(sd->dev);
+	return ret;
+}
+
+static int v4l2_ml_sensor_disable_streams(struct v4l2_subdev *sd,
+					  struct v4l2_subdev_state *sd_state,
+					  u32 pad, u64 streams_mask)
+{
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+
+	if (!(streams_mask & BIT_ULL(0)))
+		return 0;
+
+	mls->desc->disable_streams(mls, sd_state);
+	pm_runtime_put_autosuspend(sd->dev);
+
+	return 0;
+}
+
+static const struct v4l2_subdev_video_ops v4l2_ml_sensor_video_ops = {
+	.s_stream = v4l2_subdev_s_stream_helper,
+};
+
+static const struct v4l2_subdev_pad_ops v4l2_ml_sensor_pad_ops = {
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = v4l2_ml_sensor_set_fmt,
+	.enum_mbus_code = v4l2_ml_sensor_enum_mbus_code,
+	.enum_frame_size = v4l2_ml_sensor_enum_frame_size,
+	.enable_streams = v4l2_ml_sensor_enable_streams,
+	.disable_streams = v4l2_ml_sensor_disable_streams,
+};
+
+static const struct v4l2_subdev_ops v4l2_ml_sensor_subdev_ops = {
+	.video = &v4l2_ml_sensor_video_ops,
+	.pad = &v4l2_ml_sensor_pad_ops,
+};
+
+static const struct media_entity_operations v4l2_ml_sensor_subdev_entity_ops = {
+	.link_validate = v4l2_subdev_link_validate,
+};
+
+static int v4l2_ml_sensor_set_ctrl(struct v4l2_ctrl *ctrl)
+{
+	struct v4l2_ml_sensor_data *mls =
+		container_of(ctrl->handler, struct v4l2_ml_sensor_data,
+			     ctrl_handler);
+	struct device *dev = regmap_get_device(mls->regmap);
+	s64 exposure_max;
+	int ret = 0;
+
+	/* Propagate change of current control to all related controls */
+	if (ctrl->id == V4L2_CID_VBLANK) {
+		/* Update max exposure while meeting expected vblanking */
+		exposure_max = mls->cur_mode->height + ctrl->val -
+			       mls->desc->exposure_margin;
+		__v4l2_ctrl_modify_range(mls->exposure,
+					 mls->exposure->minimum,
+					 exposure_max, mls->exposure->step,
+					 exposure_max);
+	}
+
+	/* V4L2 controls values will be applied only when power is already up */
+	if (!pm_runtime_get_if_active(dev))
+		return 0;
+
+	ret = mls->desc->set_ctrl(mls, ctrl);
+
+	/* Regular put(), control accesses should not keep the device awake */
+	pm_runtime_put(dev);
+
+	return ret;
+}
+
+static const struct v4l2_ctrl_ops v4l2_ml_sensor_ctrl_ops = {
+	.s_ctrl = v4l2_ml_sensor_set_ctrl,
+};
+
+static int v4l2_ml_sensor_init_controls(struct v4l2_ml_sensor_data *mls)
+{
+	struct device *dev = regmap_get_device(mls->regmap);
+	const struct v4l2_ml_sensor_desc *desc = mls->desc;
+	struct v4l2_fwnode_device_properties props;
+	u32 vblank_min, vblank_max, vblank_default;
+	s64 exposure_max, h_blank, pixel_rate;
+	struct v4l2_ctrl_handler *ctrl_hdlr;
+	int ret;
+
+	ctrl_hdlr = &mls->ctrl_handler;
+	/*
+	 * link-freq + pixel-rate + [v|h]blank + 2x gain + exposure +
+	 * test-pattern + 2x flip + 2 controls from fwnode-props.
+	 */
+	ret = v4l2_ctrl_handler_init(ctrl_hdlr, 12);
+	if (ret)
+		return ret;
+
+	mls->link_freq = v4l2_ctrl_new_int_menu(ctrl_hdlr, NULL,
+						V4L2_CID_LINK_FREQ,
+						desc->link_freq_count - 1,
+						mls->link_freq_index,
+						desc->link_freq_menu_items);
+	if (mls->link_freq)
+		mls->link_freq->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
+	pixel_rate = v4l2_ml_sensor_pixel_rate(mls);
+	mls->pixel_rate = v4l2_ctrl_new_std(ctrl_hdlr, NULL,
+					    V4L2_CID_PIXEL_RATE, 0, pixel_rate,
+					    1, pixel_rate);
+	/* PIXEL_RATE is read only by default */
+
+	vblank_min = mls->cur_mode->vts_min - mls->cur_mode->height;
+	vblank_max = mls->cur_mode->vts_max - mls->cur_mode->height;
+	vblank_default = mls->cur_mode->vts_def - mls->cur_mode->height;
+	mls->vblank = v4l2_ctrl_new_std(ctrl_hdlr, &v4l2_ml_sensor_ctrl_ops,
+					V4L2_CID_VBLANK, vblank_min,
+					vblank_max, 1, vblank_default);
+
+	h_blank = mls->cur_mode->hts - mls->cur_mode->width;
+	mls->hblank = v4l2_ctrl_new_std(ctrl_hdlr, NULL, V4L2_CID_HBLANK,
+					h_blank, h_blank, 1, h_blank);
+	if (mls->hblank)
+		mls->hblank->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
+	v4l2_ctrl_new_std(ctrl_hdlr, &v4l2_ml_sensor_ctrl_ops,
+			  V4L2_CID_ANALOGUE_GAIN,
+			  desc->again_min, desc->again_max,
+			  1, desc->again_min);
+
+	if (desc->dgain_max)
+		v4l2_ctrl_new_std(ctrl_hdlr, &v4l2_ml_sensor_ctrl_ops,
+				  V4L2_CID_DIGITAL_GAIN,
+				  desc->dgain_min, desc->dgain_max,
+				  1, desc->dgain_min);
+
+	exposure_max = mls->cur_mode->vts_def - desc->exposure_margin;
+	mls->exposure = v4l2_ctrl_new_std(ctrl_hdlr, &v4l2_ml_sensor_ctrl_ops,
+					  V4L2_CID_EXPOSURE,
+					  desc->exposure_min, exposure_max,
+					  1, exposure_max);
+
+	if (desc->test_pattern_menu_items)
+		v4l2_ctrl_new_std_menu_items(ctrl_hdlr,
+					     &v4l2_ml_sensor_ctrl_ops,
+					     V4L2_CID_TEST_PATTERN,
+					     desc->test_pattern_menu_count - 1,
+					     0, 0,
+					     desc->test_pattern_menu_items);
+
+	ret = v4l2_fwnode_device_parse(dev, &props);
+	if (ret) {
+		v4l2_ctrl_handler_free(ctrl_hdlr);
+		return ret;
+	}
+
+	v4l2_ctrl_new_fwnode_properties(ctrl_hdlr, NULL, &props);
+
+	if (ctrl_hdlr->error) {
+		v4l2_ctrl_handler_free(ctrl_hdlr);
+		return ctrl_hdlr->error;
+	}
+
+	return 0;
+}
+
+static int v4l2_ml_sensor_init_state(struct v4l2_subdev *sd,
+				     struct v4l2_subdev_state *sd_state)
+{
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+	const struct v4l2_ml_sensor_mode *mode;
+	struct v4l2_mbus_framefmt *format;
+
+	/* mode != NULL has already been validated by check_desc() */
+	mode = v4l2_ml_sensor_first_supported_mode(mls);
+	format = v4l2_subdev_state_get_format(sd_state, 0);
+
+	format->width = mode->width;
+	format->height = mode->height;
+	format->code = mls->desc->mbus_pixelcodes[0];
+	format->field = V4L2_FIELD_NONE;
+	format->colorspace = V4L2_COLORSPACE_SRGB;
+
+	return 0;
+}
+
+static const struct v4l2_subdev_internal_ops v4l2_ml_sensor_internal_ops = {
+	.init_state = v4l2_ml_sensor_init_state,
+};
+
+static int v4l2_ml_sensor_check_hwcfg(struct v4l2_ml_sensor_data *mls)
+{
+	struct device *dev = regmap_get_device(mls->regmap);
+	struct fwnode_handle *ep, *fwnode = dev_fwnode(dev);
+	struct v4l2_fwnode_endpoint bus_cfg = {
+		.bus_type = V4L2_MBUS_CSI2_DPHY
+	};
+	unsigned long link_freq_bitmap;
+	int i, lanes, ret;
+
+	/*
+	 * Sometimes the fwnode graph is initialized by the bridge driver,
+	 * wait for this.
+	 */
+	ep = fwnode_graph_get_next_endpoint(fwnode, NULL);
+	if (!ep)
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "waiting for fwnode graph endpoint\n");
+
+	ret = v4l2_fwnode_endpoint_alloc_parse(ep, &bus_cfg);
+	fwnode_handle_put(ep);
+	if (ret)
+		return dev_err_probe(dev, ret, "parsing endpoint\n");
+
+	lanes = bus_cfg.bus.mipi_csi2.num_data_lanes;
+	if (!(mls->desc->cci_lanes_mask & BIT(lanes))) {
+		ret = dev_err_probe(dev, -EINVAL,
+				    "CSI2 lane-count %d is not supported\n",
+				    lanes);
+		goto check_hwcfg_error;
+	}
+
+	mls->lanes = lanes;
+
+	ret = v4l2_link_freq_to_bitmap(dev, bus_cfg.link_frequencies,
+				       bus_cfg.nr_of_link_frequencies,
+				       mls->desc->link_freq_menu_items,
+				       mls->desc->link_freq_count,
+				       &link_freq_bitmap);
+	if (ret)
+		goto check_hwcfg_error;
+
+	/* Pick first link-freq which supports the CSI lane-count */
+	mls->link_freq_index = -1;
+	for_each_set_bit(i, &link_freq_bitmap, mls->desc->link_freq_count) {
+		if (mls->desc->link_freq_lanes_mask[i] & BIT(lanes)) {
+			mls->link_freq_index = i;
+			break;
+		}
+	}
+
+	if (mls->link_freq_index == -1) {
+		ret = dev_err_probe(dev, -EINVAL,
+				    "no supported link-freq lane-count combo found\n");
+		goto check_hwcfg_error;
+	}
+
+check_hwcfg_error:
+	v4l2_fwnode_endpoint_free(&bus_cfg);
+
+	return ret;
+}
+
+static int v4l2_ml_sensor_check_desc(struct v4l2_ml_sensor_data *mls)
+{
+	struct device *dev = regmap_get_device(mls->regmap);
+	const struct v4l2_ml_sensor_desc *desc = mls->desc;
+
+	if (!desc->enable_streams || !desc->disable_streams || !desc->set_ctrl)
+		return dev_err_probe(dev, -EINVAL,
+				     "mandatory callbacks are missing\n");
+
+	if (!dev->driver->pm || !dev->driver->pm->runtime_resume ||
+	    !dev->driver->pm->runtime_suspend)
+		return dev_err_probe(dev, -EINVAL,
+				     "mandatory pm callbacks are missing\n");
+
+	if (desc->supply_names_count > V4L2_ML_SENSOR_MAX_SUPPLIES)
+		return dev_err_probe(dev, -EINVAL,
+				     "maximum supply names exceeded %d > %d\n",
+				     desc->supply_names_count,
+				     V4L2_ML_SENSOR_MAX_SUPPLIES);
+
+	if (!v4l2_ml_sensor_first_supported_mode(mls))
+		return dev_err_probe(dev, -EINVAL,
+				     "missing mode for current CSI lanes/link-freq combo\n");
+
+	return 0;
+}
+
+static int v4l2_ml_sensor_get_pm_resources(struct v4l2_ml_sensor_data *mls)
+{
+	struct device *dev = regmap_get_device(mls->regmap);
+	const struct v4l2_ml_sensor_desc *desc = mls->desc;
+	unsigned long rate;
+	int i;
+
+	if (desc->flags & V4L2_ML_SENSOR_FL_LEGACY_CLK)
+		mls->clk = devm_v4l2_sensor_clk_get_legacy(dev, desc->clk_id,
+							   false,
+							   desc->def_clk_rate);
+	else if (desc->flags & V4L2_ML_SENSOR_FL_FIXED_LEGACY_CLK)
+		mls->clk = devm_v4l2_sensor_clk_get_legacy(dev, desc->clk_id,
+							   true,
+							   desc->def_clk_rate);
+	else
+		mls->clk = devm_v4l2_sensor_clk_get(dev, desc->clk_id);
+
+	if (IS_ERR(mls->clk))
+		return dev_err_probe(dev, PTR_ERR(mls->clk), "getting clock\n");
+
+	rate = clk_get_rate(mls->clk);
+	for (i = 0; i < desc->valid_clk_rates_count; i++) {
+		if (desc->valid_clk_rates[i] == rate)
+			break;
+	}
+	if (i == desc->valid_clk_rates_count)
+		return dev_err_probe(dev, -EINVAL,
+				     "external clock %lu is not supported\n",
+				     rate);
+
+	mls->reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(mls->reset))
+		return dev_err_probe(dev, PTR_ERR(mls->reset),
+				     "getting reset GPIO\n");
+
+	mls->powerdown = devm_gpiod_get_optional(dev, "powerdown",
+						 GPIOD_OUT_HIGH);
+	if (IS_ERR(mls->powerdown))
+		return dev_err_probe(dev, PTR_ERR(mls->powerdown),
+				     "getting powerdown GPIO\n");
+
+	for (i = 0; i < desc->supply_names_count; i++)
+		mls->supplies[i].supply = desc->supply_names[i];
+
+	return devm_regulator_bulk_get(dev, desc->supply_names_count,
+				       mls->supplies);
+}
+
+static int v4l2_ml_sensor_power_up(struct device *dev)
+{
+	struct v4l2_subdev *sd = dev_get_drvdata(dev);
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+	const struct v4l2_ml_sensor_desc *desc = mls->desc;
+	int ret;
+
+	ret = clk_prepare_enable(mls->clk);
+	if (ret < 0) {
+		dev_err(dev, "error enabling clock: %d\n", ret);
+		return ret;
+	}
+
+	ret = regulator_bulk_enable(desc->supply_names_count, mls->supplies);
+	if (ret < 0) {
+		dev_err(dev, "failed to enable regulators: %d", ret);
+		clk_disable_unprepare(mls->clk);
+		return ret;
+	}
+
+	fsleep(desc->pre_poweron_delay_us);
+
+	if (!(desc->flags & V4L2_ML_SENSOR_FL_SET_POWERDOWN_AFTER_RESET)) {
+		gpiod_set_value_cansleep(mls->powerdown, 0);
+		fsleep(desc->powerdown_reset_delay_us);
+	}
+
+	gpiod_set_value_cansleep(mls->reset, 0);
+
+	if (desc->flags & V4L2_ML_SENSOR_FL_SET_POWERDOWN_AFTER_RESET) {
+		fsleep(desc->powerdown_reset_delay_us);
+		gpiod_set_value_cansleep(mls->powerdown, 0);
+	}
+
+	fsleep(desc->poweron_delay_us);
+
+	return 0;
+}
+
+static int v4l2_ml_sensor_power_down(struct device *dev)
+{
+	struct v4l2_subdev *sd = dev_get_drvdata(dev);
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+
+	gpiod_set_value_cansleep(mls->reset, 1);
+	gpiod_set_value_cansleep(mls->powerdown, 1);
+	regulator_bulk_disable(mls->desc->supply_names_count, mls->supplies);
+	clk_disable_unprepare(mls->clk);
+
+	return 0;
+}
+
+#if IS_ENABLED(CONFIG_PM)
+DEFINE_RUNTIME_DEV_PM_OPS(v4l2_ml_sensor_pm_ops,
+			  v4l2_ml_sensor_power_down,
+			  v4l2_ml_sensor_power_up,
+			  NULL);
+EXPORT_SYMBOL_GPL(v4l2_ml_sensor_pm_ops);
+#endif
+
+static struct v4l2_ml_sensor_data
+*v4l2_ml_sensor_probe(struct v4l2_ml_sensor_data *mls)
+{
+	struct device *dev = regmap_get_device(mls->regmap);
+	bool full_power;
+	int ret;
+
+	ret = v4l2_ml_sensor_check_hwcfg(mls);
+	if (ret)
+		return ERR_PTR(ret);
+
+	ret = v4l2_ml_sensor_check_desc(mls);
+	if (ret)
+		return ERR_PTR(ret);
+
+	ret = v4l2_ml_sensor_get_pm_resources(mls);
+	if (ret)
+		return ERR_PTR(ret);
+
+	/* acpi_dev_state_d0() always returns true for non ACPI devices */
+	full_power = acpi_dev_state_d0(dev);
+	if (full_power) {
+		/*
+		 * Use dev->driver->pm->runtime_resume to allow sensor drivers
+		 * to override the default v4l2_ml_sensor_power_up() behavior.
+		 */
+		ret = dev->driver->pm->runtime_resume(dev);
+		if (ret) {
+			dev_err_probe(dev, ret, "powering up sensor\n");
+			return ERR_PTR(ret);
+		}
+
+		if (mls->desc->detect) {
+			ret = mls->desc->detect(mls);
+			if (ret)
+				goto probe_error_power_off;
+
+			mls->detected = true;
+		}
+
+		/* Set the device's state to active if it's in D0 state. */
+		pm_runtime_set_active(dev);
+	}
+
+	pm_runtime_enable(dev);
+
+	mls->cur_mode = v4l2_ml_sensor_first_supported_mode(mls);
+
+	ret = v4l2_ml_sensor_init_controls(mls);
+	if (ret) {
+		dev_err_probe(dev, ret, "initializing controls\n");
+		goto probe_error_pm_runtime_disable;
+	}
+
+	mls->sd.ctrl_handler = &mls->ctrl_handler;
+	mls->sd.state_lock = mls->ctrl_handler.lock;
+	mls->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
+	mls->sd.entity.ops = &v4l2_ml_sensor_subdev_entity_ops;
+	mls->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
+	mls->sd.internal_ops = &v4l2_ml_sensor_internal_ops;
+	mls->pad.flags = MEDIA_PAD_FL_SOURCE;
+
+	ret = media_entity_pads_init(&mls->sd.entity, 1, &mls->pad);
+	if (ret) {
+		dev_err_probe(dev, ret, "initializing entity pads\n");
+		goto probe_error_v4l2_ctrl_handler_free;
+	}
+
+	ret = v4l2_subdev_init_finalize(&mls->sd);
+	if (ret)
+		goto probe_error_media_entity_cleanup;
+
+	ret = v4l2_async_register_subdev_sensor(&mls->sd);
+	if (ret) {
+		dev_err_probe(dev, ret, "registering V4L2 subdev\n");
+		goto probe_error_v4l2_subdev_cleanup;
+	}
+
+	pm_runtime_set_autosuspend_delay(dev, 1000);
+	pm_runtime_use_autosuspend(dev);
+	pm_request_autosuspend(dev);
+
+	return mls;
+
+probe_error_v4l2_subdev_cleanup:
+	v4l2_subdev_cleanup(&mls->sd);
+
+probe_error_media_entity_cleanup:
+	media_entity_cleanup(&mls->sd.entity);
+
+probe_error_v4l2_ctrl_handler_free:
+	v4l2_ctrl_handler_free(&mls->ctrl_handler);
+
+probe_error_pm_runtime_disable:
+	pm_runtime_disable(dev);
+
+probe_error_power_off:
+	if (full_power) {
+		/* See runtime_resume call comment above */
+		dev->driver->pm->runtime_suspend(dev);
+		pm_runtime_set_suspended(dev);
+	}
+
+	return ERR_PTR(ret);
+}
+
+static void v4l2_ml_sensor_remove(struct device *dev)
+{
+	struct v4l2_subdev *sd = dev_get_drvdata(dev);
+
+	v4l2_async_unregister_subdev(sd);
+	v4l2_subdev_cleanup(sd);
+	media_entity_cleanup(&sd->entity);
+	v4l2_ctrl_handler_free(sd->ctrl_handler);
+	pm_runtime_disable(dev);
+	if (!pm_runtime_status_suspended(dev)) {
+		/* See runtime_resume call comment in probe() */
+		dev->driver->pm->runtime_suspend(dev);
+		pm_runtime_set_suspended(dev);
+	}
+}
+
+struct v4l2_ml_sensor_data *
+v4l2_ml_sensor_probe_i2c(struct i2c_client *client,
+			 const struct v4l2_ml_sensor_desc *desc,
+			 size_t driver_data_size)
+{
+	struct device *dev = &client->dev;
+	struct v4l2_ml_sensor_data *mls;
+
+	mls = devm_kzalloc(dev, sizeof(*mls) + driver_data_size, GFP_KERNEL);
+	if (!mls)
+		return ERR_PTR(-ENOMEM);
+
+	mls->desc = desc;
+
+	mls->regmap = devm_cci_regmap_init_i2c(client, desc->cci_address_bits);
+	if (IS_ERR(mls->regmap))
+		return ERR_CAST(mls->regmap);
+
+	v4l2_i2c_subdev_init(&mls->sd, client, &v4l2_ml_sensor_subdev_ops);
+
+	return v4l2_ml_sensor_probe(mls);
+}
+EXPORT_SYMBOL_GPL(v4l2_ml_sensor_probe_i2c);
+
+void v4l2_ml_sensor_remove_i2c(struct i2c_client *client)
+{
+	v4l2_ml_sensor_remove(&client->dev);
+}
+EXPORT_SYMBOL_GPL(v4l2_ml_sensor_remove_i2c);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Hans de Goede <hansg@kernel.org>");
+MODULE_DESCRIPTION("V4L2 mode-list based sensor drivers helper");
diff --git a/include/media/v4l2-ml-sensor.h b/include/media/v4l2-ml-sensor.h
new file mode 100644
index 000000000000..13ddd69ddc24
--- /dev/null
+++ b/include/media/v4l2-ml-sensor.h
@@ -0,0 +1,196 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * v4l2 mode-list based sensor drivers helper
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef V4L2ML_SENSOR_H_
+#define V4L2ML_SENSOR_H_
+
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/types.h>
+#include <media/v4l2-ctrls.h>
+#include <media/v4l2-subdev.h>
+
+struct clk;
+struct dev_pm_ops;
+struct gpio_desc;
+struct i2c_client;
+struct v4l2_ml_sensor_data;
+
+struct v4l2_ml_sensor_reg_seq {
+	const struct reg_sequence *regs;
+	const int len;
+};
+
+/* This entire structure should always be declared const */
+struct v4l2_ml_sensor_mode {
+	/* Lane count and link frequency register-sequence */
+	struct v4l2_ml_sensor_reg_seq lane_link_freq_regs;
+
+	/* Mode / resolution register-sequence */
+	struct v4l2_ml_sensor_reg_seq mode_regs;
+
+	/* Frame width in pixels */
+	u32 width;
+
+	/* Frame height in pixels */
+	u32 height;
+
+	/* Horizontal timining size */
+	u32 hts;
+
+	/* Default vertical timing size */
+	u32 vts_def;
+
+	/* Min vertical timining size */
+	u32 vts_min;
+
+	/* Max vertical timining size */
+	u32 vts_max;
+
+	/* CSI lane counts supported for this mode (bitmaks) */
+	int lanes_mask;
+
+	/* CSI link frequencies supported for this mode (bitmask) */
+	int link_freq_mask;
+
+	/* CSI link bpp / depth for this mode */
+	int bpp;
+};
+
+#define V4L2_ML_SENSOR_MAX_SUPPLIES				3
+
+/* Use devm_v4l2_sensor_clk_get_legacy() instead of regular get() */
+#define V4L2_ML_SENSOR_FL_LEGACY_CLK				BIT(0)
+/* Use devm_v4l2_sensor_clk_get_legacy() with a fixed clk-rate */
+#define V4L2_ML_SENSOR_FL_FIXED_LEGACY_CLK			BIT(1)
+/* During power-up set powerdown GPIO to 0 after the reset GPIO */
+#define V4L2_ML_SENSOR_FL_SET_POWERDOWN_AFTER_RESET		BIT(2)
+
+/* This entire structure should always be declared const */
+struct v4l2_ml_sensor_desc {
+	/* Supported modes */
+	const struct v4l2_ml_sensor_mode *supported_modes;
+	/* Supported mbus pixelcodes (from enum v4l2_mbus_pixelcode) */
+	const int *mbus_pixelcodes;
+	/* Supported link-freq frequencies in Hz */
+	const s64 *link_freq_menu_items;
+	/* Array with a supported lane-count mask for each link-freq */
+	const int *link_freq_lanes_mask;
+	/* Test pattern control menu items; or NULL if not supported */
+	const char * const *test_pattern_menu_items;
+	/* Supply (regulator) names */
+	const char * const *supply_names;
+	/* Valid clock rates */
+	const unsigned long *valid_clk_rates;
+	/* Clock consumer ID or NULL */
+	const char *clk_id;
+	/* Default (or fixed) clock rate */
+	unsigned long def_clk_rate;
+	/* From V4L2_ML_SENSOR_FL_* defines above */
+	unsigned long flags;
+	/* Supported modes count */
+	int supported_modes_count;
+	/* Supported mbus pixelcodes count */
+	int mbus_pixelcodes_count;
+	/* Supported link-freq and link-freq lane-count masks count */
+	int link_freq_count;
+	/* Test pattern control menu item count */
+	int test_pattern_menu_count;
+	/* Supply (regulator) names count */
+	int supply_names_count;
+	/* Valid clock rates count */
+	int valid_clk_rates_count;
+	/*
+	 * Power-up sequence delay between enabling regulators and de-asserting
+	 * powerdown/reset. Also useful to guarantee a minimum powerdown/reset
+	 * assert time between power cycles.
+	 */
+	int pre_poweron_delay_us;
+	/* Power-up sequence delay between deasserting powerdown and reset */
+	int powerdown_reset_delay_us;
+	/* Final power-up sequence delay before the sensor is ready for use */
+	int poweron_delay_us;
+	/* Supported CCI data lanes configs (bitmask) */
+	int cci_lanes_mask;
+	/* CCI register-address width to use (8 or 16) */
+	int cci_address_bits;
+	/* Analogue gain min value */
+	int again_min;
+	/* Analogue gain max value */
+	int again_max;
+	/* Digital gain min value */
+	int dgain_min;
+	/* Digital gain max value; or 0 if not supported */
+	int dgain_max;
+	/* Exposure min value */
+	int exposure_min;
+	/* Exposure margin; exposure-max is vts - exposure_margin */
+	int exposure_margin;
+	/* Detect callback (optional), called with device runtime-resumed */
+	int (*detect)(struct v4l2_ml_sensor_data *mls);
+	/* Enable streaming callback, called with device runtime-resumed */
+	int (*enable_streams)(struct v4l2_ml_sensor_data *mls,
+			      struct v4l2_subdev_state *state);
+	/* Disable streaming callback */
+	void (*disable_streams)(struct v4l2_ml_sensor_data *mls,
+				struct v4l2_subdev_state *state);
+	/*
+	 * Set control callback. The v4l2-ml-sensor helper takes care of
+	 * updating the exposure range when the vblank control (vts) is
+	 * changed and also takes care of runtime-pm, including skipping
+	 * the set_ctrl() callback when the sensor is off.
+	 */
+	int (*set_ctrl)(struct v4l2_ml_sensor_data *mls,
+			struct v4l2_ctrl *ctrl);
+};
+
+struct v4l2_ml_sensor_data {
+	const struct v4l2_ml_sensor_desc *desc;
+	struct regmap *regmap;
+	struct v4l2_subdev sd;
+	struct media_pad pad;
+	/* Current mode */
+	const struct v4l2_ml_sensor_mode *cur_mode;
+	/* V4L2 Controls */
+	struct v4l2_ctrl_handler ctrl_handler;
+	struct v4l2_ctrl *link_freq;
+	struct v4l2_ctrl *pixel_rate;
+	struct v4l2_ctrl *vblank;
+	struct v4l2_ctrl *hblank;
+	struct v4l2_ctrl *exposure;
+	/* CCI link info */
+	int lanes;
+	int link_freq_index;
+	/* Power resources (clocks, GPIOs, regulators) */
+	struct clk *clk;
+	struct gpio_desc *reset;
+	struct gpio_desc *powerdown;
+	struct regulator_bulk_data supplies[V4L2_ML_SENSOR_MAX_SUPPLIES];
+	/* Detect callback has been called? */
+	bool detected;
+};
+
+extern const struct dev_pm_ops v4l2_ml_sensor_pm_ops;
+
+static inline struct v4l2_ml_sensor_data *
+v4l2_ml_sensor_from_sd(struct v4l2_subdev *subdev)
+{
+	return container_of(subdev, struct v4l2_ml_sensor_data, sd);
+}
+
+static inline void *v4l2_ml_sensor_driver_data(struct v4l2_ml_sensor_data *mls)
+{
+	return (void *)mls + sizeof(*mls);
+}
+
+struct v4l2_ml_sensor_data *
+v4l2_ml_sensor_probe_i2c(struct i2c_client *client,
+			 const struct v4l2_ml_sensor_desc *desc,
+			 size_t driver_data_size);
+void v4l2_ml_sensor_remove_i2c(struct i2c_client *client);
+
+#endif /* V4L2ML_SENSOR_H_ */

base-commit: 36a892d0dc65d9e8720dba821643dd267079a54e
-- 
2.56.1

