Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316825;
	b=D7DpBFN8yPWqev2ApG8pALcAtyPdw1z+D+PTsy3/ElDZpXhgzRLtIx2Nrjf6RTFlBhYS
	 d8VTomRxoHW72k/uo48pTENVrknLYNA9VZFRwfLftwR0/5SyqOZmZ9EB8qOIF33mH+cZp
	 oMBc6MOLjsV31jwFTe8/YG12FtSroi66FGEkgKJ2+un+97UY/cnjsIPYg/hMIcijSH9A7
	 H88I5YE1UTvsv46e8C9KE41Ge6+1KVx5CjnAmfxT81aWEWIL5lRUWLIqPP2RzEB0UGzwQ
	 um5CeZeqRdAB9HiVC7uY8SD2zTXH643Gz428l3MW+ZCBABwRF1nxooDrdqRfycBJvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AYsYcO/NDpCODR3Te+FDxhWnTiCWffkG5gQLJaY7X1A=;
	b=d+PjtB+ODQzihA9k5fAs0gozjtn3CNfdxv4jWpRKjqxWuC1EEhvLDCy96bu8tZLHwohV
	 eUklo2UXhWHQLk+HqiCZwKcxTjIH8zAymQFyHsYC9hLGb0N3xkz93dpiap3zpgyPCnV0+
	 589kDUmm/708Sa3MZG4Xpyt8y2MProFq0/9KCB3c+yackjMFU7DIo3X7A9IA3kgpe5U6s
	 v9HXBmuWIqzvbHp6ESu7wEVq/hx0DAPEktzqasVdu40bC0EG8ZNwznAo0PFF2FxWZGY4l
	 dXpJog+ft6FE6RtryqZNjNu6BI/zvM9fpBgcTRbOsWP5hn855EbaVz8EQdbIi0069yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b0GANy/k";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPQmlDwa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061B7606A692
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 061B7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0GANy/k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPQmlDwa
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmWLZ2433205
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AYsYcO/NDpCODR3Te+FDxhWnTiCWffkG5gQLJaY7X1A=; b=b0GANy/kyK+53Kkf
	yKuWAF8R9rV2OmV2wJ9X5ir4IorqUArcHAGPR3fZkD01ZTTjVWYafYVwgHD/Y1/0
	gkO9pu5/AsotaA9ISOQTxv5nZWkG4UgCohPSUBpEdFQsbWjkIiPdNgpOzyGegnwU
	bbuqBngzQGZfCgNMiknwxchsskN3SamaZvF44lr2Bdyh3sizwBBhQ4GAIdpruYSK
	8rXpN0uDOhLnb7XoFTil+xw9QoMjEEjeVaqkbfwSB3+eEYYH6m+nE+e9atp5zEN+
	xiazV6jRy8gc/0ESXL6HvxVxuEev7ShOsH/YD1Gzct0daV9V582ZMJXNjG//MSgW
	iowv7w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6duspmc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:43 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so2290265241.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316823; x=1796921623; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYsYcO/NDpCODR3Te+FDxhWnTiCWffkG5gQLJaY7X1A=;
        b=TPQmlDwa1pxhkMhDHvVTyrIEBYk8A+XwESipdBh+R7LQqcbqS+lfKTXyTtZhZibU/7
         39My+aBXNPFe1JGf/bBJvbRGqAXznlhfB+yLQvx8tLDwT3bknkpCDFVT/pmHIoDH/pAp
         8eQVjw8YBM1dnp+imWutH7F+A4c9cMgAwwGdMaxQhvLNG5G+DvFhxVvlF6C177ppi4g8
         0n1UhaX89OX+EfV93kk8aal9J90bf92NbPp0MRy1jb5eDEZ3iYqjP+5IlpgJNdKEUtiO
         zPsnG1tTi0ryvL6a0xB43GYD/Ey2/SRl6YeGfZoFN6RKYSY21CHlYQE6Ark7NGbXHiDA
         x1NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316823; x=1796921623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYsYcO/NDpCODR3Te+FDxhWnTiCWffkG5gQLJaY7X1A=;
        b=H6L9IO1hNquMLQPVGQ5pFRzoVMa7dzsGjhAutyfXCMErweToQaijruShUkJOww5jcM
         hd/qUBd2EM6ns5m+Grlp1mhpcrhSlKz8ouKKHbNm+U3IzmLhZ2MgFd03lSudO2UuEccK
         pqOIMYrTGh7JLneSYHuU4HlMtDiXP+7X8v0Fo3JVGyiXC05XYTgBap6f1ZZ0WlKwmdQx
         fGYGAJdjBdgKfqSXTxR24IwzvbCi5EJIlWdBs4JhLZc3HqXECnuF55Gfje7AQA2SI+FH
         9j0dRwM6FLLFopcBA+8f9z9uidmre8g/iHIGN8c5yS8Hx94uMKxoaqPqXmjuf0IlCxKL
         JUFg==
