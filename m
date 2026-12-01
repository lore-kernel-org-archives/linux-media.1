Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091059;
	b=YHcIbMl63z6JZjYjFLhW1m2LjfDFKInZaOYzvB8YCF7W8hyFRQgs55XN/cy9j1brVDWl
	 DZj+fR9azRwAe4CwSQrr7vmjR3OFBQzju9uwH+zacpN330EihKlf0VOnlwLUVqzRLbnSq
	 mGZuqzv0l5ByaJkvAzjC7yDO5pIChBsCQIyi/hEm6xVAtwHYciJxrhkvi/CWXAyk5ptUJ
	 X9s7zz+Oa9jo2JaDmn/i0IgDIhr5kwHFwFzqykgtKjpNqlIEGJA4qJUx8A2MYaawUqQmn
	 DaAAKymCsoqXb4DhT+jGb9TcLR972/WXS0ujxD87YQT400Puu+iTNaxPdwCvk10cv/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
	b=EwVznVVRwjEgR6PpPEb9KS3IGUMmTpXvxicNATbTpIpnR5PKeG/e7RxIlC0dzNXJjrf5
	 Lg3Zut/47zVQQ2cYyp694RelhhUWsUuZtdOh+juSSYXCDyOvtlmIrXZub8UpjolFtf1OD
	 8b1s0bAOIASx7w7gI3Qn6yvqSkhURSYGRz+OL1DSo6XbaKcSJy6f6ixWTQUiFGC46BDz2
	 N7xjMohEnSNaF+QGoNlvjn1+Jy68KdsqOktCQR8o08z2+MpQhBD14OPxyfVnod8GQxHWI
	 fU3DfEUtYPCs84ZZj84PVnX5HqHvGytwMSnJqPyWktKZIymUtDtnt0dS9oDQddVbtAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA85rCt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoDPIEkT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A00D606A320
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 02:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A00D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA85rCt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoDPIEkT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wjln3987125
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 02:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=; b=evA85rCt7A787y+F
	VpORousXhm2qhDpKkfXvhtVreCskoYc7PZT17P3TgRpS/wlQl2EelH9DLw0sqdbL
	Q17m98fTqXICMKyeUT6Ie8YaAivZ0WLH611TVUIBPzNO5bEdX4XYmKypyblT+4F2
	0Bu0muzdd4Jr6uSNT5j8Iefddj+wQTr8wOafqL93BiICGumQtkdJcE5SEGY2cFMs
	vTG1vEqeaOTxzdHLRWpU241RciXTq/I2XRdjRTNua0QGM6SOyvSQlZHRrL1O7Daq
	7Sl3SExiqnD1df+N/MGx2fYtgFPbg7+ckShFaMZShCTGER+ToNaxbMXYGFP66Z+U
	wKHOMA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgs6b5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 02:10:58 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5bbce6a34so364457c88.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 18:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091057; x=1796695857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
        b=ZoDPIEkTFBqJ4rbeAZv4lf0MN5lr59ha+HgWxTwVWDa8pxF3GmcUYKzniCxtx6bWPl
         Zyxn0eXWfeeFKytXr0FrUpkBqrYc8ACaXAG2rqhgj9yUdYJnWxcLB3zzQQ49eB9pLPm5
         9Nfl7dcuTRIZZ476AfnOFaORuBwMl22EjX80Pu3QcieV7BBQH9Y+Fgi+TRGadEgZaGnW
         TXlONxaz/p/Zb7YwcwUu4MXO2M2A7YCTOGQ3RYfGp6y9mcGUELQ/2ALaLACdGJWZsZDi
         KaooJjb5I8I/NR/XWycwD2zwHBHIx8Yim91r+2uMO/3XwxwjbXt4wMm5Oar+EFBW24jE
         ccWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091057; x=1796695857;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
        b=v2n5xaQ8/qzJow/OlYkNZefCpdgQNZFN2Y1eub3kpDuILs6V+/QAHE2m1LyxJxXO3M
         mqxV/57HjC13KjYTj9AtjmbhEMbkwliEfJHXQ/0JFbiCYJCLh4OGsEVKivC3oJsXVtWQ
         GSjn8URQPirT+z5FbYTzUaB/LnlzZm5Otcc32bT2NbsvXzc/hFRH/QzyaFV7MpzDt/fQ
         yq6i2q1vfJoeV/1PyEVQLTtBj8+vU64ONcGdMq5UTxBWorlQLJx1nYXFQt7DjWlnxLH0
         YCcJVsFi8Kmb/dSjjwNVMCK4Qm++cBD0OPP2xZUnNa1JgJKW6pcrPOMa8XLk6et3GHEr
         +rWw==
