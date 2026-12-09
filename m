Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844340;
	b=XiAXJxNhM6LuLrfRzmdexpCC4pj+b3SGrIlmmR7KC8GUTjEET/huBveWws1chPaUWXFM
	 xYKupFTPWXrcYhUfiPiu/rx0YIwjhplt8xAymDc68SAJGuQ3At/lwqyv+YOWrZISTknlq
	 SoMDA2Wd1LblMN/CAGBMGEru8NAr5ErrOg3NfBw4+t4UerihFVJm1EB+RSMNtMWGqhCXl
	 eo8BjbjxXvFSs4PIC4NtEzCFSBPrnM/CI3Gc02dJEHZ8FDEHxONXLycjYngRiVgIjzCQK
	 /vVagJaeBLoVV3xImaMS1k4OdSBkMwokE58tooqEsL2fLB0XAlvTX7VhTeueMWBTtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
	b=j/yBMfBV1Z3lJLBdTL8ytv2/Ly8fHaTfJpmRIIri5k+L2gWfydvyexAx3igax/h0w7fl
	 FCU4sVUeU6fHdP47+J/trMIrJHYkn6IXJ4UhdBvccXYSxjl1Xsf1v+YalPxuSHsbrW4y0
	 oUJUHeXGi/Hs8gnPcFQJ/+Cu0LT0p5MQpU7ml4lLjmXgnnsFAlgOF19UPZ/C8UZtf1Bce
	 9u2Cr5m2bw5uQG1qpHPm+1LN7JYix5qMXAhjZMFhRl55+KsER4K2DjeMoIbFCh4B30LKs
	 A4IxJm4ojIPZpDNznJvUpz2JJVHnpb6odO6Vu+b82sLhrXT9t7eghUbaeHbz70XU4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRa3N77V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D8F606A323
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 19:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D8F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hRa3N77V
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Godir1064104
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 19:25:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=raA8N23KTyt
	51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=; b=H5iSf9VouDzspnm6Izpb82yMAIs
	zhjtV+FHuLqoJ5wm2NWkFkB/W3HezmvvzWFT0EBmwMvIHxjw6rHxnfA6GVEWtCOm
	uwK+2laLWiwScFYgz2jRl/dcQENWFYeaw9426Y3UILqRCBjXrZbq3fK4QVh6zTft
	3bwSaWN1jZb4Cqy5WQBB5ujYDFRDgE2L6R9yBdOPo2U8Fzyq2IRdBv3/b98WmTrC
	Ip1pthT1fKVK97PfMjcAOalEEDz2+DqWGmyMnA0ExRHBxdom79onNRvhE264w6p/
	mkt2Cnt1fgCWYEu/HR2uw/mIFIT+7Rw/N9q2rUGkQCKkFN8PclO82TB+YTQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqtd69-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 19:25:39 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1015797a91.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 11:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844338; x=1797449138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=hRa3N77VULkn7f6RGfPpPhPyyj9wQ7Ew0nnWtAJK0/NKcYCYoaDx8d18rvi3Rah4Fg
         bYIF2K1fWPd8byNCQwZsjybUHJn/RSmn6StdG5BXYQPrHcxjjA2nZ1OpL2lAmIP9/LL/
         Z4m+1lUY14xgKepSI6s0gm4puWqN871PazcNJnE/ZYo2uaRKg3wjG6+SYXr3WHpNtBOa
         GP7AXg3powiNVCVcfr58CG4FYlO+rF4WRU2aoSGA9u4Ws6O4c3+LW96YVfo3Xd6kJafI
         wJ90+8yK0/Ev1+oWB0t9sK561CO7o12ojDOuEPDbjanaB/WYluFbpdeEEMTqRFZYUUfu
         tfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844338; x=1797449138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=VXajxnGkcKVqKhlutEfkqqqFkz3zjEAd3NpwZmaeEZ7fDWQxRVnCuQoJP8AxYaLs82
         4BWvVLPmnZNpgSG5NF7DteO8muVrBvEk1j7Ej+C7M8kzHl+adAdGU6p4DTLSBx78In/B
         9zVOU3fwduaHgT4LV97uuH93h/d/J63ngu2Y0qaFCruKY27u8/P3q6/c/+BMbu/y4j/+
         EDdbFKWPvFWUqMVRvUZNZmUaY81RUi4FNxFudofSxqI09qKZV08kJOpc21C6bGoJ/Iu4
         /gth9g0jhuI9L/F4aIjK34mJMJiBOE5/oIofPQ5w2XGcoLgzV0bwECa60uCXlm8Ycmys
         vP1g==
X-Forwarded-Encrypted: i=1; AL+hErE0i18LLFyg4oiuEMArUTIo9HUFA0rzeAeoDdlK3lhVWHFh7zILgMS++mX1gg74ojLS8b8n/QJjif2Ryg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkXkaWkL+qZIPEnw2bSJsbmbnB0QMapdaim2cDlyyVyaDOSoLX
	LcAzWYMCuJ8Lhvn78m+lJKGMWq+WA/hjy9MMXvoe+77hFkYNsDNVTlbrBDTvBJdMHoFBdQ2456d
	4GcznX4L91NIiargQJepLbsL105tiP7X09Y8DuofN1YYP84lDdSFi51jp9nrW3um9/g==
