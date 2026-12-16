Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390643;
	b=vh3zrBInI7xZovP/5KjiRsTwAxs//bFhqcu/iTWZdPMB6QJ7QxqHUvepP2n0DNNJhjFq
	 Fz0/HZtVsy2U33g+nR+QqddAtymwRckBMk2Hhvf0qUAgvHhWlBE5bR3tuTh7qZozLDtUN
	 VXTcRkxbHlTI1q8fO6H3ZYC1eAHh3r0S53VVRhh58wLVWuwUoi4NGGV46/zAKZFTHK4mR
	 tIPGiInTYzKQmeMt1eHi8Egi6y+OdD5JLJyY4JUs98kn6Zjfb+SQA3vbOLMpZRO7E7UQM
	 qSMKD4tJ8YbrynWNOfSR9Pa20IYZYqIiLD8pd1rE7p6Mh2RuvV4yy8hQyy4gbgFp2kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
	b=Az2Ag6GwlazCdiDsNECa9aq8v5HmmmQb2c+xyHJzD8voE/9xbXpmnLY5jFbg1H8d9t3T
	 tcVN8caIG43u792lpjnKOj0CadJRLw3wqRErLgNMZw1fDVi7kRribfULQDWMszU4NPh/h
	 R9z9ee3oKv1Ahwjhuw6Hy0AyIFxWA4C4iS6hf1Xw2F9Z8eZRofXkLIA2oavGgZoFt9MAS
	 AEIdGHrtDhoivEGdSI9odq8aDIfW2yxyatCeIXXsYl7JP9Wjan/2ONEUz+QTqIas1Ayb2
	 kliURM2UNWBfN2A+tZf7MOmRSt3nzl8enAComlbusqnedGC0nsz5dWNVaVQj+lMCyoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9Yafhj1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvhZE++i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8944606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 03:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8944606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9Yafhj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvhZE++i
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bJ4K056364
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 03:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=; b=R9
	Yafhj1VCYNpFjA+LcjUNiCMhS49FwA5v5cxa2UXMhU9ae96C+BG4LvhXRf1P1xIX
	k2aRW2JVKpHZ5dfZGkaaCxdnXZRPFoTsjd9igZDjiUOcbPUu0bJy0e78ykw2/MpH
	H8pcisLrkhaZ27yNrYwUcsSfUAlLDjnRtsOptY20Y8JIrfiVKXz1O1fwLD0fXhIo
	U1pZ1UVXITr9OjEqWMBbJVEl1fU1G+m2cO8J7SJK7EtMACihhNV/Zyyyz4+XfBYC
	r5Ayt4xBLKaajQO1Hukibhk+1vv+5IopFucl8qvVUqWQB/5EkH87V6ExyaAKCNwb
	FQK6W5Rqiw2wS7X820HA==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp59f12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 03:10:40 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-45ecb9dd589so903840fac.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 19:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797390639; cv=none;
        d=google.com; s=arc-20260327;
        b=b1bMvFUPNwHmdin4kh96VXaacF36UZFTESmvUix4JIbGqZN25s0qnlmds/Cfvu2yj2
         aULs2089Q9rCrSErOV9Rppx7yPGYM8oUSs1I5KM6npRacSZ+uEtO56uMNr4o86kZkMxF
         QeDZMqBHjk/KneneCnjEutO+8mLGq3/4+QLn6Wioi1uC5htrYhtGYiDFXl6sv/VplFnb
         2mG7Q1979gr++fgjOSN0Yt1XOvzG/KBL2/Dm/FPxOGg/qhS+mkcYlPywR3qXFvdBmqGc
         8YAV228rplHxRdFSIejF/81socm/3k5QjXTsP7JMCyq0ITjbvecYrX0fodMWvD1IVdS8
         Xp1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        fh=qjYTshJhoJhTNgIlGHQoUhUykZibQA6Azap8nH9uUPc=;
        b=dBIunMaFTxT5BqjobNqjVRaZ+kWYYbZYGDXdn63BgOGfWItUhi82PyoyqF/RKezsZy
         Qn7KjDnPziucsbvXOgtOnehUeZvo1ZoyXVvxk4Bcvtl39p+vxEA4yxYgEMCelE5BOSMZ
         WAVefxr3g468MjG+3gKdU4T/BQxL1oikZkGywPXvxsG6Sl1rGa1LIAnmnhxjjxt8AqKa
         D9bgM7v5Q0CanKmP28iM4oNrAxDVafYQOSmPGzSuvbQ7xPsySWJxPf+B6gk2Ciy2uY/S
         sEtBezOcYoKuK/KQvW1rRkv6p6YVwgmU5DPyqpOm2s4I+jZ7MAe19vG0tkCrIRA1+j35
         WD7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797390639; x=1797995439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        b=dvhZE++ihqyQ0Sp2GQEmdhWpsprdEI9KLUkFWROEwJsN771GYmFrUDmOu6PYb3VO/I
         fl7Tig4njHKelkv9hjy7TBSpXppLuRyr/ghAePI1xge6G4jMDZm7W+HEPmXYr4mC0xgf
         KLjRO1CINpfYrb26QufWqPkdZuiNd+oiaj6k4AoJUgynHEXm0AQ6zUwRSczjZL1KtQPs
         hsc7vm9ipZFfmywjPnSy5FhwIofeMlloz6gy49ErpPbXDv4K1Qtns84umniRcd5SPAjH
         tVxdP4QcN+9zYFQc1sMt7bBdzFoMviMXlBuilSOu7NKUKlI2TBntHE3HpQHYY+r2J3+n
         /l+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390639; x=1797995439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        b=2oB0yfSjO4YMOqb9hpo5/oPEgyw5gwdAlS7twqxBVbQBY0qo1pSDtRgxfKoK8ReNUw
         KE9i65KMXqoMEM+8GiBEaLY6ockY5x6WTGzpFdrTan52Mq5fX829HjiUCZy3UMBk8eH/
         5GSHEB2Kwhbru35x7Sc4qM2iKS6CtqnE9P4xkEMocs7jP5ByPq5eFCJ5qtiF06CKD8X7
         qWYbQsme7PS8/ixyhIrI8ZKsfrCL6OW6t2cW/B8fc/C6JFa7wxkG4oZIGXQgb/s/a75C
         NjsbiMlB5mxGYxcpTur0eznpLUC3C3Dkxy7WBdW462vBFY2JckGr/gDuI5xkwL5z2Lsb
         sHRA==
