Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947607;
	b=IZAciwNs29TmwNVzDw/qb6kucu+3nmyZTiHFBpBPbNNk+H+1AMFPhUp7bFYyz6289nJQ
	 3UB4rgxYT+fMbA59Z1QB3FH3kdo8yCYspKsze5PpQeZPDL5KpW3iSUzQEPIWCcwAmPTPh
	 eUctWY1PcipHfj2cM26Uxhdes3vAUznoQSLl8l2t/PFHMIWxnqkuHQOc+nJsitX4hkki9
	 tD8ZVEre7qjpVwtZaxgh6HQCzuFb8cS8pKWUIzOM/r1u4PeCqwKqYs7FUQVS59o3wGaRn
	 HmRJofDSukc274mn++L9FxK6vk0v6Frl8+aSvPNtn3ICqTjQyiOvU/TyvrkiYG+xnHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xmBdk0lXlcnVyO5f6Yk1IRt1BmP2wHA6qiaNXbCJk7I=;
	b=reOeVm/5xVJuiGGnxrEPrfT0//8TH+jquOUzzPib5x8r6f+VJ3yMcZO+ufjBAJ0cwPTv
	 2KutOxZ2A9sACHuIxPhcTeaPWVqo+GmDMbb59pfFAP6kzAZ9xZYyXbCYJ2pkz/i86fiFp
	 BRDOqOvAV65qHwKGlRM/crjR5CXvIGBXl94AjLCJr/AKX92OnM9DA6ZNwsVuvgFCb8X6t
	 g4FmK4nZ9hg/DY2wvq8WDguoNIj2EH89pQpK3khIiW02dlKF5+ZCuvdPZ8ITBd+G8tHOp
	 QE19+mBRrmI2GZiytaPNEHQtkJe1o0wusAQpqlQrRcqOO7NUQ1hqhx9C7+ozSje3P3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ANDg5Auy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IlLS0q2K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC70606A325
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC70606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ANDg5Auy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IlLS0q2K
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIjf5C1282474
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:06:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xmBdk0lXlcnVyO5f6Yk1IRt1BmP2wHA6qiaNXbCJk7I=; b=ANDg5Auyraw10RXf
	n71xqfyTOGf9uRSomr7UmJ2mD5/8zNJjapW65MuxIAnlbbHeMY/6wGYWzHnwmEyW
	tS3ttmf6M8b1ud3XxZsAIJyLkIjdV/sGPV+S8ZWNdUByKWRLZLTLEscu8hI663FB
	tiAQfnzo28mxuYzyf5OBYESWjsyv/qmkVmydejuSAYfaDRCxQf8GHTiby9Fg1Q7N
	J06kjLGFB1VdaXqJBW1N5pUIB0GT4XXnkj/kbgWx5dE2mo7+MkoP9wmkmfBYLF6S
	9XZjKtfRgRUO8dj97I7lBC+uacMV7cEUSPHzKuZXHaCbCK1OpuDzXWu3dzxcPrDP
	gxF4Cg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw16avm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:06:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c1cdccaaso19573eec.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947605; x=1797552405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xmBdk0lXlcnVyO5f6Yk1IRt1BmP2wHA6qiaNXbCJk7I=;
        b=IlLS0q2KspNtx//1mI6Nzgu9Aq+Z7VEesWqLvnWYiywju2betp6kgzzyZiHfvtRx3U
         2c1fl0N9x7tZar8ssCKllEKHV72+DIBLjWPwvj7Cf8YMpWzzaenRtv26lQYMsnBiQUl0
         4s/8Eg5P3LfcGILTUVDo1hzICRx3UfCBuMfgcw3ZIZggk1IdVH9FVa/r3uifqT8047AD
         MZAz9RUTAUeH57NGXCegb00w4KDDbYPKdm+Hu+4CbuNZ5AWHmsZ/5eVGXGwvQQg/ai57
         XnkceEceCGyIfKDRRmqXsndi4OKRa8yH04fv52uk5ptX+Zdw1+t27x01S065CVkyfXn7
         ufAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947605; x=1797552405;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xmBdk0lXlcnVyO5f6Yk1IRt1BmP2wHA6qiaNXbCJk7I=;
        b=YbUnFC1ub9J+NerFH44iEWv8F/CHLE4tPTQX7mlIoz3p5uc3sCcyGeqHA5NNQ4y/4v
         F6Tdd8h9PJrmIotYxIld2zRLKOBuAjeMb6eRfJU2uRFD1q4QG+LICkXvCIiY/r49RCLz
         keCoCjrhKJ2N212dZfeVG05RRqNhS6e5ouXrMSDC7aXNZqPlv/Vf9rKVfUv6njTGc+uJ
         wmuitsw8fxkCWA5vBQZUINXcuChC/pjjRhlAYqlGH8+UhrkFH3PxWQA6GxeRNXiZ+9rl
         rx77zMPYnYCa5ZFbNCM2dboGEZTAzpaUN9cdsPBYx1R/6ePsK/QHFfB6QQ2dWd++N7+/
         tHFQ==
