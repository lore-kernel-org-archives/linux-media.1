Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112928;
	b=HcluJzQPqV3CSPt7vlp5vn5fwOwbvUVjj9XAdCztxhmTC0GHPjkP4aAXc77jTLAxs1/W
	 8Z3Q1hk8ejQ+Ksk1DLzGm1b9LmxVOQ4Rg7IiTg7NtYeN+UOHHoYhZLDj7Z3UoNIDocrPD
	 Q74ymm/O1y/UCEGRVhI/2x/B8Ruqe+8RFuFTV2q6geJwzGrRNk7os77I6ce+cIamOG2Lk
	 JdCVkfdLPQCG/ppxxlevype4twTPipETGVUy47FO/wnczhxQr44bdKTe2kYv+Yh5PFcR5
	 Kk0zaMNwQcbG+nGCNTJPSbr7i96ZNFUyWwiuwRkAWbURDOVXoUBK+TNt0uO9VkIqYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
	b=0p7JVRT4U8682fzOVeFDlOy1Zs1IMSNTMw514qkWwQcIeT13O4hjmE6NeZ3YdL55g+I8
	 Q958FroNle0MvLkBECSgGjEYd87fp1OggoTGNFL5PJC29qMwM6eVqdtoLFHCYqdeqJCj3
	 Rq2XN3mynhBMVjYH43oaP4lrkAQP0fPWdYaqE+KQgIIU1M+VgErVnjMb/sppF3dPMS2SO
	 /FpDtIgoad86i3SExeJGjBIOSyXAxYrINrZwV7Nf93VBaflf+LVzcxvBPvFVjvt/cEDG0
	 J598XYZrBhFJ9zHakWJixp6qHVRfqMFfG6Wo2pGFhYTyIG+Z7iPZlIKPn8RWoWu7L2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=juTLNxDk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7e+G3J9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290BC606A337
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290BC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=juTLNxDk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7e+G3J9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOB5Xgs1556744
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=; b=juTLNxDk7BoD6L0j
	180dumI+ae297X8nvjZydtwFEHklcIVMepkjnSmHowQdxyWC8Fh9YSDnwCoVkrnl
	sUIWDwEARXzFPtqss1K0gGVd7lnFLWV5cuWO3iYIiPR5QS9PfdF/YvwxHyuhOTym
	4eE/aMqMpDsLY5iRsOp6X8BcW3H1OrxQ4LVxvnEkN2RGRT8lMo3voVjJX4NwJghL
	3fm26LlXh6otIAhRIQ1gO22Urirl+7qBPaPhBn0rnEufIW6l0pFLnX+RkQ/wArW8
	lyU8eAtn70v4C/PJEwCqsO1VYLbJq8uTVmzJitP1vg7+eVPOzMvxt0dGnuo9xg52
	c5IlDA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js27883dp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 11:48:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so4579859eec.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 03:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112926; x=1798717726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
        b=W7e+G3J9E7Pr6S8zu89PKLhE7O3Nbhsc/XkFrtr4yhH8zW4Vzl1CuizqPP+nqFJ2E0
         C0LP1ZypKMjVh+qBSJJODTK8wmtGyuFvpUti0hbfD8LCpa0mpJDhXdgGPTPHf8MgUXCQ
         kFLFTfS9GLflwVoFUhvlLN1fAwxaBN5JTDUKXFGf6SnGpKWmtZv5AR62D02Zd7iW5yZk
         mRuA32rb+YWU8hjtkr4ZuZzrGMdD79ecFceghQ5tGuWi96CqfIZNFqPOchJf2Xr2oiLt
         pYBNFCkJ4ZOOHZfQESqcfeJeFQx+3HIen28R9+A755T8SJDtLUpKoWL508Jl8SvRizFw
         P0yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112926; x=1798717726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNQ5k7Lo30MwkSwQyBzcU8mW0pHsnfJOU/RU7YgkDD8=;
        b=mnrc+eX/U/7yB2BKZ/pm140frIErNBwlqZ2J5V9/o5+nFA0PmLsKHjmpa5mnpLa9CZ
         ieC1eGy/mu31fYJxEC9IrNm0ScymHoSy4ohZq5GIQuRm3Bwp1Y2pIEeSlu+hLdUD4WFg
         0mQaFcrDN4YoVfDptxhSdEdtkTsYhRU68eseRke98XjR4vtF/epBimEF0dpPEXpOFNtt
         E21ekKu596QDJTFnc6H/NF4Mx2r/MN+epbqjGwfqkcNKU6lqeJmEKCqbl0tKiQdtJCmd
         X8nRooGluCn9NLr4rw65Sbc1mtYa7IkrZo4f/f1SISkReXL8B0SL50ep+XIKJWydUUx/
         nluA==
