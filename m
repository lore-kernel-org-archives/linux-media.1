Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848983;
	b=Wx4+4UwDksPAllp3kDHrvLnG5iKBXapP7MpNZULSNcI9xtOLFlFMP8cdeXnFjCB/oRWM
	 eQt0PBdTuKPlm09RUCNloESxN9wyknjUlNTOsEjry9M7pDyelMhAU3+A2I6d8x0mVRieA
	 t9gRD3dw5+x1i4bfEJbZ5mZSLEcIv+eTQcFCC0go1eIc+/etfcuQRIvm+3y7RE2SE5b+f
	 NdiPBSsTvcRSL7jF2dDcph0IPsauS0eWgsFDpbtPeXvKhVws4eHmBfhqWWgXjrabdsrxy
	 qTq0k4K6vpFShuIW0jUY0tOSXxnMUxa9JnipRqRApLJFFaCcz1+t/hLjcyZRQ/n6jBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
	b=BXysrTWZrCSljity0qiGkftzeTm43PCKy324L4T0toqpwZJV/ezg9WJIVwIz9tQs+GYk
	 hPmWBzoQ8rUqfATyfIVdiHDBX9SMFC/H19XWQbCCOTPDtbs+d8h04dhksLlqXYAZyXjbS
	 Z8SWGMgTXfvXRzEW3O6Q95KQH4G8YccOmdXDUZO3y+2eEd7J+8HBLHijnEmhO8pSr1k3b
	 kMfC/UMssbOMI03cbF8XgZsa7+qWO50QBRvge/aPNaVls8QcX0IGjJeoJ/BpSelzRwQuM
	 yXmuZ2qmw8C0QBY7DewyZPAJdH1MmlgLGqqt5la18EDKV6cUAyG2C0Owq/6NlWDKSmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I2dXLhuL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=daYxm4lX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B1F606A32F
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 20:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I2dXLhuL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=daYxm4lX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9JXYwX1658558
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 20:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZn
	mChGssFA=; b=I2dXLhuLVynUzG3JR197oDMqcUAxLvjlx4D9xYRAn6sVs2Yrr4L
	9edNx16mhSnPj9fmrx3EZXvNArDHC0YFCA3V6b4yCtXLIvKZhadKpL8uTDzaDzyo
	g39JUtawJuD9KA/bn0aX856t/hx+WJQbb3QNa9aCxhTN2LW6U6gnoZOX+FX9wxqy
	bODnMS/KsfpZHnAf+35POr74ltNUdQ/rrSIGkFgF+jUEE2Jy3EKfbnrY1IjUgOUG
	HBqwxticG5q+zS+r11GmTc5BEef4GHozYPX0DIeQ2jZNnukgMbfsrWXZOJVlaTWj
	Ry/9P+pWs1pBmSabxN0f1cr1SZRrQCCjUWg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv9sft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 20:43:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so1522149a91.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 12:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796848980; x=1797453780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
        b=daYxm4lX0nP7JxIly4gL1vu9inq6LnuAHsAvslFTp+VzAd0ZijMHzcik3S/Zyb6aG1
         oJFcofkS1psy9z92t0nLpE1bngRipWPfbGV92lqt4P3MGWDMufhatoziXmgi5K92Q89G
         Wlc9anYtkws3GD9wSgH0dmm+FG9HxDVATkXzAsMKr2ma4kUf78JfeVkd4tADgDbOlwVp
         00IPxrQerkSJNAlsyNgdbIMb8mKdMF6Br5PkMjYszvMDoaDbnX1yZ1hT/zzj1VbMog1v
         CRU2cYX4UjEbO5XrFq7v0qVjL8BBasCeGdC91RUto14Mh3DpKZfW0X4lLXEnxZr/r+2N
         WI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848980; x=1797453780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
        b=DgWTWBhEOl4Af3EJp0H7P2UZLCt7xF/vbBlb3N88tXqwtk4AeHGF5s29w8leIacAT+
         kzOXiiZtbGLjnDXbnliLYbQcDyUMBiFAAf6R823wS/F7AZn2AEnWZmgXbzXKC5L6ph9R
         BdmoLyjQ7jb5fEXODrKIlxHk7IxD8TecM47VsscAopj5QxGkCLm0zIjR9nK/cNOpYQ3F
         ppqqC15sHY78xLhl2htjCvuw/zw59ZDzkbT/eHl+uY8gvZLk2rGU6n7OxOfZvpYHhDrE
         Wnc6ZCc0Mjcyp4Dq78OBK4Hx0kLMTG6RnXTK+r3Y70d/HYCHvRwzjDpA/Qkbwd3Ovt6D
         IKgw==
