Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611436;
	b=k9d11XLfHhxgNFqTqnEND3zHCg+fdiqDIBYS8jK6o4ZvoxS+IiWM5Oq93IvtklowvKKL
	 a03OAcozbY0kY7tn4QwzomjxHpoA2TUe3mAVkFHjSv6DAhNZvrMC6roAHr5Prc/BOznth
	 we89voa/fPHBmXNu9T53t3S8cTgElC5AEQSBJ0AqD6KqFyImtRIx/kHSSXmkov2/8ujO7
	 SvqFnWfHDkoN5Z9W3qcLXbQQ1nqIlkEYeXZ07hSI+wzZIS2y5n8qwExkf1kSQXgNbzp5Y
	 ZUox6QxRHYDeoAU+a9B+5HbJCaf1Y0r/kEBtTTabJsfaL0aM1D731cje/ZuihdP7dnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
	b=eTOu8uVRGKa+RpBlN1bDPWWZsgdbs3hm/n09cawvrNgh03pZeC5AodyaRH7usWpvMKu5
	 JLF33q1QwXhlb1aN+bqu4zbnnYWj5JAa+V/2O1JhZEwR64wPbLC2SiLkmAgjtBKt60APy
	 qrMiD7+rv+RDQ6D4sFPDJ7xW0axaEgmZYpzIPHABpq5FI3xonOSB2sxyduJ1CuK4K7LUn
	 PIwa+bgKyTQop2gTMPNHXPsw1f2VBypO3VdD9ASOvBE2dd4wORFEwLlrZJMwpYGNbEu2B
	 3JG9nk2Z6vAIKDW8c32RsvaL/DckV3d5dcyeremeQpz7r2vtkwXM7li1PpMcDZPQIag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enMNTUWt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E265606A335
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E265606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIlmLPqx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enMNTUWt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbuLa1553589
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:17:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=; b=AIlmLPqxvUPfRHxy
	rZJTvr8xqiPzGd6+EgBEBhG/wyVioRBaXNUldqzfzYay9c55abiiO8q25/SwYGn+
	v2m2hWHktmkP3RAbiFHksr/SdpJfTm3Rq3l+01Hi90t0URq3AWWSnpicbmAfTFFH
	vCZqRmfUHXizaTIuXQwTaN7L4NcxhSygt0sDQGkD1B+OfO3zm2pMUU/8Ts47A9CY
	vS51Hp7h0rBKXtP82FcoyfukCng322qoC5RVXFHMagrOnt8xhRK0MRGKd7iaBjpJ
	oY52vjy/soU1aErdDYlAOsi5YCRzbDT3M6brZDpvoquz5YohSpJ8JLuw5NUoGS3i
	CePRVw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne1mnd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:17:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso5943850a91.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611435; x=1799216235; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=enMNTUWtEC6hfiL/NXqJi8FZVLh+ClNToc6dKYrdGLs8LR+yA3hwie6oPxQtUREkkV
         ib0sCI8YacoaI40f2Iim6GTNJn4Nt2JUndnZ6iR0rleCL7XvZKj77/PS2e//to+ABVnW
         GQpw1tVK+O0MBiuiksHQxxJjPFkvwtEVUGiYAOdyHZJHYA1skEirCBTzObVW5XDOUM4C
         2IGU5Xpk0tN6REhkBmpYJBhfiMK9zZ9bVAn0RCYhxBSsVMZacploFRtIh/vBeDIiYVoj
         yxN4PV5pP0mioPaOlDdUonSxeONxuqEikGEIwWlTarzxu0bAvk3STCJNomYPfzHp8YCb
         UsMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611435; x=1799216235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BwgRXf0YAA6ZJYMAVRvqyqRH4hFqz8cEKIcBkKmf0rc=;
        b=LU7axX6Hg5XCrkga7hQwU8ym1bau8YdHLCfk9eYqOzuw6dMTFg4FMtq0T3FsoTVI3Z
         xCVRzrWKNjkyvmyKwpMaZGVX3j5tHkhyAUQFOLEXNt6RMUZ5bz9VJqGSJMbTkLk5UpIS
         Jr9LpfgWhoOJHEpG9yhaXbpqTFtaBOVYPhVTSYIwCQ/bQwZJpf8pzjJJ+bZ/QDY3eeOY
         RJhhvaUVa8AHTA2kiTFXZU0fJQ2bzD4LbXjhghrsVVMTP8cZ9KNFWNeb4FOFTqToZLih
         Xq7K7g1pVMBpB7ucEJbN7YEda6fjBIp0UqGrgWjYfBdvQvpQ8hrok09KPaBvV72c+HnV
         hMGg==
