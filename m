Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463163;
	b=j8GUpba/2xGIsSUNr0LweGfo+cgwDHEety+3OA3JmD0tg/5iMBk+rbCUurDeL7RuQe1v
	 6Pm9JFsHJoj3Fa1ps26nYxGJ952itgz/aczzY4AWlTrJUVQqlGUNVBZ52lpLLIwwvTQbz
	 1G2FW84je5jpjtl8qQMzrbKbfXQ/pWYAj7zxJpCuHPTMEoKv0GuxB63O3imgeIKWv/WFl
	 IcxYcWNDNXnJxUtj8nT3O0xWQTfdJ0wlfvr0SNvH3PaXPE28aQxLwZm5PP/NMjpsRwjVT
	 fmEURDOF66XnnccU8Cv3+Ggu5TtAqweBEMHw2rLNz7/z4MZfLzLQl7nOuQC1UKL0PSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VX9/ewZEYWtY0ArVXenjmWeAyr6zdHyvYA3qIHOt1t8=;
	b=HSd98LWy5tG1/4uBNnigVz6VYeocumC4FGQ8V9DHKcWidz7bD3pybiHRfHld8uzMopIA
	 w7oltiFj5qIf+8+ZU6gM/0kCmDdRlEGbtOeGls4wx9f+m+KB6zmVRF5Wogva8ryZBxe0J
	 Viy5mghuGrI7NVGFMIkkCwIx9KpDpqJBkf5FGOuYmad9ARi4Di1lObnJetdXliPHjay7l
	 DoPlkE4tTP81e9kH2wzfb6hiCTlJ8m+4vJ8nyxnpERkCPjZshseUqjdQsODPcQOPXzs8Y
	 AB+wSX6EdSpfT2OFEY8OWki8T6eAsKW/vgUcZT0SdEMe4yK/EJ0zIlOnvzrVGcUniGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHczxJMW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9gI9Vqz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6911606A322
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6911606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHczxJMW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9gI9Vqz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6XFG1242259
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VX9/ewZEYWt
	Y0ArVXenjmWeAyr6zdHyvYA3qIHOt1t8=; b=AHczxJMW0+wG1RG8XvfWZU55Xoa
	4HC8H8qI2bEARDfbJU5wObIpidKLAaxDqOKj98XiJYWVdl/aU4rfVOH9gJIvAEjV
	G38BhyVIoFuIfeDRn65WfkR8WNJsOnBJjAsYzqk6D97Vnng8yPJONwnbis1lVrRJ
	Q/99NdRyksv5dJOoof4MheKPg+quTER/ZKzzdoZLxbCgq6g25ZA0RhO+i9TUXOMy
	dnSbnYhomOE7Av1UrxvZ+00JB1Lao/uCPzrETTuYw3GtVMhZN2JJ2kV5EeK2FIL8
	xs8b7NOEuMy51HxNaUxxnLAlLdwAVTO0ettGn4g58gwG13E1w2aQt5ekMzg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstyf9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 23:19:22 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso67058a91.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463161; x=1798067961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VX9/ewZEYWtY0ArVXenjmWeAyr6zdHyvYA3qIHOt1t8=;
        b=L9gI9VqzmbSXQ2cQRYQrIcZ87eF5U/oTHZ6SXbaU4swLHmPrQjNc+f0EyHwZOEFpuw
         M6nJ+wEBqXETlRMYCyeL01GdP+1M/ld8TNC6/UtQYHWn0iEnpG7zRU/RBB+aeZlhUWep
         dnrnC312R7J9zqQ7k4JwUcQrzSypqI7CuGDDqjGLZWDE67wwA4s8mtolTjhDiOohXcsL
         /uMqDcpbQZbcYGTa+3YTLGKjdUepAqy7P8C7djR8klIJk2WgqBb/FAdUEQw9yVnHuQnU
         xZUdrqMphy4OnCXLMKJ0Qax7SBrKIiZeKJF/2UuXp/043roW2byZOCGuMswyzvLfk0sM
         45HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463161; x=1798067961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VX9/ewZEYWtY0ArVXenjmWeAyr6zdHyvYA3qIHOt1t8=;
        b=Th10+vXLSGc6cSjSo8uuSZ0yqYkkIn3pug3Yni5bEfmZGDBm7SUdoW1zmNm459KZCg
         C/Acxe+/bViOVnCNFn49hIYi4vMG4dnSK472MuEULkCDn4dD0X93LCwqDeR56FmtGMdz
         g2j1Q6WNZn56v2cHd3njYt//N5EHHcL0HngUEAjgEecc6MyU+ZQwEOv3US2Dk3Rwqygo
         hY5/ly3EbLOvTKPFMG2ghBJPuFFhugoqYlUH9vNJxj3iYf+gFmbGdi9uhXZfj1GsxWYZ
         YlQ4gOl/GFt2VcBgr9TiCA1pxjuJ+gQR91NhRDZtmDc+B564MCX3jm8Djuf7+UKxO5cK
         kz8g==