X-Forwarded-Encrypted: i=1; AL+hErGZ+MWjxydcARkso0JHzuNt2iWJ3rzSYVQDVr4UXhLEwAEW9Uv4fyLqBQycmAkcvqXG8Nl7hSpFV/AD2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZBUn7YSokGqyqYP2zCFzdM34A4Rtcu3dfFiEepHhiaB6t6o0D
	XOcuNbbwWoQWCRZn5UY+06J1x6/cYgt/uXkG/x88GEv/6i7JOTmmV87iXqfmNc1szbFOQlE+Nq8
	3fWBiqbMCsUf7rCje3xh7Lq4JRfNJ3jpfLtUeT+6/Cr1XwI7w3Wcnc7QgYA6uNPNCBPNeUepOWw
	==
X-Gm-Gg: AZFdTZf3+Fq4fO8YNJv6JOpu42L4jeeSSNxfdcFWBq/ccZsAsnxZIKoTh9/7wrbzZkZ
	eETjySwoAqSfUMUVlgAjL4ylwnuusy0FqgbVH8J9VzHcdwA28y0lwmwiKMHWGZAEZMG+hzdXsWi
	NIxgPCbh/rwSWjODDhsxtaJv93cUvn3kpPcHHVQXVcd9nf73creHS+cnG6Hva2vsoMPzQacQsbO
	NDfQbJMb9/u4DPElTljlB2uU7Q/IBiU0Yh2ZxJcwv0dV1n8uFbn5mhsDjb59IagmF+kkQHeFclf
	mud2GAVqmXUdjovBfkQudov33HBJ/1vhENI/ggI19tpgcEjSY7UFanE6SNo6AGAB8wnddtlpuoM
	voribMdwyu8mSUSFkZbf1FBnq0hz0gTgfiTwC7EnC+m2yhoDcnM5h5bpOrW7xrDNMU/VwSXkHLu
	kHcHXZXfxRJ+rfLMC1vnKv4kw=
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr26575275c88.16.1796091057243;
        Mon, 30 Nov 2026 18:10:57 -0800 (PST)
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr26575253c88.16.1796091056720;
        Mon, 30 Nov 2026 18:10:56 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm78813762c88.15.2026.11.30.18.10.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:10:56 -0800 (PST)
Message-ID: <3c308428-58e9-46a0-9cc5-6d99870accbb@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:10:55 -0700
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
Subject: Re: [PATCH] accel/qaic: hold the dma_resv lock when mapping imported
 buffers
To: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>,
        carl.vanderlip@oss.qualcomm.com
Cc: ogabbay@kernel.org, sumit.semwal@linaro.org, christian.koenig@amd.com,
        phasta@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
        linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <1795076088845-1-b103cfa7@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <1795076088845-1-b103cfa7@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfXyJaaTKBISgmn
 RViPY0JnMCXoVBv7y4QFkvM6G6uFLVX6zfBvNZEXmcKGfapYPlnlLVVKBnqT3hCD4QyIaMqdGIL
 v9qHC42UhNnGJGvO6l4j1T7Q3QCHhWL9RP0/ctVmV8R1ZoKGSY+0QJh9M225lF78NKplgtjgnpc
 xTMYQEh88F58q2PdOX5PMIuS2nAJTPghipF21WcjwE+XUUopcqM7mfRmybdkN7wr+sD6sWzlGSf
 PGsr8yLZfUNM5fGb8Mgn1nA+xcliyJalX5T9VKM7n6CONnLyYqVfd5QcO04yymOvvh1W7fi0t4u
 Wyv5fyTMwvRePeijM1DluMTwhFYskop0/jMfzhdzpH+Y1xZ3qFjmcgUUlZuDi/7EoWjBsx/t4cp
 dDJf6SwQew2mDEdDks2UC+AR2OHMwdkkxBL66B7ADW1mQTIvdUXOWoy3Tsl+B83vCSxtE5Ub8pW
 EVO8A4gHJLANl5DUosw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX0eqrGYY5Ul+b
 aNOW0OFlHL7zdfDgHSGQ30Z85CsD18SRGcCYjVqvRH4T7rzdA3qrangD1Jo2x5FZiOz3JOUGhF1
 G2YV8Pp7zxvCudgp80+T+B9oNJed+Qk=
X-Proofpoint-GUID: 2lZTm-PCgigrAIqwvu0g_qEEPb6P-66R
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e2cb2 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=UuN_9RbnIQ-5dlSAKtMA:9 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: 2lZTm-PCgigrAIqwvu0g_qEEPb6P-66R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1011 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008

On 11/19/2026 1:14 AM, Wang Haoran wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).  The
> reservation lock also serializes the importer against the exporter
> moving or invalidating the buffer's backing storage for a dynamic
> attachment, so an unlocked map can race that move and use a stale
> sg_table.
> 
> Hold the reservation lock around the map and unmap calls, which is
> equivalent to the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers.
Why not use the unlocked() helpers in this instance?  Your proposal 
grabs the lock to call the function, and then immediately unlocks it. 
Seems like less effort to just use the helpers that you point out are 
equivalent to what you are doing.

-Jeff
