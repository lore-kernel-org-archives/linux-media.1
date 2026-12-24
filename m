Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092094;
	b=Sw/whi6xNgofr4jAbbn+c7b8humIPta5t1vcm/6/MIWzOS85yPdn+vfAW3NDpU6WWkMW
	 vMJoZ0i1+piv4STBhCBCQsGPilVEgOm79MozXlNFifeA+3ivhVwp/tUwsoBjrBaqbgfig
	 gat10F2MJY/+zIqWq3SmGjdybykeKJVP64Q+xA79096w7i/T9t0yzDLiUKkW/phw7HUlH
	 MPBgh9QclMG1DZw66Rfg9Itx54ydsa+DNVTehZcLJXJkH+TboX+tuWupLANmJ+GxrhsDI
	 N+bTOkOl7mHZs8WxsRfJQeOuNmEMO50KxobSd1SJpoi9w19InNn8wJPkLd6VzzRMu7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=D0AKQnXLW0EXiEHWA0Nk1owGeTi3imIhHQ54AqpiElycwjICwZSjq/nrwW4oH0hRF4qz
	 6CDZaYhAcBrF6t2HhZYvu7QWr5vnJ4ZeBjY5SSxspP4pnrOLAVoA4pixmgZFNB/i9gLYv
	 6u4MrJQEYqJ77sewasE6a/dI5I02+wk9QBVmbLLdDOAm/BkJDrhipNYqHOxsPDBXuCEQj
	 lOPunnkNerhIfE8BrfmYKxSu63xMFNFT5QBgnZps1lnmGN/FPFxobbR+5djqcVqoV3mzA
	 S0ISSeSwdy/Pu8ZaANEbm3554FQ58ZY9SV6YF4eDgpFcZJeXU5648fLplWF9K5SkcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eFac2/Y1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38249606A336
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38249606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpG7H90Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFac2/Y1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SXwL3860215
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=WpG7H90Y8YfUAG2C
	ctWjj9kR9xknMchYsIQJDj2+E6FhrJr3etyPuw6GZSgNBq578HUWU1fpTjzprMBx
	hEaXylhf9GLdKmuRg7x6r5Vh9fiHSanmxbI6NTGwAW4Yk21lnRp9R3KFLJRFx2ak
	VrQIZfHaSCTTr1pJG8attAZ7OdBfp3zeIjdWCRGu9CDnWeGPBJWrTBRdP6dH/b/V
	mCiEDNrZP1D/+9B3wnhKd0WVjxeQOxujIDjR+imKGEE20sN48MyuDVxEnLNY/So3
	4ZT7YKwUWJVqOwR05QR6JeBPXNASpRXAS0jU6HDRotgCzY86v/79FwIvmiGi3r5Q
	klfQlA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hfuv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:32 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso2405411b3a.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 22:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092092; x=1798696892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=eFac2/Y1T7iQp/WZaTTFRbiE2K7AkWOPvlEvxUNtQQIZ5mQyPOC9ADg8DFTUD2e5yL
         wRjQI7+igkBsBd795CmjH7z5qYqHQzcEkJ8J5adPRPtn3ahgVFaWwCHVc6//Uk+sQcSR
         NHi9crVzQKLhalMi9uDYWGmJCdMIvxwyMRx9oFidMcpTeROcoQ3JrYEE6nAkRnAi0c3U
         XossYXeUxKunHucyv7zFQ5qOZOPH/Zt4b/SRXbh+6jRkBFvFCaZ4YdhyZ5wb/5TNIfs0
         RVbpD455lNCvx1pYDhducto5Bb6fftMMkmCK3ExFhYq+iFAA/yd8OuWEKo3dy7XjVfj3
         LLRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092092; x=1798696892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=yyBsEQaNSCmZEHFg8XWY3gPBJ1IZLM4vVhs2mGeYaJauUgKRrKVAlzoWROxcbFVo3P
         2llPbMCg8iVEUR21/8ZT7Bf28xngTu9N8c7PkDU15Ix1YCp/Mpy3PYr6JT/RwXSUw9A1
         v4te5Sa4Em3Ze+Yb8iabFr7Cbw6OP/tRYKnXNDF7V50QLYxx8+vo5y6NJvE5PD+TQmW0
         YEGfITBkYNBSxjNyyyA7/07MFx8eeoI9yfKUCutbQnNS/txT7PwxPTb8nsbXrPAgATdG
         lPMI4duItpPLYqV1Ouj/oVH1ZWaHZN5YkBilOgttztjeltAlRHgnlg3KrrnG2EZbMjbH
         ttRw==
