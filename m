Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533276;
	b=qJBjePCk0KeUbcrKGlx9heDjBoCVYZvmzqXUEc+JRqaZrqt5aazriRq/wMbCbFvIfPpu
	 VTIhFUm48lMe58YR6EXjMRwKJPEZJhBy9ldks9Bt9qIuXihh/Da4FChKx5c4okWTKSYy9
	 rXfwt41eYSd5hGU7Ptcq5GZlRQKuLWch0WBYdQxRGT03cl2dRJzWPbmh7fpBTxnM4CR50
	 sx6LKaWR9+TrGLUnWEDh5fpTklcvL21+p91/GjoJnHLukOAjxIWk6+3vLgeCrBBaxV0/3
	 KmuUKsj/22vyCmNjstz5kaQGCvD6IPLJrxESe/93TDh/B4bRAI0NXOZlkuIAh+hhhcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nE5ZyyLS4rNxA7EmdGFl17hB48rtYzfIo26xFjEFE3Y=;
	b=1/TCSXmFTPT5NOCYJLv2peoflVeBAZpODWY9H4HIv0q8ZFZEmd24fyN0NGkYLuv9yQQd
	 ykVP96zeJKYHOrlzKAK7LkUNelw4xCB/cFbDX9naxj7DCeWLiHLcu1sFssiSkwunDlXb4
	 mnccqYS7u00DmgHk/dxAeccRhn+RmeZyUV0LfoiEfgyFx0np6bELQLck4Lt/333SsfUez
	 ZgvW2wsZXNBirV6u9yvnR7432MBug/Wz6iNobG+peaS38mjD25f2+7eEnCodTgNJ0oYMD
	 cql+ylcWFJUfeQTz8FLnStmE8KD81r2YpGvpNz++V6RiJZdywg70ZY1I5OYgE2XXiAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RRyPCSPP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZvEj5AM6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E511F606A681
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E511F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RRyPCSPP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZvEj5AM6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8V0K2713778
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=nE5ZyyLS4rN
	xA7EmdGFl17hB48rtYzfIo26xFjEFE3Y=; b=RRyPCSPP2UlW5E/Rsf9L1SV6quQ
	F5oXz1uHr6w4XbtZWoUZv1+guGC6sua0+vZkKrcqU6AoFDZuLNLRGtxxnMo5DXSy
	OhOG4n/j0PhOCxkuMKRCckRzSsnEtiMR2tFfMiqGsb9McBTzoSbh1DFVE11u2lqI
	+0+tZIIPMOl8s+PEaZBFujvJdBQD+t/GoHG6uae4HK+FHUndo+XDf1E4+gyWYx6p
	lmQznZiXzd5SJRvx5KSeoWJhTAxXSQipg827CgaC6ZcxEKEux0FRH/FfHF9N4+vc
	0AUtChzCgZIPcXRADd6DLq1xdf86THnsvqMYaCQ3mBriqFFiz7RtnY7l0Ig==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxu67u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:47:54 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1b324c797so619496a12.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 10:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533274; x=1798138074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nE5ZyyLS4rNxA7EmdGFl17hB48rtYzfIo26xFjEFE3Y=;
        b=ZvEj5AM6uRLGq/OZG0bw9l5i8hQcdeHZc+kOokRqvIzLfcSuXapZG6TL3hQ4QWRd02
         ReY6acOW7OHSC15qGuanl8PRPOQYpLdHf0eYDk3YDQGS5EDiuuQJBDEcr7eb8ESZ2vV1
         HUh+CLFA+eoMgpZtomUEe5CST+vGj8Z3HMRwvDf8bnc4C09FuiFYQZ4X4KTL4jeLFrL8
         E6kpzUqIgh4aF5lUjJrEuTsETpwYkk9XqZipjYr1L3yLdgQnx7eWQuIpM5HFYIedav6v
         yeg8Ite4q0wni+W6iTcOrhCnZ7qf1XeuaYtTJ3KspgheyrBcn68E7dAw8qltD4GX0E6s
         1IfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533274; x=1798138074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nE5ZyyLS4rNxA7EmdGFl17hB48rtYzfIo26xFjEFE3Y=;
        b=tRVu3RsGXIGC84xWqGLl2qfgQJEDK/PlUeM3wSuFMvDf4h3Fk8CsAV95GEuwvwQKlU
         ni+Ea+TBrZzXJ8dFqXSUQnK+pZUjUQGteaDGKK0Avaj0DkIJvbLjpyL4x4stI6mAubLQ
         ZuWfVjZqtvVkz/OwJk/fofd8i9ml9T2H4kRPOQnXZVbYwQw+3318oQVlsJ2t0fuj8+fa
         68ud0jblST0oMsCbr0hJkJ0xEt9YlifJ5dOUo2SOhY+r7/XfVPE0Cl1ROwr0yt1pDmtm
         Syvp1mGXQ483I0A9YZtF0x3oWdhD4Pu4ZTpFpxlyMJJQfsv+Nr/Ne6zwk5vEiVj72gRh
         EL+g==
