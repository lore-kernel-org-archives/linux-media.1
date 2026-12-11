Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018643;
	b=cRT9/xU2yWCMqtGeBT5ij4KPZBzDVvjpAukGAhamHonbIFErAyvcweSZ4RAt4ij5fow4
	 fqSoIJP8jQtVLBouqZDW/n6lim6NYMIJnvJgdcDvb9kD4e2itbgtOiSLbCj5vgPv+IcY7
	 i7SsQprsHH4c28CqT1emrNu7rGQOBOzfVOvPe0NaUshu67+pb3Y+vyMNkE8EGjX17OkSE
	 L8heIkJiBahhKg/YKQFRRHUoWRZeTqGa5vz+RS9O6yOXuMItVcx7iPmt3T55w5m/qILZe
	 OaO9MoQWs/bJgQi24y0FBjFVg25EQW65798U8xhytPBd89vPkCzx9kR67Eoxe/E9tpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
	b=3qjPR6fvoHucSYZZv4ZGm/i+RMfX70S2qflYmMtxwMqYxZhOKNbfBAOwvswIOSCX0tbK
	 FnhxmUzEnVssQznp4BRdIbbItiY03+0eDHO+IfnZ1J6+3M786jwmsUkzahUxuKukdVnS7
	 QPh3/4jIHAFaGQkb7pDW3pW3wIKr+pvk7FSpM0cU5M6l3TWnt12UGTJ7v5UBgEvmLsMzi
	 NDleAfIj2RcyyD/NB1DR1eqdg+H0hfOPiNF/C6aimooZ5Td2nPZlpH37PNVWemTmrpLUu
	 PtRxZszp4O//+PdlZdY+su5h1+6vbnO7rySSCbyGMizcv5+6UGfsRFN76kmzfMacebA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gy9ohqxU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vs634nC+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079EC606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gy9ohqxU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vs634nC+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBJ8blB590257
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:50:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=; b=Gy9ohqxU3Ly1WeAr
	LYFX0Hdhj+0GQndTWB+jwJiWWJaNLG+WKzg7JuSeigVswsOD0BPHevMbBEp9Lkqc
	4j7N3Odo66kL0eGcXCooyP0vSc5CRnvx/1Bcl6l51rO4Xi4SM3G4lUVPIQMTGEZO
	+6ztWee2971hgv2whtZlYJdgyopzoE63MQBwHD6Z1atNWcuzF+cxzjHUpVRKv2vr
	0T7l/zdu8bZjz9rLsfHa0LYHG9f+MbljO1+bdOabEFS6jcCwuKd1sLfGarHDlTgH
	PzOOoEpi8uilnZ/9DB1qI7b1Z4t+tluLxc/XSnVsoCyQe3z1CZatQjwD3a4NUZ/5
	NeL+Iw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgq2pr565-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:50:42 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1066526a91.2
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 11:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797018641; x=1797623441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
        b=Vs634nC+K2CKnltaqd1ky3IxszOj8Bk749ohwmwYA1IwcTcG2PBDFMkylY0ILGIwOY
         pOEwUWNWl9SooZyHuNBDZjirE1kd7NvlDM1Xi2J19jXZzvKPU531U/SI+WEvoHWXoAWt
         QN9Ux16cJTffWLgfokwDpXNgL+RBpy/bFGWaKhZb+YPnBs11F57T8V9imwmatbk0Cale
         H4qQAdvy4liNNvnKiRMOZZHfrKG1cLiCvRHJxJo0+uRAPXpOBstUJ/ANYqHyoQgv8A1Y
         UPct8JZdMi+fxEdAEMP//g4HSln9z6+jG3kpIqGvmHJGYu+E+ni2L5mq7smf9xQ9ATkR
         cUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018641; x=1797623441;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
        b=V/syKcTEEKo2vMB8IMF/AA51KQWwoj5n0IAu+tJ43NfC+IE+qSSVYoM7Hu1r+jYir9
         hHThg+7ckVLxB5VIU1qo+tsN58f8ZzkCMxlHjqZAYXUJzxpLRqgaY5YLS+gtP1Qgwh4S
         FH0KTpcYRqaZ4uk6+Ts4YhSuwbsGuxB8o0d+sUgqAH7Yrbre5MlfEHZxynWmHltf66cU
         mORJcEcmP+dg2U+HjrLAhoDrbpC4LJltinSU01ZqbcVV5FkqwdEhJGa3e7W/Iz+NKiMQ
         wTbvJDlr0IbQZqCXiwfhOMShvHib06fB2ZrYt092V3gN0V6V+fmR2wnpE3U/QXcA7i+5
         Hl4Q==