X-Forwarded-Encrypted: i=1; AL+hErFHsUC5d1rMO70yXh79ECBF5MhOVP4nEOJHqWSbIcLDtMlelOeCPxeCYy3K/+tWU6Kdzr0HURLiDRphOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGG0rcxzc5f0Ld5sdq6j1Ds7bsvW6QZIgoDxl0/gg2/0XkuIePj
	BdhnqemSOyzwuXxpKS+mv8LhnpcSflGwoVwuvHjDScq0Z8p1gmACUUb6562V6ZCn+39XFOvxO5k
	0KMJhM92UhHCqszPhYD+YXzzQ5DLPIoMT1servxjGvZnPJjBM8GB5d5od6ux82mxEVw==
X-Gm-Gg: AZFdTZeE6BnU5wjYM1eH7ofxsCjvY7BgipejpjtYDQ9I3tT7o225Ql1/evDoWDS7qVp
	gbNcSWihdJxL91IrPB6R3I3tchFb3Qh6ufYI+BYYSqWxlEElfy0fuD84OVPvFz/kB+gb8iy4ls3
	Xi6PPtE4iEeMUGKZZqFGtgZO5MvO80po4EvkNJlD5a9f882U7Lv0n7BCnRSccVQbpcuYMU3YW8H
	KX7gUxxmrrxMSwwPSInqoHZk3ce1CUtaD3u1FF7R83s1krAamgtFYmmSHsNrbdbqKte1uULe1Gs
	R5XyoDpeSUQ5MdBkKJnsm/eIZyKYBG0CO8BZOImk4+G33PJ9EkD1p68N12ktUzQ7IDm1Hpkf/jG
	3zhnjh6lUD3fXQiBWq1nwMOl2g7THaEIH5lawx/c32SGo6OCuUCZ0gFrVrM3wlnn8LWV0QP/JcU
	emJM+lrmGa2jIyzYWQXeE=
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr11311669eec.18.1798112925952;
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr11311616eec.18.1798112925422;
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:45 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:39 +0530
Subject: [PATCH v9 2/4] iommu: Use resource_size_t for reserved region
 length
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
Message-Id: <20261224-add_iommu_ranges-v9-2-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=7421;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=Etx/tU+Qfrd/oRuTTvGdclBbAwDIFBpNXd2VhJch4LY=;
 b=BRBbQq4dvP4ITYLR4uttV8VoU/WmlIyxzzILRF8uIVSrJDRdVhU0GYZpfv5Wvz+O4wKyq3v3n
 GReELNaWZb/Bqc4jSb3Trh3ft+RuOpRr4BorB/HhcxizGkCTb1siVvs
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX+giYLXRmmMkY
 MdD/FfURwbdD+V6U31A5olfLklQ+kv1tblFL5IIxRFQm8QFTafiJTbLcYbp9tedcXUHzNMy+Q9b
 hrfX+0GqxgAiwCQe4G4xxftBi0m/8LTDWa7udU2uaZlnxu8aM7JlZrP65PQ1LtXGISmbBdJjBZm
 bQA+JeEjha0CvobgjBvWoxY6vVxS8V0NJ60csQAGRoIoZ9V4dPLSIbwHSKV1y2WMLWCqrqh13sB
 pgiPcyLOYNpXt1bOO+XAaAZ2BuBk+rdeWb2LYucJgLc8lCXlxfumx/+rkzxd6Ntjl6OQv7trPqU
 eoZ1NhbXSnJEjDRXYdzSOZhmjMhQR5xPaiKjXrzzKg5MrWL7ea8PFyHZpjHLnzXwAhQBYEsp+TM
 7BR0yji8aNVVPXP6WE2wkrKb2vLfbDQDgW+dV4Bh7Z6Cl1myrPcglWDwA/MEufCDJgT/axKO/yL
 771SitUGUnHLn0yu/KQ==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2d069f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OYu7oO-Aqzh5uGTkRJkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX57vMllQJE8UN
 QM8UbinqPEDNU6xyL9q7q/I2smbvZf2yUx2S3Rcu4aY702VePeeubNMFqAW6gYBn93431pvyROo
 AccVaHLbgx8+QH3T+XsixHOtwgaJm+k=
