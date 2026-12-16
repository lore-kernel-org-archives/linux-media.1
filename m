Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426601;
	b=eP2HVeXtIVHh0/50I+sF/GaQ0fP5FpyGs7hmQ4Il6s+O/6jxZU4B0Y7YgDPHctkyTvK3
	 vDSdPyRjIPbY/XnIHYGNiTGUGM9P5rTx/FOXViW80rHMM40lSk0zPnTZEkpBhZCO7LTCt
	 yB1vBFclRzgBzf80yQn02sxG/x3DjdJBmqSJn98WUy/O8NB1LGkMQRQRZV+JfoN1WEfBq
	 lsVt3IzSwXEUHA3Bn1SkwAbEWRg8peZS6f57AaznasuWiL/1EDdFGXMRcEAnIhJxCbqSi
	 CsElAhcB3vvrj0Ns2k5EbVX6WE8C5jyEaHEDqeyk4ctKFMhNLoiXGgDWWTEhXfLOeiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
	b=SYO3+zAAaue04JJ0bd+Pr7phEZX5z6IwQXtB640iFOsCQ9DrCj+1fCYvGkC9GyuM8vdC
	 G693RNLDxFHS0RfZgN+kFQKWUYIOgqelvDW0g6yfx1rJJxSGy8BPvJiUCDqyalQ8pnI/w
	 Bc4YnifGD9eSKHsJvrQAUrhAExZrJZepa/Gg+AF3DmKjoO2LD1IwstZYIZ/oRV7psEmnk
	 PgfVQtxBdsWu3tDxlXThL37W/G9hSSM7/x9OIiW3QwT62BNBsELb2QcWs8YTFvhQtzXXy
	 MT/IEahZx5FUYt+KIemINxuYStZfcU4RaC747L+0S79zBqEvPzauVUYM2qljkkHnj/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o4u9o/yi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajXtA89U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61073606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61073606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4u9o/yi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajXtA89U
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKni1405514
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=; b=o4
	u9o/yixB3k0wOMoUhNl6+/dzx6avYKwVq837TNodFBzEM8sjGqtvMBX7vDw6Vg8O
	jf+USOvqujFeQe8wZ/8QvE2eJWKAlG6NsuvQhbbScH71C+kiYj7z7OJqbsDjY+Qy
	5E85JSpTtgj2OYY3HuO5Meo6QRlYdyT6ceijuHy1jaaZgdnR5nPWA36YVe6gLbQk
	0RFJ2lYZ5019gfzvgCNvZ0YvkqjkiBWLnULLgJDWL2+XeTNfgTBFSxXC5iioKJTc
	ocFBvqItCC+d0bXTN0kOEyv75QxOqMjffubRT/AUbzax0O9tFSFphOXdo0ttkQnz
	DhIJzK6tvJJ9Us5HiLsQ==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5buj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-6f4d828b9eeso1370279eaf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 05:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426598; cv=none;
        d=google.com; s=arc-20260327;
        b=mrkUQ+DgrKHcpB+KlbOlP8KiGlEKTT0G+D8PQtbrwJ+8pzDQEAAJsPkeosOKNagZvy
         CphEJvBWctXDnNZnQmJjB7LzcQnTjvkkwvpiIR0bgKH2pX6I+VvBRbbbVejMGdToKW5/
         rdn50Jx4+Ht+UqK0UTx2ClCuyxQHi9133Oo0lLLj65Gz8ks3lopnLAfZBDTW+tzNV2KR
         guC1FECwoB2EyhvUgCSgUqdxhufKG89CdYyfxFgPYJeF2GQexiQCeo9T53JhYNp305rz
         5qwmjNeVBxEOIjJjKmY0HbEX04zD2Hfpb0wKucj2G8NnOv0FLDn6pUUjWWQ5uCbvSTc0
         Q/nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        fh=zMOiatYjI2/mXtm9cW2wxWULsfDS6u8j2euti0qS6zk=;
        b=IhTJn5TCyrHCJSo4pvhpfOK0VlUe4R1bqmbl3LyLp7Ci0IKm9WLuYkh6VvYCfYQk7N
         38o5RHe9SES0LpRaZ6yskACsn4yP6F7DexUjQUBHa4LCpwC8k3ulekuT8zkgK36372gJ
         6jNsDDl4hXBI3TJctUBgUGlN4meSgrmz/pgbM5Rp7KNBh0/cnuv6Wo1e7aqS7ebrtI+N
         YY6BxCrkRrjA6re3/36JiqerMQ8xuabNH314mZQNQ2mym7xMWnEKbHTjFJVQgVYdITh4
         nV3TdPNkYgIvzzq3+kUJjHf7JlUccmC5I9ZMAM8fJImSIktDYsz0ucKqobdkacJXFZcc
         vHkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426598; x=1798031398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        b=ajXtA89U3M+LO5HaKsMGBs0QJhDcpCBnYb8+xjG3PFhgw4gU4GKhMU68UAg4zzL2kO
         kg1J21Xa+UDPKzKPh69omhwvGavLnljoFB6TsTuCjpZFDxW2J/6RGFJx5kFItFCfSCwZ
         9IVxcnyGuIhqiT5fqaR6kMrKqT5ONA6OvkLfRM6hZjdgLxgPlT22R3X0ka8BIjd2tIyF
         Hw6NGoFq+9ePOGqpUG7YWn95DG3mqLhW8wi4ZAotjeRsZI49hQhNylvd/VBrZkqmy1Xj
         ELCwPEdZyBn8k/+47+dBrzdavlGbaGhM75qhuzo0N+cMQS2HhFy9dA1BJ3+Hmsj2Ly2U
         aUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426598; x=1798031398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        b=YSlEJtZ5yq4arif2+bAPU/KfE5iL46CPGmhr/NiYt+Fj4OcQfIR6f+U7G6p5NCqLNc
         6l4ORhfyGuwJBejRl/vpCdhihpy3hgpfc+YMa3Wk2qtFna2vuO2Hd9vp/cQQEXLpnYNf
         gdx16OT8NEuPCWZTAldsuAikLvUvgXALxzsJmD652QAjrDBIlu5yCtVsujVWcBgfhGa5
         8SfHpgh48QqDVwK66KrVyo0K5TjqVgz8WI9EW+rWo5S4npK7VdHAuV+L4qf2ghS1GYXX
         M5LW8ZkSJWNYZkoGDbBOpgyr/MAW3dGHfHozldPq1pi9MpKodS5P3LGsja0XJf8JUbz3
         WW4Q==