X-Forwarded-Encrypted: i=1; AL+hErEtvgC37mwcvpQdj+KZ5mubVUReafaPOFf+mbSLzk/6haMRcnECdIbt4gsQAttu9EBA/TUJjBl9MS91og==@vger.kernel.org
X-Gm-Message-State: AB4q+uEN6eul+Czh6DzX4Vuwmegy0jGznyx5JekxQ8agV+cLlw3OAUTz
	jm0w4a93yVz0O263eBaqbTmHAEBHLMuRe1KMDIPfWq7kO6KqUTzVvKOuGxH7kixam3+x8ZStx7B
	eUUO8YBL7EpIRnZsxkh1Lh8DJhINmBJ65BHOgn3iSKlQih77mWGWg+x7PfG0iXYUC2UitYkpRm5
	BYotdMDqOUcUtHEpPpkyjd77I/h9NtQ2iT1XL+td2L
X-Gm-Gg: AZFdTZeFunMwwfPmy+NPVEIQzRKXKK/AR19g0ipi/twHU2lhdGkIjUj+YCJfINgYj0n
	Hes0C7pAPCrB49zRZSqsSa0Mykp+ela7TW945h4GPO1UxC93+77zEZ43fA8KIwxS+E6V/XKVC7L
	z9f+c/2Vj12ONyrCLd6ekPu3QFo7UTYlMPei742hwdkcut9JKzNhAhS9F0fJAImVx1CGMrzEpTf
	4P8aSjA7bGpPiyQrZ+AuLnFD5j2c+Pw
X-Received: by 2002:a05:6870:1d08:b0:48f:e137:dc80 with SMTP id 586e51a60fabf-50928abf04cmr997929fac.57.1797390639074;
        Tue, 15 Dec 2026 19:10:39 -0800 (PST)
X-Received: by 2002:a05:6870:1d08:b0:48f:e137:dc80 with SMTP id
 586e51a60fabf-50928abf04cmr997915fac.57.1797390638556; Tue, 15 Dec 2026
 19:10:38 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com> <20261216014705.759-1-arpe1618@gmail.com>