X-Forwarded-Encrypted: i=1; AL+hErHDI/T8xuZGh4fZEAQ+PL6pN3lWYhKfALBGGfeBcYRU6OEy0ZH33xSCfbN4wZRfLm7dTizoeZIqXoLX1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/A9INCGuNBHTZh4adCwxD5LSGuClkwMWsNEdr3iULuiPLu+Jb
	wXlnklzfQD7oBTa5IsqwLbD73y4e/ndtEyIj7bHpYTP9wNsyWcTPhSbMFpRoAdr8Uq6g/QSbkNh
	kUgMu4y283NAbNaiQvCFXMxD2AHl3t7xVJUr/oWGJVCmIN5xV+3+yLawZgo4Jijo2NQ==
X-Gm-Gg: AZFdTZdNMnbifNQNPIJJG4KZP6gWbSiMuHTSx87Bg2DaJVHv0Gs8o4573iVOW8yHhzp
	JTnxN5xS2WFRoPUeKXyihx7Py6GTP0WB8kaOKR6kByteSG6mMyxy5o71vYz1Qd9b5eEN7+b/qUn
	4VYif944BBpx7pxNlFw5BRIwn96NtrTeWzgJojIPyGAS3gfJTgaDxUIiaBQhuaCbT9T7eN8nyVz
	GF4ioAOnxxoQLnLnU4QanSm7toj43tTnZqcHLaFDgvyTN1Qk8P48Ed1BjOAC/o+0SZAcigJWzHU
	zGAK9+81wh18V2651WXylFIc4MrpAXy1xaWMtNobo4l4CsnuNgnJ8mmJ/evh7jtFGiFGUquff30
	594c+/j9uHqp7QGMX0OTZzD8QigalnoJ+ZZh7i6wS8WmdQpobNETVEecxlTCCqAWk34iLTEDxu1
	Dg6sW02A2tUTQDNSJRIb+oxGOrKyuWLlhvA0hitFfLgLzb2wi1yjhhNzF/InScMqS+6bygdEGZ
X-Received: by 2002:a17:90b:530c:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3b94c93bdc7mr3391175a91.26.1797463161240;
        Wed, 16 Dec 2026 15:19:21 -0800 (PST)
X-Received: by 2002:a17:90b:530c:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3b94c93bdc7mr3391149a91.26.1797463160694;
        Wed, 16 Dec 2026 15:19:20 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f67cdsm4280772a91.0.2026.12.16.15.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:19 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v2 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 15:18:52 -0800
Message-ID: <20261216231856.42175-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231c7a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=LWG0dx5XpHXsQSBOVywA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: GrWaWyRLFj04JBg8g9TZuXfi8q3BbziC
X-Proofpoint-ORIG-GUID: GrWaWyRLFj04JBg8g9TZuXfi8q3BbziC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+TaHkyfbFnIt
 ILdCTeuMXUuKgRJm1q3tlPekLgZdqN19a1Bn9p6/Uri10tdI1R16yQf2vRDtus1AOvQny5/jJE6
 8ePENC1ZCFypnsN5HS9rqzd+TIxQ4mU/6ORkEdU4Xh8EUfZUrRyljjGfY0aB3qz8CpzVrAs3fjf
 zb7cVI+niWRtq7TRi7W5PFIzHjfl5CDXKQUBZKUNgbOlV3qFXkis/4qK4nFMG8U5JoFzJ7/mh3/
 VnFKEKMaZEWreONAxk9jraMvFBPpmAJpAG4QU9FNQElgR69BqWO4pItSK/4y3OpgxiCIMEJvEwv
 jfEDCXfgxp6j4L2e+n9M2Nh9eT/WUA173e5xEC3X6PniBLCsL2d2LDxM6wxGvIj7m8Szmfm+7Io
 XUWGtaCCIMQkl9agjmFpCSBegKFU92rccK9f8bt4B3r5I9rkplXdBuZlJjuEaMm2PLuIRTpCzY7
 R9P0FkolcHCExZlumBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+oE0DZ/7ADzL
 /8SlVpnGs3UOp6p2riZuyl+tlZZgf1UHkjw/Iafz/bWC1kDSydvEXR0/HJgxTW+IK0o/fPcl2uW
 sLW+4ku+QePCNmXw4Gzc63bOHDp/Ql0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Use the existing job fence to detect if an unmap on a different queue
races ahead of a map job.  This way, any failed unmap is legitimately
a kernel bug.