X-Proofpoint-ORIG-GUID: rSdpbF01UoGyOuC0gePmXRUephnzSquz
X-Proofpoint-GUID: rSdpbF01UoGyOuC0gePmXRUephnzSquz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

On 32-bit systems with LPAE, physical addresses are 64-bit. A reserved
region can be larger than 4GiB, but its length is stored as size_t,
which is only 32-bit there. The length gets truncated.
Use resource_size_t for the length so it matches the width of
phys_addr_t and holds the full size of the region.

Fixes: 2b20cbba3390 ("iommu: iommu_alloc_resv_region")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/d223ee9f-b262-408a-a201-8b16d310bbe0@oss.qualcomm.com
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/amd/iommu.c       | 2 +-
 drivers/iommu/intel/iommu.c     | 2 +-
 drivers/iommu/iommu.c           | 2 +-
 drivers/iommu/of_iommu.c        | 4 ++--
 drivers/iommu/virtio-iommu.c    | 2 +-
 drivers/of/address.c            | 2 +-
 drivers/vfio/vfio_iommu_type1.c | 2 +-
 include/linux/iommu.h           | 4 ++--
 include/linux/of_address.h      | 2 +-
 9 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b5632e82f8e3ad904b15f0fcaf92a..3c49f5020e76ac410fffbe398070c85c7334a24b 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -3202,7 +3202,7 @@ static void amd_iommu_get_resv_regions(struct device *dev,
 
 	list_for_each_entry(entry, &pci_seg->unity_map, list) {
 		int type, prot = 0;
-		size_t length;
+		resource_size_t length;
 
 		if (devid < entry->devid_start || devid > entry->devid_end)
 			continue;
diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index e4bfa1a4ad363b786855137ba86f08c6846948c8..ad52260361c5cbad6ee9f48238cff383b8dd310e 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -3565,7 +3565,7 @@ static void intel_iommu_get_resv_regions(struct device *device,
 			struct device *type_dev = device;
 			struct iommu_resv_region *resv;
 			enum iommu_resv_type type;
-			size_t length;
+			resource_size_t length;
 
 			if (i_dev != device &&
 			    !is_downstream_to_pci_bridge(device, i_dev)) {
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index ad84d450eb926ba41e23ecd95d28c887cd535cf1..51c346b7c71728e85473da11b776b2e02dec234f 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -3087,7 +3087,7 @@ void iommu_put_resv_regions(struct device *dev, struct list_head *list)
 EXPORT_SYMBOL(iommu_put_resv_regions);
 
 struct iommu_resv_region *iommu_alloc_resv_region(phys_addr_t start,
-						  size_t length, int prot,
+						  resource_size_t length, int prot,
 						  enum iommu_resv_type type,
 						  gfp_t gfp)
 {
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index a18bb60f6f3dfdba853b6e16dd2a8616f6a731c7..5c266511db78910d6fd221af5437cecff4931c22 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -170,7 +170,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 static enum iommu_resv_type __maybe_unused
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
-			   phys_addr_t start, size_t length)
+			   phys_addr_t start, resource_size_t length)
 {
 	phys_addr_t end = start + length - 1;
 
@@ -246,7 +246,7 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 				struct iommu_resv_region *region;
 				enum iommu_resv_type type;
 				phys_addr_t iova;
-				size_t length;
+				resource_size_t length;
 
 				if (of_dma_is_coherent(dev->of_node))
 					prot |= IOMMU_CACHE;
diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index ec30e02048a58215881457944d7b17dbe2caae3f..3956f2cd15e863a45634756a32f66d3a84cd6884 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -483,7 +483,7 @@ static int viommu_add_resv_mem(struct viommu_endpoint *vdev,
 			       struct virtio_iommu_probe_resv_mem *mem,
 			       size_t len)
 {
-	size_t size;
+	resource_size_t size;
 	u64 start64, end64;
 	phys_addr_t start, end;
 	struct iommu_resv_region *region = NULL, *next;
diff --git a/drivers/of/address.c b/drivers/of/address.c
index f6aceaea4a48609b69bc9c4e1f7d49440aacd71b..1716c784d2b5a5e641e5f78b80670800c92c2a03 100644
--- a/drivers/of/address.c
+++ b/drivers/of/address.c
@@ -655,7 +655,7 @@ EXPORT_SYMBOL(of_translate_dma_address);
  * Returns a pointer to the cell immediately following the translated DMA region.
  */
 const __be32 *of_translate_dma_region(struct device_node *dev, const __be32 *prop,
-				      phys_addr_t *start, size_t *length)
+				      phys_addr_t *start, resource_size_t *length)
 {
 	struct device_node *parent __free(device_node) = __of_get_dma_parent(dev);
 	u64 address, size;
diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index 7723682c9b8995feedd88c6d31ecf349286cf355..26dd8226edc3d107ef6c6f943471163c1b3ba78f 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -164,7 +164,7 @@ vfio_iommu_find_iommu_group(struct vfio_iommu *iommu,
  */
 
 static struct vfio_dma *vfio_find_dma(struct vfio_iommu *iommu,
-				      dma_addr_t start, size_t size)
+				      dma_addr_t start, resource_size_t size)
 {
 	struct rb_node *node = iommu->dma_list.rb_node;
 
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a3651419679316c5a20cdf049efeaba..1d8f9381a358ec2309503bfe2866f08a1f236b2b 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -306,7 +306,7 @@ enum iommu_resv_type {
 struct iommu_resv_region {
 	struct list_head	list;
 	phys_addr_t		start;
-	size_t			length;
+	resource_size_t		length;
 	int			prot;
 	enum iommu_resv_type	type;
 	void (*free)(struct device *dev, struct iommu_resv_region *region);
@@ -968,7 +968,7 @@ extern void iommu_set_default_passthrough(bool cmd_line);
 extern void iommu_set_default_translated(bool cmd_line);
 extern bool iommu_default_passthrough(void);
 extern struct iommu_resv_region *
-iommu_alloc_resv_region(phys_addr_t start, size_t length, int prot,
+iommu_alloc_resv_region(phys_addr_t start, resource_size_t length, int prot,
 			enum iommu_resv_type type, gfp_t gfp);
 extern int iommu_get_group_resv_regions(struct iommu_group *group,
 					struct list_head *head);
diff --git a/include/linux/of_address.h b/include/linux/of_address.h
index 0cff9036539168b0cf2826ee34417738a4836ace..ae6d96c8c110adad966f2c1bad2cbefaf55e5c57 100644
--- a/include/linux/of_address.h
+++ b/include/linux/of_address.h
@@ -56,7 +56,7 @@ static inline int of_range_count(const struct of_range_parser *parser)
 extern u64 of_translate_dma_address(struct device_node *dev,
 				    const __be32 *in_addr);
 extern const __be32 *of_translate_dma_region(struct device_node *dev, const __be32 *addr,
-					     phys_addr_t *start, size_t *length);
+					     phys_addr_t *start, resource_size_t *length);
 
 #ifdef CONFIG_OF_ADDRESS
 extern u64 of_translate_address(struct device_node *np, const __be32 *addr);

-- 
2.34.1