X-Forwarded-Encrypted: i=1; AL+hErF2B6SwvxHx9wuvaialNfzsUuHtSYwlNNR3u35kg0mwPs1RJlE1/xtUFviE+eF8wHAiubIfrOv2egQKGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFS2LJyAWPfupVKWotaxRYGmnilkeQin39iVtNcen/TIRcJ8Rwu
	qGtKTIZ41h3BGFbxbLlfkkZuastQkFsnLGJHcp4vlszGq/pFhAWgiCLPr5eSXkvuzZ9KyNyH9nA
	1Lc1iib5LyFwmQqeL3qe3qajouj4b5av5AXl8IOGiKBE/RP3VeSR4ZE/7G+GJWm9WS3x6XXm6ZY
	/t2Ow0lDP4UXgAS1hM1wWHdWO17b3A7u3v06O5c38Q
X-Gm-Gg: AZFdTZcnDAfqWcQCeilV6/M3QAAvC3/ff6dMsmJFjUFkKq7qoIv9nicThWDkdr3WZfS
	8QtfhdG5ThScWXBqllnQFzTdZ4HPlLXwYbJeIIjdVgjRE4Vwo6kQA6AntF4yJHTPIY4HZjiEU+w
	LslMgsevYpGKeon4y5iLnmarADLzN9yFpXb0mNCOW7vopV06cYA71WCrKvfWoj2FiYFnWCMWx1P
	pDbVZQy6gVpJuJyCT8mcbka4Q6KVdud
X-Received: by 2002:a05:6820:a299:10b0:71b:7f2f:1691 with SMTP id 006d021491bc7-71f6861cf62mr1584373eaf.40.1797426598312;
        Wed, 16 Dec 2026 05:09:58 -0800 (PST)
X-Received: by 2002:a05:6820:a299:10b0:71b:7f2f:1691 with SMTP id
 006d021491bc7-71f6861cf62mr1584358eaf.40.1797426597895; Wed, 16 Dec 2026
 05:09:57 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-3-robin.clark@oss.qualcomm.com> <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
In-Reply-To: <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:09:46 -0800
X-Gm-Features: Aa3M54qXOCGGmZ_CSnetSyW6CR9bWd_RcR2q3kNukxZ-pCxMhnYh5rKeX7vaa0k
Message-ID: <CACSVV01K_OLNsTrt1W_yRnUvjMFoUWwF8O=st0yG=dxXefOr8g@mail.gmail.com>
Subject: Re: [PATCH 2/7] dma-buf/sync-file: Allow split allocation/initialization
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
        Connor Abbott <cwabbott0@gmail.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        "open list:SYNC FILE FRAMEWORK" <linux-media@vger.kernel.org>,
        "moderated list:DMA BUFFER SHARING FRAMEWORK" <linaro-mm-sig@lists.linaro.org>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX7vaRAeLhTHU7
 tulIj15l7IFW77ULpUfKROmcpe4+GsIH1JL5zvm5yMO86Eun59x5rAUIaQ0BrvxApx2L6gLlMqf
 twBX+MjV8x7V/x0G8jVMgp7VvqrL6BA=
