Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429096;
	b=HYW8XGVSyXpnXmfP5M4uX7xo+/5505bBJjapKwGI+oHJCRkpOKx5tAtdPeUm0tJemcDq
	 qTcW9pOfjldA+MposcgklDS8Q3ecoc/4LLtbD9uUvv7qtW544HwnqApunovw2Rub4BPZ8
	 +oDAWl+wjE+FMUSjJdoG4xhebhI9b6PzFkpyae+4ux5+uG5kcaX/+qHGgFBQnvHwpqiS+
	 EB5t24f7tkueoyir5d5JZ2gsJJcKzv3Isjny2Ftz2qfWmvnW6CbjPS8N5inxonDi0EiXi
	 Hqaq6fe3R6bGMuyV+OCH42nxpBN3COnXoSNMGYuzAo0m+siOL30WdTmamBW3dP43gfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
	b=uqOFIACXYT9MQ1ffVxQh8yMt2qNI32M0166PXJIaqzm6flnT7zYjcoOCN1W/Q2LPMwaV
	 FOMS8knvCu6QeOGZWQ5ch7Fu3t+WgyGIzwMYExAQlumMkQpT7egSvT9CqleMBicqn5kp+
	 cW2ozclMFDtbDOFSzt6iTXKonDWdYoMWOVaLj5rfpMyjZA94r8S8v9CjGDagGPBJabXxW
	 ZpcCuKiTs8DJ1KpV5Sr/kdmZICrtxowYW1G8eYIeF9OUt1w1aIDWk6vjqCdPpxR3s26eU
	 jx5z5LCYwVgQRxfJLU07LLbCJIn9s5pLbTUJupCHYEcNyZk0ZucZlvjNvQ1/z18vzKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUEAk5yw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpPVxFPd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726E1606A329
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726E1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUEAk5yw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpPVxFPd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKJs1405469
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=; b=QU
	EAk5ywDeUJYAOoo533cC+eLIpGNb8Ze0RAZ0bedcceeIOXRkSmmCZNUPyrWG5/s0
	KI9LFcrlsWAw/nl1UxOqyuuY4EvsM5zQQh44wTd58cflMwLbbq/Pymz+X5S08QUk
	PZaHIWnjk36ggSaxYaNzbubS+VEFTs9DR8xcfTzki0jaCia4JGQG1Jq98kIzN00c
	PcJ4msPMiC6WUINQ1cNjdw/PMglkGWB/w7ID2WNViLrM/vIXzI911GLMcQ95cbrW
	j9aYmwek8JH8NKoqkK/yewD4ZKgrCbvQRtpj93+c4v7ThumDV4h+3NbQPCPK5atD
	kPHxYC+MMO+U6ujlBz6g==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5c0kn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:51:35 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86619d9dc76so1006278a34.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 05:51:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429095; cv=none;
        d=google.com; s=arc-20260327;
        b=FRnASv1rG+HB3VUiLI93k0eJ9Wes8s8RyiY6/gGv0nc+Yp0pyA6xV2NB8yvyxadyOY
         3S6gNhhXD7FbqPIFBygQ7wawPrSRKIuAfd/mdCZ4aRTJACIceWVo3HQ5/AZdSwEvKQNC
         cUhniJC//0sEo7LIU91BC3vIvDXhqgPnILwbFTwDJTaCheh9MQgrnpV/A2ThOQmcMCMD
         TM7FVlQ+iortp8/sIUhTA69i1z6xlG4vYL3ngHL/J8GFDIGCSSaA035VsJEaOUOReKnM
         htZkU/UAD1olkHI4Z9gH4Oj8NBShVZo0+ZT8isOHIgrh/+ip4i12blatSo5Xsfcx89H4
         9icg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        fh=YPQYCyYMbBNoZ6cx8P4iGC2gpr61WmclVuzul1b8P4k=;
        b=fb4/56ptNHPt73w5BQGUSVYrprxl5SQTSQ47zAvxrUNmf868+Ax6mE9vLC1zflzGtA
         OJwHASyLpkNS8v/yOHqgewGoEZ3Xh396ZYL/DVXsdqmF+PzY2NTz+UPPY3hmDy62TZgm
         wK6gS037JJ0ftNbWh+1FlZ4zCFW5ZnOeBW1TGPpEv7iEz1gFsqWDiUJYxnZVz4UVlmtx
         jiRFl0DHYuJUntf4KMsUKBhkm4GG8Au0JR9/N4aGdYBwnhPN0KtQ0fFHAOMG67MLiqc9
         CA/STev3EOlgnHLSGhfKO74kPNF1LeeSsvwPX/5W/Itn5kUAi6dlQ5d+p0jMO509otcz
         rXVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429095; x=1798033895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        b=dpPVxFPdsZ1XjDG6gQZn455HY9MmhxVRvZl47odTtPIuCCwwVJViUtd1QaXeMg+x8l
         15RYGyn/vrIBvtRKs2YFNHnEMpqeQPloXN/nDDvpGJsVRK6805RspXK4xTjo2ZnEhj+5
         oT3qVh6KszyeZvthhAEHTsPpJ96bEDqOpyg65oIEltA9lMFijRjMFafUrDlIWPSu1JDc
         x4QjBmZ4LRBdbe1gDdfilcbn59iN5JKKm8HEvJUebZa/r7C9B+b0KV9/+m8J5icrdYa0
         WA8y/djFF4OsQ7irDTYWGJwWuzmhuXczbMTA2t1iIz0QX8Wq6pVAcXHvj2IAc6r6Ra6c
         /8bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429095; x=1798033895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        b=txirBMVloYiHoiWPTnvOT66/lL86aoNhvcHUAR8gAoHadBYN31ZvCw7TMtrZMB1Occ
         I5UaYKZRwpvi170YZZaffTdYjyAAmvNNDb9A8XGlfd4e9C4kGftTxbYF7Yl+jNakXnh6
         cmrj7DL2+K8WX05sAfplnlAXWBy2WDECGbKUHgMBYZtE3XIAZyEN+qofqdWFyBpnex20
         I8Hk5TQ7iruTkuivQQwqjJ6PvJVk8F4M1n1jSorryCFSSjYO2HGGMnvr0r6CuKF4wRIz
         PXs23g3UBoYoNhrPWi4e9HIhBej2+sD4ECErLl1qt4End/jDJGqxlVnbNhwaTgcxJ54H
         2wHg==
