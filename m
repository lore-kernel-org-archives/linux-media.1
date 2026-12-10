Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891871;
	b=XQ9bbBeEKOdohmnVPG+qbR3bZxa875hsEXnRZdcFwV2u8NYCOKaSAtj66TVzWKOjna9Y
	 ZNcogXbh62Pa+5REsKn68EedibpwJy3PM0TrYH/C1o/Y95VBdGRiyR24y3+AT9wu7MAZZ
	 yc1u4XQeyMaMPuYhSxWJxgdtGyZCF4f0pLYoHnT2kbYgrYQaBCnXvPNsPR4MLz7qy1Dzd
	 tKE7fLgounPYqGVChi3tpgNMMNt4wsaZefI5prE4eMcwzuHJ2ktxPStAXFPzg3rxDJB9F
	 Umfa3yPlX2jd35gpg9v4TttIR8bR5AqIY47BRfCT9y5bYsc4e0X801O0lMBALmmb1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891871;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
	b=vrTzIRBpMzXGrrg3rqI2wMsReT36eAz+aAT1JJunF0AEflcE4DlLhk1LbAf/beS+abVF
	 6Dsyp9DEaxaykdaMau1viARCq3qhdN4noqBjgD1NdcZp7VZP1geuAry+nmsTuSfAiM8Ql
	 lGMwwDAXSqby0W8ITcUlEsqXRIGOOkClzccqm31q4kh7tpZswmPJf/4tPI0lg9l880TAW
	 jTUaQsfg5Xzyw/UtGbJ0ojSC/tMqWs3U9CIRcWNb50envaQN2wFrG9o6ZQ3DEglQM6dJV
	 ZWjMfAqeIvwgLKY4C2bTVHj0Ag9bl88kFBC/PJaxwWwljpK3sj1mum2Qp5kkVjFiH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpGsAxnP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJQzCnxU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24506606A336
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 08:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24506606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpGsAxnP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJQzCnxU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4R2F92396738
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 08:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=; b=CpGsAxnPxsJ6q96R
	H2J+b+0IqwznvpsC7GfW6ZAWqq2diH8W4Jd2E2A1p/nrghxSCD3fYglhcIXJc/c9
	8ZnD7oiV6MyOz7M9skeh86QB9ngKxfAuA6M5qxouR/bQOj2GXpeUSUMO7z1mvcDl
	zYPJGmc/NeRhIsp/jk85QMLBjtn/YnuTdVb64q8c6ndReueAnPyVwDtl/KMQjoje
	QjyexRRsHUIOHBDAzQbtSuDal1y7mJALiCB+Tz5/BkqlFXh2YfIL0OYBcSC8a9ya
	minMRfvNsAjI6fDH83Klsfo9dovTc5hgpjYh7PwvKzcFdHdqYbbSZmh2pQcG2DLD
	e6dO0g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n8tqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 08:37:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1645266a91.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 00:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891869; x=1797496669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
        b=FJQzCnxUJLvLYCHr6gReEAmW5QiGaJOVwfWPLeGE5Np6j0xDlTWHZ3ek8lIXaFIFd8
         oa1OZ4+3/RGIV2o7t/8pIME6vTcRh/MUqQFO+NuR/c9NoRb1Ng3nlH6ibQTGVGfPYOW2
         dsBi8PfXbkFmMUwknY0J5Ax1UvrmenbbfZiBkWWTrgrxsuJ1vTN72YRjOAdgMv+AnxYB
         JOZzEj4LgkhDIlNwi1je6M8qDoIv4i/uq/b7NprPuHJr4GEtz9DIZbThYYsOdkcVdBF4
         49syXa8P05AWJXE4/307Kf0QjOuZsw3VWAAS8mnEUE1a2FeGH4OjkrslMDEDeAKsmX4r
         Y1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891869; x=1797496669;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
        b=1swQ3NqcJCN6YHoOIkrVgx+ThGb7+XGdtpRhPWZQo6C4EA95Sgo0UnW+xWkeojNF4G
         I4SJKh6REB98X1FmCIdWkv/NxisMyqKreZtCzZ+abwYLo6m17679jApxf01OW4eMhzrW
         CoytCiqow6vOD9rPmANhxDRnuWcqUtY2wyB8G9yhgpM247/8pavwCCio4PCX7rh1BkQc
         62d0cuMca3t5Rufdgkagk5IaRY3cyC6XKzZrIqAAjzcinIszW1/zpGM6hzphlqAxWSuL
         GcHP4nWfWXLwWiJDSsxD2saJnoLNJRlwFm9nWKx7qEtl/yBUWnNS3FBBKbbyWhP+V33n
         I6mg==