In-Reply-To: <20261216014705.759-1-arpe1618@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:10:27 -0800
X-Gm-Features: Aa3M54oixZ4C3QMBPVnKrcsHDhfRhZMXDMj2iEBni9vaErmk9S7st3-TfyFdDNo
Message-ID: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMiBTYWx0ZWRfXwy0f17jOgV8x
 ojPAah2LsbOuMyPxMHY2QjV8cqF81QrQxb48Wmd3otva+DkrBjWc3hQtZZTOmMYzKKNx7FuIeKP
 05GTOusQgRwMqc8mQY1tlIx5MpI4nYg=
X-Proofpoint-GUID: HxBrCNj3eQEkqc5IUsHLe0AfsWkGVvz2
X-Proofpoint-ORIG-GUID: HxBrCNj3eQEkqc5IUsHLe0AfsWkGVvz2
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b220130 cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=fiujXig0rViN_rf3DEEA:9 a=QEXdDO2ut3YA:10 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMiBTYWx0ZWRfX7xAgLvm9PZ3t
 IaK49k5iSzvHWkUY5dhKKTZnO/SKwPWiofIMw5stk7dMTzWjkjvy1DGYHLrHP0/089VDHxhRG5D
 5WL/OZBhyph1bhBeEFu5teRJ/VUAbiR+tK9YlQAsqxynzINWJJvtD8ttGsYVzrBZ1S46vOCeUvu
 zDlSLcl4Dt3mwSQtwO13o/HEbCzgiFKU/8d7PM03Bn9esI32KueQ2wHIqe1wToMygxGjKOPA0aV
 xrUo/MLCgV9G2Hc6T788SMSNFddrre7tF5N2LDVufjXuXQCtXjOCB4df4tLE0hFlnSbona43Fg4
 3hLqwS36JHFkS04cwGboc4QpZ19RBBN6EoXqQzr/eOcd7QRhcJ7kdTcoiIlqROCvfzALdzOlqnl
 fBo1wzFNWRqabRmcN9+cjZi9VbW2dHRj5XBVjFv8WOXtTZ0lRJXPUPhCa/ZSATW63+TaEYi2YGc
 9NXp+UMBySqYLp8TYNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160012

On Tue, Dec 15, 2026 at 5:47=E2=80=AFPM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> =
wrote:
> > Use the existing job fence to detect if an unmap on a different queue
> > races ahead of a map job.  This way, any failed unmap is legitimately
> > a kernel bug.
>
> [...]
>
> > @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job=
 *job)
> >               dma_resv_add_fence(obj->resv, job->fence,
> >                                  DMA_RESV_USAGE_KERNEL);
> >       }
> > +
> > +     list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
> > +             /*
> > +              * A VMA created by a remap step splitting an existing VM=
A
> > +              * will already hold a fence from the original VMA
> > +              */
> > +             if (vma->map_fence)
> > +                     continue;
> > +             vma->map_fence =3D dma_fence_get(job->fence);
> > +     }
> >  }
>
> The original VMA only holds a fence until the job that created it is
> freed, as msm_vma_job_free() clears map_fence then. After that, the
> prev/next VMAs of a remap start with a NULL map_fence and get the
> remap job's fence here, although that job does not map them: their
> pages were mapped by the earlier job.
>
> For example, with V mapped by a job that has since been freed: J1 on
> queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
> queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
> J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
> it fails with "out of order unmap!" and the VM is marked unusable. The
> same happens when a map on one queue replaces part of V, and the rest
> of V is unmapped on another queue.
>
> Maybe prev/next could take over the original VMA's map_fence as it is,
> NULL or not, and only get the job's fence when the original VMA was
> created by the same job?

It would be kinda nice to have a singleton "already signaled fence"
that we could plug in here instead of using NULL as an "already
signaled" value..

We could keep the remap prev/next VMAs out of vma_list, but that also
means their fences wouldn't get cleared.. which is maybe not the end
of the world.  I guess we could just keep a pointer to the job that
"originally" created the VMA.. or just a flag that it is a clone of
(part of) an earlier VMA.  Hmm..

> This is from reading the code; I haven't reproduced it.

thanks, I appreciate the analysis

BR,
-R
