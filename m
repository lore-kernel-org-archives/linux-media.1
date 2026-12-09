Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844389;
	b=qkdqWV7uke2i1oLe3E8joeeHAxDOJArkyw8F7raxOLNPFN/w/NGNpEdlRHkvzc+0YKiD
	 pBykzgkDtmIy74ddx8fQ7cQLLnh4xgxC9IthFxtYIF/sadJf8doPRI8D5XwStOW1HqrJs
	 4U7De1tiXbFcM/d+jDYhsSlWDY/Err8KY5un6avc+O8eVJVSpjKtgKMkusxDJkxJ9Vvv4
	 lEVoTiEm6OYP0Fs8vH8bX8NRDIXS8hKs2HJR6bkgni6VX99gFUvZHmEfagImvCSkrxK7P
	 Sp60ef/b+ZqmTth5r/GDHb1kh9G+eVPpCIuMWtywyCq1YROA85sNqIvpSXzm0xuzPqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
	b=Wz1xHACbQHWftqi0Ga5d1a7hdvoAJmUCGOelbVvC3xwSmnrRUMgIuOHxIN8sJkF7s5mv
	 7An98E/Rhpf34M5wO5aq7QvqBN6cdnzrFdGqq+tFGGS92G+iU3/A0wKLWUM++L4FonDfl
	 KWlEescFBWh2UXGhZTYPSrsDjuR6AhtoByrT12uq+BVj3ALRHv42aj52KwfynJn59rRrV
	 AiKrl/bRTVL7BO7SiqhHnw2ciS2nxvDsMqBRqxlFtQTilSbDvHofLXN120TcmwQVO2mOm
	 InGa0qteC6IqHFIFfL0t5hpzvYMb4sPT/EiiO2iCRCTzB++aKs8yeFFYtRsTqvjHRuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idX8oFrx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IVNeSJfN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1174606A325
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 19:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1174606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idX8oFrx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IVNeSJfN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9UIP3135466
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 19:26:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=J9zelvfkRzW
	Dv38uYA7r4ylfWsriF8ohaU82kQQxNhM=; b=idX8oFrxtP+tRdNiZW0Q8n7gh9a
	Qldf/jWlTY5C2soimiW739BlXQlabxOhcIDe1Z5V34J7l1UNwgxWCvnYj6qWGq0l
	7vAUI2LAqV9qgW8CWU8cilXHAIEFdpoxKpUulcNrkj83FSogooMIy1lkTd2RJZu8
	hsksGD3xfnYsL72/PpA/NQ+mCuey8ccpgrM8peUnJVn0BfDZtqvbgl0N6ebTitSs
	HmOqOM95tggpvrIrlo8D1HV9bsOGIMgY3BhMTI2C1EgTS+HDYeluqyg/mAWiEsKV
	Ha28X/Wq2vF8X5FK5Tpl62i4mKL1eESJtvZmGMg3wT788nlCRMYiQrRtVbw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520pg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 19:26:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso582739a91.3
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 11:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844387; x=1797449187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
        b=IVNeSJfNOcudGOcDKuvEhnkd8zafpbLzoynfZ1Je0GYJe/Nm9fngIbxnkXwtWpZNet
         Tk1lTOa9WJyyH/i/938oQMwrRU085fyEb2yH6wu5KL9pxA2rk5upVmeuM46eJf7LkSAG
         52zuLJ6tGpCMGJnytchNzOB22F4WquagxRS2wPgawGmqP0FXJpeA6kq5bpNg8YIaegiH
         i92S17jjdxvu/PciQsDiivhTXrh7S0qHDBL74nlLbrPuU7MGWDtihhwN4zitWP2KFaO6
         fGpTwqBw7ECjNv46ZI4FoPZixubzYuxctOdjugayRh6oYS51WmTXPfi9yIpPrMx456il
         oE1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844387; x=1797449187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
        b=kpGQivB0imsoiAMh1e8HrZA+L0PO2PWI39SpeDnA6i6TbAxDj220YmhiuIGSgyPlef
         eTgLzNHr9BxBtEioOhnSognTMGH3fSBnsMBKXQTAVDRgDnC6GolHaZmeu+OYa70KTtlb
         Xh5gLySnmDwtpptx9PDVlHT/jbXY98/6Ui5qN/7Pt/ri3gbctqo1bpmesnJhn/tYr8XD
         eMRraO6XOtV/VRzEBm5ny9od7L2TEg6bkYUGwnhswW2OjUCDR845WtvGoTcfLaOSJ3xQ
         rWnY8DIfGO9ZMO4nkneTogroih8dpELc/O4mxCeFu+drX4vp1DYn+hwFcemXDn04b8B7
         h1cg==
X-Forwarded-Encrypted: i=1; AL+hErHD/llqvBpwIVhGjuzWuV2eJw92i9OolotNfAWNzUO77PjBqetKHwW/U+Bmqn1mVa9h1ycOzBQx0eSdEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbTzCEpaEy8jFvPQHlK4dVff04Mc7Hd1Ms6kcyv0OB0NGFyVNU
	bMvMEd8NdY4nem215Q3hJf3N9YwnYbPv9aNg+Oq7uHSeQO03jbgRdD05D01rqJzHTa3iGgsBoCc
	q6XjB/NvVfqvzds+yXiyzecKK5RFYlTIQbNDLr3KiT+HEY9olvvJKWhnL9qNj+pL1nw==