X-Gm-Message-State: APuU4Z+z0cp6fjXw1Ty1gI23GwinEvSIEEQS1oohpTR8QrPV7b5G0O4o
	nuuhnn6yxOFOezEpM8i/pA0a59PWClzqS3TWTNADUBLJQCSyknrtQ9lQF/G6gzfyYepnSvzqeFQ
	Un1ZadUon40/L7Sd1fK8NluF4dkTzX+m+Kiyz/YD8njh36ftvFByPn5zPpjSxvqZB7eptXa1rag
	==
X-Gm-Gg: AZFdTZfiegYugRpp6WJ/ZM7OnwoUDOE22ULbIS2734hnn0DXQdyxVNsfmdeNSj31vw9
	NmKoaErrQg/m791ctTx7c3eKIdDJGUFfK1V/iU+WkS+HGkOgSCqfbunmdyyrKYnxgj8z2VOb/+4
	pHVevToytyBgS2YOE2ZrSZ9JIpH6ZdgyvHEOYkaGSl4oY+qYAW3m5EsUYwyRiK+urgrb1c6Q4SL
	UtRbcMLS7nVSha0Atmbt1dtvRqc0H43r4uRabm0xd5hLSwxosPuY41TgJQHUWHiLf08GXHShRPo
	XFgz7Y0+yNQ56pOZACyfeSQyfxO2obvl2bgqTLtjsaWSydZJbF5B6BHu6devXkM/cozSWRKxwU1
	+8x6d+Qeyhz2zGFo0sfxwG23ZNOLGKrGPwr6PAYOvZgr27X0vYvcPQBuRE0WP8/sarCv5z1H83l
	nmS5ewJ8ylxzbmOB7hBiWGV5Y+pJiRWgQSooA=
X-Received: by 2002:a05:701a:cbd2:20b0:1b5:5a76:dfea with SMTP id a92af1059eb24-1b614ce4cd4mr1536414c88.0.1796947604933;
        Thu, 10 Dec 2026 16:06:44 -0800 (PST)
X-Received: by 2002:a05:701a:cbd2:20b0:1b5:5a76:dfea with SMTP id a92af1059eb24-1b614ce4cd4mr1536376c88.0.1796947604158;
        Thu, 10 Dec 2026 16:06:44 -0800 (PST)
Received: from [10.110.98.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6167c717csm1236525c88.6.2026.12.10.16.06.43
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:06:43 -0800 (PST)
Message-ID: <079fdc7c-a30e-4ce8-a885-eda9ae8411ea@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:06:42 -0800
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
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware
 does not become ready
To: linux-media@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX9iLnfqmyupxp
 EQV27Q7JzJLGz+rarcSuQ0buDtrJZATKO1Vz7RaQVQc3gB2su/nyxgl5QF/4km4jZnpYOnv6fK7
 dQrnS60o2OfYQdOszhq2Lw/2r+yr0fM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXwFRbM0dpV5bZ
 B/X1RSCqLrtJCsJKYSb/KxRr3KtMFrVpWOWRaL1jDuNEGghNWr844Db8OL/KCIUh8PZapzKzlc3
 TOYV2PSxJelAZ/bdsl+1sS+ZbApUOXXMqBUnBY+2fupf5NMQEGTCaIQYnscbozVG6RnQvb5/RWX
 HgK/VzMjZd5PuH6fmPUomfOvBOgeg8z/bugjrdlX5OddBvk2OAZEcdGLZSlw088K/fEKptu/+ak
 4IIkV6LsU8YGXzsNhbkbzWFV/Zvon43tNT51da56XPrcJ9DXki7C8QOkxdSJr3EoDsGAlXmwIRQ
 Q57SYYZqb3PqSKPhlfN7zTzZdrz1WNn9iKAVQZLcONCX4WazdjRILyZxK5ouoi3fnJa9PmuMoak
 y4QETWSlCpqozkQtaGLAGwPBoJZiE4N7VDJ01kAacTimcmk2OsrkAXrue/3z86o+yP3bnMndS/Z
 NnlMVA00UrGnlj+vkjQ==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1b3e96 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=XJtRj4mt7WzImJDa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GGpOqSrIu1K5Rt1D2CEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: C90iOurf1caFLHNTCjsK-Y0k8uuqO1cb
X-Proofpoint-ORIG-GUID: C90iOurf1caFLHNTCjsK-Y0k8uuqO1cb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000


On 12/3/2026 2:22 AM, Gourav Kumar wrote:
> If the firmware does not report ready in time, core init returns an
> error but leaves the core powered, with the firmware loaded and the
> queues allocated, and the state set to error. The next open only resets
> the state, and the one after that repeats the whole initialisation on
> top of the old one. The queue DMA buffers are leaked, clocks and power
> domains are enabled twice, and the firmware is loaded again while it is
> still running.
>
> Deinitialise the core when the wait fails, so that the next open starts
> from a clean state.
>
> Cc: stable@vger.kernel.org
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..e9b2c11f255ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
>   
>   	mutex_unlock(&core->lock);
>   
> -	return iris_wait_for_system_response(core);
> +	ret = iris_wait_for_system_response(core);
> +	if (ret)
> +		iris_core_deinit(core);
> +
> +	return ret;
>   
>   error_unload_fw:
>   	iris_fw_unload(core);
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
