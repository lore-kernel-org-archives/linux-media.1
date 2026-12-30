Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611381;
	b=3jdSBcjsvH5mq5tbdWxnfmzdZc9idiK4PeMKC8JaHLC69tL5IMUTC1LVBt+sxONAnV1s
	 41TJkk17Y+dsa+lxqQ6jNqnNz02scg+Ml9I1v3K62Y+o4s8D0ThmKgzIbnTcGemQVpNd2
	 MM0zC+cAmhSOEzl719D9mPIn5xsarJuoRF8veGW6rvuSmbGCzNZu4+VU482TGbIyiNdFV
	 N/jU29NjiF1qxQ+4qeK9S8qI7tdl9OAxoC6m4ZWeGuJNUuHOR5LwUJplIUBGzXo4ea1SX
	 VG4/CLIXapBYmQnKwukJJTHnw3Yr1U4HdXKjqSuBR7MlsWv8BbLRuActnmbFOehAdwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=0QvU0a5Tvgk2HFZ3n+LRDOrauH06Oybq8S+pZKH5f+xVtkeNMN6Y46rLtLbpz3N8Tlzd
	 qO4CvKQXrsS3/33JW3raRUwXM+rj1qjNqNWoijL7FxN6XTFbrku3aLhL6WukP+/i9Stbh
	 VccKCeQRFA8S1U2+4+xrHdFB8zEOGGU2WX4ooU9oOQIIWesLHkIvAC8B+nmEiHsh72hdM
	 NvcyODfOU/W9FThIsHY1dtcZXH2o3L6g2I+OucZBR8Owx+taZnKacC+ULvGZ2cIhTW7yN
	 7di/1ecEgtSLfUVSg+3RYUOMRoobyAJ/2AMHoyTd1EYGiq2NogXmYtOTw+Qi622F12w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fsT3wT43;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC029606A683
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC029606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQOvLG26;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fsT3wT43
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNc6UL1553779
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=QQOvLG26dSlEizhQ
	alz+FKGVFAFcB3Teg0eb1G3OrcrHaCkYbUhsXTCfjlp9GmDBdkPzXIvnB9LeOrei
	UrzEtezfTqK/Ee2hALHArNPTWNcEaQG+7Cw0kt6m9E9MfzT7zbsK9Q8Fbb7Ouj56
	H6AX5sPsBOnoEqXm8onADrp+vRyG243LOTP5kgRIl+M74daRd2C8E/iLku0RFPKO
	nEIDl7SuW240WM1LEx1QazIl0j/CbPDRIrG0LM7KO0AYSNhEVuU064eVkiTjLK46
	M9ddrPUhvOIjvqK+HVzf0P+aRd+5BRoXuN+AnZF+oDcNopcwhjMVeHmsbJ1v6y1T
	itEUUQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1mfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:16:20 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb94cdd277so6025319a91.2
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611379; x=1799216179; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=fsT3wT43biGZGf/4zKQxnKE60a//Ush65M6moTULBtF64d8qW89dO6e6lO8CBfCQy3
         QWCdnR0rklFpG75j6mz9wn9j43dUsHi6hDZZLPhQfaWZFhw04pXhBWbN5iDV6QEmK+yB
         G1tiQizNq5JQlbSdKzczEXJFF8vUv6JECEvtaZcyq6cRo9F4qq5My6aYVnrEZYdn4q9P
         IZuq+cdsX93S3rVOYSPtJ7Tih6bUlI90jZG2cNNN69GDsKjNYJhf1nNXqv2sPuB948Ro
         iJPgfmA6sJPhOW9jC94HWMAIlaDFfaFKvaFx0HjzbgD3nFrXb3/R7WlrXXFvV3Tr7FQl
         6Bgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611379; x=1799216179;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=vYvrC//PR+9901RRIjQyi/WR1/tYe1AQbJ86HX3jy5nHzJfXqtpKum8Kfo1VZlisfW
         /UFXBuZsUMhaEfxcjk0E+0QEjTNfk6HnoJF2qWsnsXWb/y7X2FbfZAXyg8JLXtqBDKHe
         DcOQdg4y8tyPyr/QPa58Ael6cXQWJ4yjzgKKadNgXjROxKYJN1g1zKRF0FDZK2uVTlFF
         NJ5AQgPNH2trxL1dci2TzjADDWHr5qUoS06MK10aVnE+1C78ZWKXc6Hbz+erxLvHWa2W
         wFJY1diICOfZ9+OAEmSmXl8hpSi9qgkOd+4gkuyeGf1O8i5NvRwvMwLAjg5rHNe5bsF3
         Ny9w==