X-Forwarded-Encrypted: i=1; AL+hErGwxDYpT1OSazwZF6BWAXWQ06AuOZS9C5y3YK6V/w3ogt+S7Z6Dcgd65Meh5EUoue39XSilESFaFXyo+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGk+3Iw37bZGxxcLRBOdlyISJU5tOqr/BL20i+wLeFMVu4bbNbo
	qiGtQXWG0Fkm7WB7ofBIus6D/S8XYE5mbeD7UUp6peAk91SigMf0qL7M4fNsP6xptR7J7VmIgP/
	JTZudfXCWlFzhDvZtLUV24ExizG8AsPwhd9A6ylNiGFIzO8DuS+Byi+4Fl2fxqwM47mJATJh4HA
	==
X-Gm-Gg: AZFdTZfZn6vcXlr7ZpraKokOBorBzidJ3agsTMzwtIa/rM+f0q3LhIDlAvSy721w+CP
	UQr49twA1FULjNRWgL/6ROXVRVd374J6h5cm2VXNKyxIPKZkXtNvo+iQI1t7IdZFXf23RETYiBT
	T2ObSG6PelQFGdzy3nVMr1+cyKV4ROcfacLguXcMfuaBMBqkXjwRU9FGyRuBgA6NuwLhmiy7h4v
	YjuukQk+HAFu2cA2AL/9/EStKfYYXT1EcbzQAkg8HIqoiRV4ij4Gd0PVlS3BCrbmBtGw4cq5T/9
	scQU+/PBATAw8OQWk3hZsGabcwpJZGhd6phvOte4AeG0MakK51WpHH8LaoHJeno9Jh3ipD/3lZJ
	xbUytKYRIBA9iv15NSwIFYEUQewzsNqBMaJocC7icIo+YEZ5ajmS1R0HgATabzLVVNkyMY3l70A
	sRijk=
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b86f310e2emr4836241a91.27.1796891869103;
        Thu, 10 Dec 2026 00:37:49 -0800 (PST)
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b86f310e2emr4836221a91.27.1796891868611;
        Thu, 10 Dec 2026 00:37:48 -0800 (PST)
Received: from [10.204.100.22] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fc1fasm33896555ad.68.2026.12.10.00.37.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:37:48 -0800 (PST)
Message-ID: <f61397d4-f932-47cd-829f-bf773c2396b2@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:07:38 +0530
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/9] media: iris: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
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
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfXwvAk36FBb8bY
 9Tvz6Rwh/9yfg+NZd3O0pTaaZRdq3gU/W7aLmfMj+H4fCgqilK10FTuQfBBHaTEy4bIt91fIj6x
 XhjGgBbxJzNkT+Dh5+Zn5nQ+W4UEewXuxURNGk6k19l+MPS636YetBGym7TQZJ5ZLIh0J6TSJY7
 agYTjMWrZmXuAR5iMJEeFVXPlJ4TRjmAsmMYWFzzKehdU45wrnvkZqVwEjjtAATtxmQ1ueq+7vQ
 y7gJN34xr/eT/uOi7uxh++rme+1DzefDayrydaB5DZ0AocWnPRz+zCLZFGqkEd0+v7n8umesQop
 btdQCEAyHjLNFy+X1BDkg00I3Nw5FFOWxne63jp7z1cmYtPzR5EvK5pMNjFS2e8zQ27bcG4Hv0y
 kyoTPl6MadPg2boWz2/eGx/046vAVtcDSM58lXTJfOVWF5bMxV0BmHN52NuxDy0R3sr00jC8oFm
 a2k4DbygLKDlayKU6oQ==
