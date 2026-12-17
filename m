Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466138;
	b=KENwWjXJ4Iv6FhyeAoxoZRZDStSgLT0nfom0x3U7zOq5bgsbCn9j6nvrYM6+An8cwgBr
	 /spOOs8+nq1kPp/oe0s00b/GoUBNlFRrYF2dBEcJ/bYJK8oDvg6FzT1TM3kPZWcrWfgjR
	 vpUFEYGfNipTUfW9NVR5fRl8i75ZlhNS+WLbWJ8oYTrMSN+tAO4a5JXX+xFneKwj1r6tf
	 X8wOvkWPE/YRPIC1LUSSZCQjwwTfIx3ZZm7CnkT92eGpTEhIFetmzjYxeu2m4wexnmdUC
	 xw3W5qTB3GHYGfdxGXc1sYoTWpTamj1GYD6qr1tKWfrXOwCZKb/Rz3Q/Bkrq6qW47lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4RVsg31LaFEQidWB1lMw6m5geh8kJXAcclexq5++ntY=;
	b=yPlOeSutk/shW/zSChKrlbhKPVl6lxSIlAJnkar8PwaOLOhKo8FKx7umZ4hH5n4uplE8
	 a8gksmQ4ZUi19EwgNjwhutp+p8xzk/RZWwjfn+Gv9nmnMz9Kitd5G7Ycgtszx1yoTI2mE
	 4H4l5SgajyiAvHxahgswBrJkrzu4rP5/BkEJNrXjTbfaH/YOqMKVHwmkfpXjXIWvRp7jM
	 CE/vhN+Msm8wlelpjDKP1Sr4V0TZp7gn5XfJdSIPXzXMKXPWmZ3QVpugffS2JwD+mB7N0
	 r0YouGIWzdIdEzyj4Z0cozQXeVKk75+w5P1Ral3JZY6iUbpoW4CC5gTGBDWRc6r3+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkR0ku8E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4s8Sjhp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A36606A33C
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 00:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A36606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkR0ku8E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4s8Sjhp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuJC7392310
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 00:08:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4RVsg31LaFEQidWB1lMw6m5geh8kJXAcclexq5++ntY=; b=CkR0ku8EW53LouzM
	6BGaYO0+bE40cH8mCJIXQmjLiSg0XNG+qVP859FkeVywZgNjqJ1KnCBGO8WC/pS0
	20jNi9qu45NFqBiudfP7bCY2H3AjQqWOHnAHZ/SbHUFmY/j9/pKCEMUw/ZTJ5E1y
	ZqAdAZS1U7wrl7fDcXajiFEdwW5jVTSogz5LPkEVF8xpQNUMgNn7pVnVM+L8g123
	GHQDOuMtLJZ1UkIeZazvSIFr2Vu+90BcMb3Tz54eI70xTYTPSAf15KlSe2ErsVKA
	aReXBXGFQ8/uwToUuUjZE/ulegkK+UMVAqHDH/wHqJbvVLmHZIRuxR/0lZSOvmvO
	g10kKg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46kjrf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 00:08:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so158226eec.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 16:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797466136; x=1798070936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4RVsg31LaFEQidWB1lMw6m5geh8kJXAcclexq5++ntY=;
        b=C4s8Sjhpy7yxcqomZa7BEhpNH2z/WRI7AoRvJXmT9fXAl94xTFdJdZLDc0Wj/CX0Z9
         P2SjJs4y8cVLuPFIuQLjOOirCUzSmdYp79CTw7AP+1iiABK5zodFIIG7+zIYbC18HCuN
         a5tkn/dwYY31ifnnX1p10z8hBMILxcn8zHdQdLH3h2zSn4wrZvgKaLrcEMWJ0k2GTYnZ
         1ZAOn8s6R4yEdIET8xbfcQmJGmSRan5E4sjkxlRmrMMQ4Vgwl+t8OQ6FoitFH1n48Gby
         tTeBMhokKJg6K1wW9GkPmNddQA0TwiHIFvd91wHVwXzZWUxGZt3PRZ6ee9aaQMUb4Ug6
         Jpaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466136; x=1798070936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4RVsg31LaFEQidWB1lMw6m5geh8kJXAcclexq5++ntY=;
        b=kTUmdHkf1CdFBl7qg7HUP97lP8FnohhInp5fUBhSO6hukYVZSvnE8GC7XwFE4wTQKd
         6yCvh/yA5x+82jsEgkaTzDWQ5NZfL33M2uvqEx1GYRWyHgGI/yXTtIpJIhLiqiEUiCN5
         4+OfIpVkubPA2gD6OhRGDaY1zQyYzrn2VeJd+nKqbGz1vkkNIKTVfdYw/CweBRSXvecA
         VWztyc/Cit2RU96NMAEeeWofRRShaYh2pUUw28R4YAKrs9bbmjEWYr72E/Vuc0PxRvFW
         MW+gMXPd1LNCfKUY+BBkKhmknReX/d+j+UZ3jLR60ngjO8fnBn6UaLfWv2pNm8jMAn+E
         zLyg==
X-Gm-Message-State: AB4q+uEb3xAV/PATK+ZRQnnETBKU+cT+qb+vvyFMzK7SKDq7eEF/caOP
	tKmmXIkgZO6ScMdR2r9l3Fg5i4sqx/Bhvf1P+JPf786wm8Q0XQ+uP7Y/MXynMqJcNSpnqguSExV
	eifLbxKYIQ1JO+u0a5fkY+pJVccHs+BPDMuCkvsaQeRPdX61x9mBwfJUcxMiTq1PUsg==
