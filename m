Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448610;
	b=UYAgzYl1/xc6AmfYfW4/U36LCMQX7VoLFFlmwIT8UUy1h7Unh3YF8MFs5+8DWgmfubsh
	 ImiqMMMbjNSkV8ueyejZOFjUgj3l3OCTS8Ur1xqAp+5maCD9IiF9hTR3WM55nR9w15W+O
	 dprRM61SbTeKVGxZB0yzYnHtnI6lesH50DLNUycw5QjOf3Wc6Rh1T9USgBNMTAZLlAOXq
	 QNQWIY1qJhTS/9crjNs163HkAwnzzQdTv+7M5Mf1CJdwzfRD5BAhIKJby74TOd0Jnc63b
	 dy5a1sj2koqlOpykEo4VJvK+LWvHET7+8jevrMKKrwcHq5xKgKXu4HclGu4p3OuY4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QW2IWqVyrtkYx28lw5BZramI1g3ZLDV4P8pGQGZMa+U=;
	b=B4HnpcC0vBZUZuRfKcdc/GeuGlQxOCno5g6yGw9/UJG6bT1kP//c4w6JLWJG5+iDZtee
	 J11MyIsBKW5bvM/L6TRiyvASe/86QfTIsE7o4RrllueROllUlEXV5DVq2/+CzPjEJWKaE
	 2UEzcEBC8cWLj75CIUvUc+pNhO7CFLUdAFiZtCXlfL8Xr1gUOrbQcCNs5YOyoUBD2gxvi
	 YIzSfzFraBs1jpsCdCMbnT2fqSheRAP9EZRucAi/n33wKfPQ1jAJc7EFjW6Yg+bJSQvhM
	 VXW/t+Qqta3Fmfy763W0ANoT7xeGVe1Cn6fx48nG3vZJBgOdJoRPMaivSe0VqTC3fDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="I/jGQ79p";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VY92VGs/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD15606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I/jGQ79p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VY92VGs/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH5EAe450940
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QW2IWqVyrtkYx28lw5BZramI1g3ZLDV4P8pGQGZMa+U=; b=I/jGQ79pVXY6mdfD
	BGMWDHFvmmynUxC/p2fgaeEuR5dR4aoR3LIXurvGAsJ6fk6ypJEjh1h44lLpFGgo
	YBe1l4UwSrkXXxqiQciuXXI8yXnH+8rC+I4s3cXDIiWhqgIYgsD9WsSoO2S7VMdz
	tS0WLYWXz2XwXn/X/QLYYHJX6npK5j3AKNlYIQpXBBPl422bRjMHIgbHIHFY8dfr
	adqb2shSaMIAFSgiLMmOlhd5p5a1E6xw4Y+rwC4g+kuHk/DpdBVRIS0C2Vhb1SWu
	J20yrjVF1O4XlEAj9NYy0qpktQDHM7cDwIPrzGLS3GO/qw7ngU03EqPS6Gm7YQ5w
	ymk3Fw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxgkv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:16:49 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f042b48870so1641211e0c.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448608; x=1798053408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW2IWqVyrtkYx28lw5BZramI1g3ZLDV4P8pGQGZMa+U=;
        b=VY92VGs/eVzV6IWSZ3QqMYEJdLRVS7Xg86w30qcfmFFip58tBGQWg3eT/M0yIEc2HH
         I6l/EOGgKzcXwMdsAguMWJIkHKBDtQiGKlVybzY6ml1ZZzRHgUp0nZpgpFNsySm2mM+B
         jaPD5kBKukSioakXqT7H3iygUIU+e9ck/r/I/wI8bs+BbLLp0z0xoc5AL7Gw6JOMTC6b
         3eSfI9pdFq3Nm8zuAHYtfpjr8IvnSFXQjwHmazXqG6j2erSyCYt16HFwKlFoCWsAboTU
         jQZhHm7x6y0pcfWvjp9kLh0VzZs677nxbxeTnfTOAGMoOcSe7HP1Z5WZ5El4hqYCr5CM
         fuxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448608; x=1798053408;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW2IWqVyrtkYx28lw5BZramI1g3ZLDV4P8pGQGZMa+U=;
        b=U2Fnn+t8/qn67y/vpnCu+MM92a3BRHH/oTo1VPuvu2lI3ebrWMCP1JFJQ64T62jp1Z
         TJewuw8LzsfZGcIPZU8Tt8fcDDnZSbKPVJ38e7GpJkOkZ76dNmHofPm39jdHSF1JYE/y
         LsVhg6u7a54xAXsCaYbigqhyQIZfWMq/GF+RaCOoPSNge2dC3JFiAoxREhR3NiwQsaQ/
         uLBVk9gMUlVXkOJAE3MXLJ1zsMLvFiedOxHBLr/abqozgdW8XANdBLFHC+f3aVfKF6fA
         lukmoDYIRYysxGXTgkFvfFNuB3HQ6/ajW0sahCwbm8fZZC1L0VMLozamr1nl+z2iTq47
         TAvQ==
X-Gm-Message-State: AB4q+uGO/AV4NdMUc9gTtN9S12mok2Jhq067aCpSKGGamXLvEpAGe+8D
	sl8QN3ae3LeIFE5B2ai+0UIsTiH9LKQo6AHNlTlx/JJnVlHheHcrIyDyOsLgQOHXODR4gehQA70
	9A6BJtdDh0QvEv5oI1rWTaKfN1JZobfNfOJgC020g76X8GMabHUz8eBp/Y+B5SkLoGA==