X-Forwarded-Encrypted: i=1; AL+hErEt6iDNPQVVwJCn2uC2dq2qvGYq3/n1gvMScVY7unuRQ+b4oCGBvdG7LtoidL2GW29D56yFDq27HGDJ8A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNMT3ZdWJWEZNWXFzvkgw4BaaTXvYMo2ZGSDlkKIfhB7TaJhFq
	K8ge478gUZRCV5nVgxuc0DnXlMcxKr36PfLymVCGpTEOQLrjHzBchCWw36xUdB1Zyk6z3chQIQi
	FJGm8bRJ9kQKXrIi7rt7ZyPBqDQAu0S8xD0uOgwlB1J0RGXOTo0sB3wEb4KMmP8PhEQ==
X-Gm-Gg: AZFdTZenyVzr+z3fSjErAb3M5Izfy8MeIHOVHsIs54Fr07t8CGJIVvM4klwPo2eKdZC
	HZzRgsK1d8r4ARQPTpHD22J7nl4ggbm0dXi8v2ca7yjYENeEfig6YzkWOZ5iTfxW8weFvztz8HQ
	GQs6Xc+iIsE4kFtufpL0JPI1SUYVQ3t30xBAC5aSNCp9hQuZqBIlaTLFmrLnBMglAwlKQ7iZmUG
	MBOBiEqYsjp4L3pYcnDqehB6oPyP6O43wSzTOUeYdQjtdnWvruFIfNbGdzF/0FN1oTzrYO6Lz5G
	+nJfjgLqhpLdsfiKBOxkmTfXUYWGI2qcbpN9dnRx39KXznfrz3F3hHJ+F/4VLnSYFpuTJxpAiAp
	SGG2QvSfDNeXWU9PZ+rk/Ej4E2a4ks6qvklnWenaj93gvaertr+0rOPQ+t8L+5ldbpgN7G9vTrj
	Q0a4ckHLV4SwrwtvHOFss=
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr18705393a91.0.1798611379466;
        Tue, 29 Dec 2026 22:16:19 -0800 (PST)
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr18705364a91.0.1798611378970;
        Tue, 29 Dec 2026 22:16:18 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:18 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:53 +0530
Subject: [PATCH v5 19/25] drm/msm: Export GPU component matching helper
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-19-a036104d5bbf@oss.qualcomm.com>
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
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=SmvpaKHI2UygxltJXBJeITH5IaTHTmIJvbvLlpPpoVTAbo38fDtiZdvSmatf548zXvg4rmpRJ
 Ezw83mJnSFZBbu1/isUcH0HS/jcb1+Kd/qcEJNyuW2viSbEkfvpoSfK
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: -D9REj4I_-SMlGP0uZsYSy5V-3a0_QeP
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34a1b4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4YW1vlUM0jm9
 cSsARXvEs+9cLZJAgNuR66lBzB0ohTxZjzWtaKj8dg9JwsO8wzVE8xt1lIdVlMc/py9DqwlDLEu
 iWgVwJ87Fl2NfGuvh3hTtabs7hze3xY=
X-Proofpoint-ORIG-GUID: -D9REj4I_-SMlGP0uZsYSy5V-3a0_QeP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4lShcgB9b3r2
 sQgq1itoNLVgFnpRzSGkFBd+H2gGUYOuGsM8Y2PLqEpBofEK1U8mLbN3MRseUFS16cXdGSSy4QS
 ASCUHmW+j/MUofBM1AYNS7cFhYBQ2wRJO8ztEB746AGUAzjzGrePCtMALCQ70qvF0kidxadE/H0
 RxdAKKbLRZQYIo4ApzzQvHCfe6zGQjN9mWr5pXSQlskF827IVJ5zFr9vgYEKz4Nd2ZJ3SR/4p6+
 irbjwwcAxYmsuOBIb6H0RoauvdIEkefhaq0CmWVieTeg56qMeKF7J8bNAJALoI9RvMK67zognBP
 ANwnLSOY8RWwTU8AlZoG/vEqu/+UiTPKnBmGrprBf+0Hv2skqA8yb30wFMye7v8Lnj7J88VoSuG
 DIEMRjLWg2HX660TH2hnaVuoMLtAHOtTqURQBIzTzg9StlA5GL0AVFWXNCmPsaBbZU8chhy8CGO
 yi5F42X2fkHqqCi84cQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

