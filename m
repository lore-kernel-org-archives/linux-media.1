Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533417;
	b=Nms48MIHwheHI1sdAOzk36yVY2HwQZiJePQSO1v3U1jl+IZqvJ8RHaWEQUF6kznBQHr/
	 kz2N9SetipnKOeWGu05m7i4/4u4XmBcdUX6r6vXVs1ojbDgnZy751B/YsTQMPZEgD4L4i
	 GAjJfA3uccvahFiGToyZQeTT0CJk8sQwywpLZjk04/oqLGxTk/OYvZVz5qavQpyc2R/w8
	 3XnosNZEQkDC5nNMHBdVyafTTm1TKu2gQrRP6VCDJImELFs//gboP6IusF5mFKhNIFaw+
	 ZGQSwYHlg22GqJyfOkRFBiHlyfxs3OX7kYlgKWlb2DBv7/5Clua3WCwYHnNIfb6gnTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jxE0K8DmVwPD/PrHLCTu+3dzp1s4YiyhfQsiJM5L6Ic=;
	b=3dj/EQdZoI61Th99ldte0zlumLpsaJasy+7mKqIYijVjcP9bNpAjLSpYSH9/IeK3Hy4Y
	 Gwmxdt4+im32PjBTfNEM46eXYWdB8zP+abqFU8jVvtwK4RlHWQZLZl+qn80NFQoT4B0Qq
	 +J4Mv2mjUCCgjXckG916VZHnHC7087eYPLREpwy0dfLHn+5/nZJ+Ug1aG0SSis8LmYkmD
	 AvogZ6D5WGrG3wGhI2yE1EY4HVFJA0zTHzWzQIFuQrf4nH6pWjbowtwoSLLV5uk1/1sKn
	 xTgWnaqxo20Aw0AWo9lUWt3mzDUdJ5yle4FWF7UChEYglKXgRM+iRkvHx6wDsTtpbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bWgEBgCE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CpbzgjSp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC37606B7AD
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC37606B7AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bWgEBgCE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CpbzgjSp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ZI51801390
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jxE0K8DmVwP
	D/PrHLCTu+3dzp1s4YiyhfQsiJM5L6Ic=; b=bWgEBgCEpyEVYxSKZfyu4VpSuV/
	pSjhgu65GpFgDPf9XpaLrWpvS9mBEXJ2xdf9PSMsO8qC0AKgmx0TyPOz51Dbu2tz
	thyBtqelkT+yzvEiJ+FN3kd4CEXGxGKrTQNCm43pL8whTDNTQ3XdHG6VvZYh31zA
	Rpa+kjOsX8Y0VIK67YJtrtwDHRNjsGN2yGGEJVVx20mN1sZ/3inCMtZ83Wh0cBzL
	5xu2cfPHHZQBPFS3S5Jol1Vb1G0U0qd87n55jHGnZ6qcF5GZdS294shRef9Ab8eP
	CiqL7WAfcsDz6zn6jnIhUu7AhfajLsAVFOKaeZGCFHLXBtTmJJtnpcusu7Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90rxnt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:50:15 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f5319947d3so15696145ad.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533415; x=1798138215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxE0K8DmVwPD/PrHLCTu+3dzp1s4YiyhfQsiJM5L6Ic=;
        b=CpbzgjSpz/InJK4HfJ92PWmCI+ktnnQ/GKrnGc2oedpkemKmgO4VSlssptjvuiKHR3
         3/qjdUSJTFLyo5cgB/TTUG363DEyqjVdV171AqFQ7SKXgX1QxleN1SKYA8oNyYNQ5Sku
         2d+dZ5TbXsWkpYV/0zYRWhteKbZASVJxg9Q7StB+hCY3XwW5F1eT323EsA0X3CwZdZiZ
         1SQhV1Ft/YoAzP3c0MI9MZ3M0TE4ACHprVH48UYacIkqsQrUHW9jJSNHcpnmbVV3/0nP
         JRPt5nMIId3d2LOiX+oF9swoRMiajswoL/vIVzLpEJcO5IxHu+E5T2T2rr2Dy0lRjFHm
         H9/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533415; x=1798138215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxE0K8DmVwPD/PrHLCTu+3dzp1s4YiyhfQsiJM5L6Ic=;
        b=wrtaOnEnyGjwEfNECUmB3aMwO+lb1NrX2/2YDnH92sslM1gsMZJkoWnzUNC9WEM5Q2
         gmXBo7fkWMhuaUIbAB4cAQ3Afyl8XZSf22exlefdV8kzYaNwT0W7TvG/tRyUbMqI5C1I
         ypOL+MB8/IhitI+dA8RwYuRfJ0UcB7e/0p9PhnUIAvs94Zluj3wvXtEivlxS5sCxvSGk
         +XFN4IAXSro0bCspytYQ6oPV8MWicW1DXCIzaMGHQsWWMvfjL0aQtXi/a5AaaqF82y8O
         u+NGlKORN0W7LfMAzpkhmF/L52CveG8mSIfzbD5gi1/7TK2v1FHGsDm9kA268iJAT+QV
         RNLQ==
X-Forwarded-Encrypted: i=1; AL+hErFUMfI2IYs3fnnfAAb/8o9yNsjPyfTOQVKxnFN7Mv7RwlLdYfRycmScmhMGZSN4cblzIf24FXmYSN2UBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqtvTFfMCeexEXCzlc7/w/9nHypiVtL7C9M4uWub7bOcU5qdQr
	gLn20cb1fDNsf4UkeWARbHod+IT6VuJxMSdeg8epCFlHnRyH5/QpaIAEWe0wNnEHhFCNJCh+T5h
	+My8D0MfVH7B00FAA32lh7CUtFgcyWHiVGSZTGkL9OFBltY5YWx7QNW1oObryMysS6Yec5qunJQ
	==