X-Gm-Gg: AZFdTZeD9HRMy1CGQzIxPCLxOBoMT8Ev6YsbsGlk8Cgkf1ADoSfPS01ghU63Ys4KsA8
	bCxBdj4sVpe1J0kOvo8xotUM2/tDHBYEuoViXIZ2/P4kIUAmZ5uNQ0k0hBbcQNFoL0998IoPgx7
	wA8SJHYJsH6Eb0sS0gX1/xOutriAQGqS4RxFgheh+vM02IELVZ/wtEUFWwm7rhE3i/zk0/VR2WZ
	JYcBGBiT4jcAw5gPW+GYgI2X+1kk3uXJCgsUHC/aB6jJwhqlCGmPk6RmIqh1QWYiQadr1so7Hmh
	8cHfdJpIPPHa0ezHC4G9MjzXmFXVKrQwAmFPxoqoZZlprz77lm/dUAUs6Svf6734cZ3Zu04uPW4
	hRxa2ZsuJxpeEIvHyyPPNaLYIq6jEcfKbvja6qqERfd6QvwIQo2yf6IXdpOUVO9R5LoP4Fasw4y
	ya
X-Received: by 2002:a17:90b:4a8b:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b86f361753mr4188146a91.21.1796844386546;
        Wed, 09 Dec 2026 11:26:26 -0800 (PST)
X-Received: by 2002:a17:90b:4a8b:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b86f361753mr4188116a91.21.1796844386024;
        Wed, 09 Dec 2026 11:26:26 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:25 -0800 (PST)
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
Subject: [PATCH v4 8/9] soc: qcom: mdt_loader: remove qcom_mdt_load()
Date: Thu, 10 Dec 2026 00:54:50 +0530
Message-ID: <20261209192451.2978605-9-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: GT25oc1Yc8561Bv73Mu8cwUw3l-9ratA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX/YG5XMjTIMp3
 tXFPMUPt++P0R+F5jtbfa9Ht8rlkr9O0m5l3aZdcGAQsH5WdmCWEmOrLk8Y3PDBzOCYbGz71yYh
 copZRQZOt8v0uIGFzaRqmGnU6EWMMwfh3BWRFuHLtRK3LC4SVjCl58eFjpAtL5hyNDqtbtfiBpr
 fRfZcR2ZSbXKZK/0/7ZLjN0irrcML7+kkTjKy36pFxCXZFwq81Z2DLb8PRn0nhB7Rc0IeHLNJdI
 FCZi+PkDOPKp29ZhUXMGp3pVgrrG8z0vTTWcElhUHuI1DdK8UcdrMStGIOzmyndgOyE/nvNlJ08
 ODqq5eYusj+ciwrQU80hSIEBWO5mULiS/nwIplSbaq/OWLTYQFUT80N1flrbEpM81iByhOD/zSL
 bszA9YWPHQMcCJyx5FS9Iu6DPuC1oYLQCmDrurondPbH30bxDjFD0GN2FO51zc/Sz7/78QEZZCj
 mUUPXBTqVyQoaoKob1Q==
X-Proofpoint-ORIG-GUID: GT25oc1Yc8561Bv73Mu8cwUw3l-9ratA
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ab63 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=GTbpKQ6npsRNubDcNtEA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+LDwGAsWh7B/
 /9inIcYCvj+YuNG8PXtm91WISwhXtU+zMUehumkrp+J9vJr5TvIAOQNjPEvaS196pEyjoaU2BVd
 8vliaOpXCJUDwFOABPKNaQUvsZlbeR8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

All callers have been migrated to qcom_mdt_pas_load(), which takes an
explicit qcom_pas_context instead of a raw pas_id and delegates memory
setup to the context.  Remove the now-unused qcom_mdt_load() wrapper
along with its EXPORT_SYMBOL_GPL and header declaration.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/soc/qcom/mdt_loader.c       | 59 ++++++++++-------------------
 include/linux/soc/qcom/mdt_loader.h | 12 ------
 2 files changed, 19 insertions(+), 52 deletions(-)

diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index c6ec67e1da09..fd638833b17e 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -329,7 +329,8 @@ static bool qcom_mdt_bins_are_split(const struct firmware *fw)
  * @dev:	device handle to associate resources with
  * @fw:		firmware object for the mdt file
  * @fw_name:	name of the firmware, for construction of segment file names
- * @mem_region:	allocated memory region to load firmware into
+ * @mem_region:	virtual address of the memory region to load firmware into,
+ *		or NULL to have the region mapped internally with ioremap_wc()
  * @mem_phys:	physical address of allocated memory region
  * @mem_size:	size of the allocated memory region
  * @reloc_base:	adjusted physical address after relocation
@@ -344,6 +345,7 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	const struct elf32_phdr *phdrs;
 	const struct elf32_phdr *phdr;
 	const struct elf32_hdr *ehdr;
