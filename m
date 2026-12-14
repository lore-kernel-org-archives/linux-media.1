Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238757;
	b=Q2RjBBs3iGfb/3wiSbzgvtWI2XofgDD129Vd0KVlBe1q5b8sYRtFiSm/CzYcDmvG/7Ug
	 NE2toM/CgRZgjQ4cohDbxYMkJ0EdVFAUfPdTMhq41lFLXKZGzfBRdQhNQssZs/OK88Lhl
	 azRZPDJQyG7KX4pkAcsrJMkmxZO58CaQfSyyX9LHapsIPbBuIvKJrgll5yzv5I94CaHGk
	 G2CSyOdQwDPzaZdHL8IDcBv2RG4NqH0LQjZdUDkIxIkmv27NF3Jg18W24RuuJH7VAexn2
	 FRx69v+3fxNf3BYAqgT2iMbv5kqKuAeJ2aZuA9kyRNqKvqcLfsXPF/8Ha203NfPnmRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
	b=CrlyKZ3nUU9DSy9sra48AkV4hhcQnBwmW0lUscF7unWY/C+Reb6khXvTvXgZfSKh/uPy
	 8JIFOgC5zQNLUpIRja2eMT5pz2H5iCqnvnB9WaZukCVhkHJaD0S0fjJGLuAQG7Wyioknv
	 hugHyxQYOxlhFK5SxtFDl4d8I1bLcQkFpsiJgS1dXxXA7Qnw6Kwtg+qYU7TmARdzTC6ks
	 hHOT4IFuAV2U1eSJje1VpZcihKJv5UtpdGmPMgH057xn7e23UoQrGBIvjhryXXFDhk4cn
	 oGDJcsSh7upR9yjx70lDxtSGVQU8fgvhiSAzg+//uHcd00VgpBrGh8hIM1Zcy8QD5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Kni9qo/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRyBipk6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3102606A32C
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3102606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kni9qo/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRyBipk6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Baq31569103
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=; b=Kni9qo/y2zPx41qN
	0g7dtJthKlyjBbMXwlP5+5iiSzohOzpIxhuW8Hyy3U4cUXGLZcSfPiSJs588JQri
	MaYM5WY9KxixeajJ0AdPdQFyMd7vw6gVR2LEhWU/JMYcS/sWv8Wab9VoiOGUbPRl
	50RIwqkjz6bh891VyrKVx8XHfv8tzZXEYc3eBDqjCc1401xHPxC+Vcu7oURdcpr+
	mgBZGiU7N3Lu6eGlne3r1yMt5VRKILNISXPmv83zdx4H+cuVparHxv+D455guQdp
	wm5p6ztIMynLSzJSh81lNTHwRFUXrkrYlLSmEU0vZLoczLQpgZKuppXozean1Ei6
	g3rWtA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw05uf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 08:59:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-945e8a244bfso11493985a.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 00:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238755; x=1797843555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
        b=XRyBipk6yR9Vf8LsMI2JoANtAfQS67jUFd76/pPmzT/beP7jVpLQQOFsXDxD6ZLoyZ
         YCoS6MfXeFmnoD/jw8cKK32P+Gh+JGawOnfKRVLOhCTYFiWQh8SZn3T9fIEdb1eThTx5
         lAN153WlxtzYYidYQcY62TrVLVUp4a6CqfkGmcn1ysNLZzoGqU+FQQBQlf57BwbINYha
         6ZEIaCMchNrE5teE9pM5TUBqmQMQnMUeF48MOhhbURlCSgVqSD5fAYL0z5QF4OSK6hdv
         wDV51fQMF5RP9TJK4J/W/kG44Dwx4ZyS3JeSJAIsiGfdJ+hYwKTUcdkM+AtV0JBqXAM/
         q4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238755; x=1797843555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7qa1CyClz5/+HWeGM4Rh5W6VHp1fthAOnYlSoWJ66U=;
        b=tx93saYegbu+GqN+82AMMq2/XfIqVYoJF01TFNm4iMa0zsWeE2MH+wVM7WV17+R+Z7
         lvOwUTdt/tygyO3MpD/EtDlFqElPGPiWHaA4cH6GiBAmQBKaALCZ4MEH4JmAnfRJ44v2
         pqfTYu/zHByhenaQNLohQVQS77PSyBYy9/yQWy4rbmoFIFc0XVuWkIIKiNkZgjB26JP5
         qpZBVCjBYzytFPXl4KNPMaWidSqzZJpiSKwX9vGBh1dFM5zUbQJJCfOTPHMo0iT/mujT
         vCJP7XDkZFrvQol5/gDxjlFNCpF49akFG3vZcy3VARf31wcISG3WZ97zW+NKMSELf35o
         1MjA==