X-Proofpoint-ORIG-GUID: wkuJloszC9MaVMXg-3PXJ7_HB7dbDKkP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX59IV8tdv9DbL
 LOC4mZKK15t/6BrfOyf3tQtRmARhzH3hza7nWqwdbmXWF7oTDmsgOB6DkCyfoY62hAhG/btQT3O
 yJCLvvQlNs9eixLwBOVJF9+eVzV5jqs=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a64de cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=IPW1HvjAi2Ybnx4YxLQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: wkuJloszC9MaVMXg-3PXJ7_HB7dbDKkP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100034

On 12/10/2026 12:54 AM, Mukesh Ojha wrote:
> iris_load_fw_to_memory() calls qcom_mdt_load(), which bundles
> metadata initialization, memory setup, and segment loading into a
> single API that does not expose a PAS context.  iris_fw_load()
> calls qcom_pas_auth_and_reset() for TrustZone authentication,
> which is the intended behaviour. However, a new
> qcom_mdt_pas_load() has recently been introduced that works with
> a PAS context and can handle everything qcom_mdt_load() provides,
> along with additional functionality such as shmbridge creation
> and retrieving memory from the shmbridge buffer when the same
> remote processor needs to run while Linux runs at EL2.
> 
> Embed a struct qcom_pas_context directly in struct iris_core and
> initialize it with qcom_pas_context_init() inside
> iris_load_fw_to_memory() on each call.  Replace qcom_mdt_load()
> with qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset()
> with qcom_pas_prepare_and_auth_reset().  The
> iris_detect_firmware() scan retains a separate memremap window
> after qcom_mdt_pas_load() completes, since it needs to read back
> the loaded image data.
> 
> Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_core.h     | 3 +++
>  drivers/media/platform/qcom/iris/iris_firmware.c | 9 +++++----
>  2 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
> index 3e4cf652bf39..01d1e4377812 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.h
> +++ b/drivers/media/platform/qcom/iris/iris_core.h
> @@ -9,6 +9,7 @@
>  #include <linux/types.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/pm_domain.h>
> +#include <linux/firmware/qcom/qcom_pas.h>
>  #include <media/v4l2-device.h>
>  
>  #include "iris_hfi_common.h"
> @@ -82,6 +83,7 @@ struct qcom_ubwc_cfg_data;
>   * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
>   * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
>   * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
> + * @pas_ctx: PAS context for firmware authentication
>   */
>  
>  struct iris_core {
> @@ -129,6 +131,7 @@ struct iris_core {
>  	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
>  	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
>  	struct dma_iova_state			*iova_state;
> +	struct qcom_pas_context			pas_ctx;
>  };
>  
>  int iris_core_init(struct iris_core *core);
> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
> index 16e19c65c7ba..b0f07a9e5a05 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *core)
>  		goto err_release_fw;
>  	}
>  
> +	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
> +			      res_size);
> +
>  	mem_virt = memremap(mem_phys, res_size, MEMREMAP_WC);
>  	if (!mem_virt) {
>  		ret = -ENOMEM;
> @@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *core)
>  
>  	memset(mem_virt, 0, res_size);
>  
> -	ret = qcom_mdt_load(dev, firmware, fw_name,
> -			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
> -
> +	ret = qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);
>  	if (!ret)
>  		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
>  
> @@ -232,7 +233,7 @@ int iris_fw_load(struct iris_core *core)
>  		return ret;
>  	}
>  
> -	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
> +	ret = qcom_pas_prepare_and_auth_reset(&core->pas_ctx);
>  	if (ret)  {
>  		dev_err(core->dev, "auth and reset failed: %d\n", ret);
>  		return ret;

Comments addressed.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
