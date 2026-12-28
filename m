Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436349;
	b=ZPLOnpQ7IbWUeVg7Aovij3rmjFFpRTcbwvFnzcMTFtM9OmSWC4Wupbrq9EGH5mrrbaYO
	 99I53xbZEBDvrRsf+ePyn0akrY4kDINCCAQqFY2ScPL5hsI27NgkRQ27ksKUyvsmQLetX
	 RR1V+qORyVxXbswJ26v8xMB3Pia/X6AdSDOSG9txpbnQewuymPsIVfq3PZ5AcslM9QTzR
	 UwnCrDHkHDrPduBvnTOw57gAm8OoCFocnDyzafCBkTZdV7Oek/5RkprkYQ44dB448WvQ2
	 NYbcKmtcctVy6ar4DspMesY/bc28vjNTUoPQywE3NV6DtLbbfL3CbZ1YjkjMupQkwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ImZkGfw7eszXwrc+qHp9ZOMxK+wzqjjc7LBsGk0HAPM=;
	b=hgTtz09ooVbIcZoJ409Q+gnoWWpoqs3t6tM74QzeOXwpRpaRTbh8rhv4weoyVijeWc6W
	 NPa6pG++jDVgkvtLKLA5Ut+T5MzlV9Ms0iA0DEZU+ETH57Kldp2G/O3a07CeQ/zQOaLV4
	 gnOvMBzNlxL0yo8dlPIxgzDwsqnOSNPlFGCFCK/zmVSPA7adIYzJgwd9VlJeS36R98Luj
	 Zvh47H+CvCUKufyOo9XDgmMEzHPiWJKB8KWTrjsTiSr3rSQa0kGN1s/mdJ+QbQSP/57wi
	 6LUnTkPceMpxtJo011A3w6JMldiXvwTZjZOLncOalSokctMuZ6nwsx0D7TOix44wZ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvMc1jTb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVkDwsI8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B493B606A685
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B493B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvMc1jTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVkDwsI8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pZri1583671
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImZkGfw7eszXwrc+qHp9ZOMxK+wzqjjc7LBsGk0HAPM=; b=PvMc1jTb6RHl/uYR
	xZtCDWaMUP9QmAQ+jONUNfD+DPD7YKMeQeGtM3xXXFPZi01iacSjrotucdQqGppe
	BDT3v3lU/x6cbYi/4WoyEUuHqDxzaW2Dy1sIyEcKxzzfFmnE9/Nw/jS4ozL21OeB
	PYmsjAjViJXBvpnuW1Qa1AyGou895Gb/zivgWGJvWrIuedeuRaYJK6Wxl8eUhJrr
	VTgU6j/poYgL2nZzDty4fUyTOsdwGD2L3xkEitYO4UzEo+tzit/Z0Pn7aQzahoO6
	1Oh+gZp5hcQ17lS5UexBspPqtFl2xfnFN/A38NZGm1Z+lQpTdL1cjHeYlQgHYY/V
	oepAuA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7m1ns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:39:06 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd97f89731so3076595a12.1
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436345; x=1799041145; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImZkGfw7eszXwrc+qHp9ZOMxK+wzqjjc7LBsGk0HAPM=;
        b=gVkDwsI8LIIGWVDf61FIS/a0FvaHyHQpsIEg55eF9D+bUiixQdBSMe66Z3da4+6ZWh
         /9Iz/dzZx1uWaQ2frQ8+RYduvHhijyRFt/1P0ZgqcCVEDqAhuJ+Bv38IHx7EJgfHjBeu
         1dNSZg1AjLnNSRS6K3TF+zyZF41K0qgWdrPUQ90zb/auThfTl6j7KnxYhTsGXs/GLrRN
         1F7T46pCeZ1qSW+1t3qD2GQrou3ASOvu5jlFiLYJMvhCm1pqHRT0BlFowUQlWVNStowi
         r9Ee7m2keMQ38Moo1zGma3oKdcxUdrUn6rNLwllWyEWzKYAkAdAh9FMFcwEWK+ZDmfyq
         r51A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436346; x=1799041146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImZkGfw7eszXwrc+qHp9ZOMxK+wzqjjc7LBsGk0HAPM=;
        b=yKDBuUEwrtr+0SGvD/xjPEKlvuAn65fOK67JgHhWgbtEXSbEuhIumeGk8Qm1kGbtrq
         L7Z5swWItDCt8VCjPyc+NfjFOpAmvK8JEVM0tMi87RZUXibWsg60y5pJFTRz0B80foXR
         OsUfBs/ppyHA31jOURNgYizDK8LlVDiF1vfZOxRsR2QJWjOnDrhJupM9qnd4qJplilUc
         hHCKk233aeXH534QtV1bASMoNdYzzx+j7E0ZkJb0eUrWeYzflHB2Z8044AGOYApkEP+O
         tP24sM2DieUpCngqRMRoHYFgFzzRBjwBEHQcIfx3BAdFiWy+qvbdkU26mMylyAFtyN5Q
         zOzQ==