X-Gm-Gg: AZFdTZfxq58zoiu0+nyZhy1M3NrqNIEvMOWBT0O/O8+2g+mv0rPkeMZrQq3riS8qObl
	igFXRFsWig1GQ9nv8u1aspVNJCDRohA1ZtEbAiONlQVmLxzlxSJvBVNfVlLbpxeWKF/HKUHVWKf
	rKCaWqq9i4ohsEox/mEUt1Pyigi3J9/p6++ZzE0r6rqRu7VbFtXLbzZcQaqN/czUuP69ozMeD0M
	JvI+tHR5+B+YZI0MTr3Z+JzU6s8wcN4RtaebZgmlAqVDIoOhPgnphg//EXzq+bqAIJn6bhksl1o
	arxZaJdjQ0FJyFNVzhoW1zTK8UYjR7RW14DlxFSn9fU9cweFdtBlq8G0F+TLk89kGaqZ9OlAkot
	UBPNgjiYvuHoQ6l/7abPv/oNSLCPQKILKUGQaqT6ries994qkqY19PpmS+91jb5PchWQUuX3fwI
	YeRDO+D19ni7emrPgJIFog924=
X-Received: by 2002:a05:6122:1c84:b0:5f0:f3c:6475 with SMTP id 71dfb90a1353d-5f1ab6799e6mr2370181e0c.12.1797448608490;
        Wed, 16 Dec 2026 11:16:48 -0800 (PST)
X-Received: by 2002:a05:6122:1c84:b0:5f0:f3c:6475 with SMTP id 71dfb90a1353d-5f1ab6799e6mr2370159e0c.12.1797448608067;
        Wed, 16 Dec 2026 11:16:48 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4ca1sm104723066b.47.2026.12.16.11.16.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:16:47 -0800 (PST)
Message-ID: <aa962858-d635-44ec-9cd1-9dc5ef5e3cbc@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:16:45 +0200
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
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261216-camss-compliance-v1-1-96a572e44403@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: j6w55hbApWcq4moTCKDmB0CFj5cp2emA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX9FEdRXJdYuVw
 OTzIKnREdyPXnejWE682ISDIipvjnn7k3rc6X8H2qwHh7uPplx6g7KMqY+WqsOi70YWuTfmR5MZ
 M6R8ds/gXUFycti809R3ZxG0oXECeZo=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b22e3a1 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ve6gnWneCSnV6d0Z_vAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX4ftOsc29Kk4q
 EsjbtKIzqB1CCVotBFrvDJOUuuNPpbayxqxKole01gK9UOiJQoK9x0ozPBebeWxP0zQ/jWIvnAE
 80qTM6SXeWug3S3O4arZ+W46k3WvTbfyKV/GTU6qZOmKx6EN49scbWH/SyMUsu24DwX874pfoIP
 kLgr2jJw74dWP8jrq9A3bPmNAwPztbP4ipLqigKcCbAvuOKw6B6DSNv6dpa+D7QQxOpWaQMZ6aL
 ZweKn8Orv97QRYcoWOQ5Y2t4ozfW07ukk87YTRmUGIBcqCYbvXj+Ow7RaWOergVCu6Iy9vQCqj2
 Sh4N6yIswLTK1uJ2lPtQ3BsH0tqeLMplgmj0Bzy17tiA2/ySgzAjKE5+I1Wf9CPPsixJo4PdT9U
 WWNF5HxAnxhiHsjV/4l0sk2lR/fLhN6z/AHJtj5Ff1nflwYGEI4jbuGRd1qQ63RMr0o5vo939Dn
 u22vyqcbBb83SDM3sqQ==
X-Proofpoint-ORIG-GUID: j6w55hbApWcq4moTCKDmB0CFj5cp2emA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Hi Loic,

On 12/16/2026 7:37 PM, Loic Poulain wrote:
> Since the introduction of virtual channel support, CSID has four source
> pads, but csid_try_format() only handles MSM_CSID_PAD_SRC (pad 1). For
> source pads 2 to 4 the requested format is returned unmodified, which
> breaks frame size enumeration and set format, as reported by
> v4l2-compliance:
> 
>   fail: v4l2-test-subdevs.cpp(171): fse.max_width == ~0U || fse.max_height == ~0U
>   fail: v4l2-test-subdevs.cpp(448): s_fmt.format.code == ~0U
> 
> Apply the source pad handling to all source pads.
> 
> Fixes: 3c4ed72a16bc ("media: camss: sm8250: Virtual channels for CSID")
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index e8ecac3505b7..64508633b2a2 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -843,7 +843,7 @@ static void csid_try_format(struct csid_device *csid,
>  
>  		break;
>  
> -	case MSM_CSID_PAD_SRC:
> +	default:
>  		if (csid->testgen.nmodes == CSID_PAYLOAD_MODE_DISABLED ||
>  		    csid->testgen_mode->cur.val == 0) {
>  			/* Test generator is disabled, */

For me if/else here is more readable, it is really one sink pad and everything else is source.
But i am totally fine with this change as it is as well.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji

> 
> ---
> base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
> change-id: 20261216-camss-compliance-573312a3b40b
> 
> Best regards,
> --  
> Loic Poulain <loic.poulain@oss.qualcomm.com>