X-Gm-Message-State: APuU4Z9bHxkO3SVHgGJNanqFkN/n46lo9YeJEpX/XJT0BUiPmCX+Chcb
	gC/L7dsNpD2/n752DVq0bZq7J+wIBdcFJJhim2cUhLs1VK/l1wOfbtegkvYkePz/2lWD4hJ5stU
	xXplD4vuJHkddbPbU4ZZqzfiPPoeiE29C8pXrRdyGznc6L6X7qdOxztlsH3mlAV1uZg==
X-Gm-Gg: AZFdTZfh/7DlaJZ6hhdkYVmRwBMhtpJW3x4hnzZ9vts9qhRY4G6Ih1o+Cc90UfghtgK
	Jfezp84FGZcyogdJLYU1QDILv9uOpZyL57KvITawKXOfui1moLSwQq33oI/MHUp/T9TGa7s7K90
	YIPpQNrMfILVZ3q1uJVbGV29twUnV+ZFLbQoXfqxoCaFb5bLDQa6XckRHDvUUPssZVN5qPiuW/e
	9uXSSk5yiI54Zwbuw+xVBWVPhgCk9okAmFjE8h39C2PBj102r8qoZgdEvn8alndVNltQtsmtQ2y
	4vvrqPTwQgBDZ2eeR+XnTMoyzc+AwhTsmkXwcANlcf0SO/OXHwoIDRfHe1dmF7H2ITRbkxz+yHL
	P//HjryWoTrLYg2mofsYBJ4Au7zpXfJ43adVuzXJyIfMwMENzSb+ZsOc2orti5Rw9YQgjQPi0KZ
	Kgq71GsY3QxBOeB7gqYLqeXFoBpQVK7jIEcGPoiFwqJI2Fm3iS4ybkZqrLPDXwtAw+rJ/Un7gqo
	I8cQTuT+07JlanKCTWQ4rcASMdb
X-Received: by 2002:a05:6102:4485:b0:7a6:cd7e:72db with SMTP id ada2fe7eead31-7d73962b3c7mr31318367137.26.1796316822894;
        Thu, 03 Dec 2026 08:53:42 -0800 (PST)
X-Received: by 2002:a05:6102:4485:b0:7a6:cd7e:72db with SMTP id ada2fe7eead31-7d73962b3c7mr31318335137.26.1796316822237;
        Thu, 03 Dec 2026 08:53:42 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:41 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:37 +0100