X-Forwarded-Encrypted: i=1; AL+hErHxCEqxyEzxjIAiNNYGLfm/brCfVhRiZRUHaMdkmscYaOjcblI8y0AmwJ1C16r9TVFxXfdktCSYvh+mQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEObWjGGTDjpt8QF6Zv9ZMAse/oY/X23d4CuFE1Ze43eNqEW6o
	xtdPPBwTkbemZT5Uo5zKBgbVyuqS0ZsBZJkRivVM2iibWmfLZ8S8YUdR9mDKitBuH31H9o+bbml
	m0EriXYxEbhaVjkuT6hOieQbBMfIbQPH701/MZxGWMldQteNwXMmOTsETLaBqjCLAHw==
X-Gm-Gg: AZFdTZcNZbPUC48fc7iEaZhrLLPCWOtQeWnHqlzAiWS5s/3fYX5dIScx6Jv+W5tsWta
	r1imv8trUAtLYyK1ndpje3SWuyI09jQh2ZdlyXQ6ArO+vJh1A8cJB475SgHWA25WOhI+pQG7lrq
	MCDkG19kTu3AYBe6RizRY7/eLe3cO8rsDZWHbN0b6WtNj54Q/7MwDTO/xA9yWfrxAjiLr2Ly+xv
	TNwx5ZBc3ZqRrYaHqUPuF2juZ/+JdMLFbosAxv1GQyJcBWvIRGpbWJdEEd50mPxijph+FiMcm0G
	UzaoeLjUoXLo9o/gGfqA1EL1mSI8LgIDkRcH+1s8N7zR3xI6kOs9i7IwP9uINraqD6aAjZJTeuS
	Snpuc0SNTIsGbfmb5wDHlS05b0rS68r+x04ZNFOr/QTPx3gAv/eEUUpoCVAsxpqTRVFRN15xhUj
	BQJsmbje2KAK7UdygdV8c=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283307a91.24.1798611434627;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b9:c09a:d360 with SMTP id 98e67ed59e1d1-3bbbb48d277mr19283256a91.24.1798611434114;
        Tue, 29 Dec 2026 22:17:14 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:58 +0530
Subject: [PATCH v5 24/25] drm/msm: Register the DCP backend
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-24-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=903;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=XytBkmrDXXpB22bCBA4FFRJIczZTGJ2tfvMC+hBtirY=;
 b=O+PJrNQD8gOWZVL/UI8idSOxPzcoBUv+hthyGzA5yUR279dL7DAxfYzYPB9huetskK0WzENSq
 IiXIs0mNa8NCE+K3qnMbY2WVQ6uruRHgHg3bpo/vghrAJ1d3KZMSikD
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: VJLHHYzLK1avVAM8Gzur9YMDCSkfdtYy
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34a1eb cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=BMemq1xz1GlmVizxLk0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX5MV+NQhdnRag
 lDXf1DqMfDBOHPS1T5BGpXOrKLx/Sle4S5tZVS7RGJ4u/ffzqHaPafYpY47Nt4HGDWi0Nw+sbIa
 7XBLShDnKcqBU1gs3TRcGZOIRLpfJZ0=
X-Proofpoint-ORIG-GUID: VJLHHYzLK1avVAM8Gzur9YMDCSkfdtYy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7oNOxZFSUjTV
 6KXaPVOjN2MoekROCTTExpWIfGaqOa+ALHC9qN20gQidR/DUe9VZBiwNLqhAbD4idIfwjfm6kwG
 tmygGbrZQIZ6cah7TK85sHV5wW/W+oNtJQ4pQcxnszDN78JEplejLJfV2yEx0yNczDQf5ERK8IT
 gt4DUcdQ8sbDLWcmoUPETSkNlytXsMwqDz3DMNPX+ERWzaDFOB35LHNWtfUSasHbA3Wdm/pN6rx
 7t9xJ5t+V0FJk7+CyDjzkIdZ1cNsNg4Sf6QJzcJCo4MCIgKnqh/OpUm428aoP4ZW/dks7LpbqW1
 1MczhII0kjypwuKbMYcDmGeW+7ngJjksiCCMSDiSdQN7MY4+D2yVQFjEVCspGpCHQefeFzFFvYo
 TWlSLlrBB/hJL1LmfhU2NsFYsYJ4j6o1q8eO4Y3d/9CbJ1rkUvILBOdeWFOVSb1ERkOoaDiMyM4
 CEGr0jUghbtKkZ0HbLw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

The DCP display device is discovered over VirtIO, so the MSM DRM core
must have the DCP backend registered for it to bind.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 20bf751fb360..3dc1fedf0650 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1222,6 +1222,7 @@ static int __init msm_drm_register(void)
 	DBG("init");
 	msm_mdp_register();
 	msm_dpu_register();
+	msm_dcp_register();
 	msm_dsi_register();
 	msm_hdmi_register();
 	msm_dp_register();
@@ -1243,6 +1244,7 @@ static void __exit msm_drm_unregister(void)
 	msm_dsi_unregister();
 	msm_mdp_unregister();
 	msm_dpu_unregister();
+	msm_dcp_unregister();
 }
 
 module_init(msm_drm_register);

-- 
2.43.0