X-Forwarded-Encrypted: i=1; AL+hErHgabqUYqMDPp0dRV8dpovytbB1RJRnxWPmXZq+O+CWQIkCZoQYodmCiXCAXx6YAKc8UIpyJCGRgnAbAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuxtekmi3BFYpgF/M4kHWdTC4N43T43x2/dKcOiyJ/52c0zUlU
	vt/ApBNGtsGvvEcfPiDN6afVFf2PdLShwk/2xz/T+HigTA2BMAMwCgOHhfLOlry3P9PWfy7GxyQ
	tIN4mZaSLJRMd5XRzwJPpZP5R9Jfj1jRsjTBzL+54Lkxenrg0CQbGJXjLogleHIFCuA==
X-Gm-Gg: AZFdTZe63tZs3EqxntRO10cmtmZ5tBJekDIHFQZ8Jv8t8SfjyXnoJSQCIcBf0F9XvRW
	04R1yU0DGIt27nym/IsLrFoMRmBA7CHDzVAuWmYjc/Ly4lqwSGQbJVO+CsDPJ92teKtU8tXh5Aj
	G2CGONX86bNdoQNAozMCMIPMbzIreUUhCpF1XDs1O1f62R19RhaEpfRz6bX/OtVdNaVk+QOBFbO
	BmvLmaGDcy58wNC3G+vWqU+mrflJXVEVqRzsHsHeo0feV1e8DD0M99xTWyMa9WzPKUjWYBlPrS3
	HAKroBGcPYGUS8tCefsx39IjVW75WRSDHzHE4VqOTo0UbS15YFekuArKM35EaVYb5ZBk+l8zN6P
	MdIy946Fqdry35zgcOgxlGbjiYF9c7O6aG/Fy8tktFmy2Lbg/Y2PcXDiMxsepbdjWEZFMCA1PtF
	+z9amxG0utrZRGQqs=
X-Received: by 2002:a17:90b:4a90:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3bbbb8db03amr11592937a91.41.1798436344917;
        Sun, 27 Dec 2026 21:39:04 -0800 (PST)
X-Received: by 2002:a17:90b:4a90:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3bbbb8db03amr11592863a91.41.1798436343617;
        Sun, 27 Dec 2026 21:39:03 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:39:03 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:52 +0530
Subject: [PATCH v5 21/26] accel/qda: Add Audio protection domain attach and
 its remote heap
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
Message-Id: <20261228-qda-v2-v5-21-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        andersson@kernel.org, rob.clark@oss.qualcomm.com,
        lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
        sandheep@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Tomeu Vizoso <tomeu@tomeuvizoso.net>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=15493;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=sATxfc0YTT5/fqXOcsC+j1vonsj0pKWzNgWfCpY3row=;
 b=p3nMWnYnQaBVB5UUuOS+0aifE8bOdn69C2q7Z/JcYo73IGL5YYaps0yN0VJWwl646WKtbBZwC
 5BwDgv59ZSZB6EYjtGTALkk6ZXQfb+fq4zUZyH6A9eCwKG4X554Rsno
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-GUID: jDBCsNghh4NlBvup-3mQSbqmniJhNOoH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX0LwkRn2jKx44
 8Ew39oLtn9X3zBy8hMzADDBp5txJ47kXuI6IIYV4j+7SIHdOBRfNaYz4TiTfaBeoJhF805+IGL+
 ZILjTkTDdJH+6kFiZrqUXM9yulmak+m54SS/F7VCVVGmlsJ8yiX+Y3PqTkHNkWTuYjMiJu9xpqy
 LypFZY/mlFY4ersUxtRtOqOQ9VB+F8jo9MA1ALMKorZx3Sonpr1KLOa+H/bRTMCMmKzMqg5PZC6
 ImGDVm/6t7kr+It/f6VmI4HME7KcAzYhsLwM+P7f3wxBGYOr/6nrTEZAahCqIIWok0FFs0mbqdl
 1Cp22EJ32Zim8AH+PyvnUGDxcTha9QT0YWg0QuR6KjsfwDAEleir4dwF+KLGmQGpyn/8CpLTkc/
 XFY8lHfIhJ9DDB9Ox8IREIEBktngMFJSxCc/xmei3RIYI57kzgR1djnj+kD+JbDIm+nqAT75/md
 ruhmjBcpojAwYoUZvaw==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b31f5fa cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=hCFGQVwNc0uK5KlOGT8A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: jDBCsNghh4NlBvup-3mQSbqmniJhNOoH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX4Y0mHH5rt+gg
 ZXN25tfLC+Snd734EoyDThnx9z5UwL/dTg7g49tR9F/ljUHjiZrfY7kZvV/ImvJipIJDDo5AZ+i
 JJvP8ycmQG9mPnEdfRO8+DevRQx9QFo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Attaching to the Audio PD differs from Root and Sensors PD attach in two