X-Forwarded-Encrypted: i=1; AL+hErGJKITwSgz2yLvOq7EG0uQvo0pxdCaVA7X4RoH8yRyeC40vdAEZVDxCuL7MGab1Zy1eRp/u7W1vXK3lmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZc9Cq+Y0uzMrPvawAN4GkqjaVdlr5AuUvGPw/l4+dqldmskHe
	hVvJw5pcBdanT7Ph7XGGqkHJyne7SmnnTC4EAbnMOfQNa3cHYk9KSh/ICVZFchdRmCQ/jF30GCk
	Lb5uK7YK8P9Ff91tCQmltdwKHs8nuS8XVsiE+KFiYMso65I/yeLcBLa7SjBbCSNWN5Q==
X-Gm-Gg: AZFdTZcFtuCEn3nPBuHD7Cz/VeeR0bHfBKaxGCXmSS9GYitSixboR1IvQ2O6/a+8/V5
	FgGTNCLrnt88ewjzjn/9KrohLu4IGeDOqLLz0GAutCmxEC3O7SyMff586WeSaWceHJxC+vw8mGB
	3gxvQ9jsQgKmuFz95fftxpJfA0uKTZbGtce9PVZle83Q+we1XDUvqKCSf1hyCKXKC/EIxqupL3g
	9HnRlKs/lXABtD/2QQGKseYip/K5Oa2dfqfKmrwsAmwlXKAbxxWxOlDDLHiTp/5ec/rDOsDEW9s
	zNiCZZcH7sGuF2EKtefhSdsvg9+eqXXDTBrp5DTXJOL9HyFhkAKQPlM2AxDkO0KYWd3WHoHR+Vi
	7I7wJxie6OyxN4he1S+a2ln2EZ1/sO6qQdnVD1cPULzyg93iXJX02U35zNqfmFwYKjVUkeppVNr
	7gf6PzGIrS2Ql2jzAbYctNv4U=
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b8ba861fa0mr2959810a91.58.1797018641396;
        Fri, 11 Dec 2026 11:50:41 -0800 (PST)
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b8ba861fa0mr2959800a91.58.1797018640930;
        Fri, 11 Dec 2026 11:50:40 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm5192733a91.1.2026.12.11.11.50.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:50:40 -0800 (PST)
Message-ID: <b613eb67-a022-42e7-9688-5cd191ca6f64@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:38 -0700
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
Subject: Re: [PATCH v2] accel/qaic: hold dma_resv lock when mapping imported
 buffers
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
        linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6Urr7ca970kNdjr03ljl_bbQqMuTk4K6
X-Authority-Analysis: v=2.4 cv=fN+sTpae c=1 sm=1 tr=0 ts=6b1c5412 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=UuN_9RbnIQ-5dlSAKtMA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 6Urr7ca970kNdjr03ljl_bbQqMuTk4K6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfXzxMtzk/dYLct
 5xkTQw4GYGYFXnD181Xuxb2vrkv8RiB7b3o2ObnfcCP/t8lrU5WQEHGoCULnGAAtx1xhtFtRdUt
 Ld3tGx2+4CjYjRwJkraNt7Bg4oLNTd0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfXxH2RKyrzqoxy
 q9AnchtuOlVQiEQnNVreHalatesB1x8rgIp8//y9fz0s9068fg0bCp+hnWweGBRBAq8up3MM6YI
 CZP0COYjc4BvpTe8Z3+Z2DaDw53og3sY7bF/1V7EE1idR671w8Ik8rJIviIwAmJsUaZTlRDVfc1
 b+7SBW1xEmLOf/0FdN6i1RWmh4JkuQRvnrec4oe8+K/OQZ348ogUw0kln3m7DRphmlJw2kbCyxj
 Qy3ZUAuvLI84mrqC6krVTtbZhOWwWa20gwoTn/MXAFgCm0UO1FACxuMPzZVOroETm8Pjd+jPNTA
 C2tzJH7/s2BArjWpmqnu1pdA/OpzPsODV4XyhMxGenT16sxthw5YXJkfj3/5+R9KERoHsr+MvqF
 Y1BV0iyWPWOct6WJk7OJbvGbsKAubM+6dI8iKyk4RUHwwNZt55KYBW9P9nJQft7HWPHAoN1UdPX
 Fd0uoiDsWxB/20zvosw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110079

On 12/2/2026 2:53 AM, Haoran Wang wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).
> 
> Use the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
> lock around the map and unmap calls.
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Looks fantastic.  Thanks for the update.

Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
