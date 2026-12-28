Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436263;
	b=nqDrE70tP9Ge+Z181ybzluYtFSxh6ExTPWHe+JYQqqtOQekZkc9/CudufsTxh7NEiaUM
	 TqCQZ4PZYvoLDngW4Ye2dUGJ0qLf7hK1U77kI1yqObVk5v1Tc6PuX2F6TcW9P/gfyllJF
	 M5MVWO2prbsgHATancZn7EsW55QY9kkd+uK1b/2KC751MpBKIFZsL84jSbxVkxPuSx3Fx
	 liLCZTlre1QNoDVEh6xOGw/8LWBiJUk0BLpTkN/o3E91DcDti/5Aq/u7AxFqQFZj7RiNT
	 RpezQM8rhF5xI3cq943uIzFpuOrfEXa0nYWPek5JhLbSFIJkWNjWKtzKpufXMDLr6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=;
	b=fzxJmpOw/RmyjLXompNx8mVAAyYWlVz+/BAkTcLVwbZk4S90v3yZ2q4f/LkqL3iTz1pV
	 u6T39K/UUdd/QHxWyz9IlgaL/mXaa6oCn/XnWRZsf4289b9v3jSDCpIRoDplN/mll0o5h
	 uwu+Vwvp705LTddzEW/p+lmenG+i//ifShqc+5YXCJZqMBL/gu1N30bEUNWsYFmlbR5Mt
	 jfyXxjhVFYrhWqf/OyHje2jhjK239CgqmNSF9sW3WvT53TeigHQYCOLXhbZ4ZFei3HZqO
	 LJyvUZO9fWQtgiYu4FiRV5UAOLgFeiDvCwC+wd2uvCBXinRTq7GaQW5/o2Yaeop46vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7y28TlU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S1yHKH/e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A377606A697
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A377606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7y28TlU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S1yHKH/e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p8wY3223487
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=; b=X7y28TlUWcPX3X8N
	2fy4dfquprzAqWcB+akdFwYcoe26EJhBhMvvYznJtj4kCWr4a280yUVwXc+thVfR
	JmLpRIpjdhlRqwANtnkANpvETGOMX9WJrKhq3nmkeTfOzXZQ5g/JPa2YQFiQHO2Y
	UadUBFZfmmAcj2JjYnDr0aQD//mqAHpgEV2NNiEcbnZ1RMFHDP/hn8jCG6ufM/8y
	U0of5UfehGNSNeqeDW8QQCehz3g3LtmyszOW7/6QjLt8ulMIpA5u1pQrSQqunY6A
	gEJ/PS3da5Is3/7KaWWwU1xYOFPLfvIw7jKociD5opiKSqt6lIWZ7HLRULIO8z9q
	0wbRYw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh424k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 05:37:42 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso1143305a91.1
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 21:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798436261; x=1799041061; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=;
        b=S1yHKH/eots+DjqFaH5GIQjVYhr2r53aV8x3jo8cmgz1oIG1MlLd5Lffr3XchtjGm0
         s6kuf3RFNqp2iCIFshc6gnv5VRKdUdCzCLaQo82UnhuMBhD/ChOWCaSOoE7BkS7DG8NI
         /l3MuscHreMrcgN5gU5RTuWuaW1/eUOymnVd+BfO+vLpEdhiZ6IzweHg/PAJJfxlTYua
         wBTdYeoJCJ0F2Xsy4gvJvvSCiJUv5DYuiN/ZnlQc8ek05L1YkVRc4smDv0OeiqS5EgoA
         a5th/5zj+HYeoe28HnZuKRow197bPgVJdQ8aL3l3kFt6dxe4hJzso7sNGJVAvIqutceO
         2KJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798436261; x=1799041061;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/H0sBZtu9ZwziZPL9jAiTuYKCYtKF1+a+5hITx/3Lg=;
        b=PrYK81jNaj80cTWM7ns0fBjiZao06xt3ss8/Se7OvbdF9woVZTWmwNuQLqIvConWqu
         LrRt2OScTcxddq5lAxFA+xhdnsnB3OsexvAdBYkkCnhlpSxw2LPl0zPdkO4ppohRcgTc
         X0t3+IArCnvsBD0A9eKd3c1zKJyUjTVkN1heP5++DyvkF84wFHtaqeYDVkhcqyr5DIDB
         8NOTx82h2yN5SMum1ydszmwNTD1kiCqaRPPPk6v48GTcrtzsTsFIX6SGfM4qFq3p1cHH
         omekGezoU81utYaFMaxN3CMu7KQl2g4zcfH3/HObRphSjdUM6DELomySUtoF1Go36coK
         ftSA==