X-Forwarded-Encrypted: i=1; AL+hErETm5sPxdqEaemRFzhHAQJooMvcPX1ewovtKyB1De2Y0qZhcql3diLsRS9gAf07MduPGpTb0yimLF6qUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUszxBUL/2ArHX7DAneBLb5lorzjF9Jhatg29zs//3UYz6FS2/
	IqP7YorIF3cTMRsUvCQkR3fbiEL1y5bFIoepk7+Y5/FddSdfhNO0XuadR3FiGwzVFdF3hal/6H0
	2njphnE9JKxG3rwHEnsB1gpUedCz5F1qfWj1x1MD2WqegnItLJ3xhcVkT7CSP98snsA0dSJEUBN
	DBZ6mg4lfCIvWpz1tx8Gf+nxVNO0v/521hjkcs30vz
X-Gm-Gg: AZFdTZdAuoV1XlQB6WoiJDhhybIWCo3RaXcdQAtmAOvfJgmZhRVKeWIUbfEODQVvBzP
	bG1YDaBXMU4ICsfifP/VU1e/wb8HxT+oxHkl5gvOKnLqAe9Muyt4ah4Pq1r96T9Mqdj5/ETWTnD
	Q3BOvO12crOYiV9Q1TYLDoo/gkjW7aZM42qYRa28ckxuhYpy35vRrmMSDoxkvXrbT3OfMEPx5tq
	XUSMqPm2mNeN9EtpUEcCsDdxjTaZ7eS
X-Received: by 2002:a05:6820:c3ca:b0:715:21d1:b70 with SMTP id 006d021491bc7-71f5c9e12d0mr1590773eaf.4.1797429094608;
        Wed, 16 Dec 2026 05:51:34 -0800 (PST)
X-Received: by 2002:a05:6820:c3ca:b0:715:21d1:b70 with SMTP id
 006d021491bc7-71f5c9e12d0mr1590769eaf.4.1797429094204; Wed, 16 Dec 2026
 05:51:34 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
 <20261216104355.707-1-arpe1618@gmail.com>
In-Reply-To: <20261216104355.707-1-arpe1618@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:51:23 -0800
X-Gm-Features: Aa3M54pGMqoP0xFufxKWh_ue8ujMEayAtlnp7kf2em3yh_rltHxSayBgnPc94Xo
Message-ID: <CACSVV00+s3m5=phLTiuQ+0Yz4DZY33Ghq6Z-2UJ3qFuEgBx=cg@mail.gmail.com>
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Connor Abbott <cwabbott0@gmail.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX3/HLOHkrNE+5
 VScuW0giu5TwRijzhEkrEqgzVDkvzpXLiB/7/FLrnlCWSPAD9WQ/D39Bje7kJjZ2NA2hgVt8I3e
 1pDLChlHkVqXxsuJYa0evkRiuybQKgg=
X-Proofpoint-GUID: lagtoXC5Jxq2zJX679DxdpOLnNgHPfmY
X-Proofpoint-ORIG-GUID: lagtoXC5Jxq2zJX679DxdpOLnNgHPfmY
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b229767 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=mzJJ3WDu3cm1Qpe4F6oA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX06SqG+K/MR/S
 ksULe4SEoMDfS6RqV9+PeoXriiOs18rNM0srT1odffgfXQYMHBigxxwYGb83WUTODHE7yTBjnFg
 13SddpBLS1tzcN6JkTKliYVcMYrUV7c2rjTIl57aNUwZToWNCcm4TOH8TOp9v5dq+xr4d3/8rb7
 SyMzoEWMkVc5YIj73ZUJHs45+BJKDiqMMVr9uJn5YwRrWw+7ftotoRzCtP2Zy1/04z8PO30kTZD
 40aOgnhbiWhBsnqz7f+yXe3rAJdirLHd/w5npn8QOpql7UgFuVuMzx8y4SP8b+AL1juF3jdfzHd
 seBnkB/UWplnoHbAch4ZjtTpBi6F1wZhD+6DuRw4kFRlsOmqvEFLkFSxpniO1SDr/xGFYyn5ArV
 1AJEThgBRhGeV0WgVrRjf1shL0JfXZr15An1iMY135ND7IdxU8t/C3eRDR/DjE/HRe++Dgyrwok
 VQHcHhNfElZh8UpV64A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On Wed, Dec 16, 2026 at 2:44=E2=80=AFAM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> On Tue, Dec 15, 2026 at 7:10 PM Rob Clark <rob.clark@oss.qualcomm.com> wr=
ote:
> > It would be kinda nice to have a singleton "already signaled fence"
> > that we could plug in here instead of using NULL as an "already
> > signaled" value..
>
> dma_fence_get_stub() returns one: a reference to a static fence that
> is already signaled.
>
> If msm_vma_job_free() put the stub in map_fence instead of NULL, the
> remap would copy it to prev/next as it does now, and
> vm_bind_job_attach_fences() would leave them alone. Only VMAs created
> by the job itself would then have a NULL map_fence. The check in
> msm_vma_job_run() needs no change, since the stub is signaled.

Ahh, that is exactly what I was looking for

BR,
-R