X-Forwarded-Encrypted: i=1; AL+hErETnlKuL9RZkflGbK52snn2w0xYn5cZYGIPlmTyAHtida+ofErqft+Pj8wApquPaviq6+gOMi42a41nqQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH7B0zYmUodP3t2eBAQK911bwlA0Dxke+/A1KGIo9PnThtk6rlN
	e5XNv2gCAUq9NR0+zWffD2TUsRoAtiAMq4czsYTVdxhL5GZz57q7RUNPFx7E/mlUto6rIKM8YVw
	UlL6y7NJnd85jna35u1PSw0hEuQEtpTxca3hiJW8TwDIQA6GDyRRc0ltFYaC5PuhN+IcnFU7EsA
	==
X-Gm-Gg: AZFdTZfW2hlnzGJvaOO+W7egDPSdyw+eHANKllWcC3gjH8Ot1OXBAe9Ud5PNBwJ5yRk
	JtrjDPAo3LV6xmdmYskC+6+xKENouIY9ZL8PXEt6W2jXls4VMeyjGd24m+Kax5ZcYj27jGTvWr/
	ZzrChYSX1UPP1mYsi1+gZ6elpqvRqGGNwz7eUi7yaZWDPm+WOMJeqB45O2GWyLoLCFJ7ThXlgYS
	8vrlGBfnLHuOaJ0FasXRf2WQhtZjCrRpNT1V0hwwv6w+Xp1usgZs5uISs0GUwkrBj2tgLHUR6E8
	QBf8aW2ltFEZi5yYWOeDjNFUXw26D0ZjEyovwCOIJnJea1uDhlB0X+CgT3opNisXorbEhhvqQRa
	PJjk6G8sD1Y2b+c7Ek7oxW/Td0jGFr6wKnjASaELDZLE9ZtwoqpaA1zs50zbs/kL8kv0EfA3pMX
	jFTQSvG+qQRhizNfD4K68PycfRK9W5LvbhRsA13XQAu7hXsv2rVofU++r550a2Dw==
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b86f101fb7mr4534645a91.3.1796848980196;
        Wed, 09 Dec 2026 12:43:00 -0800 (PST)
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b86f101fb7mr4534624a91.3.1796848979726;
        Wed, 09 Dec 2026 12:42:59 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm115577a91.6.2026.12.09.12.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:42:59 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Simona Vetter <simona@ffwll.ch>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH RFC] drm/msm: Add MSM_INFO_SET_CACHED_COHERENT
Date: Wed,  9 Dec 2026 12:42:53 -0800
Message-ID: <20261209204253.1158898-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3OCBTYWx0ZWRfX4I7PSanipKMw
 mHXCfP3be+AIuOwaxDbwALtHSfEakGNwMIzTEwpF/v+EMR6pn2QOb3bcSXBmmgKkwnizSsk9PQz
 oQ80JMddWDSJiEa/mC4V7hTeHX+VwFU=