X-Forwarded-Encrypted: i=1; AL+hErEGlepq4clE91S4NbsS701l4S+mvVyFhJ97LhSe4Yh+lQH1C40jGZx8qvjgWq2OEsNfWuTzkQ/7ksPxdQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbqDT+rU+apCgARifFFXxK1nZsCyKfo5hYkUlukxBP/xxYqtol
	QBxBenOcpryDLYbAkZ4TAd2I7wYUs438uXoKfaIvsICd7AG+h0s6xJDcKsCToIfCrTehLLabU0r
	IdcCO0eQIjOugVhZNHif6NrvJLailCvfqO9PoWXzBS6jF+MzzQfK57Mb0klBwBK9skQ==
X-Gm-Gg: AZFdTZdWDmxCc2OzpNrPAXxxWXF1agC2Gr5FmI8JGNLSjhfdU+ZTjeEYUWVD7BdayKm
	baqQPpeI2jvlaTg1IvsVlQ8d5cpMHZf1GdmUKXsuSXAlNeiGOdW/bsPbTQWGHYZPEtL7YLFkERN
	zeAozjRS+2Op5YNOF/Gy0ElmU1oBGVwxEMMxRFKl6UJMHLIXnvQt/oiVFqPI3gUcbF6f1vVnWT4
	xW0dRgVZsifuk+C7bZUYeQVQRxXVK6gMmg9E5lIRx/FQ5XeJNgiT4Cwxd/zGGBJkTQQKr4kuOio
	UXSrMVVnAymeXtJdbxwpFEjFOeI/qhVItMfw44cIxVXSl3ozEP2yW2RaLGYPQBTPbz4J5Tb/d1P
	8bhJ2GpRhuhY4jwyihOyjEgo3yeobTjx0mwW3i8sJI0fZpMhEA0JjSQBMMQyw1TeqZUNPUhRV5a
	cBec87yPGbr5qG6o0=
X-Received: by 2002:a17:90b:35cc:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3bbbb7d4a2emr15137119a91.43.1798436260853;
        Sun, 27 Dec 2026 21:37:40 -0800 (PST)
X-Received: by 2002:a17:90b:35cc:b0:3b9:568f:61b8 with SMTP id 98e67ed59e1d1-3bbbb7d4a2emr15137106a91.43.1798436260312;
        Sun, 27 Dec 2026 21:37:40 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:37:39 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:44 +0530
Subject: [PATCH v5 13/26] accel/qda: Add the invocation ioctl and teardown
 on unplug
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
Message-Id: <20261228-qda-v2-v5-13-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=10289;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=ko/8Q8yzQxDHZu+L6bVPiLHjc+ATRAWffWZpQJh+iWM=;
 b=C5+ov8WaCam8ck4lzMjLw5rIgYEDSYbUA2Ho7tMHNHbxSh+vBewDddUJRTM00YZ4j2VGG7zHl
 fksSTlFkJGNDqbBgC2uB/jZ8xe9eBavRRtYqPTt72ORdOMXkk7B5q5D
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX6E8RsQEUBNIo
 W9/lS+vAC4sXgTs/80xcs/3mxX/UWzu6+q1cB3k6b2DRjxQoFEfZxF/7xoHjx7YE/WtxgYRbf/+
 6eao3xF0cIiVci/JkJmr67VLCKvrvVADkhrfZ4o7oUb0UxmKpkTfUzStRHIuwpAVsX8lCMb6hOZ
 MeHwfhH0YsVRvCijVir4Z32qzr6ttSGvLqklRQ+CQFqXepAoAQPtMBTB80SS6i5Qlr++deYVgpn
 3RKgn02SYmEdd1Qjh2w5gMUacRI4IhzxYD11V5VBUJxoGBeoF+eNbJuFHXo38ZsQ6Vc16ZSOtkJ
 bqDCVMdQBHVblwo6B99kgHOgIPD2G9s0NOfo7E4s61wL357dYvynTD1q3BSITK1a/zXTXtcAeyt
 WE/ODQEEafh8YruCZtbpi4Y+7AtC1PGPaFUbAS/8c4NqC2u3vmPUDAh5NYpkwGD70ged6Nj+9nM
 iV87etiB717DLqDa5Zg==
