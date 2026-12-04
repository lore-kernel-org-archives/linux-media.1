Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395807;
	b=W8DPnZoX8Htiaw/VoPTAL0SB0/ANiuJHxeNYN291BkvlFPdE4rkK4M3iJi1eJfuj4E6w
	 lYr1OvH2s4jN8X8NpBsu0pqLdT+/54d/Bebar8c0dkj0Aw18oxETLUPNSUXsULthzuTLx
	 /icpQfk6NgRZH9m0jP5utloBo9n9M5I+nUlpJ6uuk+fVMT91hZnY50LoZOpdmFfrkByjF
	 k67oTTOW8PEIyJvafAqOBlGx5gxaiIsXlUkB3wNoKRFc0Dus0D2MPG4XVtQ3Q0qERFBzs
	 UYuzXZiEF1CbSCT7MeEffpA2WvM7kJCqGUoQrL2+tZ6mH8t55CK/J84+Egp4LJOLiHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y1iO/NRL/SRbcdYdrJ18vANoTm43Lk8v1BYPX40N1Fo=;
	b=QaGjinKyvdXbjslP+aLJRweqcm4wDYbiX6n74TyTFrg2wkbAnOB2Fe7kjvFTjDTIKGo0
	 +aYNJ9vn1cbzhcpbqs1UPmAJO56koAgksAm2mUrqXWPFhYQ1+5JBqW+S+isTOws70bydP
	 sMp+TY7fdmYn/b30E4MbA9Wu0pd9Qje3s11VqMHCddPrRp6iqrLdMpC+E1wt+TUc2/1JT
	 4e3Aa5LbWMM3RCQ0qbDrEjykj2hMFvOQCcHHIiEc7H83fvHwe6CjCPUYH3pQJVvOpksK+
	 kvAL+XLAZwACVVRAGi5ULaJiTShQgPULz/4QoppBgfh+jjfhndR+zWlFT044P9Waxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5uZs4zM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Rogo/DGO";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5F7606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 14:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5uZs4zM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rogo/DGO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ER2093264306
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 14:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y1iO/NRL/SRbcdYdrJ18vANoTm43Lk8v1BYPX40N1Fo=; b=e5uZs4zM3MoKOvu9
	RPiUHlN8Zhu4U11EhCo+of6ZcmxKhJxd4PTXTc9i5peMYENWsapEupaOfneU+sV9
	e+Vriou1QhW6Iqd+5p/yWRCZkXa03YI0FflLJb96EvHgGkdKdedEJlq9XzmB+Vr2
	0RiHEp76yzYJtEkYOEOYPNikObiE0pjubYjLIWrpjcJdVisjucu7nV+kUlhn7cpF
	92Kaq+x6nC+m6mwNf2dHuO3atArnuJMUkzZsy71H76MP7EnHRwYWPxZdHnbo3jeK
	7mvXJQ1WSOHs0Y2t9aoVE0MhhR+pQ+7UJT4z1flvM0koLoLA/72tcV9sfIpPS8+Q
	Uykskw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qhrqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 14:50:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so139580785a.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 06:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395806; x=1797000606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y1iO/NRL/SRbcdYdrJ18vANoTm43Lk8v1BYPX40N1Fo=;
        b=Rogo/DGODpXd0spyXykSO8GdQAaqBD3/VrueqZr8bSivUWIEf+1n3wOOkKdJMLTy8D
         oDC5d52/JgwukEyk7uzd5i827f1gPTDHsBYCUV4+O4FP2pkMOvCx91xLFOk9PpY7flI1
         OKlDU0P+OVs2Ryv/oLuRg1zrKg8Ba4inRCttJsHmsvMfTt+bUN9nQbPTGZnctjtVIaw6
         wJcB9JIQJguK+xgouFOMFffyLlodAKxMN0GgUNwxVqWZZxBGDDjTteSIUUxus9heV9mS
         ugF8nRbnMJWsnvViavbMMfoftfJvMiGBJgt13f608hDShkF8uCuLCAdoMP3cTxMVq05i
         sGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395806; x=1797000606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1iO/NRL/SRbcdYdrJ18vANoTm43Lk8v1BYPX40N1Fo=;
        b=Y1nrqKj9DBCDA3FYW/g11RzpSJopc9zZSd1r8WCtGhpPDaJgdjRfB3H14XbHM/PhYE
         KEwxx2l1+qADu94muxHjiL2fuy7q+tcSCTCGSP8PYquwTdqpTKouT1Mt13e7WXeRXpcs
         E/k4KMY1f5sIiO/AxJVGdbSlTt7+N9reTSXQnnD8xRfuF0Rps+lIM3Si+ksaMl5LHlu3
         UBeSxmndbZAX/HfbR1JAKzTt4zuE7h2Dz8fIBOe+EafyGtBJKJ1/MZ5KeTGcuclxZgdO
         mECtzrYAPwIHLheNzm+oLnfyGTHhg1Kyhq5YRObE5eyZhyeECACbiapaBhXULDeklPxb
         naCA==