Reported-by: Jiwoo Kim <arpe1618@gmail.com>
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem.h     | 46 +++++++++++++++++++---
 drivers/gpu/drm/msm/msm_gem_vma.c | 64 +++++++++++++++++++++++++++++--
 2 files changed, 100 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a14..3865953117f8 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -176,12 +176,46 @@ struct msm_gem_vma {
 	/** @base: inherit from drm_gpuva */
 	struct drm_gpuva base;
 
-	/**
-	 * @node: mm node for VA allocation
-	 *
-	 * Only used by kernel managed VMs
-	 */
-	struct drm_mm_node node;
+	union {
+		struct {
+			/**
+			 * @vm_bind_link: temporary link for newly created VMAs
+			 *
+			 * Link for newly created VMAs in a VM_BIND which need to
+			 * have their map_fence populated.  New VMAs are created
+			 * before drm_sched_job_arm(), which is when the map_fence
+			 * becomes available.  Note that a VMA can be created and
+			 * deleted in the same VM_BIND ioctl, in which case the
+			 * VMA removes itself from the list.  In this case, no
+			 * map_fence is needed, as no other ioctl sees the VMA,
+			 * so this is fine.
+			 *
+			 * Only used by userspace managed VMs (!vm->managed).
+			 *
+			 * Protected by the VM's drm_gpuvm_resv_obj() lock.
+			 */
+			struct list_head vm_bind_link;
+
+			/**
+			 * @map_fence: Fence signaled when async map completes
+			 *
+			 * If not NULL, the fence indicates the status of an async map
+			 * job.
+			 *
+			 * Only used by userspace managed VMs (!vm->managed).
+			 *
+			 * Protected by the VM's drm_gpuvm_resv_obj() lock.
+			 */
+			struct dma_fence *map_fence;
+		};
+
+		/**
+		 * @node: mm node for VA allocation
+		 *
+		 * Only used by kernel managed VMs (vm->managed).
+		 */
+		struct drm_mm_node node;
+	};
 
 	/** @mapped: Is this VMA mapped? */
 	bool mapped;
diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 563eb36735ba..3dac06f6df04 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -57,6 +57,9 @@ struct msm_vm_unmap_op {
 	/** @reason: The reason for the unmap */
 	const char *reason;
 
+	/** @map_fence: Should be signaled before unmap runs */
+	struct dma_fence *map_fence;
+
 	/**
 	 * @queue_id: The id of the submitqueue the operation is performed
 	 * on, or zero for (in particular) UNMAP ops triggered outside of
@@ -119,6 +122,8 @@ struct msm_vm_bind_job {
 	struct msm_mmu_prealloc prealloc;
 	/** @vm_ops: a list of struct msm_vm_op */
 	struct list_head vm_ops;
+	/** @vma_list: a list of newly created VMAs */
+	struct list_head vma_list;
 	/** @bos_pinned: are the GEM objects being bound pinned? */
 	bool bos_pinned;
 	/** @nr_ops: the number of userspace requested ops */
@@ -360,8 +365,13 @@ void msm_gem_vma_close(struct drm_gpuva *vma)
 	if (vma->gem.obj)
 		msm_gem_assert_locked(vma->gem.obj);
 
-	if (vma->va.addr && vm->managed)
-		drm_mm_remove_node(&msm_vma->node);
+	if (vm->managed) {
+		if (vma->va.addr)
+			drm_mm_remove_node(&msm_vma->node);
+	} else {
+		list_del(&msm_vma->vm_bind_link);
+		dma_fence_put(msm_vma->map_fence);
+	}
 
 	drm_gpuva_remove(vma);
 	drm_gpuva_unlink(vma);
@@ -403,6 +413,8 @@ msm_gem_vma_new(struct drm_gpuvm *gpuvm, struct drm_gem_object *obj,
 
 		range_start = vma->node.start;
 		range_end   = range_start + obj->size;
+	} else {
+		INIT_LIST_HEAD(&vma->vm_bind_link);
 	}
 
 	if (obj)
@@ -484,6 +496,10 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 		return -ENOMEM;
 
 	*op = _op;
+
+	if (op->op == MSM_VM_OP_UNMAP)
+		dma_fence_get(op->unmap.map_fence);
+
 	list_add_tail(&op->node, &arg->job->vm_ops);
 
 	if (op->obj)
@@ -495,6 +511,8 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 static void
 vm_op_free(struct msm_vm_op *op)
 {
+	if (op->op == MSM_VM_OP_UNMAP)
+		dma_fence_put(op->unmap.map_fence);
 	drm_gem_object_put(op->obj);
 	list_del(&op->node);
 	kfree(op);
@@ -503,8 +521,12 @@ vm_op_free(struct msm_vm_op *op)
 static struct drm_gpuva *
 vma_from_op(struct op_arg *arg, struct drm_gpuva_op_map *op)
 {
-	return msm_gem_vma_new(arg->job->vm, op->gem.obj, op->gem.offset,
-			       op->va.addr, op->va.addr + op->va.range);
+	struct drm_gpuva *vma =
+		msm_gem_vma_new(arg->job->vm, op->gem.obj, op->gem.offset,
+				op->va.addr, op->va.addr + op->va.range);
+	if (!IS_ERR(vma))
+		list_add_tail(&to_msm_vma(vma)->vm_bind_link, &arg->job->vma_list);
+	return vma;
 }
 
 static int
@@ -573,6 +595,9 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 	vm_dbg("orig_vma: %p:%p:%p: %016llx %016llx", vm, orig_vma,
 	       orig_vma->gem.obj, orig_vma->va.addr, orig_vma->va.range);
 
+	struct dma_fence *map_fence __free(dma_fence) =
+		dma_fence_get(to_msm_vma(orig_vma)->map_fence);
+
 	if (mapped) {
 		uint64_t unmap_start, unmap_range;
 
@@ -583,6 +608,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 			.unmap = {
 				.iova = unmap_start,
 				.range = unmap_range,
+				.map_fence = map_fence,
 				.queue_id = job->queue->id,
 			},
 			.obj = orig_vma->gem.obj,
@@ -623,6 +649,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 
 		vm_dbg("prev_vma: %p:%p: %016llx %016llx", vm, prev_vma, prev_vma->va.addr, prev_vma->va.range);
 		to_msm_vma(prev_vma)->mapped = mapped;
+		to_msm_vma(prev_vma)->map_fence = dma_fence_get(map_fence);
 		prev_vma->flags = flags;
 	}
 
@@ -633,6 +660,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 
 		vm_dbg("next_vma: %p:%p: %016llx %016llx", vm, next_vma, next_vma->va.addr, next_vma->va.range);
 		to_msm_vma(next_vma)->mapped = mapped;
+		to_msm_vma(next_vma)->map_fence = dma_fence_get(map_fence);
 		next_vma->flags = flags;
 	}
 
@@ -690,6 +718,7 @@ msm_gem_vm_sm_step_unmap(struct drm_gpuva_op *op, void *_arg)
 		.unmap = {
 			.iova = vma->va.addr,
 			.range = vma->va.range,
+			.map_fence = msm_vma->map_fence,
 			.queue_id = job->queue->id,
 		},
 		.obj = vma->gem.obj,
@@ -745,6 +774,9 @@ msm_vma_job_run(struct drm_sched_job *_job)
 				ret = vm_map_op(vm, &op->map);
 			break;
 		case MSM_VM_OP_UNMAP:
+			if (op->unmap.map_fence && !ret &&
+			    !dma_fence_is_signaled(op->unmap.map_fence))
+				ret = UERR(EINVAL, dev, "out of order unmap!");
 			vm_unmap_op(vm, &op->unmap);
 			break;
 		}
@@ -812,6 +844,17 @@ msm_vma_job_free(struct drm_sched_job *_job)
 		vm_op_free(op);
 	}
 
