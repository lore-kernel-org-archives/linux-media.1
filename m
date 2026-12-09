Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799720;
	b=VnRoR5zkruRGJw7wNZE+2T60N0S9p8n4V7UxywgctT/r8bREYDuUt6O9fxNZzE31cPDx
	 GXtH3KzABAdIY8+7naNI6bWWGCUFf3w5luRiM6iRb+tigHdS1ZtcqP4096VcjPyl0Wnzy
	 Z1NROWkOWRW1yPkLj6lmbRSYckg7DEJ92MkPOrZOJsbFNOcBdDtbdB/2XsvcsHkEEgEhz
	 CKixvk+aQwIVMTghJQMge0DqquSf/o8e5qh6FIbKi/iAfqCZ2u1u3kwGUGRAdOqIsnOyH
	 gpkHo2f4UDvhsX+3dVJB1v6Ak0K/9xR1GkaJt4cgrOUPytDdmtcv3eouosgVWgUYfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
	b=48+/5ZT7PaTNfjHyDdEJ9b2pgIjplUzTGONANfnGwLFf/clwOI1E2trgrI/R9L8giMqo
	 fVwDMoa11oPIdZNawrXaTT/Basw9fhs9C2YwjIthO+sjGePCLiJ6pS+NSgfyUMn150NfA
	 SIMA/R4hwKOlZXTp3cic8KoYa3pmDU1Xax8UcPEDOGPowZAbGfXnc/rAHIUvHSDXuwyhQ
	 xG3TNqKG1RXhMm7ZII7L/z8lerA1T99LY95Nuy2stikgUVYaZZvnfaLqIKuNDMlSBuiJF
	 tqnBjM6WtjwCeMriSoWJ69BIBznLh06TJSPS2rXsrZehZJJrigaeMxBGatyrx5uSt6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBQBbCwY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxClfdj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B29606A334
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 07:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B29606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBQBbCwY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxClfdj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xvX83945464
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 07:01:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=; b=YBQBbCwYrLLWgMtV
	qn8BafYO4ehVlUdF/KmXdKKblXi2AXbZvFXvNxGtZwOffJ5qjLnAI9DQ0TjuhL4J
	qWgSFXvGXD+S0pTB8b9dsFApitp1GUKJvyhaXnux7Y+Vt/DvSlT76uxLti3ZTllC
	+acBSk+dpJuemagZ5usYoC3kXZnCJwKcDTAUryEU+zJt+zjnYnZANkPML4zYyvBO
	46p0QPIlzoJA3Gu/Qty5TxRQPRHswzBWBuJNNl7KRI+7kIW7q4dnvD2+QiYJy/Dd
	tbMTf+spLLElAWJl+c3/2jqMeIT+3ImCi3EWQ8pI05X7W9cjsVk8aKdcWfJhNXq6
	FfZ+4A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmrxx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 07:01:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f14314e32eso5115865ad.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 23:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799719; x=1797404519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
        b=YTxClfdj7bt9EyAfN6kJqGjoxcCE7MtHBnXbyz2EMru8c2aO0L6CIMQNDczRTTF80j
         gAQVqor5BXbRRxlzlDNa9pmR/KbnWnVT0rtIwHlH7mGzUU800iENVTawLvA+mi3qDMhX
         6K6/QZ04goW3o/RNmIpxRVQb9qJ6sqYoZHe6OhHHGlYeKoBvKfPxCcuM0KmPxuhkVPRr
         C+8wr4y7oJtArUm69aTwlt5D53CM/7+hYC29TS1rXcKa5Yy1BOinZnu7jKyIrnwGWN2f
         OsuhuOsQY7dgRYmngRBYu8/ly7mmcd3aTco1+fggEfko92xda7bk+RaQ2DkUzsvPC7N2
         F5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799719; x=1797404519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
        b=KJ6njuh9Q39bsrvFjiSaDHQLpgJ8GLdiIp6vfn7nPInOhvK4XcDcGJ/yunhPewgnBb
         fRMcpDkWI1zNC4uH4DjkPO5G1uOJoDz4VDhJma/n4BDzY7YXt21hddGoWdFtbZcoFlum
         E/63P8bS+pXAXowswqWXDImL9UB2dditP+DNAFuFn8wsA9SAa0zpfAdlhlzbLKEtENZJ
         xocarYc63XFzCHA+kUp8VoEEQ+v8O3VgP0dspQggn8aOZ+hv2VzrmKpiT/Pusivk53Vg
         scjZ2GNPMQ1lHN7+/7/Fn4znWJVknzhYI6HoB0InU+2yMdazHY0di75JW1oFFW9Ll79X
         shhg==