X-Gm-Gg: AZFdTZfulfsxaZlpahDEtVylgjZ1W0r0BQaKre5MlzFiu/c9x+yI8Rv8itlilFeosUV
	rY9ADZ05b+E7YuhXNy5z1KNvLHb0gkyY52d13jMZonl0JxBbcEoZFHlqS23bkGrhJWVbVtGpYM7
	1fWypSPn2l7WWKCTe7LZVjxAweQ0NkGORvMrabDUFUZXQoK1WjjOi5GA5IYkeLMGsr+Cqxzg79/
	W3mQXFzqmCkVgrv/QbziBSqNZLF0c/aL0Xj094qVS01O2esNnG9SP6wI+/9e3afoOAjOXeWAlyF
	zCFQDKMLA4OwAIGCBG5/02jljgdLz32k1aNEMDGVHvAPDF7xy23DCGzL8nKf+ank2HwLYZuenRJ
	RbCd+q5yYMrYbwK0HGXZmRunygdR4d35DAAUQVbB0Xo7IxikVREqdRhNxMttOED6q8gMb4kOfLG
	VE
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953854a91.32.1796844338286;
        Wed, 09 Dec 2026 11:25:38 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953828a91.32.1796844337615;
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 3/9] drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:45 +0530
Message-ID: <20261209192451.2978605-4-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ab33 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=zg618T-2U28-L6wfSYIA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXzFeXlgwCCC+l
 jUljQvdXBnLOPGwHoYtFMvw+ewUZnj7s/orTit0U/KKRLk76mwQjBmqNi3w2NLYKe1629mb8v3Z
 YVP8xfh6XxYkHatI25s9Rx8buBODbMY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX8wz1VHbkiVrH
 izkrFbThLPZgD9P1hQsl+m+i6ZpNZcgtDsyRHgxVGQMntJVVGr2gWLmNQnispXW8WS2Oko49Rby
 l633Jb+p1fl4/Tj8pNH8lFudrWXYsixo8/NcpZk7ufv7tcBvsWSMltylDbUyaO/HBO45zL7+7PZ
 EAKDLvJA58lLRKOEUc+CAhiatDqp1sX5+ZLCrHvLf5VY8mKpEIi3GbWjfwGzBPP8oaJVv6eIVWn
 4zgGG2BBL4aEb/wxjYCgalMqVaTxW9zDUl1KHZx5UD41lj1h9erKnZp8wfzO6E7Zae3gS+XEVm0
 BlLmJOrCO0vZgU94IICwDW1vr0pFzkJHyIqH0sycwHAOQB65Awnc3mX+QhmJo33e09XXY5yC/6C
 OlziZrpb2XO8R4IKclm2FftBJ6Yni7zuKfdWwCtUPukJb8PUmXMx+XdVA/KrRgLQZXN3ahJlNPH
 K5jQsZ1OYc21AlmYPbw==
X-Proofpoint-ORIG-GUID: gFy17_8d9lLo0MhzqcExaKL5fIff-D8R
X-Proofpoint-GUID: gFy17_8d9lLo0MhzqcExaKL5fIff-D8R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

zap_shader_load_mdt() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context.  zap_shader_load_mdt() also calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is the
intended behaviour.  However, a new qcom_mdt_pas_load() has recently been
introduced that works with a PAS context and can handle everything
qcom_mdt_load() provides, along with additional functionality such as
shmbridge creation and retrieving memory from the shmbridge buffer when the
same remote processor needs to run while Linux runs at EL2.

Replace both with qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
using a stack-allocated struct qcom_pas_context initialized by
qcom_pas_context_init().  zap_shader_load_mdt() is guarded by a
'static bool loaded' flag so it only runs once; the stack allocation is
sufficient and avoids any heap overhead.  The manual memremap/memunmap
pair is removed because qcom_mdt_pas_load() handles memory mapping
internally.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..63a572a15620 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -34,11 +34,11 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	struct device *dev = &gpu->pdev->dev;
 	const struct firmware *fw;
 	const char *signed_fwname = NULL;
+	struct qcom_pas_context ctx;
 	struct device_node *np;
 	struct resource r;
 	phys_addr_t mem_phys;
 	ssize_t mem_size;
-	void *mem_region = NULL;
 	int ret;
 
 	if (!IS_ENABLED(CONFIG_ARCH_QCOM)) {
@@ -121,39 +121,32 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		goto out;
 	}
 
-	/* Allocate memory for the firmware image */
-	mem_region = memremap(mem_phys, mem_size,  MEMREMAP_WC);
-	if (!mem_region) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	qcom_pas_context_init(&ctx, dev, pasid, mem_phys, mem_size);
 
 	/*
 	 * Load the rest of the MDT
 	 *
 	 * Note that we could be dealing with two different paths, since
 	 * with upstream linux-firmware it would be in a qcom/ subdir..
-	 * adreno_request_fw() handles this, but qcom_mdt_load() does
+	 * adreno_request_fw() handles this, but qcom_mdt_pas_load() does
 	 * not.  But since we've already gotten through adreno_request_fw()
 	 * we know which of the two cases it is:
 	 */
 	if (signed_fwname || (to_adreno_gpu(gpu)->fwloc == FW_LOCATION_LEGACY)) {
-		ret = qcom_mdt_load(dev, fw, fwname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, fwname, NULL);
 	} else {
 		char *newname;
 
 		newname = kasprintf(GFP_KERNEL, "qcom/%s", fwname);
 
-		ret = qcom_mdt_load(dev, fw, newname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, newname, NULL);
 		kfree(newname);
 	}
 	if (ret)
 		goto out;
 
 	/* Send the image to the secure world */
-	ret = qcom_pas_auth_and_reset(pasid);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
 
 	/*
 	 * If the pas call returns -EOPNOTSUPP we assume that this target
@@ -165,9 +158,6 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		DRM_DEV_ERROR(dev, "Unable to authorize the image\n");
 
 out:
-	if (mem_region)
-		memunmap(mem_region);
-
 	release_firmware(fw);
 
 	return ret;
-- 
2.56.1