ways: it names a static PD by a string rather than a fixed protection
domain value, and the DSP expects a region of memory reserved for it in
the device tree to be handed over the first time any session attaches
to it.

Parse the "qcom,vmids" property into a VM permission table and the
reserved-memory region into a physical range at probe time, and use
qcom_scm_assign_mem() to grant the DSP's VMs access to that range. Only
the first successful attach on a device sends the region to the DSP;
later attaches, including after a daemon restart, reuse it. The region
is handed back to HLOS when the rpmsg channel goes away.

The region is optional; without it an Audio PD attach fails.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/Kconfig       |  1 +
 drivers/accel/qda/qda_drv.c     |  2 +
 drivers/accel/qda/qda_drv.h     | 19 +++++++++
 drivers/accel/qda/qda_fastrpc.c | 54 +++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h | 27 +++++++++++++
 drivers/accel/qda/qda_ioctl.c   | 52 +++++++++++++++++++++++-
 drivers/accel/qda/qda_rpmsg.c   | 90 ++++++++++++++++++++++++++++++++++++++++-
 7 files changed, 243 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/qda/Kconfig b/drivers/accel/qda/Kconfig
index 640e690a1e03..a2e5ac8aefcd 100644
--- a/drivers/accel/qda/Kconfig
+++ b/drivers/accel/qda/Kconfig
@@ -9,6 +9,7 @@ config DRM_ACCEL_QDA
 	depends on ARCH_QCOM || COMPILE_TEST
 	depends on RPMSG
 	select AUXILIARY_BUS
+	select QCOM_SCM
 	help
 	  Enables the DRM-based accelerator driver for Qualcomm's Hexagon DSPs.
 	  This driver provides a standardized interface for offloading computational
diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index a26a63bcbf12..7d787db631b4 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -267,6 +267,7 @@ struct qda_dev *qda_alloc_device(struct device *dev)
 
 	INIT_LIST_HEAD(&qdev->cb_devs);
 	mutex_init(&qdev->import_lock);
+	mutex_init(&qdev->remote_heap_lock);
 	xa_init_flags(&qdev->ctx_xa, XA_FLAGS_ALLOC1);
 	qdev->ctx_next = 1;
 	atomic64_set(&qdev->ctx_seq, 0);
@@ -294,6 +295,7 @@ void qda_deinit_device(struct qda_dev *qdev)
 {
 	qda_memory_manager_exit(qdev->iommu_mgr);
 	xa_destroy(&qdev->ctx_xa);
+	mutex_destroy(&qdev->remote_heap_lock);
 	mutex_destroy(&qdev->import_lock);
 }
 
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 46e21780e098..fa4cf242b607 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -9,6 +9,7 @@
 #include <linux/atomic.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/device.h>
+#include <linux/firmware/qcom/qcom_scm.h>
 #include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
@@ -31,6 +32,9 @@
  */
 #define QDA_LEGACY_AUXDEV_NAME "fastrpc"
 
+/* Upper bound on the "qcom,vmids" DT property */
+#define QDA_MAX_VMIDS	16
+
 /**
  * enum qda_domain - DSP domain an rpmsg channel reaches
  * @QDA_DOMAIN_ADSP: Audio DSP
@@ -184,6 +188,21 @@ struct qda_dev {
 	 * to, or NULL if it could not be created
 	 */
 	struct auxiliary_device *legacy_auxdev;