Subject: [PATCH v4 02/14] media: qcom: camss: csid: Add an operation to
 read the SOF timestamp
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
Message-Id: <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: wD8zt5TdQE4yL669QFv8SQWYrxjV6uzC
X-Proofpoint-ORIG-GUID: wD8zt5TdQE4yL669QFv8SQWYrxjV6uzC
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b119e97 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=n8IlR8rfZ27013JM:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=KaY8RL6EcPY_d2WMAOkA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX1bx0yDFedkXe
 hY5+7ZdKAbrzLnA0Dd3sMlIa0UCdw7RUD19Niwpc54i7Jkqsv9CxmP0yBi7hJHqDh4j3HvWwic8
 Phtxrlq49IBjDsJgtkDFhVUdh538qIoYoq0dAiiyJ/NoYA0kYRhcxGklcvuKIBufpvQMtjHH+bX
 Iijlb4cz6gHGL01BKF4/p5NfHtyygrpLO8od8kAdZ5nPAgPd/xEgVt2B9uEyM5kvEMFHg9KNXoK
 unoNjYyJ91nNL20QWTRTbIvyKdl6114kbYFbpqjS2NPiccWQ4yey6TUAewa13fPKhKCQfwe4rx9
 YO+DyG4urunm5lZxUSr4kj1bBJswhyOSWCqiyLbW6/ZtHWzpRBrXaTJSBxdJ709NrDtk/os2E9D
 ZDk2yqpZ0Mpt/JKcajhS/ZvhtJ1beLhIEsy1LDLht0ziR102xk5JJ8RxsyYr0rUnCOhtAYT+zP3
 0u4Pbl3lvhRs+FA0w4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX961mCEa3QWTg
 6Bk9nyG0sOpFTiRFho5Ikm1/l/tfOr3VGExyBZnyFaFZUEtohFlKHrnwn7MERA/nN6Lunb9Dq+T
 s/Pqu4SKyCHmEtprXi2QOsImcXegX70=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

Modern CSID revisions latch the global timestamp counter at SOF. That
counter is the ARM architected counter, so correlating it with
CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
into the time the frame actually started, rather than the time the
interrupt handler ran.

Add a hardware operation returning that counter value and do the
correlation in one place, leaving a CSID revision with nothing to do but
read its own registers. Keep the result for the frame being captured so
a consumer can pick it up the same way it already picks up the SOF
sequence number. Revisions not implementing the operation keep reporting
the time the SOF interrupt was handled.

Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c    | 119 ++++++++++++++++++++--
 drivers/media/platform/qcom/camss/camss-csid.h    |  27 ++++-
 drivers/media/platform/qcom/camss/camss-vfe-17x.c |   4 +-
 drivers/media/platform/qcom/camss/camss-vfe.c     |   6 +-
 drivers/media/platform/qcom/camss/camss-vfe.h     |   2 +-
 5 files changed, 142 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index 0f819c34e760e2df1aebf2215b8717521f11bb86..fd53e854454a6fc9d7cbe0c946a852a6f009cab3 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -8,14 +8,17 @@
  * Copyright (C) 2015-2018 Linaro Ltd.
  */
 #include <linux/clk.h>
+#include <linux/clocksource_ids.h>
 #include <linux/completion.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
+#include <linux/timekeeping.h>
 #include <media/media-entity.h>
 #include <media/mipi-csi2.h>
 #include <media/v4l2-device.h>
@@ -37,6 +40,20 @@
 
 #define LANE_CFG_BITWIDTH 4
 
+/*
+ * The CSID latches the global timestamp counter on SOF. That counter is
+ * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
+ *
+ * Every CSID revision implementing this latches that same counter, so the
+ * width and the rate are kept here. A revision latching something else
+ * would have to describe it from its own implementation instead.
+ */
+#define CSID_TIMESTAMP_WIDTH	56
+#define CSID_TIMESTAMP_MASK	GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
+#define CSID_TIMESTAMP_NS_MUL	10000	/* NSEC_PER_SEC / 19.2 MHz, reduced */
+#define CSID_TIMESTAMP_NS_DIV	192
+#define CSID_TIMESTAMP_MAX_AGE_NS	(2 * NSEC_PER_MSEC)
+
 #define MSM_CSID_NAME "msm_csid"
 
 const char * const csid_testgen_modes[] = {
@@ -779,9 +796,11 @@ static int csid_set_stream(struct v4l2_subdev *sd, int enable)
 	}
 
 	if (csid->phy.need_vc_update) {
-		/* Set to -1 as we want to do atomic_inc_return to read */
-		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
-			atomic_set(&csid->sof_seq[i], -1);
+		for (i = 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
+			/* Set to -1 as we want to do atomic_inc_return to read */
+			atomic_set(&csid->sof[i].seq, -1);
+			atomic64_set(&csid->sof[i].ts, 0);
+		}
 
 		csid->res->hw_ops->configure_stream(csid, enable);
 		csid->phy.need_vc_update = false;
@@ -1367,7 +1386,7 @@ static inline unsigned int csid_pad_to_port(u32 pad)
 	return pad - MSM_CSID_PAD_FIRST_SRC;
 }
 