X-Gm-Message-State: APuU4Z8t/ImJWY4I9jr3TxOzw+BDq5ce0T/Poqqi3tT2wI7g7K6y2HFH
	9o3A70oq3dQ+25o+7PLFbm+a2WrfN6vXe+o5JXF5NR8vOZioN0QTIcSP4TmYeOl3iIpTOPc0tit
	MEEUsVLnCH4y2+GEKuibA+EV8AYyii/xA0QYLcF2NNS9baT2q9bmBMZaKZy+C8HaKEj2rKdbZ9Q
	==
X-Gm-Gg: AZFdTZcy50lLgz5x0mneXNUPHm7hYnwAglGIgQPIDMJuE/cbhOlElDeUVbZAnFbBkVK
	ohgCh08x/rkFwe+5ETDWABMAqqg5OaC0Sy3FcO368cpuFfFGDE3Y7tRMoLlRQrcDs+28RSzyuDU
	IPoMfC06/gzWI0Q3AHKz9aYhtSCuO6CvHSMz0NE/4ugwr8ODK5FxIoP+H0IRg+Pi9CtY+xWTA48
	RlZCGuBRMYLRGXGmMUOvDP8PfU6eHAHYbxr0NLNGWFD2c5UatbIr8kiNO3KzdGgVuV9f0TbdDgl
	0LvD0nvjV+9aRfvc8bCaZV2PBbf1KjjYnwaKR33GcJUnM7Iq75q0UkKcGYmAyK35NMQPrMVVUc5
	bEeQ9I0ll+JF1TwyaePxwxGTYNk2qsiqIqZd4IXLlM/jv9jkvYdoKriC4nYt22i32yHrz940SSc
	yqpZ65pmghiy8=
X-Received: by 2002:a05:620a:618c:b0:94a:a39:6fb9 with SMTP id af79cd13be357-94a827e2bcfmr315510085a.13.1796395805581;
        Fri, 04 Dec 2026 06:50:05 -0800 (PST)
X-Received: by 2002:a05:620a:618c:b0:94a:a39:6fb9 with SMTP id af79cd13be357-94a827e2bcfmr315503785a.13.1796395804897;
        Fri, 04 Dec 2026 06:50:04 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm62022305e9.2.2026.12.04.06.50.04
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:50:04 -0800 (PST)
Message-ID: <47aa20fe-74c4-4cae-ba77-b7f1b00af137@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 16:50:03 +0200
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
Subject: Re: [PATCH v4 14/14] media: qcom: camss: vfe-340: Report the address
 of the current frame