X-Gm-Gg: AZFdTZc+JSyNhxtZVeRHb9AQel6NOnubIFWx8SDf+/4krrb+FXWosMcEIUKQ0Cz2k6Q
	42icXWuK8Y8OZ7voSLocnhy/msms2zW4kHdjKDN2a5iD4Whayxh0rSY96XRejvbVcVJYrlqg2Wv
	WsnkO1/FsoKILHQ4xrLQ4noIA8OUuoleP2vsGYAQsp3+7W84+QJOayYJaRWiJ0CB/DSC8VpWVrY
	O/bzIbjTi1lDDvXUAVVBUKxETwriA4aR8AG1uzYZfEZLq5MKnShciidrc0P9Z8ykjuuWzTQff2Z
	51esp3kZlEJKff7P022ltv72GeowgODSq3HQwDKc6tCnxNgmy12LdVKKWy+sxYA82zAbma0KGqi
	VUYWnKieUD66UpRL82DxTRL5JMTwhkD8LJwdsE8g/SQswi6rLvjIBeaJOBHqe19iAlfAThxE3rE
	7N8Du05iy2OWED
X-Received: by 2002:a17:903:3245:b0:2ef:cf8a:622f with SMTP id d9443c01a7336-2f548b6ea15mr26979835ad.17.1797533414188;
        Thu, 17 Dec 2026 10:50:14 -0800 (PST)
X-Received: by 2002:a17:903:3245:b0:2ef:cf8a:622f with SMTP id d9443c01a7336-2f548b6ea15mr26979495ad.17.1797533413379;
        Thu, 17 Dec 2026 10:50:13 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:12 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 31/36] media: qcom: av1e: Add runtime PM and system sleep
Date: Fri, 18 Dec 2026 00:16:19 +0530
Message-ID: <20261217184700.2460913-32-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 5fH5Npv8laq1-fgfWv3kjR8IOfYjQwOr
X-Proofpoint-GUID: 5fH5Npv8laq1-fgfWv3kjR8IOfYjQwOr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXxXgMdAle4r9Q
 UIYkSpWvUMzeBTYsQ10JF/r1+gWhvhnrihL4nQhz9cV9DyXAPilN2PSoCsMGc9WSIPkVdqp4SuT
 vXOxi6A06cR8S3odTzxT2oaUFfh8htPdQhi3yus3tNNZn7qJVuQTx8aeAxfLOK+mIaRLfrIXW4u
 ITYvizuY0urcX5u19V4r5BiRTO/qz+4Z8gJ9qF3piLw2xcGb9/1vPpylMXFgRk184LPEK2HqcMl
 EbjMo/BZP6s72wX/li2hFS6sAioDCfpUHsI+B9HqW1yWYSXHBwclxv0ZihyJJFKHU7RcJ0v/ZD0
 3P5KELMyzlsQ6RHG8YXj4lvGr8mOfwOGIqVAgU/+m+IHhJEUIjrjeAoaHKfcsbhthQXF5Su69jW
 f5q3w+NaOC7eShbIfOnz9mfyzQfBDJgT7fV15iYQRuBGxFxQObu4lcTYg6fmH769jMOSYIyCxCG
 SW4B5Z9tENf4x3bhepw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX/RpyxLzouA0W
 otWIFEpCuAI1Q7zOGBCoEM+9qKeimq9vd6x1mQIbMSYrggRA18GG0omLJWjZCVrS0ytjc2wo3Sp
 +GOIkQ7FZzYJMjZ9CZlBjgCbOQMjymE=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b242ee7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=hJEfYnx6OyETJKO_9-4A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Collapse the idle core with runtime PM. Runtime suspend sends SLEEP_VPU
and switches the clocks and the GDSC off without the ARES pulse, the FW
image, the HFI queues and the sync buffer stay in DDR. Runtime resume
powers the block on, resumes it through TZ and sends WAKEUP_VPU, the
fence and sync ids carry on. MMCX/MXC follow the device.

A started session holds a runtime PM reference until it is stopped. The
FW keeps input frames and answers a DRAIN long after the doorbell, so the
core is not collapsed while a session streams, and it collapses after
the autosuspend delay once the last one stopped. A core that fails
SLEEP_VPU or the warm boot is failed and reset in the PM callback, as is
a failed core that is suspended: the reset work is frozen during system
sleep.

On system sleep the m2m jobs are suspended and the work that sends a
DRAIN is freezable, the last submission is given the HW timeout to
finish. An idle core is then collapsed with SLEEP_VPU as with runtime
PM and warm booted at its next session start. The FW does not take
WAKEUP_VPU after a SLEEP_VPU with a session started, so a core with a
streaming session is shut down cold instead: the session fails, its
queued and later buffers return with an error (-EIO to user space) and
the next open boots the core cold. Hibernation restore fails a booted
core, the SoC was off and the firmware is gone, so the next open boots
it cold.

Remove drops the references of the sessions still open, then disables
runtime PM and drops MMCX/MXC before devres detaches the power domains.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  | 229 +++++++++++++++++-
 drivers/media/platform/qcom/av1e/av1e_core.h  |  10 +
 .../media/platform/qcom/av1e/av1e_firmware.c  |  17 ++
 .../media/platform/qcom/av1e/av1e_firmware.h  |   1 +
 drivers/media/platform/qcom/av1e/av1e_probe.c |  61 ++++-
 .../media/platform/qcom/av1e/av1e_resources.c |   3 +
 .../media/platform/qcom/av1e/av1e_session.c   |  77 +++++-
 .../media/platform/qcom/av1e/av1e_session.h   |   6 +
 drivers/media/platform/qcom/av1e/av1e_vidc.c  |   3 +-
 .../platform/qcom/av1e/av1e_vpu_common.c      |  84 ++++++-
 .../platform/qcom/av1e/av1e_vpu_common.h      |   4 +-
 .../qcom/av1e/av1e_vpu_register_defines.h     |   2 +
 12 files changed, 481 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index fa590150d75b..2e437ec7cd3f 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -8,10 +8,14 @@
  *
  * av1e_core_init() is called on first open and brings the core up,
  * av1e_core_deinit() undoes it at remove.