-atomic_t *csid_get_sof_seq(struct media_pad *pad)
+struct csid_sof *csid_get_sof(struct media_pad *pad)
 {
 	struct csid_device *csid;
 
@@ -1378,17 +1397,105 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
 	if (!csid->res->frame_sync_en)
 		return NULL;
 
-	return &csid->sof_seq[csid_pad_to_port(pad->index)];
+	return &csid->sof[csid_pad_to_port(pad->index)];
+}
+
+static u64 csid_timestamp_to_ns(u64 ticks)
+{
+	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
+}
+
+/*
+ * csid_timestamp_to_monotonic - Turn a latched counter value into a timestamp
+ * @csid: CSID device
+ * @ticks: Counter value the hardware latched
+ *
+ * Return @ticks expressed on CLOCK_MONOTONIC, or simply the CLOCK_MONOTONIC
+ * time of this call if the architected counter isn't what drives timekeeping,
+ * as there is then nothing to correlate the latched value against.
+ */
+static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 ticks)
+{
+	struct system_time_snapshot snap;
+	u64 delta, delta_ns, now;
+
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
+
+	if (!snap.valid) {
+		dev_warn_once(csid->camss->dev,
+			      "CSID%u: Can't use hardware timestamp, no clock snapshot\n",
+			      csid->id);
+		return ktime_get_ns();
+	}
+
+	now = ktime_to_ns(snap.systime);
+
+	/*
+	 * Translating requires reading the counter the CSID latched from.
+	 * If timekeeping is driven by something else there is nothing to
+	 * correlate against, so report the time this event was handled.
+	 * Below CSID means clock-source ID.
+	 */
+	if (snap.cs_id != CSID_ARM_ARCH_COUNTER) {
+		dev_warn_once(csid->camss->dev,
+			      "CSID%u: Can't use hardware timestamp, invalid clock source (%d)\n",
+			      csid->id, snap.cs_id);
+		return now;
+	}
+
+	/* How long ago, in counter ticks, the timestamp was latched */
+	delta = (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
+	delta_ns = csid_timestamp_to_ns(delta);
+
+	/* Fall back rather than reporting a nonsensical timestamp */
+	if (delta_ns > now) {
+		dev_warn_once(csid->camss->dev,
+			      "CSID%u: SOF timestamp predates CLOCK_MONOTONIC, ignoring\n",
+			      csid->id);
+		return now;
+	}
+
+	if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
+		dev_warn_ratelimited(csid->camss->dev,
+				     "CSID%u: Too slow! SOF timestamp is %llu us old\n",
+				     csid->id, delta_ns / NSEC_PER_USEC);
+
+	return now - delta_ns;
+}
+
+static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
+{
+	const struct csid_hw_ops *hw_ops = csid->res->hw_ops;
+	u64 ticks;
+
+	if (!hw_ops->sof_ts)
+		return ktime_get_ns();
+
+	ticks = hw_ops->sof_ts(csid, id);
+
+	/*
+	 * For double-buffered CSID registers, the CSID configuration is
+	 * only latched on the first SOF, so no timestamp is captured for
+	 * that first SOF.
+	 */
+	if (!ticks && atomic_read(&csid->sof[id].seq) == -1)
+		return ktime_get_ns();
+
+	return csid_timestamp_to_monotonic(csid, ticks);
 }
 
 void csid_sof_event(struct csid_device *csid, unsigned int id)
 {
+	/* Read before the sequence number below, which arms the first SOF */
+	u64 ts = csid_hw_sof_ts(csid, id);
 	struct v4l2_event event = {
 		.type = V4L2_EVENT_FRAME_SYNC,
 		.u.frame_sync.frame_sequence =
-			atomic_inc_return(&csid->sof_seq[id]),
+			atomic_inc_return(&csid->sof[id].seq),
 	};
 
+	atomic64_set(&csid->sof[id].ts, ts);
+
 	if (atomic_read(&csid->frame_sync_users))
 		v4l2_event_queue(csid->subdev.devnode, &event);
 }
diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..4925ea714aa74081a2b602f08696734b1087babb 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.h
+++ b/drivers/media/platform/qcom/camss/camss-csid.h
@@ -111,6 +111,15 @@ struct csid_hw_ops {
 	 */
 	int (*reset)(struct csid_device *csid);
 
+	/*
+	 * sof_ts - Read the counter value the hardware latched at SOF
+	 * @csid: CSID device
+	 * @id: CSID src-stream ID
+	 *
+	 * Return the raw counter value of the most recent SOF
+	 */
+	u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
+
 	/*
 	 * src_pad_code - Pick an output/src format based on the input/sink format
 	 * @csid: CSID device
@@ -155,6 +164,16 @@ struct csid_subdev_resources {
 	const struct csid_formats *formats;
 };
 
+/*
+ * struct csid_sof - What the CSID tracks at start of frame, per src stream
+ * @seq: Frame sequence number, -1 until the first SOF of the stream
+ * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
+ */
+struct csid_sof {
+	atomic_t seq;
+	atomic64_t ts;
+};
+
 struct csid_device {
 	struct camss *camss;
 	u8 id;
@@ -178,7 +197,7 @@ struct csid_device {
 	struct v4l2_ctrl *testgen_mode;
 	const struct csid_subdev_resources *res;
 	atomic_t frame_sync_users;
-	atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
+	struct csid_sof sof[MSM_CSID_MAX_SRC_STREAMS];
 };
 
 struct camss_subdev_resources;
@@ -271,12 +290,12 @@ u32 csid_src_pad_code(struct csid_device *csid, u32 sink_code,
 void csid_sof_event(struct csid_device *csid, unsigned int id);
 
 /*
- * csid_get_sof_seq - Get a pointer to the SOF frame sequence variable.
+ * csid_get_sof - Get a pointer to the SOF state of a CSID source stream
  * @pad: Remote pad of a consumer's sink pad
  *
- * Return the counter or NULL if @pad isn't a CSID or the CSID doesn't support
+ * Return the state or NULL if @pad isn't a CSID or the CSID doesn't support
  * SOF tracking.
  */
-atomic_t *csid_get_sof_seq(struct media_pad *pad);
+struct csid_sof *csid_get_sof(struct media_pad *pad);
 
 #endif /* QC_MSM_CAMSS_CSID_H */
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index 4972d3ab65078387735ef2e853bf1c9c3d82baee..75f83601da8ef671d8a9f63e8df264729bf256f2 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -491,8 +491,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 	}
 
 	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof_seq)
-		ready_buf->vb.sequence = atomic_read(line->sof_seq);
+	if (line->sof)
+		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
 	else
 		ready_buf->vb.sequence = output->sequence++;
 
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..73320bffcd48936372a2b2c4f79b09d3575bdcec 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -475,8 +475,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	}
 
 	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof_seq)
-		ready_buf->vb.sequence = atomic_read(line->sof_seq);
+	if (line->sof)
+		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
 	else
 		ready_buf->vb.sequence = output->sequence++;
 
@@ -531,7 +531,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
 	}
 
 	csid_pad = media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_SINK]);
-	line->sof_seq = csid_get_sof_seq(csid_pad);
+	line->sof = csid_get_sof(csid_pad);
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index c37526caf9a6fc052c3f4ab4215e635167f6da95..b0921e348f2c73a5533c196400c70da187be2cee 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -94,7 +94,7 @@ struct vfe_line {
 	struct vfe_output output;
 	const struct camss_format_info *formats;
 	unsigned int nformats;
-	atomic_t *sof_seq;
+	struct csid_sof *sof;
 };
 
 struct vfe_device;

-- 
2.34.1