X-Forwarded-Encrypted: i=1; AL+hErEQuYkH44iHwjURnl+7aCN70ARl3fLATQp8fUWOWCYtF9gsj0jHRW/H5Ubr85Y9ou5ID512gy4tQNfpmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPfW+peYW55dtI/IHbDRWZXO9Pp/GJU6Eh0XEgwTpmEgkWBOWc
	VIraYvQTJVCDPp7y1iLbfFUMp16w5eNWFJURJMOdjqZ0DhaTQnCr5IHJZgPmTitdpb2rAU8Y+c/
	OF0vzILVp5c9z/UBG81G3kmtbFUxBvaYKlIEL2myjdCkHJSruBDHYQ+Ww7upuTldJKQ==
X-Gm-Gg: AZFdTZfIfDZO8mB+hKxrkD2OeXDeI2U1ojJWbmfAgXnsvn64Pqc2KJg7G6gZlTgeJ9e
	Lo50FZTST3kkonchEaC+tK5fVM9M40WM/Ep/MQxXTqVTy9l5TuxJi6FKH86xc8yvx7dqm+/73yo
	1frYpTRpPUlmA3yNMtZ+BbRemFq0wfj20RJnXrLAIuHkKbQDeLYGHySN97KPvJVXctbc8nxS0xC
	etL7sueiCtqzZ3v8/KVDRXjhiwwjUXsMYlfv7RL8cgcMr2jB76qZjvWJgJWBeUIFKJrBFTiGLI9
	sKu7X91whhfwcCB/6V6mTgTmeb3j6vRBpnHB5wooVT9kXzKP9yNrUGLICQozZ8Uswy/nDgl/VhL
	JV2qSP6+04iy9bpip2k9bsgaDwESvV9KYqCZ204ovl3truxGViq30reOnKaqKLuXPSHd5dB+7+U
	OT
X-Received: by 2002:a17:903:4b2b:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f42c43d243mr18790635ad.24.1796799718997;
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
X-Received: by 2002:a17:903:4b2b:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f42c43d243mr18790195ad.24.1796799718477;
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
Received: from [192.168.1.113] ([70.95.17.228])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331c72sm9721345ad.4.2026.12.08.23.01.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
Message-ID: <729f979d-668f-4a50-9794-cfcc8301e6a7@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 23:01:55 -0800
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
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new
 csiphy_stream_on()
To: geocausa@gmail.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        bod@kernel.org, vladimir.zapolskiy@linaro.org,
        loic.poulain@oss.qualcomm.com, mchehab@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com,
        jigarkumar.zala@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        bryan.odonoghue@linaro.org, linux-media@vger.kernel.org,
        krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org,
        konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com>
 <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
 <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Language: en-US
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
In-Reply-To: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b18fce7 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=7xfVe4b1fJH0z6AxzcO0TA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=q8_Xy4whjInirc0r5gQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: XYv5RGCI7zYsA7H6VGAjus2D2sKQba5w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX9EgeOCPSKxWp
 P/9gmvKUh5yLPKUzOBC7qKabpl2JuOqfVMrrhmCzI9j3L4niSv6fpR69YV5yYdT/DgbURMXSq5U
 P0pthXZNpis3igAi8PnC9e7p5QW27V4=