+ *
+ * In between, runtime PM collapses the idle core and warm boots it again.
  */
 
 #include <linux/firmware.h>
 #include <linux/interrupt.h>
+#include <linux/pm_runtime.h>
+#include <media/v4l2-mem2mem.h>
 
 #include "av1e_core.h"
 #include "av1e_firmware.h"
@@ -130,13 +134,13 @@ static int av1e_core_power_on(struct av1e_core *core)
 	return ret;
 }
 
-static void av1e_core_power_off(struct av1e_core *core)
+static void av1e_core_power_off(struct av1e_core *core, bool reset)
 {
 	if (!core->powered)
 		return;
 
 	WRITE_ONCE(core->powered, false);
-	av1e_vpu_power_off(core);
+	av1e_vpu_power_off(core, reset);
 }
 
 static void av1e_core_set_irq(struct av1e_core *core, bool on)
@@ -154,6 +158,7 @@ static void av1e_core_set_irq(struct av1e_core *core, bool on)
 /*
  * Undo av1e_core_init(). DEINIT_VPU is skipped when the FW is hung, the PAS
  * shutdown and the ARES pulse at power off reset the core either way.
+ * Called with a runtime PM reference held.
  */
 static void av1e_core_teardown(struct av1e_core *core, bool fw_alive)
 {
@@ -166,12 +171,17 @@ static void av1e_core_teardown(struct av1e_core *core, bool fw_alive)
 	if (fw_alive) {
 		av1e_core_vpu_deinit(core);
 	} else {
+		/* A failed core may have been collapsed, shut the PAS down powered */
+		ret = av1e_core_power_on(core);
+		if (ret)
+			dev_err(core->dev, "power on for PIL unload failed %d\n", ret);
+
 		ret = av1e_fw_unload(core);
 		if (ret)
 			dev_err(core->dev, "PIL unload failed %d\n", ret);
 	}
 
-	av1e_core_power_off(core);
+	av1e_core_power_off(core, true);
 
 	/* The core is in reset, nothing writes to these anymore */
 	av1e_session_free_dead_bufs(core);
@@ -225,10 +235,19 @@ static void av1e_core_reset(struct av1e_core *core)
  */
 void av1e_core_reset_failed(struct av1e_core *core)
 {
+	/*
+	 * Fails after system suspend, the core is in reset then and
+	 * av1e_core_init() resets it
+	 */
+	if (pm_runtime_resume_and_get(core->dev))
+		return;
+
 	mutex_lock(&core->lock);
 	if (!core->removed && core->state == AV1E_CORE_ERROR)
 		av1e_core_reset(core);
 	mutex_unlock(&core->lock);
+
+	pm_runtime_put_autosuspend(core->dev);
 }
 
 /* Reset a failed core right away, so that the next open finds it off */
@@ -298,12 +317,18 @@ void av1e_core_init_recovery(struct av1e_core *core)
  * A core in AV1E_CORE_ERROR that av1e_core_reset_work() did not get to yet is
  * reset here, then cold booted. Sessions of the failed boot may still be
  * open, they only get to stop.
+ *
+ * The runtime PM reference is taken before @lock, the PM callbacks take it.
  */
 int av1e_core_init(struct av1e_core *core)
 {
 	const struct firmware *fw = NULL;
 	int ret;
 
+	if (READ_ONCE(core->removed))
+		return -ENODEV;
+
+	/* No power for a booted core, a collapsed one wakes at its next session start */
 	if (READ_ONCE(core->state) == AV1E_CORE_INIT)
 		return 0;
 
@@ -314,11 +339,18 @@ int av1e_core_init(struct av1e_core *core)
 		return ret;
 	}
 
+	ret = pm_runtime_resume_and_get(core->dev);
+	if (ret) {
+		release_firmware(fw);
+		return ret;
+	}
+
 	mutex_lock(&core->lock);
 	if (core->removed) {
 		ret = -ENODEV;
 		goto exit;
 	} else if (core->state == AV1E_CORE_INIT) {
+		ret = 0;
 		goto exit;
 	} else if (core->state == AV1E_CORE_ERROR) {
 		av1e_core_reset(core);
@@ -361,16 +393,18 @@ int av1e_core_init(struct av1e_core *core)
 		 core->intf_ver.host_intf_ver, core->intf_ver.engine_intf_ver);
 
 	mutex_unlock(&core->lock);
+	pm_runtime_put_autosuspend(core->dev);
 
 	return 0;
 
 err_power_off:
-	av1e_core_power_off(core);
+	av1e_core_power_off(core, true);
 err_queue_deallocate:
 	av1e_hfi_queues_deallocate(core);
 exit:
 	release_firmware(fw);
 	mutex_unlock(&core->lock);
+	pm_runtime_put_autosuspend(core->dev);
 
 	return ret;
 }
@@ -380,28 +414,37 @@ int av1e_core_init(struct av1e_core *core)
  * close.
  * They see the core leave AV1E_CORE_INIT and stop without touching the
  * hardware.
+ * The core is off afterwards, remove then disables runtime PM.
  */
 void av1e_core_deinit(struct av1e_core *core)
 {
 	enum av1e_core_state state;
+	int ret;
+
+	/* Warm boot a collapsed core so that DEINIT_VPU can be sent */
+	ret = pm_runtime_resume_and_get(core->dev);
 
 	mutex_lock(&core->lock);
 	core->removed = true;
 	/*
 	 * Claimed from INIT with the interrupt off, a later av1e_core_fatal()
 	 * does nothing. A failed core is reset as av1e_core_reset_work() would.
+	 * So is a collapsed one that did not wake up.
 	 */
 	av1e_core_set_irq(core, false);
 	cancel_delayed_work_sync(&core->hang_work);
 	state = cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_DEINIT);