X-Forwarded-Encrypted: i=1; AL+hErGpYXQB9KxjulsVRyhQ3hIOGUWPhjjy2zlZ/eea9Wdcbnx+pjCbmoTBTx6ph5pn/3UqZi420tWQ/c0fcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7hvjiGMIeLT8yoHSN+19eifOv4ApKQbwDG7PxUnpEZQz35Cmz
	xrabWu6h78T+GDfTSz0NaHnL1TpXdWYJfG3SD++lQghIDrUT/T7AIAFEbi5iXASv2arlimVknnv
	HZWK4NG8nFVneOVum2kYFY7uXnZy2XibqQWuiL7O/UAVGSQFzxJu3Al7VowsOtQ1/Ag==
X-Gm-Gg: AZFdTZc8WbJcg6sDfQJr0UojeTRJuh4mzVWtpe8l9T5RLxjkO3mfwfHLdbUjDK9GR7g
	PfaLdRU9cdZwlEeA1aWvOseQZb9zrzGP0AtmhQjRGO+cCcwGAJWwFIaN2PZl0V2wqT1ZHJIURct
	qjPpulUowYv+nY46+PinXIeiUgC1OR/OlBdfMWOtjh08Pbr7a2lF6d75qcltNG8aWyCjF+lHVX6
	MKASeRj4Gwg7QJiTPoF+gMpTBaVR4nW8LWM8Sk+J/pW+FFVtFP40EqaeZmLpl4kcJHUlXF9e18e
	Qmf7kbubENVfwzIH9zIL85svdJr8FWCvFdXd5ZVDSOmFf27eh+SbtA5cNDs3vZVOFjxuakDlXVt
	mcjDGM26r1/fBQokn59ER/2x0kndgtFksx+W7cvFBx9oOCon4guitTC5N5tmQeGLuymxxCZkRhc
	cUAtZYzLsdmXrl
X-Received: by 2002:a17:903:46cd:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f5492c223amr24723885ad.57.1797533273660;
        Thu, 17 Dec 2026 10:47:53 -0800 (PST)
X-Received: by 2002:a17:903:46cd:b0:2ef:f3fc:e610 with SMTP id d9443c01a7336-2f5492c223amr24723595ad.57.1797533273022;
        Thu, 17 Dec 2026 10:47:53 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:47:52 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 08/36] media: qcom: av1e: Power the core on at first open
Date: Fri, 18 Dec 2026 00:15:56 +0530
Message-ID: <20261217184700.2460913-9-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242e5b cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=ie-SB7OrPVMjRQFAXuQA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: V6T4k4bndDsTd4SxHuaZP0wz2CAqRXcl
X-Proofpoint-GUID: V6T4k4bndDsTd4SxHuaZP0wz2CAqRXcl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX7UyLPpXPX542
 /K+8umN+m3cLaq8Y8FLHwUoz28jR52y+8azGpLCBW+8QCkkFp9t+gAyX46ndF9T0VbFJr57cDhw
 llPkDO0ZzXqeCyvbMzs3X6H4evJbrGWdbtVWuYKiT8cEVmepKpfgOs005cLYcftWfn91yr7V/o6
 Moa8DWW9dkb+9LZK7Kc0qc61em/h2c1jMfBQVRC6x80Xz72PtPTX/shIjmITsbToAId8fdF8uH/
 tAs4vNem7Ok5qbrZcDuYSuKQxHHmegL/jME3Qde45mixcB79/ZNFjr4Ka18bSmC1+zdxuDXsLCa
 ZadRQvaitNbcETHWHDNfOu4nXS5JxE+tpwtHVOGdUrHf7R2QJ1kUeVht3og5qPhYhbCqU97/7KQ
 leWlm5tYPSV+Db1DDbORrgV1SirI3qFR7xXftxuVcPrKIkPmh4vLP3hAlc3op/AmRkFQOd7dhW/
 FB0msSxtzp9W8C+ZDxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX0W8RbD6Axm4v
 ou2Vp0JoJ4IWPD9/WJFVlZGdd87/CLzSPIFRmHNH2XAj4c680efeKlBzOi+xfYW3TUUdBUiptIC
 +HIdr+Mp4NMf5uqt5393w/Ej+hSPNQo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Add the resource handling and power the core on when the device is