X-Proofpoint-ORIG-GUID: l_Ay86dZCfpMsY3CuoH_3JiA3c3plSGP
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b31f5a6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=vY38KJAGt4qQ9b-F3R8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX0VoYPTxZktUK
 K/Fz3+u6/TFKFyaRgHdRLyQJXJfr5ONvdVIUncM4nUQAXgy5PoXgBA6L+s07CIAGFZiJBwO3fMD
 oOq3I50+4YURVUDUonozLR5n87V8qKA=
X-Proofpoint-GUID: l_Ay86dZCfpMsY3CuoH_3JiA3c3plSGP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021

Tie the invocation pieces together behind an ioctl: allocate an
invocation, take its arguments from user space, build the payload, send
it to the DSP, wait, and act on the answer.

The wait is interruptible, so a DSP that never answers does not leave
the caller unkillable. An interrupted caller drops its own reference and
returns, but the invocation lives on, because the DSP still owns the
payload buffer and may write into it. It is freed once the DSP answers
or the transport goes away.

When the remote processor goes away, invocations may be waiting for
answers that will never come. Those waiters are failed with -EPIPE and
woken so they can release the buffers they hold. The flush runs after
the device is unplugged, so nothing new can be sent while it walks the
table.

An invocation is findable from the moment it is allocated, which is
before anything is sent, and the response handler may already have
answered one whose waiter has not run yet. Neither holds the reference
the send path takes for whoever finishes the invocation, so the flush
does not assume it owns that reference: it and the response handler each
claim it, and only the one that succeeds completes the waiter and drops
it. Without that, a DSP crash racing an in-flight invocation would drop
a reference nobody took, freeing a context the ioctl is still using.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     |   1 +
 drivers/accel/qda/qda_fastrpc.c | 102 ++++++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h |   2 +
 drivers/accel/qda/qda_ioctl.c   |  36 ++++++++++++++
 drivers/accel/qda/qda_ioctl.h   |   1 +
 drivers/accel/qda/qda_rpmsg.c   |   1 +
 include/uapi/drm/qda_accel.h    |   3 ++
 7 files changed, 146 insertions(+)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index 2bc9fc5ab0cb..a5a87f4074cd 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -110,6 +110,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_QUERY, qda_ioctl_query, 0),
 	DRM_IOCTL_DEF_DRV(QDA_GEM_CREATE, qda_ioctl_gem_create, 0),
 	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 8badcfe513f5..b460aa5c7985 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -12,6 +12,7 @@
 #include "qda_fastrpc.h"
 #include "qda_gem.h"
 #include "qda_memory_dma.h"
+#include "qda_rpmsg.h"
 
 /*
  * The caller owns the returned reference and must drop it with
@@ -612,6 +613,107 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *
 	return 0;
 }
 
+/**
+ * qda_fastrpc_flush_pending() - Fail every invocation still in flight
+ * @qdev: Device whose invocations should be failed
+ *
+ * The DSP has gone away and will never answer, so stand in for the response
+ * handler: wake each waiter with an error so it tears its invocation down and
+ * releases the buffers it holds.
+ *
+ * An invocation is findable here from the moment it is allocated, which is
+ * before anything is sent, and the response handler may already have answered
+ * one whose waiter has not run yet. Neither of those holds the reference the
+ * send path takes, so the reference is only dropped by whichever of this and
+ * the response handler claims it, and only the claimer completes the waiter.
+ *
+ * Must run after drm_dev_unplug() has drained the response handler, so that
+ * nothing new can be sent while this walks the table.
+ */
+void qda_fastrpc_flush_pending(struct qda_dev *qdev)
+{
+	struct qda_fastrpc_invoke_ctx *ctx;
+	unsigned long idx;
+
+	/*
+	 * The walk restarts from the beginning each time, because the lock has
+	 * to be dropped to complete an invocation and release it: the final
+	 * put erases the entry, which takes the same lock. Claiming the send
+	 * reference marks an invocation as dealt with, so a restarted walk
+	 * skips everything already handled and the loop still terminates.
+	 */
+	do {
+		ctx = NULL;
+
+		scoped_guard(spinlock_irqsave, &qdev->ctx_xa.xa_lock) {
+			struct qda_fastrpc_invoke_ctx *entry;
+
+			xa_for_each(&qdev->ctx_xa, idx, entry) {
+				if (!entry->send_ref_held)
+					continue;
+
+				/*
+				 * Claim it here, under the same lock the lookup
+				 * ran under, so the invocation cannot be freed
+				 * between being found and being completed.
+				 */
+				entry->send_ref_held = false;
+				ctx = entry;
+				break;
+			}
+		}
+
+		if (!ctx)
+			break;
+
+		ctx->retval = -EPIPE;
+		complete(&ctx->work);
+		kref_put(&ctx->refcount, qda_fastrpc_context_free);
+	} while (true);
+}
+
+/**
+ * qda_fastrpc_invoke_common() - Shared tail of a FastRPC invocation
+ * @qdev: Device to invoke on
+ * @ctx: Invocation whose arguments are already prepared
+ *
+ * Packs the invocation into a message, sends it, waits for the DSP, and acts
+ * on the answer. Common to the accel UAPI and the legacy shim, once each has
+ * prepared ctx->args and ctx->gem_objs by its own means.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx)
+{
+	struct qda_msg msg = {};
+	int err;
+
+	err = qda_fastrpc_invoke_pack(ctx, &msg);
+	if (err)
+		return err;
+
+	err = qda_rpmsg_send_msg(qdev, &msg);
+	if (err)
+		return err;
+
+	err = qda_rpmsg_wait_for_rsp(ctx);
+	if (err)
+		return err;
+
+	/* Ensure the results written by the DSP are visible before reading */
+	dma_rmb();
+
+	err = ctx->retval;
+	if (err) {
+		drm_dbg_driver(&qdev->drm_dev, "DSP returned status %d\n", ctx->retval);
+		return err;
+	}
+
+	qda_fastrpc_cleanup_handlelist(ctx);
+
+	return 0;
+}
+
 /*
  * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
  * is also responsible for having imported every buffer to a GEM handle.
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index c82ab1cf89ff..3f612510f5be 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -230,5 +230,7 @@ void qda_session_msg_buf_pool_destroy(struct qda_session *session);
 int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 			     struct qda_session *session, void *argp);
 int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *msg);
+int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx);
+void qda_fastrpc_flush_pending(struct qda_dev *qdev);
 
 #endif /* __QDA_FASTRPC_H__ */
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 3f1415177ce2..e7993c3ae7c5 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -6,6 +6,7 @@
 #include <drm/drm_gem.h>
 #include <drm/qda_accel.h>
 #include "qda_drv.h"