-	if (state == AV1E_CORE_ERROR)
-		av1e_core_reset(core);
-	else if (state == AV1E_CORE_INIT)
+	if (state == AV1E_CORE_INIT && !ret)
 		av1e_core_teardown(core, true);
+	else if (state != AV1E_CORE_DEINIT)
+		av1e_core_reset(core);
 	mutex_unlock(&core->lock);
 
 	/* A reset queued meanwhile sees @removed and does nothing */
 	cancel_work_sync(&core->reset_work);
+
+	if (!ret)
+		pm_runtime_put_noidle(core->dev);
 }
 
 /*
@@ -420,3 +463,175 @@ void av1e_core_fatal(struct av1e_core *core, const char *reason)
 	av1e_session_error_all(core);
 	queue_work(system_freezable_wq, &core->reset_work);
 }
+
+/*
+ * The FW does not take WAKEUP_VPU after a SLEEP_VPU with a session started.
+ * End the started sessions instead: their buffers are returned with an error
+ * and the core is shut down cold, the next open boots it again. Not a FW
+ * failure, so no register dump and no count towards the reset limit.
+ */
+static void av1e_core_end_sessions(struct av1e_core *core)
+{
+	struct av1e_session *sess;
+	u32 started = 0;
+
+	lockdep_assert_held(&core->lock);
+
+	spin_lock(&core->sess_lock);
+	list_for_each_entry(sess, &core->sessions, list)
+		started += sess->pm_ref;
+	spin_unlock(&core->sess_lock);
+
+	/* Claimed from INIT, a later av1e_core_fatal() does nothing */
+	if (!started || cmpxchg(&core->state, AV1E_CORE_INIT, AV1E_CORE_ERROR) != AV1E_CORE_INIT)
+		return;
+
+	dev_info(core->dev, "ending %u streaming session(s) for system sleep\n", started);
+	av1e_session_error_all(core);
+
+	av1e_core_set_irq(core, false);
+	if (core->powered && av1e_vpu_abort_vpu(core))
+		dev_err(core->dev, "VPU abort failed\n");
+	av1e_core_teardown(core, false);
+}
+
+/*
+ * System suspend: stop new submissions and let the FW finish the last one. An
+ * idle core is then collapsed as runtime PM does, one with a started session
+ * is shut down cold and its sessions fail with -EIO. A FW that does not finish
+ * is failed, the core is then powered off cold.
+ * The ioctls and the work items are frozen by now, only the m2m job queues
+ * frames. v4l2_m2m_suspend() waits for the job that runs.
+ */
+int av1e_core_system_suspend(struct av1e_core *core)
+{
+	int ret;
+
+	v4l2_m2m_suspend(core->m2m_dev);
+
+	if (!wait_event_timeout(core->fence_wq, av1e_core_fw_idle(core),
+				msecs_to_jiffies(AV1E_SESS_TIMEOUT_MS)))
+		av1e_core_fatal(core, "submission pending at suspend");
+
+	/* The started sessions hold a runtime PM reference, the core is on */
+	mutex_lock(&core->lock);
+	av1e_core_end_sessions(core);
+	mutex_unlock(&core->lock);
+
+	/* pm_runtime_force_suspend() re-enables runtime PM itself on failure */
+	ret = pm_runtime_force_suspend(core->dev);
+	if (ret)
+		v4l2_m2m_resume(core->m2m_dev);
+
+	return ret;
+}
+
+/*
+ * System resume: a collapsed core is warm booted at its next session start, a
+ * core that was shut down at its next open.
+ */
+int av1e_core_system_resume(struct av1e_core *core)
+{
+	int ret;
+
+	ret = pm_runtime_force_resume(core->dev);
+	v4l2_m2m_resume(core->m2m_dev);
+
+	return ret;
+}
+
+/*
+ * Restore from hibernation: the SoC was off, the FW and its TZ state are gone.
+ * A booted core is failed with its sessions, the reset and the next
+ * av1e_core_init() then boot it cold.
+ */
+int av1e_core_system_restore(struct av1e_core *core)
+{
+	if (READ_ONCE(core->state) == AV1E_CORE_INIT)
+		av1e_core_fatal(core, "restored from hibernation");
+
+	return av1e_core_system_resume(core);
+}
+
+/*
+ * Collapse an idle core: SLEEP_VPU, then clocks and GDSC off without the ARES
+ * pulse. The FW image, the HFI queues and the sync buffer stay in DDR, so the
+ * fence and sync ids carry on after the warm boot. A core that is not running
+ * is powered off as at teardown, a failed one is reset now: the reset work is
+ * frozen at system suspend.
+ * At runtime no session is started then, at system suspend
+ * av1e_core_system_suspend() has ended the started ones.
+ */
+int av1e_core_runtime_suspend(struct av1e_core *core)
+{
+	int ret = 0;
+
+	mutex_lock(&core->lock);
+
+	if (core->state == AV1E_CORE_INIT && core->powered) {
+		av1e_core_set_irq(core, false);
+
+		ret = av1e_vpu_sleep_vpu(core);
+		if (!ret) {
+			av1e_core_power_off(core, false);
+			goto unlock;
+		}
+
+		/* Retrying a FW that does not sleep would keep the core on for good */
+		av1e_core_fatal(core, "SLEEP_VPU failed");
+		ret = 0;
+	}
+
+	if (core->state == AV1E_CORE_ERROR) {
+		av1e_core_reset(core);
+	} else {
+		av1e_core_set_irq(core, false);
+		av1e_core_power_off(core, true);
+	}
+
+unlock:
+	mutex_unlock(&core->lock);
+
+	return ret;
+}
+
+/*
+ * Warm boot a collapsed core: power on, TZ resume, WAKEUP_VPU. On failure the
+ * core is failed and reset, and 0 is returned so that the device stays
+ * usable; the next av1e_core_init() cold boots it.
+ * A cold boot is done by av1e_core_init() itself.
+ */
+int av1e_core_runtime_resume(struct av1e_core *core)
+{
+	int ret = 0;
+
+	mutex_lock(&core->lock);
+
+	if (core->removed) {
+		ret = -ENODEV;
+		goto unlock;
+	}
+
+	if (core->state != AV1E_CORE_INIT || core->powered)
+		goto unlock;
+
+	ret = av1e_core_power_on(core);
+	if (!ret)
+		ret = av1e_fw_warmboot(core);
+	if (!ret)
+		ret = av1e_vpu_wakeup_vpu(core);
+	if (ret) {
+		dev_err(core->dev, "power collapse exit failed %d\n", ret);
+		av1e_core_fatal(core, "warm boot failed");
+		av1e_core_reset(core);
+		ret = 0;
+		goto unlock;
+	}
+
+	av1e_core_set_irq(core, true);
+
+unlock:
+	mutex_unlock(&core->lock);
+
+	return ret;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index b15b6aa49ba4..37b78bd95e5b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -191,6 +191,8 @@ struct av1e_soc_data {
  * @pas_ctx: TZ PAS context for the firmware image
  * @lock: serialises core init/deinit.
  *	CmdQ writes are made under it too.
+ *	So are the runtime PM callbacks, runtime PM references are taken
+ *	before it.
  * @state: written under @lock.
  *	av1e_core_fatal() is the exception, it only moves AV1E_CORE_INIT to
  *	AV1E_CORE_ERROR.
@@ -200,6 +202,9 @@ struct av1e_soc_data {
  *	until the last file is closed (@v4l2_dev release), but the hardware
  *	must not be touched again.
  * @powered: av1e_vpu_power_on() is in effect, under @lock.
+ *	The device can be runtime active with the block off (cold boot not
+ *	done yet, or the core failed and was collapsed), so this is tracked
+ *	apart from runtime PM.
  * @irq_on: core->irq is enabled, under @lock.
  * @hwl_state: SysInit progress.
  * @irq_events: AV1E_IRQ_EVT_* bits set by the hard IRQ handler and consumed
@@ -279,6 +284,11 @@ int av1e_core_init(struct av1e_core *core);
 void av1e_core_deinit(struct av1e_core *core);
 void av1e_core_fatal(struct av1e_core *core, const char *reason);
 void av1e_core_reset_failed(struct av1e_core *core);
+int av1e_core_runtime_suspend(struct av1e_core *core);
+int av1e_core_runtime_resume(struct av1e_core *core);
+int av1e_core_system_suspend(struct av1e_core *core);
+int av1e_core_system_resume(struct av1e_core *core);
+int av1e_core_system_restore(struct av1e_core *core);
 void av1e_core_init_recovery(struct av1e_core *core);
 void av1e_core_kick_hang_check(struct av1e_core *core, bool progress);
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.c b/drivers/media/platform/qcom/av1e/av1e_firmware.c
index fc2c4e53af05..3b401030f099 100644
--- a/drivers/media/platform/qcom/av1e/av1e_firmware.c
+++ b/drivers/media/platform/qcom/av1e/av1e_firmware.c
@@ -8,6 +8,7 @@
  *
  * The image is loaded with qcom_mdt_pas_load() and authenticated with
  * qcom_pas_prepare_and_auth_reset(); qcom_pas_shutdown() unloads it.
+ * qcom_pas_set_remote_state() resumes the core after a power collapse.
  *
  * When Linux runs at EL2 it owns the SMMU, and the carveout has to be mapped
  * for the firmware stream (DT "video-firmware" child, its own SID) before TZ
@@ -30,6 +31,9 @@
 /* Glymur TZ PAS ID */
 #define AV1E_PAS_ID				42
 
+/* TZ_SUBSYS_STATE_RESUME, argument of TZ_SUBSYS_SET_STATE */
+#define AV1E_TZ_SUBSYS_STATE_RESUME		1
+
 /*
  * Register the "video-firmware" child and give the firmware SID a paging
  * domain of its own. The default one may be an identity domain.
@@ -212,3 +216,16 @@ int av1e_fw_unload(struct av1e_core *core)
 
 	return ret;
 }
+
+/* Resume the core through TZ (TZ_SUBSYS_STATE_RESUME) on power collapse exit */
+int av1e_fw_warmboot(struct av1e_core *core)
+{
+	int ret;
+
+	ret = qcom_pas_set_remote_state(AV1E_TZ_SUBSYS_STATE_RESUME,
+					core->pas_ctx->pas_id);
+	if (ret)
+		dev_err(core->dev, "warmboot failed %d\n", ret);
+
+	return ret;
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_firmware.h b/drivers/media/platform/qcom/av1e/av1e_firmware.h
index 5ede584260e0..14c7599a686b 100644
--- a/drivers/media/platform/qcom/av1e/av1e_firmware.h
+++ b/drivers/media/platform/qcom/av1e/av1e_firmware.h
@@ -14,5 +14,6 @@ void av1e_fw_deinit(struct av1e_core *core);
 int av1e_fw_request(struct av1e_core *core, const struct firmware **fw);
 int av1e_fw_load(struct av1e_core *core, const struct firmware *fw);
 int av1e_fw_unload(struct av1e_core *core);
+int av1e_fw_warmboot(struct av1e_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index ca738607023f..869831084964 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -14,6 +14,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
+#include <linux/pm_runtime.h>
 #include <linux/reset.h>
 #include <media/v4l2-mem2mem.h>
 
@@ -221,6 +222,12 @@ static void av1e_remove(struct platform_device *pdev)
 	/* Stop the FW and fail what is left, the core waits for the last close */
 	av1e_core_deinit(core);
 	av1e_session_error_all(core);
+	av1e_session_put_pm_refs(core);
+
+	/* The core is off, drop MMCX/MXC before devres detaches them */
+	pm_runtime_disable(core->dev);
+	pm_runtime_set_suspended(core->dev);
+	pm_runtime_dont_use_autosuspend(core->dev);
 
 	v4l2_device_unregister(&core->v4l2_dev);
 
@@ -301,15 +308,26 @@ static int av1e_probe(struct platform_device *pdev)
 		goto err_free;
 	}
 
+	/*
+	 * Adding the firmware child resumes its parent, so do it while runtime
+	 * PM is still disabled.
+	 */
 	ret = av1e_fw_init(core);
 	if (ret)
 		goto err_free;
 
+	/* The PM callbacks run as soon as runtime PM is enabled */
 	platform_set_drvdata(pdev, core);
 
+	/* MMCX/MXC follow the device, the callbacks collapse the idle core */
+	pm_runtime_set_autosuspend_delay(dev, AV1E_AUTOSUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(dev);
+	/* Not devm, remove disables it once the sessions dropped their references */
+	pm_runtime_enable(dev);
+
 	ret = v4l2_device_register(dev, &core->v4l2_dev);
 	if (ret)
-		goto err_fw_deinit;
+		goto err_pm_disable;
 
 	core->m2m_dev = v4l2_m2m_init(&av1e_m2m_ops);
 	if (IS_ERR(core->m2m_dev)) {
@@ -335,7 +353,9 @@ static int av1e_probe(struct platform_device *pdev)
 	v4l2_m2m_release(core->m2m_dev);
 err_v4l2_unreg:
 	v4l2_device_unregister(&core->v4l2_dev);
-err_fw_deinit:
+err_pm_disable:
+	pm_runtime_disable(dev);
+	pm_runtime_dont_use_autosuspend(dev);
 	av1e_fw_deinit(core);
 err_free:
 	ida_destroy(&core->sess_ida);
@@ -345,6 +365,42 @@ static int av1e_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static int av1e_pm_suspend(struct device *dev)
+{
+	return av1e_core_runtime_suspend(dev_get_drvdata(dev));
+}
+
+static int av1e_pm_resume(struct device *dev)
+{
+	return av1e_core_runtime_resume(dev_get_drvdata(dev));
+}
+
+static int av1e_pm_sys_suspend(struct device *dev)
+{
+	return av1e_core_system_suspend(dev_get_drvdata(dev));
+}
+
+static int av1e_pm_sys_resume(struct device *dev)
+{
+	return av1e_core_system_resume(dev_get_drvdata(dev));
+}
+
+static int av1e_pm_sys_restore(struct device *dev)
+{
+	return av1e_core_system_restore(dev_get_drvdata(dev));
+}
+
+/* As SYSTEM_SLEEP_PM_OPS(), with a restore of its own */
+static const struct dev_pm_ops av1e_pm_ops = {
+	.suspend = pm_sleep_ptr(av1e_pm_sys_suspend),
+	.resume = pm_sleep_ptr(av1e_pm_sys_resume),
+	.freeze = pm_sleep_ptr(av1e_pm_sys_suspend),
+	.thaw = pm_sleep_ptr(av1e_pm_sys_resume),
+	.poweroff = pm_sleep_ptr(av1e_pm_sys_suspend),
+	.restore = pm_sleep_ptr(av1e_pm_sys_restore),
+	RUNTIME_PM_OPS(av1e_pm_suspend, av1e_pm_resume, NULL)
+};
+
 static const struct av1e_soc_data glymur_soc = {
 	.fw_name = "qcom/vpu/qcav1e8480.mbn",
 	.max_core_clk = 600000000,
@@ -367,6 +423,7 @@ static struct platform_driver qcom_av1e_driver = {
 	.driver = {
 		.name = "qcom-av1e",
 		.of_match_table = av1e_dt_match,
+		.pm = pm_ptr(&av1e_pm_ops),
 	},
 };
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_resources.c b/drivers/media/platform/qcom/av1e/av1e_resources.c
index 3cc90ade16b6..db20183f9a75 100644
--- a/drivers/media/platform/qcom/av1e/av1e_resources.c
+++ b/drivers/media/platform/qcom/av1e/av1e_resources.c
@@ -77,6 +77,9 @@ static int av1e_opp_set_rate(struct device *dev, unsigned long freq)
  * MMCX/MXC are linked to the device (PD_FLAG_DEV_LINK_ON) and on while it is
  * active, the OPP votes their level. The AV1ECC core GDSC is switched by
  * hand.
+ *
+ * The runtime PM core resumes MMCX/MXC before av1e_core_runtime_resume() and
+ * drops them after av1e_core_runtime_suspend().
  */
 int av1e_enable_power_domains(struct av1e_core *core)
 {
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/media/platform/qcom/av1e/av1e_session.c
index 8443d74c4a7a..b7f8149ba4e6 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.c
+++ b/drivers/media/platform/qcom/av1e/av1e_session.c
@@ -25,6 +25,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
 #include <linux/minmax.h>
+#include <linux/pm_runtime.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 
@@ -129,6 +130,7 @@ static int av1e_session_wait_fence(struct av1e_session *sess, u32 fence_id)
  * Wrap @fn in start/close fences and ring the doorbell. The sync table has
  * max_dma_queue_entries + 1 entries, at most max_dma_queue_entries
  * submissions are outstanding.
+ * Only for a started session, which holds the runtime PM reference.
  */
 static int av1e_session_submit(struct av1e_session *sess, av1e_session_cmd_fn fn,
 			       const void *arg)
@@ -746,6 +748,51 @@ static bool av1e_session_state_left(struct av1e_session *sess, enum av1e_session
 	return av1e_session_get_state(sess) != state || !av1e_session_alive(sess);
 }
 
+/*
+ * The FW holds frames and answers a DRAIN long after the doorbell, so the
+ * runtime PM reference covers the started session, not each submission.
+ * Warm boots a collapsed core. Not under core->lock, the PM callbacks take it.
+ * Once remove has dropped the session references, none is taken anymore.
+ */
+static int av1e_session_pm_get(struct av1e_session *sess)
+{
+	struct av1e_core *core = sess->core;
+	bool removed;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(core->dev);
+	if (ret)
+		return ret;
+
+	spin_lock(&core->sess_lock);
+	removed = READ_ONCE(core->removed);
+	if (!removed)
+		sess->pm_ref = true;
+	spin_unlock(&core->sess_lock);
+
+	if (removed) {
+		pm_runtime_put_noidle(core->dev);
+		return -ENODEV;
+	}
+
+	return 0;
+}
+
+/* Not under core->lock */
+static void av1e_session_pm_put(struct av1e_session *sess)
+{
+	struct av1e_core *core = sess->core;
+	bool held;
+
+	spin_lock(&core->sess_lock);
+	held = sess->pm_ref;
+	sess->pm_ref = false;
+	spin_unlock(&core->sess_lock);
+
+	if (held)
+		pm_runtime_put_autosuspend(core->dev);
+}
+
 int av1e_session_start(struct av1e_session *sess)
 {
 	struct av1e_core *core = sess->core;
@@ -763,10 +810,16 @@ int av1e_session_start(struct av1e_session *sess)
 	if (ret)
 		return ret;
 
-	ret = av1e_session_alloc_buffers(sess);
+	ret = av1e_session_pm_get(sess);
 	if (ret)
 		return ret;
 
+	ret = av1e_session_alloc_buffers(sess);
+	if (ret) {
+		av1e_session_pm_put(sess);
+		return ret;
+	}
+
 	/* Before submitting, the OPEN response moves the session on */
 	sess->boot_id = READ_ONCE(core->boot_id);
 	av1e_session_set_state(sess, AV1E_SESS_STARTING);
@@ -877,6 +930,8 @@ int av1e_session_stop(struct av1e_session *sess)
 	mutex_unlock(&core->lock);
 
 	av1e_session_set_state(sess, AV1E_SESS_CREATED);
+	/* Last, the FW is done with the session or the core was reset */
+	av1e_session_pm_put(sess);
 
 	return ret;
 }
@@ -983,6 +1038,26 @@ static void av1e_session_error(struct av1e_session *sess)
 	spin_unlock(&sess->core->sess_lock);
 }
 
+/*
+ * At remove, after av1e_core_deinit(): drop the runtime PM references of the
+ * started sessions, their stop then puts none.
+ */
+void av1e_session_put_pm_refs(struct av1e_core *core)
+{
+	struct av1e_session *sess;
+	u32 refs = 0;
+
+	spin_lock(&core->sess_lock);
+	list_for_each_entry(sess, &core->sessions, list) {
+		refs += sess->pm_ref;
+		sess->pm_ref = false;
+	}
+	spin_unlock(&core->sess_lock);
+
+	while (refs--)
+		pm_runtime_put_noidle(core->dev);
+}
+
 /*
  * Fail every session on a FW failure and at remove. A session that is not
  * started has nothing in the FW, it starts again on the next boot.
diff --git a/drivers/media/platform/qcom/av1e/av1e_session.h b/drivers/media/platform/qcom/av1e/av1e_session.h
index 9ed2584cb629..80f62b75f3f1 100644
--- a/drivers/media/platform/qcom/av1e/av1e_session.h
+++ b/drivers/media/platform/qcom/av1e/av1e_session.h
@@ -20,6 +20,8 @@ struct av1e_session;
 #define AV1E_MAX_SESSIONS			31
 
 #define AV1E_SESS_TIMEOUT_MS			2000
+/* Longer than a HW response, so that idle means idle */
+#define AV1E_AUTOSUSPEND_DELAY_MS		(AV1E_SESS_TIMEOUT_MS + 500)
 
 enum av1e_session_state {
 	AV1E_SESS_INACTIVE,
@@ -143,6 +145,8 @@ struct av1e_session_ops {
  *	does not know the session, nor its fences.
  * @drain_work: fails the core when a drain does not complete, restarted by
  *	every frame the FW returns meanwhile.
+ * @pm_ref: the session holds a runtime PM reference, from its start until
+ *	it is stopped. Under core->sess_lock.
  */
 struct av1e_session {
 	struct av1e_core *core;
@@ -162,6 +166,7 @@ struct av1e_session {
 	u32 last_fence_id;
 	u32 boot_id;
 	struct delayed_work drain_work;
+	bool pm_ref;
 };
 
 void av1e_session_init(struct av1e_core *core, struct av1e_session *sess,
@@ -180,6 +185,7 @@ int av1e_session_drain(struct av1e_session *sess);
 void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hfi_pkt *pkt);
 void av1e_session_process_fence(struct av1e_core *core);
 void av1e_session_error_all(struct av1e_core *core);
+void av1e_session_put_pm_refs(struct av1e_core *core);
 void av1e_session_free_dead_bufs(struct av1e_core *core);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index c52ed5774292..ad3a2d249a91 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -282,8 +282,9 @@ static void av1e_queue_work(struct av1e_inst *inst)
 	unsigned long flags;
 
 	spin_lock_irqsave(&inst->buf_lock, flags);
+	/* Freezable, a drain is not sent while the system suspends */
 	if (!inst->closing)
-		schedule_work(&inst->work);
+		queue_work(system_freezable_wq, &inst->work);
 	spin_unlock_irqrestore(&inst->buf_lock, flags);
 }
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
index 8764d321d93a..4ae8e8f786f2 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
@@ -62,6 +62,19 @@ static bool av1e_vpu_is_cmd_succeeded(struct av1e_core *core, u32 *fail_reason)
 	return true;
 }
 
+static bool av1e_vpu_is_vpu_idle(struct av1e_core *core)
+{
+	u32 val;
+
+	val = readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_BUSY_STATUS));
+	if (val & AV1E_CONTROL_REG_VPU_BUSY_STATUS_BMSK) {
+		dev_err(core->dev, "VPU not idle (0x%x)\n", val);
+		return false;
+	}
+
+	return true;
+}
+
 static void av1e_vpu_int_enable(struct av1e_core *core)
 {
 	u32 val;
@@ -396,6 +409,63 @@ int av1e_vpu_get_vpu_info(struct av1e_core *core)
 	return 0;
 }
 
+int av1e_vpu_wakeup_vpu(struct av1e_core *core)
+{
+	/* Reprogram the TOP wrapper, its state after the collapse is not relied on */
+	av1e_vpu_init_top_regs(core);
+	av1e_vpu_int_clear(core);
+	av1e_vpu_int_unmask(core);
+
+	av1e_vpu_int_enable(core);
+	av1e_vpu_set_qtable_sfr_base(core);
+
+	if (!av1e_vpu_is_vcpu_cmd_status_free(core)) {
+		dev_err(core->dev, "VCPU not free to send WAKEUP_VPU cmd\n");
+		return -EBUSY;
+	}
+
+	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS));
+	writel(AV1E_HWIO_WAKEUP_VPU_CMD, av1e_reg(core, AV1E_CMD_COMMON_COMMAND));
+	writel(0x0, av1e_reg(core, AV1E_CONTROL_REG_VPU_REMAP_CTRL));
+	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VPU_REMAP_CORE_START));
+	av1e_vpu_host_int_req(core);
+
+	return av1e_vpu_wait_cmd_done(core, "WAKEUP_VPU");
+}
+
+/*
+ * Prepare and send the SLEEP_VPU command, then soft reset so the block can be
+ * power collapsed.
+ */
+int av1e_vpu_sleep_vpu(struct av1e_core *core)
+{
+	int ret;
+
+	av1e_vpu_int_clear(core);
+	av1e_vpu_int_disable(core);
+	av1e_vpu_int_mask(core);
+
+	if (!av1e_vpu_is_vcpu_cmd_status_free(core)) {
+		dev_err(core->dev, "VCPU not free to send SLEEP_VPU cmd\n");
+		return -EBUSY;
+	}
+
+	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS));
+	writel(AV1E_HWIO_SLEEP_VPU_CMD, av1e_reg(core, AV1E_CMD_COMMON_COMMAND));
+	av1e_vpu_host_int_req(core);
+
+	ret = av1e_vpu_wait_cmd_done(core, "SLEEP_VPU");
+	if (ret)
+		return ret;
+
+	if (!av1e_vpu_is_vpu_idle(core)) {
+		dev_err(core->dev, "VPU not halted, cannot be power collapsed\n");
+		return -EBUSY;
+	}
+
+	return av1e_vpu_soft_reset(core);
+}
+
 /*
  * Read interrupt status, clear the interrupt if raised. Called from the hard
  * IRQ handler. Exceptions return AV1E_VPU_IRQ_EXCEPTION so that the SFR is
@@ -599,8 +669,12 @@ int av1e_vpu_power_on(struct av1e_core *core)
 /*
  * The ARES resets are pulsed with the clocks off so the next cold boot starts
  * clean.
+ *
+ * Without @reset, for a power collapse (runtime suspend), the block stays out
+ * of reset: only the clocks and the GDSC are switched around SLEEP_VPU and the
+ * warm boot.
  */
