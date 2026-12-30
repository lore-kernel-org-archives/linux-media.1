Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611426;
	b=Puf+dtUWUx62W9vxnDnz3LMSZh7x1Ytcn4VuwPSqJ8QKFtT7+k82Sm/vzS54Vm1aSk1g
	 CTNgqWVhZt6LqEhOJaU56uC2P671ZFUori0+qFoYyhJSTE4p/ahQEJGAYcOz0XKgZBlAT
	 YSnZks+BMuri02lpTRjue1EfvUq7MVpmdvq7QDRa+a7E3s4impLrNpOsXpDUyQYpxFVx6
	 S5oXmZpPXjNsZVdZzy6gKGNcOzSR15Gs2b2xEvDtAoRwmrQoAR/6XYlofC+odZMdOkDbS
	 HOjkIsvjlZOln9ILSc7ZHU4tt2A6c28gkloGzjFJDzwucHNvm6qMD0u6gJ8/wr4CumA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=nhIoO7WiXkWHV9nxws5tabqLv2stvxTyleC+k3K4mFNF9P+k/qNKjiiJUlM1CWo99UCK
	 B5XlJ44efma/G+6qySmZga0ohF4QcHAmdZt0WDnNSNNbOO/gchXO+YnaY09T4kiPOgST8
	 RZL+HXJldEBgWiyv1QMv5dAg7CytL93vFCgfyj4zVe/c5fXYRr5gMR5PRjMi52VGV48t3
	 GqSWu7UNy2NoVOHTyijUrsmnz1oLt58/cNwgFIOVAOKAwFpjb/ZpArIB5lgDt/YuLkzFa
	 LU8/vM3oeIOlvn5CRnSfzF7qrhEta0VE6AlfUsbj2dtSOfMTsd547ywonVNRJQFOPlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+iqNRs5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFCC606A686
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFCC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+iqNRs5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbWwJ1366856
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:17:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=JmghmioRfKeVRKuH
	Rll/CQoIIFGZRtVOtpTk8vUYrXTh6FJXFlHI0PMbLYJmcgCk9GgFcVChE8MlSlgq
	+EKKF1l/uf58SPH/6C74tAHhRq62N8BVlnMRhxqaweyex3f7DQdbEtd3cn0MgmC8
	52V5YNOvHA/v1Zkx05sXXkRPjK0UqnYU3gQP67/g/EttX3HC80yuw2lxZzfV2ux6
	I2jiKTBtwIIHGQ0l6MKqT9wCUNM38Lb8thM2P75EwWfuc6IxL2znllW45uF7wooJ
	cT1ilLKdOyoGqlpeyo4ej8g9uLl3cmpnHy2tL7WV4FX7foiTOSu/X4gDItdQLLA3
	p3N+bg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89j9a7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:17:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so6531119a91.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611424; x=1799216224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=N+iqNRs5TL1zTTuMg0GAtxqILRmFXyYddMlgRKBrqcOLYMaBbMiygRsJlbbPzltJOZ
         bcexC469aB+gkUDVSPGV5dE/ruUMd02SV1CZe0/DPKMPDMm16q+qjPPVIGbWpIRs1RgB
         9HF6DUPerCPp2C3MEOxY2aaqst3QohbSsjUziKKcacoUWd+5ZvhnCFkj0OrPMJvnuuNY
         bSSaT4TzYgDDnRHS1om9xABpI+dnuSZrfTBPJ8Z+I1PIfibsFCFXpf3xKCEqxwFxruEV
         azMJrp+yBNmRaNg8xSawTQYGb2fiGLHn4XEPFPgVytxPy+Ry7zi1f9hQvqaAC5XzV1yO
         cDvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611424; x=1799216224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=nolmdusKEvqhGjC+sk9uaedgodR3Yo9CPwhOV066nggA+VWLxexw1NC4s4YNQ0wtTd
         FX4g7A1rBReax6KxkMIAHJHv7PSi660iLdM5VmQpczOp/NQ2Hz/6Q9j6+fH05Ywrqg1r
         RmJ9Y0bg8xMfKb96/c6go1FFqRWgSXejQpDKa3ujorgV7ZpKqheT3rvHH07r+NZEQSiF
         dtyGGSiTK0U3iuOxOk76PB/oTn4XjZ7EhbS7pwoFqa2P6hyJikgUy8Jpr+DkMwmLKShN
         pIr3b/Z3RfGH/sPUz+qjnh3j57YRoScYyEklzbgE12A9RGE45t58phwo/XwPQbfmKV3B
         Xz2g==