+	void __iomem *mapped = NULL;
 	phys_addr_t mem_reloc;
 	phys_addr_t min_addr = PHYS_ADDR_MAX;
 	ssize_t offset;
@@ -353,12 +355,22 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	int ret = 0;
 	int i;
 
-	if (!fw || !mem_region || !mem_phys || !mem_size)
+	if (!fw || !mem_phys || !mem_size)
 		return -EINVAL;
 
 	if (!mdt_header_valid(fw))
 		return -EINVAL;
 
+	if (!mem_region) {
+		mapped = ioremap_wc(mem_phys, mem_size);
+		if (!mapped) {
+			dev_err(dev, "unable to map memory region: %pa+%zx\n",
+				&mem_phys, mem_size);
+			return -ENOMEM;
+		}
+		mem_region = (__force void *)mapped;
+	}
+
 	is_split = qcom_mdt_bins_are_split(fw);
 	ehdr = (struct elf32_hdr *)fw->data;
 	phdrs = (struct elf32_phdr *)(fw->data + ehdr->e_phoff);
@@ -437,39 +449,13 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	if (reloc_base)
 		*reloc_base = mem_reloc;
 
+	if (mapped)
+		iounmap(mapped);
+
 	return ret;
 }
 EXPORT_SYMBOL_GPL(qcom_mdt_load_no_init);
 
-/**
- * qcom_mdt_load() - load the firmware which header is loaded as fw
- * @dev:	device handle to associate resources with
- * @fw:		firmware object for the mdt file
- * @fw_name:	name of the firmware, for construction of segment file names
- * @pas_id:	PAS identifier
- * @mem_region:	allocated memory region to load firmware into
- * @mem_phys:	physical address of allocated memory region
- * @mem_size:	size of the allocated memory region
- * @reloc_base:	adjusted physical address after relocation
- *
- * Returns 0 on success, negative errno otherwise.
- */
-int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-		  const char *fw_name, int pas_id, void *mem_region,
-		  phys_addr_t mem_phys, size_t mem_size,
-		  phys_addr_t *reloc_base)
-{
-	int ret;
-
-	ret = __qcom_mdt_pas_init(dev, fw, fw_name, pas_id, mem_phys, NULL);
-	if (ret)
-		return ret;
-
-	return qcom_mdt_load_no_init(dev, fw, fw_name, mem_region, mem_phys,
-				     mem_size, reloc_base);
-}
-EXPORT_SYMBOL_GPL(qcom_mdt_load);
-
 /**
  * qcom_mdt_pas_load - Loads and authenticates the metadata of the firmware
  * (typically contained in the .mdt file), followed by loading the actual
@@ -489,21 +475,14 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
 int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmware *fw,
 		      const char *firmware, phys_addr_t *reloc_base)
 {
-	void __iomem *mem_region;
 	int ret;
 
 	ret = __qcom_mdt_pas_init(ctx->dev, fw, firmware, ctx->pas_id, ctx->mem_phys, ctx);
 	if (ret)
 		return ret;
 
-	mem_region = qcom_pas_ctx_map(ctx);
-	if (!mem_region)
-		return -ENOMEM;
-
-	ret = qcom_mdt_load_no_init(ctx->dev, fw, firmware, (__force void *)mem_region,
-				    ctx->mem_phys, ctx->mem_size, reloc_base);
-	iounmap(mem_region);
-	return ret;
+	return qcom_mdt_load_no_init(ctx->dev, fw, firmware, NULL,
+				     ctx->mem_phys, ctx->mem_size, reloc_base);
 }
 EXPORT_SYMBOL_GPL(qcom_mdt_pas_load);
 
diff --git a/include/linux/soc/qcom/mdt_loader.h b/include/linux/soc/qcom/mdt_loader.h
index 74886f772d46..f49de7b388bc 100644
--- a/include/linux/soc/qcom/mdt_loader.h
+++ b/include/linux/soc/qcom/mdt_loader.h
@@ -15,10 +15,6 @@ struct qcom_pas_context;
 #if IS_ENABLED(CONFIG_QCOM_MDT_LOADER)
 
 ssize_t qcom_mdt_get_size(const struct firmware *fw);
-int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-		  const char *fw_name, int pas_id, void *mem_region,
-		  phys_addr_t mem_phys, size_t mem_size,
-		  phys_addr_t *reloc_base);
 
 int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmware *fw,
 		      const char *firmware, phys_addr_t *reloc_base);
@@ -37,14 +33,6 @@ static inline ssize_t qcom_mdt_get_size(const struct firmware *fw)
 	return -ENODEV;
 }
 
-static inline int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-				const char *fw_name, int pas_id,
-				void *mem_region, phys_addr_t mem_phys,
-				size_t mem_size, phys_addr_t *reloc_base)
-{
-	return -ENODEV;
-}
-
 static inline int qcom_mdt_pas_load(struct qcom_pas_context *ctx,
 				    const struct firmware *fw, const char *firmware,
 				    phys_addr_t *reloc_base)
-- 
2.56.1