+	/** @vmperms: VMs the remote heap is shared with, from qcom,vmids */
+	struct qcom_scm_vmperm vmperms[QDA_MAX_VMIDS];
+	/** @vmcount: Number of valid entries in @vmperms */
+	int vmcount;
+	/** @remote_heap_addr: Physical base of the reserved region, or 0 */
+	phys_addr_t remote_heap_addr;
+	/** @remote_heap_size: Size of the reserved region, or 0 */
+	u64 remote_heap_size;
+	/**
+	 * @remote_heap_lock: Held across an Audio PD attach, so the heap is
+	 * handed to the DSP by exactly one of them. Protects @audio_init_mem.
+	 */
+	struct mutex remote_heap_lock;
+	/** @audio_init_mem: True once the DSP has been given the remote heap */
+	bool audio_init_mem;
 };
 
 /**
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 239f2b978dfc..9067456f8fd5 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -1121,6 +1121,56 @@ static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *c
 	return err;
 }
 
+/*
+ * INIT_CREATE_STATIC packed layout:
+ *   [0] inbuf	sizeof(qda_fastrpc_create_static_inbuf)	IN
+ *   [1] name	namelen, including the NUL		IN
+ *   [2] heap	sizeof(qda_phy_page)			IN
+ *
+ * The heap descriptor is always present; its size is zero, and so pageslen,
+ * when the DSP already has the remote heap.
+ */
+static int qda_fastrpc_prepare_args_create_static(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct qda_static_pd_args *sargs = argp;
+	struct qda_fastrpc_create_static_inbuf *inbuf;
+	struct qda_gem_obj *kernel_gem;
+	u8 *gv;
+	int err;
+
+	const size_t off_inbuf = 0;
+	const size_t off_name = off_inbuf + sizeof(*inbuf);
+	const size_t off_heap = ALIGN(off_name + sargs->namelen, sizeof(u64));
+	const size_t total_size = off_heap + sizeof(struct qda_phy_page);
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_CREATE_STATIC, 3, 0);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 3);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+	gv = kernel_gem->virt;
+
+	inbuf = (struct qda_fastrpc_create_static_inbuf *)(gv + off_inbuf);
+	inbuf->remote_session_id = ctx->session->remote_session_id;
+	inbuf->namelen = sargs->namelen;
+	inbuf->pageslen = sargs->heap.size ? 1 : 0;
+
+	memcpy(gv + off_name, sargs->name, sargs->namelen);
+	memcpy(gv + off_heap, &sargs->heap, sizeof(sargs->heap));
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, gv + off_inbuf, sizeof(*inbuf));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_name, sargs->namelen);
+	assign_kernel_gem_arg(ctx, 2, kernel_gem, gv + off_heap, sizeof(struct qda_phy_page));
+	drm_gem_object_put(&kernel_gem->base);
+
+	return 0;
+}
+
 /*
  * Find the buffer a mapping request names and describe it to the DSP. The
  * buffer is held by the context until the request is done, so that closing its
@@ -1440,6 +1490,10 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 		ctx->pd = QDA_USER_PD;
 		err = qda_fastrpc_prepare_args_init_create(ctx, argp);
 		break;
+	case QDA_FASTRPC_RMID_INIT_CREATE_STATIC:
+		ctx->pd = QDA_USER_PD;
+		err = qda_fastrpc_prepare_args_create_static(ctx, argp);
+		break;
 	case QDA_FASTRPC_RMID_INIT_MMAP:
 		err = qda_fastrpc_prepare_args_map(ctx, argp);
 		break;
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index d404d0b182a3..e633eedde64e 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -50,6 +50,7 @@ struct qda_session;
 #define QDA_FASTRPC_RMID_INIT_MUNMAP		5
 #define QDA_FASTRPC_RMID_INIT_CREATE		6
 #define QDA_FASTRPC_RMID_INIT_CREATE_ATTR	7
+#define QDA_FASTRPC_RMID_INIT_CREATE_STATIC	8
 #define QDA_FASTRPC_RMID_INIT_MEM_MAP		10
 #define QDA_FASTRPC_RMID_INIT_MEM_UNMAP		11
 #define QDA_FASTRPC_RMID_INVOKE_DYNAMIC		0xFFFFFFFFU
@@ -166,6 +167,20 @@ struct qda_fastrpc_create_process_inbuf {
 	u32 siglen;
 };
 
+/**
+ * struct qda_fastrpc_create_static_inbuf - Input buffer for attaching to a static PD
+ *
+ * Layout the DSP expects; do not reorder.
+ */
+struct qda_fastrpc_create_static_inbuf {
+	/** @remote_session_id: Session the attach belongs to */
+	int remote_session_id;
+	/** @namelen: Length of the static PD name including the NUL */
+	u32 namelen;
+	/** @pageslen: Number of remote heap descriptors that follow the name (0 or 1) */
+	u32 pageslen;
+};
+
 /**
  * struct qda_fastrpc_map_req_msg - Request to map a whole buffer
  *
@@ -414,6 +429,18 @@ struct qda_mem_map_args {
 	struct drm_gem_object *obj;
 };
 
+/**
+ * struct qda_static_pd_args - Kernel-side arguments for attaching to a static PD
+ */
+struct qda_static_pd_args {
+	/** @name: Kernel copy of the NUL-terminated PD name */
+	const char *name;
+	/** @namelen: Length of @name including the NUL */
+	u32 namelen;
+	/** @heap: Remote heap to hand the DSP, or zero size if it already has it */
+	struct qda_phy_page heap;
+};
+
 struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
 void qda_fastrpc_context_free(struct kref *ref);
 bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx);
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 84af8ae0e7be..ccb7dfc34aa6 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 #include <linux/capability.h>
+#include <linux/mutex.h>
 #include <linux/string.h>
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
@@ -136,7 +137,8 @@ static int qda_fastrpc_invoke_obj(u32 type, void *data, struct qda_session *sess
 		qda_session_set_init_mem(session, ctx->init_mem_gem_obj);
 		if (!err)
 			WRITE_ONCE(session->pd, QDA_USER_PD);
-	} else if (!err && type == QDA_FASTRPC_RMID_INIT_ATTACH) {
+	} else if (!err && (type == QDA_FASTRPC_RMID_INIT_ATTACH ||
+			    type == QDA_FASTRPC_RMID_INIT_CREATE_STATIC)) {
 		/*
 		 * The session only moves to the attached domain once the DSP
 		 * has accepted it; a failed attach leaves it where it was.
@@ -244,6 +246,52 @@ bool qda_session_needs_release(struct qda_session *session)
 	return READ_ONCE(session->init_mem_gem_obj) || smp_load_acquire(&session->attached);
 }
 
+/*
+ * Attach to a static PD named by @args->name. The DSP expects the remote heap
+ * with the first attach after it booted and never again, so the heap is sent
+ * only until one attach has succeeded; the lock keeps two concurrent first
+ * attaches from both sending it.
+ */
+static int qda_attach_static_pd(struct qda_session *session,
+				const struct drm_qda_remote_attach *args)
+{
+	struct qda_dev *qdev = session->qda_dev;
+	struct qda_static_pd_args sargs = {
+		.name = (const char *)args->name,
+		.namelen = args->namelen,
+	};
+	int err;
+
+	/* @namelen counts the NUL, which must be the only one in the name */
+	if (!args->namelen || args->namelen > sizeof(args->name))
+		return -EINVAL;
+	if (strnlen(sargs.name, args->namelen) != args->namelen - 1)
+		return -EINVAL;
+	if (!mem_is_zero(args->name + args->namelen, sizeof(args->name) - args->namelen))
+		return -EINVAL;
+
+	/* A session reaches one domain, so it may neither own a process nor attach twice */
+	if (qda_session_needs_release(session))
+		return -EBUSY;
+
+	/* A DSP with no reserved region has no heap to give the domain */
+	if (!qdev->remote_heap_size)
+		return -ENODEV;
+
+	guard(mutex)(&qdev->remote_heap_lock);
+
+	if (!qdev->audio_init_mem) {
+		sargs.heap.addr = qdev->remote_heap_addr;
+		sargs.heap.size = qdev->remote_heap_size;
+	}
+
+	err = qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE_STATIC, &sargs, session);
+	if (!err)
+		qdev->audio_init_mem = true;
+
+	return err;
+}
+
 /**
  * qda_ioctl_attach() - Attach to a DSP-resident protection domain
  * @dev: DRM device structure
@@ -271,6 +319,8 @@ int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_p
 	case QDA_ATTACH_SENSORS_PD:
 		pd = QDA_SENSORS_PD;
 		break;
+	case QDA_ATTACH_AUDIO_PD:
+		return qda_attach_static_pd(session, args);
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index 17ff981bc229..326013899f03 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -6,7 +6,9 @@
 #include <linux/jiffies.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_reserved_mem.h>
 #include <linux/rpmsg.h>
+#include <linux/string.h>
 #include <linux/wait.h>
 #include <drm/drm_print.h>
 
@@ -193,6 +195,81 @@ static int qda_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
 	return ret;
 }
 
+static int qda_init_vmperms(struct qda_dev *qdev)
+{
+	u32 vmids[QDA_MAX_VMIDS];
+	int vmcount, i;
+
+	vmcount = of_property_read_variable_u32_array(qdev->dev->of_node, "qcom,vmids",
+						      vmids, 0, QDA_MAX_VMIDS);
+	if (vmcount == -EINVAL || vmcount == -ENODATA)
+		return 0;
+	if (vmcount < 0)
+		return vmcount;
+
+	if (!qcom_scm_is_available())
+		return -EPROBE_DEFER;
+
+	for (i = 0; i < vmcount; i++) {
+		qdev->vmperms[i].vmid = vmids[i];
+		qdev->vmperms[i].perm = QCOM_SCM_PERM_RWX;
+	}
+	qdev->vmcount = vmcount;
+
+	return 0;
+}
+
+/*
+ * A DSP that has a region reserved for it in the devicetree gets it handed
+ * over on the first static PD attach. Whether a DSP has one is a property of
+ * the devicetree node, not of the domain's name: a node with no
+ * reserved-memory simply has no remote heap, and an attach that needs one is
+ * refused. The region is recorded only once it has been assigned, so teardown
+ * hands back exactly what was handed over.
+ */
+static int qda_init_remote_heap(struct qda_dev *qdev)
+{
+	u64 src_perms = BIT(QCOM_SCM_VMID_HLOS);
+	struct resource res;
+	int ret;
+
+	if (of_reserved_mem_region_to_resource(qdev->dev->of_node, 0, &res))
+		return 0;
+
+	if (qdev->vmcount) {
+		ret = qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
+					  qdev->vmperms, qdev->vmcount);
+		if (ret)
+			return ret;
+	}
+
+	qdev->remote_heap_addr = res.start;
+	qdev->remote_heap_size = resource_size(&res);
+
+	return 0;
+}
+
+static void qda_deinit_remote_heap(struct qda_dev *qdev)
+{
+	struct qcom_scm_vmperm dst_perms = {
+		.vmid = QCOM_SCM_VMID_HLOS,
+		.perm = QCOM_SCM_PERM_RWX,
+	};
+	u64 src_perms = 0;
+	int ret, i;
+
+	if (!qdev->remote_heap_size || !qdev->vmcount)
+		return;
+
+	for (i = 0; i < qdev->vmcount; i++)
+		src_perms |= BIT(qdev->vmperms[i].vmid);
+
+	ret = qcom_scm_assign_mem(qdev->remote_heap_addr, qdev->remote_heap_size,
+				  &src_perms, &dst_perms, 1);
+	if (ret)
+		dev_err(qdev->dev, "Failed to assign remote heap back to HLOS: %d\n", ret);
+}
+
 static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
 {
 	struct qda_dev *qdev = dev_get_drvdata(&rpdev->dev);
@@ -210,6 +287,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
 	qda_fastrpc_flush_pending(qdev);
 	qda_cb_unpopulate(qdev);
 	qda_deinit_device(qdev);
+	qda_deinit_remote_heap(qdev);
 }
 
 static int qda_count_cb_nodes(struct device_node *parent_node)
@@ -249,10 +327,18 @@ static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
 		return ret;
 	}
 
-	ret = qda_init_device(qdev, qda_count_cb_nodes(rpdev->dev.of_node));
+	ret = qda_init_vmperms(qdev);
+	if (ret)
+		return ret;
+
+	ret = qda_init_remote_heap(qdev);
 	if (ret)
 		return ret;
 
+	ret = qda_init_device(qdev, qda_count_cb_nodes(rpdev->dev.of_node));
+	if (ret)
+		goto err_deinit_remote_heap;
+
 	ret = qda_cb_populate(qdev, rpdev->dev.of_node);
 	if (ret)
 		goto err_deinit;
@@ -267,6 +353,8 @@ static int qda_rpmsg_probe(struct rpmsg_device *rpdev)
 	qda_cb_unpopulate(qdev);
 err_deinit:
 	qda_deinit_device(qdev);
+err_deinit_remote_heap:
+	qda_deinit_remote_heap(qdev);
 	return ret;
 }
 

-- 
2.34.1