X-Forwarded-Encrypted: i=1; AL+hErH89MpaN6EC/91ytP6Vdw+WhZTWch7icpM5b5SO30Gg70S9EyXqYjL3KoD8Te08VgqPGrIzekXxWdOhxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGuhT1+MZ/3lozXzFDLLxyKiNQoRGiMQ6AIEcWk3MwmaeS0dKl
	TacXW6R/pjKQaKngMxYXKpNmVOSJxQSeiMnfJYMVWEYEpFJxkXJsOnHFjqOpQh+12+RSTGfVGNQ
	HIswUc7vIkZidXKQzQxdSNlewg3D4tFeR4WRDH62UdUD/uktdnS0N0z3KswT9FbfYng==
X-Gm-Gg: AZFdTZdht3nn2XKntftrvy38re7Txdp3BqGxfVJpBmJpb5od43A4sTeRuKIj7jnxRXq
	L2g/1IFAkk19NZ6zpndcE8bLkZIEDhIORl3dWJKyt07Vdf6cKaWZdj1uWFkM09TyvlOCNFnjWO5
	LUK+Mz+gMZXic0TFmERfp4JC00AS5pZtHkIYOjdp48LZ2cl66jiiFKBruHiHzcZCS6NGXDzxp6s
	TS3N27oYLB1Q7cJEVk6FNfVvKLXs6bNlYdON0Kw8heYFi3II9VSWMK9W1uCot+5gWK0boMZvSFS
	V3AIBsar2APYfW8eY7+tqRDR4u3fQ8PeTXseWq/TCSnq5WoIAvEzJ0dD75xTbvlcG+qMRO+HyOW
	jFo2Lb94X8SfV9ub1za0ZVk/n9ioLEmDNITql+utIob7dGdVxAEqNUduBNzJoLEoyvyg35wy3Rd
	iP4DPV1SNV32rIWXZRxlI=
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959854a91.1.1798611423871;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959818a91.1.1798611423356;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:57 +0530
Subject: [PATCH v5 23/25] drm/msm: Support KMS backends without a display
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=nw6OrUFbSdF1En56O5Ew+fTtAfNC0SrCCdHFgqwO6SL3tezH+luJg5BOkib4sP5akoTy2+vdv
 bz+1VduIMyLBcDJ6ag9kNY3GUHOsClX8No8zL4Yeb70LHV57CsGumDk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX17DfbIuTtRbY
 wWll5aMM4kLTTtW1QKbq3QwoCwVeCvLmKjih9NxYfyDuANUBB7DbtO8D6rAUV02cF8cE9z/SzGI
 dNtmM9PG7KuivC5IquTXb7/WEBMB+q2jSW5hGo+Z0aksYo+ipqGq/Avpss2M95b7a0rSgrT1b3V
 dAz5tRZaJDcCPVCvGch96aPFNyRsCR0sPtlLnMlS/bgIkJQ+b+YgyhGfaJFZADBwH6swKlpWKIk
 n24lKzpOrMSz8IVk236UuLLSegorq0xIOWXJ+6lR1YYwugNLUmfvhGqHrXBxW+OPhYscnK4TTEM
 a+iN3sSlnw5STnqgiZ9Hfg9+PQ+9DKFYzumR6auW8SwgBb7bAqMat+9Ibmn0nqc8lJMYUE7nkPb
 acJ2iiAH9EuvLm5kFLFmHr//MYQRyY14hcC9OULcpmO+OC2awA5ooyUxEvcxs2BwMlL2WWBJC4t
 U2Y0OzkHWJhZjPUA9XQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXwxGsvUgqCFPP
 7Oo5ORMAv8GfoJpHlPf8rJEyWAVKJUrBPtMJkqTbE1yRPnvFzXK15jyP/pCZgEP7I6C308ZR7a9
 ckeR3OK45GheE4Z6BsaxbeBq/YtgINc=
X-Proofpoint-GUID: _qyJ4QDJW_BPgu1pGhHs5pFcYOqf_xJr
X-Proofpoint-ORIG-GUID: _qyJ4QDJW_BPgu1pGhHs5pFcYOqf_xJr
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34a1e0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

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