X-Proofpoint-GUID: vwxQ8LNiG_auydSCADUm-MztRSX_-1-x
X-Proofpoint-ORIG-GUID: vwxQ8LNiG_auydSCADUm-MztRSX_-1-x
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b228da7 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=2X-eFog2aUp_zU-trU4A:9 a=QEXdDO2ut3YA:10 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXxjEXpMJx9NjX
 gLK8OMCR0tXlADpF9vUS1wfemJQyDukPP1RoCuffoF2l531DBSpXwnddjDKA0udLnbKqNst71qZ
 Poog5xxp8eAJWDeD6ellqPsjFX0se+TiQ7URlYvJUeTNKhNeud/nF4QV4A1M0Lqziqf8bxhKaWc
 gmXX6Gfv0cxrUc5FxyGLOaKMQnO6dFNbBLgr+1CNaDE1MWuWeDTIyZNnfMtJGEdJCMm7XsoxBrH
 GeFNdUwaI8vYkAI355LQ26mArY8o53jek2JAk6PXBmH0BY8y2bJ/hbS7ukE6WwQwl/rcpj5z/b4
 dFmTb+3kDsl9fjJsFHXSIZM/f0xEUMxBKRtazHlQYSTwmSrvOUzqiahiXrVeZRjjpFT77+tw53O
 Rxfdp98zl6VeOS5c/8/6Avervvqieb6P3v+tRmMZsebetlhXos/kydp8rnW7/fiRpT4UBJoECFB
 Kn73OBgb5JF8WLfLnGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On Wed, Dec 16, 2026 at 2:25=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/15/26 23:37, Rob Clark wrote:
> > In some cases, such as drivers utilizing drm/sched, we'd like to move
> > all potential failure points ahead of drm_sched_job_arm(), which is
> > supposed to be beyond the last point of failure.
> >
> > Enable this by exposing the existing sync_file_alloc(), which can fail,
> > and adding sync_file_init() which cannot fail.
>
> Yeah that is one of the reasons why pretty much nobody is using sync_file=
s any more, that was not well designed from the beginning.
>
> You need a rather complicated dance in your driver of get_unused_fd_flags=
(), sync_file_alloc(), submission, sync_file_init(), fd_install() plus all =
the necessary cleanup if anything goes wrong.

The fd part is already covered, the only missing part is this
sync_file bit.  Which is trivial enough that I'm a bit surprised no
one has done it yet ;-)

> I strongly suggest to use a drm_syncobj for the command submission and th=
e later calling DRM_IOCTL_SYNCOBJ_HANDLE_TO_FD with DRM_SYNCOBJ_HANDLE_TO_F=
D_FLAGS_EXPORT_SYNC_FILE instead.
>
> If you need to get this working cleanly because of some legacy userspace =
driver stack then I'm ok with it, but I would rather like to avoid the addi=
tional complexity.

It's already in the uabi (both sync_file and syncobj).

BR,
-R

> Regards,
> Christian.
>
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
> >  include/linux/sync_file.h   |  2 ++
> >  2 files changed, 30 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
> > index 2166bbdf7e4a..18244bb68914 100644
> > --- a/drivers/dma-buf/sync_file.c
> > +++ b/drivers/dma-buf/sync_file.c
> > @@ -20,7 +20,17 @@
> >
> >  static const struct file_operations sync_file_fops;
> >
> > -static struct sync_file *sync_file_alloc(void)
> > +/**
> > + * sync_file_alloc() - create an uninitialized sync_file
> > + *
> > + * Creates an uninitialized sync_file.  The sync_file must be initiali=
zed
> > + * with sync_file_init() before it is exposed to userspace.
> > + *
> > + * This is useful for drivers that need to move potential failure poin=
ts
> > + * to prior to arming a fence, as the allocation step can fail, but
> > + * sync_file_init() will not.
> > + */
> > +struct sync_file *sync_file_alloc(void)
> >  {
> >       struct sync_file *sync_file;
> >
> > @@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
> >       kfree(sync_file);
> >       return NULL;
> >  }
> > +EXPORT_SYMBOL(sync_file_alloc);
> > +
> > +/**
> > + * sync_file_init() - initialize a previous allocated sync_file
> > + * @sync_file:       previously allocated, but unintialized sync_file
> > + * @fence:   fence to add to the sync_fence
> > + *
> > + * An unitialized sync_file created with sync_file_alloc() must be ini=
tialized
> > + * with sync_file_init().
> > + */
> > +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fen=
ce)
> > +{
> > +     WARN_ON(sync_file->fence);
> > +     sync_file->fence =3D dma_fence_get(fence);
> > +}
> > +EXPORT_SYMBOL(sync_file_init);
> >
> >  static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_=
cb *cb)
> >  {
> > @@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *=
fence)
> >       if (!sync_file)
> >               return NULL;
> >
> > -     sync_file->fence =3D dma_fence_get(fence);
> > +     sync_file_init(sync_file, fence);
> >
> >       return sync_file;
> >  }
> > diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
> > index 790ca021203a..da0ab3dc1d1b 100644
> > --- a/include/linux/sync_file.h
> > +++ b/include/linux/sync_file.h
> > @@ -55,6 +55,8 @@ struct sync_file {
> >
> >  #define POLL_ENABLED 0
> >
> > +struct sync_file *sync_file_alloc(void);
> > +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fen=
ce);
> >  struct sync_file *sync_file_create(struct dma_fence *fence);
> >  struct dma_fence *sync_file_get_fence(int fd);
> >  char *sync_file_get_name(struct sync_file *sync_file, char *buf, int l=
en);
>