X-Gm-Gg: AZFdTZfM0ZowJFqm3ruSiCQfIW9T9DbrPVOXivu6LOzHnEDSdSpCl3UAR+PhyyrQ7Au
	59DCJBEylLPGv469zEmU05P1Tg5f9S0QmpdKtPTF7VB6+CAWzWHVZRxq31yfQYy+kNGEQbhieeX
	MJv2g8DhjQTK0uBUpk1syXzAzd9/Rae5jjvyC2bj9HgTXoKXQOMfEov4ZTICf2v01fK7fXIn9Ia
	dj+PU10AcRqGyerRuyJBXKFAn1WOxtyyG1+BoXFrhky987LMTONyFnDjWtzzwpOBTO0R7AKN2fQ
	4zaV9EPJCgCkppbVwSGDPtJpTCfy3YLPADOvsbbsLbbWmv0WI1/0n7SqgY+EQ459tXVUIYXRXBS
	6T8sjoh4HRTpDt4nM3HE3aQoacvjq2NqK4X9IOw0WzRMw4j+F5ud/4ULHnbQEe+koR5I6PHAYQR
	I1DmF0zqf/ZdEZBLXrPVCiGZ/ZPDsxm3uPH94dTSg=
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a7078286emr387318eec.20.1797466135765;
        Wed, 16 Dec 2026 16:08:55 -0800 (PST)
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a7078286emr387283eec.20.1797466135075;
        Wed, 16 Dec 2026 16:08:55 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm15385964eec.7.2026.12.16.16.08.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:08:54 -0800 (PST)
Message-ID: <c6fcdf8b-c353-4875-8415-85b2fa66373a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:08:54 -0800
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
Subject: Re: [PATCH] media: qcom: camss: csid: Handle all source pads in
 csid_try_format()
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Robert Foss <rfoss@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
        Milen Mitkov <quic_mmitkov@quicinc.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-camss-compliance-v1-1-96a572e44403@oss.qualcomm.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261216-camss-compliance-v1-1-96a572e44403@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b232818 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ve6gnWneCSnV6d0Z_vAA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: R2s3a8ZHBuVbBrugtyGWpzWOLOZwbquG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwMCBTYWx0ZWRfX3DQ4bSmpycBr
 JiI7l+kqHacrBRP+NHbBYjdSggwPQvVfuihMgkf8QR6sG7C26SLHLIN5Vhqr4fcMxbkCePaEUVw
 xULAsUXoua9CF+nM3XknMY4uIGqSFAI=
X-Proofpoint-ORIG-GUID: R2s3a8ZHBuVbBrugtyGWpzWOLOZwbquG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwMCBTYWx0ZWRfX42Qx44VejnvA
 oprBgIx3qBD2JFVsrVaTy8myPTqkjS6RWz5RPCcCuot2INk7qRicBYpwT1mp0YG1m5Rxc7Tj9JQ
 eP3nKrdsuVvHfukwqKoEVZWCo2rBKtwNMx0gD3HDRuCLqZKwR6BPL871bCQOCfnCLcJ0sgk7SaS
 421FPv56y9weuPWH2ldQJ+lJKphw4yNvgHZ5LzkDf/JceWw9mDJHfGInXh9X9kwzLAvJnVFJkiA
 RMPmz4N2kWlhG1jbiKgXCmzxVAIMtF475FZ8BpbHcY1CzIThTibE654iVYFuDq8Rjryq+l+Vgp7
 NtVzVcttzicLqRjTtYEAbSbCw9aLJwP7112KQm56V5KEl5qsIJItgArNplpJnhYwQPWIJztg8fG
 Y8uj3F9KSoi8YDE58KhFgV/pCzWhhPulSleNK8IFmlfqFqczOldLsZdLjrVovZC9uIawHQ5nnDL
 LuCAxu0mg/4gEqKW3NA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170000

Hi Loic,

On 12/16/2026 9:37 AM, Loic Poulain wrote:
> Since the introduction of virtual channel support, CSID has four source
> pads, but csid_try_format() only handles MSM_CSID_PAD_SRC (pad 1). For
> source pads 2 to 4 the requested format is returned unmodified, which
> breaks frame size enumeration and set format, as reported by
> v4l2-compliance:
> 
>    fail: v4l2-test-subdevs.cpp(171): fse.max_width == ~0U || fse.max_height == ~0U
>    fail: v4l2-test-subdevs.cpp(448): s_fmt.format.code == ~0U
> 
> Apply the source pad handling to all source pads.
> 
> Fixes: 3c4ed72a16bc ("media: camss: sm8250: Virtual channels for CSID")
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/camss/camss-csid.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index e8ecac3505b7..64508633b2a2 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -843,7 +843,7 @@ static void csid_try_format(struct csid_device *csid,
>   
>   		break;
>   
> -	case MSM_CSID_PAD_SRC:
> +	default:
Just a nit: for readability, can we add a comment, "Set format on source 
pads", here so it doesn't read as a catch-all branch. It would also 
consistent with the SINK case. Optional though.

Reviewed-by: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
>   		if (csid->testgen.nmodes == CSID_PAYLOAD_MODE_DISABLED ||
>   		    csid->testgen_mode->cur.val == 0) {
>   			/* Test generator is disabled, */
> 
> ---
> base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
> change-id: 20261216-camss-compliance-573312a3b40b
> 
> Best regards,
> --
> Loic Poulain <loic.poulain@oss.qualcomm.com>

Thanks,
Vijay.