opened for the first time: bandwidth vote, MMCX/MXC level through the
OPP table, the AV1ECC core GDSC, then the clocks. The block registers are
only accessible once all of these are on. Program the wrapper TOP
registers and read the hardware version.

The core stays on until the device is removed. Power off pulses the
block resets with the clocks off so the next power on starts clean.

The bandwidth and the core clock are voted at their maximum for now.
These maxima differ between SoCs, so they come with the first per-SoC
match data, for Glymur (Mahua uses the same node).

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/Makefile     |   7 +-
 drivers/media/platform/qcom/av1e/av1e_core.c  |  81 ++++++++++++
 drivers/media/platform/qcom/av1e/av1e_core.h  |  39 ++++++
 drivers/media/platform/qcom/av1e/av1e_probe.c |  16 +++
 .../media/platform/qcom/av1e/av1e_resources.c | 115 ++++++++++++++++++
 .../media/platform/qcom/av1e/av1e_resources.h |  19 +++
 drivers/media/platform/qcom/av1e/av1e_vidc.c  |   6 +
 .../platform/qcom/av1e/av1e_vpu_common.c      | 106 ++++++++++++++++
 .../platform/qcom/av1e/av1e_vpu_common.h      |  17 +++
 .../qcom/av1e/av1e_vpu_register_defines.h     |  76 ++++++++++++
 10 files changed, 480 insertions(+), 2 deletions(-)
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_core.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_resources.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_resources.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vpu_common.c
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vpu_common.h
 create mode 100644 drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h

diff --git a/drivers/media/platform/qcom/av1e/Makefile b/drivers/media/platform/qcom/av1e/Makefile
index deb8de9474da..d3d5745e5ddb 100644
--- a/drivers/media/platform/qcom/av1e/Makefile
+++ b/drivers/media/platform/qcom/av1e/Makefile
@@ -1,7 +1,10 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-av1e-y += av1e_firmware.o \
+qcom-av1e-y += av1e_core.o \
+             av1e_firmware.o \
              av1e_probe.o \
+             av1e_resources.o \
              av1e_session.o \