X-Forwarded-Encrypted: i=1; AL+hErEO0So/1gpN4gbkVEFU3KQHtcF08aovcwdpe9+pW+hgQuExYayQCu4QR1Baq8A5OeQxhvJDUumu2vqzBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqVszOq60NZGvR2aLwRlSl1Dy9U36A6ss0WUta5ftlA+qi4Nky
	7/j5/EftHhl4DyXRhFNavbSjZavD4R1rLsuL3uR6pFJ7InCTWpX8KhobC1FMxqqq8aOHS+UyK6U
	CMoMhQyGmdigVG99/UDQUu/S+PGyPWmCc+YqDzl7BnTCxPLZA4qsHu6h3TYFhllmLNA==
X-Gm-Gg: AZFdTZcaRIWWdVMZTZ5MdXGezX2runsiaH2wXDuW3p1EFxF0j8mJb/wm/zt7V7cVC0Y
	uskIMs7jy6nAvk8iytNTZfCR9yNDYFKqEmf3stBxEvseyTXZWXo0Hs29zjCiO7w2ImVdIx+V8Xp
	iZ5zbS9PBEfK0CjV1NUAiOucbnMNJMaNO8nxmHv88dSqD9LwHTbs7kof0m2fM6OqlvBUCLRXwtp
	RuamXXu7pfdI2XAiU0vB3KW7kQQdfUqvY47gG4AeONSH1uouQJYP0efxXehcKv5lJgXh65atRo5
	jGQ2mBxnAihQZZhy0kGa7GvwlWC/jZdFQ/PGlGdGPEa9at6uy1ZEXDwe3qJsUrJGMNPCTp5WKVE
	lpq9NS10ksp2/HEN6nWM1ZSz7i714Oarf3fu4grZget63AnIDQr/o22Pu7llQwwxKd93u9HyMsg
	qkhHcPhGOqz6P8ZGZFdbo=
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id d2e1a72fcca58-8f274d916f3mr7415037b3a.35.1798092091945;
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a25c:b0:8e1:227e:1b99 with SMTP id d2e1a72fcca58-8f274d916f3mr7414980b3a.35.1798092091382;
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:31 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:23 +0530
Subject: [PATCH v4 23/25] drm/msm: Support KMS backends without a display
 IRQ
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-23-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=wbey5voIBOq28+scqWCpI6KI4y/6ihaGkxvxGvAqAtdtp84NOBJu6uoyJobQUHK/sl2Th4XcS
 7LuIOOMPn/BBfDY1trvcVfiawoSsf8wWYN4rMA3uKKpj8aFMZZ8AyH2
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX5reDM2yutj0o
 KfMslTsge9S+TMLyC5W1WwrwkOUESRLwNJOnYAbYv0OAcvi17s8loK1ugRLhQwbPpFZJpqZlRdY
 D3T7utvm8YHQ28OHHZrzJS/zgGE1yi7HLiWRAEo2/L9gPRgwFLVMZtnmQWe6mSMbDOBuJFtouDR
 7VxzzWnczd19oQbMQ6cZBg6fRWkhuPGMczZqVhGZ37xLqK/hwYoLb+emaRzrujbVU8laq5GQcGd
 MwfgsKvDh6Nizj+228y8oOweV6gjjLC+aP/K6pbO9iqSkJ+2FBg+vjkc+cWZPsDgJJUcu1qw0IY
 ydH7WvRAxNlzAcmxZpAJPWmG350pSbCgX8GHUewvdpiisuy2f7LF4D5o3kFuqnS62a18qalAXHn
 z/RCGuMsLx5WVfrmNLNIr1LoFPKdkz6sZHJ4yAhz2EsBm5+MmL9G5RxBWsJl4t4HO39/SluFKHF
 L0e+zJH66+vUoj8nmGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXxGdZ84hloH9A
 j98lRitZKfPV2ABvVf/t1f3fIG2z4GHFXGF4waEVTHIEchDQvocsWwKKtDxE4RvAZLjUuuhi2NJ
 njOuL3RepCcIFsY++vhmF0EHwnjLUl0=
X-Proofpoint-GUID: UXz_HITt_RRpGOWdxrZAdUL6WcoBdY1J
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb53c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: UXz_HITt_RRpGOWdxrZAdUL6WcoBdY1J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