X-Forwarded-Encrypted: i=1; AL+hErGOBQIvUHLhP4Np2MaYjB8qCkd1eOzqg8y8B2l+BTFzgwH1w+vM2td1bqrSz/bRM0Jn/6B+vTd4yqrA8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHnzAFAFWqm+Up0aXzyEQO2GctL7Bp+kQGKOnedx8key/l1LTJ
	xnn4+Kz51PK87Gyp2mwpMj36wPdU59ZVy1mdc3NUQjL8fy8bbHrqpDsjscdfjU+Ejp6irzlXSjp
	hknctugKrk1Smi4tDRrxpCm4vIINLc+9vDZtLeMHNptshseFQQtCIjzeTch9yoVDpDqKzwajCAw
	==
X-Gm-Gg: AZFdTZfSO9c1Oqxhy7sKFmow+rEaMD8dcOniu/nINEZjtTVph3BcFdr3jFUSw7sVI33
	7BpojkeFlKKaaJhMUrhf3mE7FylyoEwRiDtstXSJYCuafQsjeWNPd3jK7W6MEHgM4igvLko3jwx
	EilZuecJ/93WieptzeYmOoPjyvnl7edDJKcGHWQuz7zXEom+G3SsmS7rG3hA187zMms9rNu7QZw
	+a833oS14aOEI+WHZhQ/Ox09OxBvD1cGgXc88nugO7wMcYcVYgJSXT0DI6n8c0YKwVMPUNGkQ+C
	RbTq++ntNm5bdkvap/OZQwDg8xslXQfVbhR6Qo4m5pXA0Xzh0+UgWBWnQoUzi0JgzAuoueAwCdX
	oP3j/dJ9c27Q/aUbrHMUQQBU/qub3XqeULBlC/phPQTtnWTvZGAt6iKUhgBnJSZuWcw9vXZg=
X-Received: by 2002:a05:6214:f0d:b0:91f:27f:9dae with SMTP id 6a1803df08f44-923ed1bc9femr222317326d6.3.1797238755237;
        Mon, 14 Dec 2026 00:59:15 -0800 (PST)
X-Received: by 2002:a05:6214:f0d:b0:91f:27f:9dae with SMTP id 6a1803df08f44-923ed1bc9femr222317096d6.3.1797238754827;
        Mon, 14 Dec 2026 00:59:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c4ff79a6c3sm1196594a12.35.2026.12.14.00.59.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:59:14 -0800 (PST)
Message-ID: <55522f1a-973b-40cb-b2da-73bd94d48d91@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 09:59:11 +0100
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
Subject: Re: [PATCH 1/4] media: qcom: iris: Fix runtime PM refcount underflow
 on cmd write failure
To: gollusciolorenzo@gmail.com,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-1-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 61EXPlyIEwitIe3sIpy6f3Cc-gahNIUY
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fafe4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hsrUSjEl9m-Z1vchMD0A:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 61EXPlyIEwitIe3sIpy6f3Cc-gahNIUY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfXx0On8WX5udy5
 5qX7qrZ0RuTyS55QXrOD0vxSH8oP9r7DSb/VLNfRo9kDIYhn1r0LrZlHgt5HDwRX14FffMVYVC8
 UnAvjbrrtA5pjvqZJsa386Gx/CiC7sVzDsDXtca3db/m4FfbQcA71UWlUJHWAi5r61S37KjI3d0
 d2ZSMplKSlZSh1fpHiyk9uQBXz0Kkn49CVU1eJHDGnfnWIPzsfP2KHz5DBWDEXeBW18SNX5c9GK
 BgTYAEON/RXxypZccSGmN0lswlbVl8tcU4GtP8ryiiLNkjklJgC4vwRzjhmno6M+xLY30xaSzFg
 qDFZtsJg6Ok4xYPahPDRL4v/s6aPq2yCbjbARhYuUpOuRXUZki3jUAsDzks5XbM+B1+Nbnl8C+j
 XZ7E0xV0BsxVoYgcL5njMeE+3uIGcN3IJwEL+JQc6NR64bM+pUSyEPL/d+nd/hp91zOLRJdCtZZ
 oLmV+JLHju+onxSU+dg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX/5kLgN5Er24a
 q9ycVLoj0nCK4tED+DM2vcZ81R6gmRXsziSANiZuN8lmfUX5NhoSxXsCW6i5EpSiHA5wgMEFa6V
 +cs27pycWVQZjRY9TX3dEkL/gBfR6VY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On 12/13/26 11:59 PM, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> pm_runtime_resume_and_get() already drops its runtime PM reference on
> error. Jumping to the exit label in iris_hfi_queue_cmd_write() calls
> pm_runtime_put_sync() a second time and underflows the usage count.
> 
> Return the error directly when pm_runtime_resume_and_get() fails.
> 
> Fixes: bb8a95aa038e ("media: iris: implement power management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