+	dma_resv_lock(drm_gpuvm_resv_obj(job->vm)->resv, NULL);
+	while (!list_empty(&job->vma_list)) {
+		struct msm_gem_vma *vma =
+			list_first_entry(&job->vma_list, struct msm_gem_vma, vm_bind_link);
+		struct dma_fence *fence = vma->map_fence;
+		vma->map_fence = dma_fence_get_stub();
+		dma_fence_put(fence);
+		list_del_init(&vma->vm_bind_link);
+	}
+	dma_resv_unlock(drm_gpuvm_resv_obj(job->vm)->resv);
+
 	wake_up(&vm->prealloc_throttle.wait);
 
 	/*
@@ -1009,6 +1052,7 @@ vm_bind_job_create(struct drm_device *dev, struct drm_file *file, struct drm_gpu
 	job->vm = vm;
 	job->queue = queue;
 	INIT_LIST_HEAD(&job->vm_ops);
+	INIT_LIST_HEAD(&job->vma_list);
 
 	return job;
 }
@@ -1462,6 +1506,8 @@ vm_bind_job_prepare(struct msm_vm_bind_job *job)
 static void
 vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
 {
+	struct msm_gem_vma *vma;
+
 	for (unsigned i = 0; i < job->nr_ops; i++) {
 		struct drm_gem_object *obj = job->ops[i].obj;
 
@@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
 		dma_resv_add_fence(obj->resv, job->fence,
 				   DMA_RESV_USAGE_KERNEL);
 	}
+
+	list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
+		/*
+		 * A VMA created by a remap step splitting an existing VMA
+		 * will already hold a fence from the original VMA
+		 */
+		if (vma->map_fence)
+			continue;
+		vma->map_fence = dma_fence_get(job->fence);
+	}
 }
 
 int
-- 
2.56.1