X-Proofpoint-GUID: XYv5RGCI7zYsA7H6VGAjus2D2sKQba5w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX9sq0+oTopOfH
 8qDDbusUyXDf5M38mUs3WPpviWpPd2zz0YgvS5e0IqpXXTHKIYSzdPsVrGa/qutO80Gd0kvyVc3
 I+xRqPCd+z5KuhpmrB8PU9JR2DqLEzdYm29c6h9t0dZDAMH9kOenK3e+Mym4EHoblpaKB3bmMSS
 mrSC3pukOC+AMmK1cxM9ZTqmumi4PZ7Shyd+q+pSLgv0+aDZ/W8dRA6vYc7a0rv9JpCd6g7CTGO
 zqkpPb0sSrEF2o7mvjVvfoW2EL2UqwUqcIJ90XfMLhQQ2Tj9pJlK4i3pQbcok0i/P4vmk0MSnIc
 9eqfH+Rv2VnRFN6TpgbmgqRlCvh6sjkwnapc/SiGI5SEV4gJt7kXJ+s0j/srvGd3P6EIiK7Q0OW
 hNs33FuJ1s/l1mPC6TWFQ04yf7HG+psY8wuzJnMekCH9qicJP/TMQWnZ0zv0DGKn92zpoT7teax
 WjfA3tPTSf8uDp0vS1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

Hi George,

The next version of the patch will be uploaded soon.
We are awaiting reviews for architectural changes.

Best Regards,
Anusha

On 12/8/2026 1:28 PM, geocausa@gmail.com wrote:
> Hi Anusha,
> 
> Thanks for taking a look at the C-PHY fixes in October. Is there a
> current revision of the series you'd like me to test on the Snapdragon
> Surface Pro 11 (X1E80100)?
> 
> In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
> CSID-680 selected C-PHY, and the rear OV13858 still captured over
> D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
> to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
> live register trace agreed on that rate, and capture worked with
> those values on Linux.
> 
> If you point me at the revision and its base, I can retest the front
> camera and check that rear capture still works.
> 
> Thanks,
> George
> 
> On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
> <anusha.nandi@oss.qualcomm.com> wrote:
>> Hi George,
>>
>> Thank you for bringing this up. This will be rectified in the next series.
>> Overlooked this.
>>
>> Regards,
>> Anusha
>>
>> On 10/17/2026 3:48 AM, George Neacsu wrote:
>>> Hi Anusha,
>>>
>>> One units issue showed up while testing this on X1E80100.
>>>
>>> camss_get_link_freq(..., cphy=true) returns the V4L2 C-PHY link
>>> frequency. The media documentation defines link frequency as the bus
>>> frequency, explicitly not the symbol rate; its C-PHY pixel-rate formula
>>> also has the factor of two that makes the C-PHY symbol rate twice the
>>> V4L2 link frequency.
>>>
>>> For the SP11 IMX681, the exact Windows/QTI sensor mode programs PLL2
>>> for a 2.400 Gsym/s C-PHY rate (19.2 MHz * 375 / 3). The same 68-write
>>> mode programming was also observed live under KD on this machine.
>>> camss_get_link_freq() returns the corresponding 1.200 GHz V4L2 link
>>> frequency.
>>>
>>> phy_mipi_cphy_get_default_config_for_hsclk() takes the high-speed symbol
>>> rate, so passing link_freq directly here fills hs_clk_rate with
>>> 1.2 Gsym/s rather than 2.4 Gsym/s. I think this wants:
>>>
>>>     phy_mipi_cphy_get_default_config_for_hsclk((u64)link_freq * 2,
>>>                                                 num_lanes, cphy_cfg);
>>>
>>> I instrumented that path on X1E and get link=1200000000 Hz and
>>> symbol=2400000000 sym/s. Capture succeeds with those values.
>>>
>>> The qcom provider then needs to keep those units distinct too; I have a
>>> separate comment on that patch.
>>>
>>> Thanks,
>>> George