To: linux-media@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-14-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-14-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12d31e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-un2QsFxmW-zFnandW0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX1TS9YUmEP4vj
 W4327U2nw523YNgm0aIVUKiZzTEomcLN6G0kO8z3KWD29UEE2mE73GV9veab9qhs8PIA2FYwxbE
 XEX2NqhPNthC0nLMV9YgykTWitoBtuE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX4wSH8wXxtyPW
 x/SeBV23bxLxMv7gnNzcuPMQXK7Xi3QXV4UJHcaj+DDN75qut6tJOu0CrFELm//M8QHF7OaxwPw
 56XvxgGbZhmct9GDLofygMSR+XPSHEC0lPUouwGMKAfQtD+jvN98Qc934B5JEvlVOLnUwhW4dZB
 X3PQ90SFzD2Hj4hg/BBGFsZU6GrSflOriO04sRwB6OkyJKnMKbbn4sYz2q2uf0OZi15We7Nmi9l
 Rwx3YwZxYuGiBvXTelJThywJaRX6yEG9R1nxXK0SjaPbgPW8+bmic1yPEUOQ2RkSzhVOzRG/wYn
 Gs01CvSAeS1VQ4Mi8jggqANKI2HM9r4scjIrZSYgEh7SciDAAWdOnqbRWAhQgV1GkyOta390EFT
 m9e+6DGq7j+e0Q9TM/+FeqxxFtVn77RVE32ru8CeOKJqb0N/gX4PeiHMX4m408wZ9VADfjxy7h0
 JiglzO/YXe68Ul1keKw==
X-Proofpoint-GUID: IvSi22GRNfeCwajA2zTBaMjn47tVig5t
X-Proofpoint-ORIG-GUID: IvSi22GRNfeCwajA2zTBaMjn47tVig5t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040058



On 12/3/2026 6:53 PM, Loic Poulain wrote:
> TFE write clients report the start address of the frame they are writing
> in their address status block. Implement the operation reading it.
> 
> Documentation for this TFE revision is not available, the offset of the
> block is taken from the IFE one, every other register of the write
> client being at the same place.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-vfe-340.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-340.c b/drivers/media/platform/qcom/camss/camss-vfe-340.c
> index 2526d568686db06a233f0aabe4bc176e4c440ea5..00bdcef55cf2afa43c4dc829c918ce43fea8b9ec 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-340.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-340.c
> @@ -72,6 +72,8 @@
>  #define TFE_BUS_IRQ_SUBSAMPLE_CFG_1(c)			BUS_REG(0x234 + (c) * 0x100)
>  #define TFE_BUS_FRAMEDROP_CFG_0(c)			BUS_REG(0x238 + (c) * 0x100)
>  #define TFE_BUS_FRAMEDROP_CFG_1(c)			BUS_REG(0x23c + (c) * 0x100)
> +#define TFE_BUS_ADDR_STATUS(c, k)			BUS_REG(0x270 + (k) * 4 + (c) * 0x100)
> +#define		TFE_BUS_ADDR_STATUS_CURR_FRAME	3
>  
>  #define PP_CROP_REG(a)					(0x2800 + (a))
>  #define TFE_PP_CROP_CFG					PP_CROP_REG(0x60)
> @@ -257,6 +259,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
>  	writel_relaxed(addr, vfe->base + TFE_BUS_IMAGE_ADDR(client));
>  }
>  
> +/* The address the write master reports for the frame it is filling */
> +static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
> +{
> +	u8 client = tfe_wm_client_map[wm];
> +
> +	return readl_relaxed(vfe->base +
> +			     TFE_BUS_ADDR_STATUS(client, TFE_BUS_ADDR_STATUS_CURR_FRAME));
> +}
> +
>  static u32 vfe_packer_format(struct vfe_device *vfe, u32 pixelformat)
>  {
>  	const struct camss_formats *fmt = vfe->res->formats_rdi;
> @@ -378,6 +389,7 @@ const struct vfe_hw_ops vfe_ops_340 = {
>  	.vfe_wm_start = vfe_wm_start,
>  	.vfe_wm_stop = vfe_wm_stop,
>  	.vfe_buf_done = vfe_buf_done,
> +	.vfe_wm_curr_addr = vfe_wm_curr_addr,
>  	.vfe_wm_update = vfe_wm_update,
>  	.reg_update = vfe_reg_update,
>  	.reg_update_clear = vfe_reg_update_clear,
> 


Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