X-Proofpoint-ORIG-GUID: q6NQku8n1bG0W0kepILSO3zd4RsS7LTp
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19bd55 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=0cSSGQJJhcA_ldMObm8A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: q6NQku8n1bG0W0kepILSO3zd4RsS7LTp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3OCBTYWx0ZWRfXxvUmGnbBB/MW
 M3mlAHhzJGWGKyGaeyWvOjJyvwS8EwoYrMbZpJ0bz9f5jKewnJwp79/hx8n78S/60JxvUDu2GF8
 soJxcbNCIreQnJsYnXBXbCEDW/QhwsgZdRtEEkzTw3YoAD7XZpeqKZa+X/Try1JpDUFB4gBLiv8
 xULkOhJBSBnjBN9HlZIsm3GvzLds1/Xr58Qd0biMef7AzAtHRLQ3JVScXMt3d4GVwJeUurrADJb
 bFV81d1iiP7RXveT5+zva5LNS1xcHGp83Bv2k6IOC8eI8TXXNcUszQLTonI4esbcOmjL6TwUju3
 c9PIdLmPuqdftVkfH5tHJaRPjY2Bn1qgQ85ZgYDBw1HXET2cEuDrjBopznITcptQEz28wnykqPR
 qiPSPm89NRoaQbUzauFZL2YFNWqXKk8e02sjCvnuGmifH2dYNUz5MEe8p0MZutiJBfZiv/efAES
 RnleZSq2xKsCHGpZEzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090078

Allows for mapping imported dma-bufs to the GPU as cached coherent.
Restrictions:

1) Only allowed on imported objs.  Otherwise, set the cache policy
   when the object is allocated.
2) Only allowed if the obj is not yet mapped to the GPU.  Otherwise
   it is too late.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
I don't exactly love this, but I'm also not seeing any better way.

This is to provide a way to implement cl_qcom_ext_host_ptr_iocoherent
in rusticl.  The scenario is a user/app allocates from the system
dma-heap (mmap's to CPU are cached), and wants to import it into the
GPU as coherent.  When the fd is imported into the cl driver, the
app sets CL_MEM_HOST_IOCOHERENT_QCOM for the host_cache_policy.

Ideally I'd like to know about an imported dma-buf, if it were to be
mmap'd, is it a cached mapping?  As-is, I don't see any good way to
determine this.  Ie. if it is a cached CPU mmap, use cached-coherent
gpu mapping.

Alternatively we could add something in dma_buf or dma_buf_ops.

Suggestions welcome.

 drivers/gpu/drm/msm/msm_drv.c | 18 ++++++++++++++++++
 include/uapi/drm/msm_drm.h    |  1 +
 2 files changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index f7a0d43cd06b..e9c533b7bf16 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -662,6 +662,7 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
 	case MSM_INFO_GET_IOVA:
 	case MSM_INFO_SET_IOVA:
 	case MSM_INFO_GET_FLAGS:
+	case MSM_INFO_SET_CACHED_COHERENT:
 		/* value returned as immediate, not pointer, so len==0: */
 		if (args->len)
 			return -EINVAL;
@@ -742,6 +743,23 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
 		ret = msm_ioctl_gem_info_get_metadata(
 			obj, u64_to_user_ptr(args->value), &args->len);
 		break;
+	case MSM_INFO_SET_CACHED_COHERENT:
+		if (!drm_gem_is_imported(obj)) {
+			ret = UERR(EINVAL, dev, "only allowed on imported buffers");
+			break;
+		}
+		// TODO scoped_cond_guard().. but kinda need cleanup for drm_gem_object_get/put()
+		// for that to work
+		scoped_guard (gem_lock, obj) {
+			if (!list_empty(&obj->gpuva.list)) {
+				ret = UERR(EBUSY, dev, "not allowed on mapped objects");
+				break;
+			}
+			struct msm_gem_object *msm_obj = to_msm_bo(obj);
+			msm_obj->flags = (msm_obj->flags & ~MSM_BO_CACHE_MASK) |
+					 MSM_BO_CACHED_COHERENT;
+		}
+		break;
 	}
 
 	drm_gem_object_put(obj);
diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
index 3d363f12f66a..9de5561d051b 100644
--- a/include/uapi/drm/msm_drm.h
+++ b/include/uapi/drm/msm_drm.h
@@ -187,6 +187,7 @@ struct drm_msm_gem_new {
 #define MSM_INFO_GET_FLAGS	0x05   /* get the MSM_BO_x flags */
 #define MSM_INFO_SET_METADATA	0x06   /* set userspace metadata */
 #define MSM_INFO_GET_METADATA	0x07   /* get userspace metadata */
+#define MSM_INFO_SET_CACHED_COHERENT 0x08  /* see commit msg */
 
 struct drm_msm_gem_info {
 	__u32 handle;         /* in */
-- 
2.56.1