+#include "qda_fastrpc.h"
 #include "qda_gem.h"
 #include "qda_ioctl.h"
 
@@ -80,3 +81,38 @@ int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_fil
 
 	return drm_gem_dumb_map_offset(file_priv, dev, args->handle, &args->offset);
 }
+
+static int qda_fastrpc_invoke(void *data, struct qda_session *session)
+{
+	struct qda_dev *qdev = session->qda_dev;
+	struct qda_fastrpc_invoke_ctx *ctx;
+	int err;
+
+	ctx = qda_fastrpc_context_alloc(qdev);
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	err = qda_fastrpc_prepare_args(ctx, session, data);
+	if (err)
+		goto out_put;
+
+	err = qda_fastrpc_invoke_common(qdev, ctx);
+
+out_put:
+	kref_put(&ctx->refcount, qda_fastrpc_context_free);
+
+	return err;
+}
+
+/**
+ * qda_ioctl_invoke() - Run a method on the DSP
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_invoke_args)
+ * @file_priv: DRM file private data
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	return qda_fastrpc_invoke(data, file_priv->driver_priv);
+}
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index d1cbbfb6d965..3bb9cfd98370 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -11,5 +11,6 @@
 int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
index a99ca8fc28e7..7cf522b42afb 100644
--- a/drivers/accel/qda/qda_rpmsg.c
+++ b/drivers/accel/qda/qda_rpmsg.c
@@ -189,6 +189,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
 	 */
 	drm_dev_unplug(&qdev->drm_dev);
 	qdev->rpdev = NULL;
+	qda_fastrpc_flush_pending(qdev);
 	qda_cb_unpopulate(qdev);
 	qda_deinit_device(qdev);
 }
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 8149886cb56b..13a702a28afe 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -15,6 +15,7 @@ extern "C" {
 #define DRM_QDA_QUERY			0x00
 #define DRM_QDA_GEM_CREATE		0x01
 #define DRM_QDA_GEM_MMAP_OFFSET		0x02
+#define DRM_QDA_REMOTE_INVOKE		0x03
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -22,6 +23,8 @@ extern "C" {
 					 struct drm_qda_gem_create)
 #define DRM_IOCTL_QDA_GEM_MMAP_OFFSET	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_GEM_MMAP_OFFSET, \
 					 struct drm_qda_gem_mmap_offset)
+#define DRM_IOCTL_QDA_REMOTE_INVOKE	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_INVOKE, \
+					 struct drm_qda_invoke_args)
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1

-- 
2.34.1