-void av1e_vpu_power_off(struct av1e_core *core)
+void av1e_vpu_power_off(struct av1e_core *core, bool reset)
 {
 	int ret;
 
@@ -608,9 +682,11 @@ void av1e_vpu_power_off(struct av1e_core *core)
 
 	av1e_disable_power_domains(core);
 
-	ret = av1e_reset_controller(core);
-	if (ret)
-		dev_err(core->dev, "reset on power off failed %d\n", ret);
+	if (reset) {
+		ret = av1e_reset_controller(core);
+		if (ret)
+			dev_err(core->dev, "reset on power off failed %d\n", ret);
+	}
 
 	av1e_unset_icc_bw(core);
 }
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
index 21158121faa9..de1a9f5d3cdc 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
@@ -54,10 +54,12 @@ int av1e_vpu_init_vpu(struct av1e_core *core);
 int av1e_vpu_deinit_vpu(struct av1e_core *core);
 int av1e_vpu_abort_vpu(struct av1e_core *core);
 int av1e_vpu_get_vpu_info(struct av1e_core *core);
+int av1e_vpu_wakeup_vpu(struct av1e_core *core);
+int av1e_vpu_sleep_vpu(struct av1e_core *core);
 u32 av1e_vpu_process_interrupt(struct av1e_core *core);
 void av1e_vpu_handle_sfr(struct av1e_core *core);
 void av1e_vpu_dump_status(struct av1e_core *core);
 int av1e_vpu_power_on(struct av1e_core *core);
-void av1e_vpu_power_off(struct av1e_core *core);
+void av1e_vpu_power_off(struct av1e_core *core, bool reset);
 
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
index 366af6ef8762..acb277d6fecb 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
@@ -109,6 +109,8 @@
 #define AV1E_CONTROL_REG_VPU_REMAP_CORE_START_BMSK	0x1
 #define AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x70)
 #define AV1E_CONTROL_REG_VCPU_CMD_BUSY_STATUS_BMSK	0x1
+#define AV1E_CONTROL_REG_VPU_BUSY_STATUS		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x7c)
+#define AV1E_CONTROL_REG_VPU_BUSY_STATUS_BMSK		0x1
 #define AV1E_CONTROL_REG_RET_PRODUCT_NAME		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x90)
 #define AV1E_CONTROL_REG_RET_PRODUCT_NAME_BMSK		0xf
 #define AV1E_CONTROL_REG_RET_PRODUCT_VERSION		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x94)
-- 
2.43.0