-             av1e_vidc.o
+             av1e_vidc.o \
+             av1e_vpu_common.o
 
 obj-$(CONFIG_VIDEO_QCOM_AV1E) += qcom-av1e.o
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
new file mode 100644
index 000000000000..576a48c0553a
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * AV1E core bring-up and tear-down.
+ *
+ * av1e_core_init() is called on first open and brings the core up,
+ * av1e_core_deinit() undoes it at remove.
+ */
+
+#include "av1e_core.h"
+#include "av1e_vpu_common.h"
+
+static int av1e_core_power_on(struct av1e_core *core)
+{
+	int ret;
+
+	if (core->powered)
+		return 0;
+
+	ret = av1e_vpu_power_on(core);
+	if (!ret)
+		WRITE_ONCE(core->powered, true);
+
+	return ret;
+}
+
+static void av1e_core_power_off(struct av1e_core *core)
+{
+	if (!core->powered)
+		return;
+
+	WRITE_ONCE(core->powered, false);
+	av1e_vpu_power_off(core);
+}
+
+/*
+ * Boot the core on first open. Resources and the TZ PAS context are set up
+ * at probe.
+ */
+int av1e_core_init(struct av1e_core *core)
+{
+	int ret = 0;
+
+	mutex_lock(&core->lock);
+	if (core->removed) {
+		ret = -ENODEV;
+		goto exit;
+	} else if (core->state == AV1E_CORE_INIT) {
+		goto exit;
+	}
+
+	ret = av1e_core_power_on(core);
+	if (ret)
+		goto exit;
+
+	av1e_vpu_init_top_regs(core);
+
+	core->state = AV1E_CORE_INIT;
+exit:
+	mutex_unlock(&core->lock);
+
+	return ret;
+}
+
+/*
+ * Only called at remove. Instances may still be open, they only get to
+ * close.
+ */
+void av1e_core_deinit(struct av1e_core *core)
+{
+	mutex_lock(&core->lock);
+	core->removed = true;
+	if (core->state != AV1E_CORE_DEINIT) {
+		av1e_core_power_off(core);
+		core->state = AV1E_CORE_DEINIT;
+	}
+	mutex_unlock(&core->lock);
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_core.h b/drivers/media/platform/qcom/av1e/av1e_core.h
index a4c4fdad51c0..0c519cfe2ba8 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.h
+++ b/drivers/media/platform/qcom/av1e/av1e_core.h
@@ -7,6 +7,7 @@
 #define __AV1E_CORE_H__
 
 #include <linux/dma-mapping.h>
+#include <linux/mutex.h>
 #include <linux/reset.h>
 #include <media/v4l2-device.h>
 
@@ -16,6 +17,17 @@ struct icc_bulk_data;
 struct iommu_domain;
 struct qcom_pas_context;
 
+/* enum av1e_core_state - core life cycle */
+enum av1e_core_state {
+	AV1E_CORE_DEINIT,
+	AV1E_CORE_INIT,
+};
+
+/* struct av1e_vpu_info - VPU identification read at boot, kept for logging */
+struct av1e_vpu_info {
+	u32 hw_version;
+};
+
 /* Clocks, named in av1e_clk_names[] */
 #define AV1E_NUM_CLKS				10
 
@@ -29,6 +41,17 @@ enum av1e_icc_path {
 	AV1E_NUM_ICC,
 };
 
+/*
+ * struct av1e_soc_data - per-SoC data, from the DT match
+ *
+ * @max_core_clk: core clock at the top OPP
+ * @ddr_max_kbps: peak DDR bandwidth vote
+ */
+struct av1e_soc_data {
+	unsigned long max_core_clk;
+	u32 ddr_max_kbps;
+};
+
 /*
  * struct av1e_core - AV1E core
  *
@@ -36,6 +59,7 @@ enum av1e_icc_path {
  * @ubwc_base: UBWC_RD block (DT "ubwc-rd", wrapper offset 0x40000)
  * @ps_base: Wave6 PS block (DT "ps", wrapper offset 0x100000). The register
  *	offsets are all relative to the wrapper.
+ * @soc: per-SoC data
  * @icc_tbl: interconnect paths, indexed by enum av1e_icc_path
  * @clock_tbl/@clk_count: clocks named in av1e_clk_names[]
  * @resets: block resets named in av1e_reset_names[]
@@ -44,6 +68,12 @@ enum av1e_icc_path {
  *	carveout mapping when Linux owns the SMMU (EL2). NULL otherwise.
  * @fw_iommu_domain: @fw_dev IOMMU domain, carveout mapped at IOVA 0
  * @pas_ctx: TZ PAS context for the firmware image
+ * @lock: serialises core init/deinit.
+ * @state: written under @lock.
+ * @removed: the platform device is gone, under @lock. The core itself lives
+ *	until the last file is closed (@v4l2_dev release), but the hardware
+ *	must not be touched again.
+ * @powered: av1e_vpu_power_on() is in effect, under @lock.
  */
 struct av1e_core {
 	struct device *dev;
@@ -52,6 +82,7 @@ struct av1e_core {
 	void __iomem *ps_base;
 	struct v4l2_device v4l2_dev;
 	struct video_device *vdev_enc;
+	const struct av1e_soc_data *soc;
 	struct icc_bulk_data *icc_tbl;
 	struct clk_bulk_data *clock_tbl;
 	u32 clk_count;
@@ -61,6 +92,14 @@ struct av1e_core {
 	struct device *fw_dev;
 	struct iommu_domain *fw_iommu_domain;
 	struct qcom_pas_context *pas_ctx;
+	struct mutex lock;		/* see @lock */
+	enum av1e_core_state state;
+	bool removed;
+	bool powered;
+	struct av1e_vpu_info vpu_info;
 };
 
+int av1e_core_init(struct av1e_core *core);
+void av1e_core_deinit(struct av1e_core *core);
+
 #endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_probe.c b/drivers/media/platform/qcom/av1e/av1e_probe.c
index d245d5299832..6ed7cbbd0def 100644
--- a/drivers/media/platform/qcom/av1e/av1e_probe.c
+++ b/drivers/media/platform/qcom/av1e/av1e_probe.c
@@ -195,6 +195,7 @@ static void av1e_v4l2_release(struct v4l2_device *v4l2_dev)
 {
 	struct av1e_core *core = container_of(v4l2_dev, struct av1e_core, v4l2_dev);
 
+	mutex_destroy(&core->lock);
 	kfree(core);
 }
 
@@ -208,6 +209,8 @@ static void av1e_remove(struct platform_device *pdev)
 	/* No new open or ioctl, files already open only get to close */
 	video_unregister_device(core->vdev_enc);
 
+	av1e_core_deinit(core);
+
 	v4l2_device_unregister(&core->v4l2_dev);
 
 	av1e_fw_deinit(core);
@@ -230,10 +233,15 @@ static int av1e_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	core->dev = dev;
 
+	core->state = AV1E_CORE_DEINIT;
+	mutex_init(&core->lock);
+
 	ret = av1e_map_registers(pdev, core);
 	if (ret)
 		goto err_free;
 
+	core->soc = of_device_get_match_data(dev);
+
 	ret = av1e_init_icc(core);
 	if (ret)
 		goto err_free;
@@ -288,14 +296,22 @@ static int av1e_probe(struct platform_device *pdev)
 err_fw_deinit:
 	av1e_fw_deinit(core);
 err_free:
+	mutex_destroy(&core->lock);
 	kfree(core);
 
 	return ret;
 }
 
+static const struct av1e_soc_data glymur_soc = {
+	.max_core_clk = 600000000,
+	/* 5800000000 bytes/s */
+	.ddr_max_kbps = 5800000,
+};
+
 static const struct of_device_id av1e_dt_match[] = {
 	{
 		.compatible = "qcom,glymur-av1e",
+		.data = &glymur_soc,
 	},
 	{ },
 };
diff --git a/drivers/media/platform/qcom/av1e/av1e_resources.c b/drivers/media/platform/qcom/av1e/av1e_resources.c
new file mode 100644
index 000000000000..3cc90ade16b6
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_resources.c
@@ -0,0 +1,115 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/* Clock, power domain, interconnect and reset handling */
+
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/interconnect.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
+#include <linux/pm_runtime.h>
+#include <linux/reset.h>
+
+#include "av1e_core.h"
+#include "av1e_resources.h"
+
+/* Register access path vote, in kBps */
+#define AV1E_CPU_CFG_KBPS			1000
+
+static int av1e_icc_vote(struct av1e_core *core, u32 cfg_kbps, u32 ddr_kbps)
+{
+	core->icc_tbl[AV1E_ICC_CPU_CFG].avg_bw = cfg_kbps;
+	core->icc_tbl[AV1E_ICC_CPU_CFG].peak_bw = cfg_kbps;
+	core->icc_tbl[AV1E_ICC_VIDEO_MEM].avg_bw = ddr_kbps;
+	core->icc_tbl[AV1E_ICC_VIDEO_MEM].peak_bw = ddr_kbps;
+
+	return icc_bulk_set_bw(AV1E_NUM_ICC, core->icc_tbl);
+}
+
+int av1e_set_icc_bw(struct av1e_core *core)
+{
+	return av1e_icc_vote(core, AV1E_CPU_CFG_KBPS, core->soc->ddr_max_kbps);
+}
+
+int av1e_unset_icc_bw(struct av1e_core *core)
+{
+	return av1e_icc_vote(core, 0, 0);
+}
+
+int av1e_prepare_enable_clocks(struct av1e_core *core)
+{
+	return clk_bulk_prepare_enable(core->clk_count, core->clock_tbl);
+}
+
+void av1e_disable_unprepare_clocks(struct av1e_core *core)
+{
+	clk_bulk_disable_unprepare(core->clk_count, core->clock_tbl);
+}
+
+/*
+ * The lowest OPP at or above @freq, the highest one past the table. The table
+ * has a rate per clock, @freq is the one of the first (core) clock.
+ */
+static struct dev_pm_opp *av1e_find_opp(struct device *dev, unsigned long freq)
+{
+	struct dev_pm_opp *opp = dev_pm_opp_find_freq_ceil_indexed(dev, &freq, 0);
+
+	if (PTR_ERR(opp) == -ERANGE)
+		opp = dev_pm_opp_find_freq_floor_indexed(dev, &freq, 0);
+
+	return opp;
+}
+
+static int av1e_opp_set_rate(struct device *dev, unsigned long freq)
+{
+	struct dev_pm_opp *opp __free(put_opp) = av1e_find_opp(dev, freq);
+
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	return dev_pm_opp_set_opp(dev, opp);
+}
+
+/*
+ * MMCX/MXC are linked to the device (PD_FLAG_DEV_LINK_ON) and on while it is
+ * active, the OPP votes their level. The AV1ECC core GDSC is switched by
+ * hand.
+ */
+int av1e_enable_power_domains(struct av1e_core *core)
+{
+	int ret;
+
+	ret = av1e_opp_set_rate(core->dev, core->soc->max_core_clk);
+	if (ret)
+		return ret;
+
+	ret = pm_runtime_resume_and_get(core->pd_dev);
+	if (ret)
+		av1e_opp_set_rate(core->dev, 0);
+
+	return ret;
+}
+
+void av1e_disable_power_domains(struct av1e_core *core)
+{
+	av1e_opp_set_rate(core->dev, 0);
+	pm_runtime_put_sync(core->pd_dev);
+}
+
+/* AV1ECC ARES / GCC_AV1E_BCR: put the block in a known state for the next boot. */
+int av1e_reset_controller(struct av1e_core *core)
+{
+	u32 rst_count = AV1E_NUM_RESETS;
+	int ret;
+
+	ret = reset_control_bulk_assert(rst_count, core->resets);
+	if (ret)
+		return ret;
+
+	usleep_range(400, 500);
+
+	return reset_control_bulk_deassert(rst_count, core->resets);
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_resources.h b/drivers/media/platform/qcom/av1e/av1e_resources.h
new file mode 100644
index 000000000000..6fb3828c12c1
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_resources.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_RESOURCES_H__
+#define __AV1E_RESOURCES_H__
+
+struct av1e_core;
+
+int av1e_set_icc_bw(struct av1e_core *core);
+int av1e_unset_icc_bw(struct av1e_core *core);
+int av1e_enable_power_domains(struct av1e_core *core);
+void av1e_disable_power_domains(struct av1e_core *core);
+int av1e_prepare_enable_clocks(struct av1e_core *core);
+void av1e_disable_unprepare_clocks(struct av1e_core *core);
+int av1e_reset_controller(struct av1e_core *core);
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_vidc.c b/drivers/media/platform/qcom/av1e/av1e_vidc.c
index a749f1241c73..62c11391b6b2 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vidc.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vidc.c
@@ -288,6 +288,12 @@ static int av1e_open(struct file *filp)
 	struct av1e_inst *inst;
 	int ret;
 
+	ret = av1e_core_init(core);
+	if (ret) {
+		dev_err(core->dev, "core init failed %d\n", ret);
+		return ret;
+	}
+
 	inst = kzalloc_obj(*inst);
 	if (!inst)
 		return -ENOMEM;
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
new file mode 100644
index 000000000000..05bba0311e89
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
@@ -0,0 +1,106 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/* AV1E wrapper and Wave6 VPU register programming */
+
+#include <linux/bitfield.h>
+#include <linux/io.h>
+
+#include "av1e_core.h"
+#include "av1e_resources.h"
+#include "av1e_vpu_common.h"
+#include "av1e_vpu_register_defines.h"
+
+static void __iomem *av1e_reg(struct av1e_core *core, u32 offset)
+{
+	if (offset >= AV1E_WRAPPER_TOP_PS_AV1E_BASE)
+		return core->ps_base + offset - AV1E_WRAPPER_TOP_PS_AV1E_BASE;
+	if (offset >= AV1E_WRAPPER_TOP_AV1E_UBWC_RD_BASE)
+		return core->ubwc_base + offset - AV1E_WRAPPER_TOP_AV1E_UBWC_RD_BASE;
+
+	return core->reg_base + offset;
+}
+
+void av1e_vpu_init_top_regs(struct av1e_core *core)
+{
+	struct av1e_vpu_info *info = &core->vpu_info;
+	u32 val;
+
+	val = readl(av1e_reg(core, AV1E_TOP_AV1E_HW_VERSION));
+	info->hw_version = val;
+	dev_dbg(core->dev, "HW version %u.%u step %u\n",
+		(u32)FIELD_GET(AV1E_TOP_AV1E_HW_VERSION_MAJOR_BMSK, val),
+		(u32)FIELD_GET(AV1E_TOP_AV1E_HW_VERSION_MINOR_BMSK, val),
+		(u32)FIELD_GET(AV1E_TOP_AV1E_HW_VERSION_STEP_BMSK, val));
+
+	val = readl(av1e_reg(core, AV1E_TOP_WAVE6_VPU_STATUS));
+	dev_dbg(core->dev, "WAVE6_VPU_STATUS 0x%x\n", val);
+
+	val = readl(av1e_reg(core, AV1E_TOP_AV1E_ERR_INFO));
+	dev_dbg(core->dev, "AV1E_ERR_INFO 0x%x\n", val);
+
+	val = readl(av1e_reg(core, AV1E_TOP_AV1E_DEBUG_CTRL));
+	val |= AV1E_TOP_AV1E_DEBUG_CTRL_DEBUG_EN_BMSK;
+	writel(val, av1e_reg(core, AV1E_TOP_AV1E_DEBUG_CTRL));
+
+	/* Only WAVE6VPU is serviced, av1e_vpu_int_unmask() turns it on */
+	writel(0x3ff, av1e_reg(core, AV1E_TOP_AV1E_IRQ_CLR));
+	writel(0, av1e_reg(core, AV1E_TOP_AV1E_IRQ_MASK));
+
+	dev_dbg(core->dev, "IRQ_STATUS 0x%x BURST_BREAKUP 0x%x NOC_CFG 0x%x\n",
+		readl(av1e_reg(core, AV1E_TOP_AV1E_IRQ_STATUS)),
+		readl(av1e_reg(core, AV1E_TOP_AV1E_AXI_BURST_BREAKUP)),
+		readl(av1e_reg(core, AV1E_TOP_AV1E_NOC_CFG)));
+}
+
+/*
+ * Bus vote, MMCX/MXC rails, OPP, AV1ECC core GDSC, then clocks. The block
+ * registers are only accessible once all of these are on.
+ */
+int av1e_vpu_power_on(struct av1e_core *core)
+{
+	int ret;
+
+	/* icc_bulk_set_bw() does not undo the paths it already set */
+	ret = av1e_set_icc_bw(core);
+	if (ret)
+		goto err_unvote_icc;
+
+	ret = av1e_enable_power_domains(core);
+	if (ret)
+		goto err_unvote_icc;
+
+	ret = av1e_prepare_enable_clocks(core);
+	if (ret)
+		goto err_disable_power_domains;
+
+	return 0;
+
+err_disable_power_domains:
+	av1e_disable_power_domains(core);
+err_unvote_icc:
+	av1e_unset_icc_bw(core);
+
+	return ret;
+}
+
+/*
+ * The ARES resets are pulsed with the clocks off so the next cold boot starts
+ * clean.
+ */
+void av1e_vpu_power_off(struct av1e_core *core)
+{
+	int ret;
+
+	av1e_disable_unprepare_clocks(core);
+
+	av1e_disable_power_domains(core);
+
+	ret = av1e_reset_controller(core);
+	if (ret)
+		dev_err(core->dev, "reset on power off failed %d\n", ret);
+
+	av1e_unset_icc_bw(core);
+}
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
new file mode 100644
index 000000000000..667239e422f6
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __AV1E_VPU_COMMON_H__
+#define __AV1E_VPU_COMMON_H__
+
+#include <linux/types.h>
+
+struct av1e_core;
+
+void av1e_vpu_init_top_regs(struct av1e_core *core);
+int av1e_vpu_power_on(struct av1e_core *core);
+void av1e_vpu_power_off(struct av1e_core *core);
+
+#endif
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
new file mode 100644
index 000000000000..c6e88d41eecb
--- /dev/null
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
@@ -0,0 +1,76 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * AV1E (Wave6 + Qualcomm wrapper) register map.
+ */
+
+#ifndef __AV1E_VPU_REGISTER_DEFINES_H__
+#define __AV1E_VPU_REGISTER_DEFINES_H__
+
+#define AV1E_WRAPPER_TOP_AV1E_TOP_BASE			0x1000
+#define AV1E_TOP_AV1E_HW_VERSION			(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x0)
+#define AV1E_TOP_AV1E_HW_VERSION_MAJOR_BMSK		0xff0000
+#define AV1E_TOP_AV1E_HW_VERSION_MINOR_BMSK		0xff00
+#define AV1E_TOP_AV1E_HW_VERSION_STEP_BMSK		0xff
+#define AV1E_TOP_WAVE6_VPU_STATUS			(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x4)
+#define AV1E_TOP_WAVE6_VPU_STATUS_VPU_IDLE_BMSK		0x4
+#define AV1E_TOP_WAVE6_VPU_STATUS_FW_RST_ONGOING_BMSK	0x1
+#define AV1E_TOP_AV1E_ERR_INFO				(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0xc)
+#define AV1E_TOP_AV1E_ERR_INFO_CLIENT_WRITE_MID_BMSK	0xff000000
+#define AV1E_TOP_AV1E_ERR_INFO_AXI_WRESP_BMSK		0x60000
+#define AV1E_TOP_AV1E_ERR_INFO_AXI_WRITE_ERR_DETECT_BMSK	0x10000
+#define AV1E_TOP_AV1E_ERR_INFO_CLIENT_READ_MID_BMSK	0xff00
+#define AV1E_TOP_AV1E_ERR_INFO_AXI_RRESP_BMSK		0x6
+#define AV1E_TOP_AV1E_ERR_INFO_AXI_READ_ERR_DETECT_BMSK	0x1
+#define AV1E_TOP_AV1E_DEBUG_CTRL			(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x20)
+#define AV1E_TOP_AV1E_DEBUG_CTRL_DEBUG_EN_BMSK		0x1000000
+#define AV1E_TOP_AV1E_DEBUG_CTRL_DEBUG_SEL_BMSK		0xffffff
+#define AV1E_TOP_AV1E_IRQ_CLR				(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x2c)
+#define AV1E_TOP_AV1E_IRQ_CLR_AXIDATAVIOL_CLR_BMSK	0x200
+#define AV1E_TOP_AV1E_IRQ_CLR_AXIADDRVIOL_CLR_BMSK	0x100
+#define AV1E_TOP_AV1E_IRQ_CLR_APBADDRVIOL_CLR_BMSK	0x80
+#define AV1E_TOP_AV1E_IRQ_CLR_UBWC_BUSRD_CLR_BMSK	0x40
+#define AV1E_TOP_AV1E_IRQ_CLR_AXIWRESP_SLVERR_CLR_BMSK	0x20
+#define AV1E_TOP_AV1E_IRQ_CLR_AXIWRESP_DECERR_CLR_BMSK	0x10
+#define AV1E_TOP_AV1E_IRQ_CLR_AXIRRESP_SLVERR_CLR_BMSK	0x8
+#define AV1E_TOP_AV1E_IRQ_CLR_AXIRRESP_DECERR_CLR_BMSK	0x4
+#define AV1E_TOP_AV1E_IRQ_CLR_AV1ENOC_CLR_BMSK		0x2
+#define AV1E_TOP_AV1E_IRQ_CLR_WAVE6VPU_CLR_BMSK		0x1
+#define AV1E_TOP_AV1E_IRQ_MASK				(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x30)
+#define AV1E_TOP_AV1E_IRQ_MASK_AXIDATAVIOL_MASK_BMSK	0x200
+#define AV1E_TOP_AV1E_IRQ_MASK_AXIADDRVIOL_MASK_BMSK	0x100
+#define AV1E_TOP_AV1E_IRQ_MASK_APBADDRVIOL_MASK_BMSK	0x80
+#define AV1E_TOP_AV1E_IRQ_MASK_UBWC_BUSRD_MASK_BMSK	0x40
+#define AV1E_TOP_AV1E_IRQ_MASK_AXIWRESP_SLVERR_MASK_BMSK	0x20
+#define AV1E_TOP_AV1E_IRQ_MASK_AXIWRESP_DECERR_MASK_BMSK	0x10
+#define AV1E_TOP_AV1E_IRQ_MASK_AXIRRESP_SLVERR_MASK_BMSK	0x8
+#define AV1E_TOP_AV1E_IRQ_MASK_AXIRRESP_DECERR_MASK_BMSK	0x4
+#define AV1E_TOP_AV1E_IRQ_MASK_AV1ENOC_MASK_BMSK	0x2
+#define AV1E_TOP_AV1E_IRQ_MASK_WAVE6VPU_MASK_BMSK	0x1
+#define AV1E_TOP_AV1E_IRQ_STATUS			(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x38)
+#define AV1E_TOP_AV1E_IRQ_STATUS_AXIDATAVIOL_IRQ_BMSK	0x200
+#define AV1E_TOP_AV1E_IRQ_STATUS_AXIADDRVIOL_IRQ_BMSK	0x100
+#define AV1E_TOP_AV1E_IRQ_STATUS_APBADDRVIOL_IRQ_BMSK	0x80
+#define AV1E_TOP_AV1E_IRQ_STATUS_UBWC_BUSRD_IRQ_BMSK	0x40
+#define AV1E_TOP_AV1E_IRQ_STATUS_AXIWRESP_SLVERR_IRQ_BMSK	0x20
+#define AV1E_TOP_AV1E_IRQ_STATUS_AXIWRESP_DECERR_IRQ_BMSK	0x10
+#define AV1E_TOP_AV1E_IRQ_STATUS_AXIRRESP_SLVERR_IRQ_BMSK	0x8
+#define AV1E_TOP_AV1E_IRQ_STATUS_AXIRRESP_DECERR_IRQ_BMSK	0x4
+#define AV1E_TOP_AV1E_IRQ_STATUS_AV1ENOC_IRQ_BMSK	0x2
+#define AV1E_TOP_AV1E_IRQ_STATUS_WAVE6VPU_IRQ_BMSK	0x1
+#define AV1E_TOP_AV1E_AXI_BURST_BREAKUP			(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x44)
+#define AV1E_TOP_AV1E_AXI_BURST_BREAKUP_WR_EN_BMSK	0x10000
+#define AV1E_TOP_AV1E_AXI_BURST_BREAKUP_RD_EN_BMSK	0x1
+#define AV1E_TOP_AV1E_NOC_CFG				(AV1E_WRAPPER_TOP_AV1E_TOP_BASE + 0x48)
+#define AV1E_TOP_AV1E_NOC_CFG_CACHEABLE_BMSK		0x200
+#define AV1E_TOP_AV1E_NOC_CFG_NON_SECURE_BMSK		0x100
+#define AV1E_TOP_AV1E_NOC_CFG_TOPO_ID_BMSK		0x1f
+
+#define AV1E_WRAPPER_TOP_AV1E_UBWC_RD_BASE		0x40000
+
+#define AV1E_WRAPPER_TOP_PS_AV1E_BASE			0x100000
+
+#endif
-- 
2.43.0

