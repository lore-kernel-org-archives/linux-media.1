Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796916005;
	b=fu6ytIpaOkYX5CUiTuhkvqAe7GFpbUCI35X74IpIk9jMWeFelfp+YrEx0USfngru+/OO
	 +dTbMfX7txSSFjvZdWpmEKknvj9F3OTaxkLNBuWhzl30BdB5y/nTREAEoS1VJnLdjrUld
	 MQ4/wnoXkhd/cchN1VRSNkttrpJDWBfumg3E5cSRKHOtRg9Q5iqmiv785VT4nPw9Fg3y0
	 48L4anaYMwkkHR0+Rhf5rMFIw4SpQ3FscvO3okPolhk45QPCIUH1ST/FGshMDB6zkrDkP
	 C0h2YRSTFPzBF43ZUrHBZ6l4gXaiKwfrWGHI+bSYO0Kb/M9t209ONGQ0yQd396E7mew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
	b=P/OI2aMFCadUq23RvwgXuF9v/EJdPoqMzTydTaVPRQhpzxsyBPOI6/+m1Yb5CTLYB/Tv
	 OgRM2AeqT9sI+R/WkC2mgHQAvHyG3zIIiGwiq9TtP33ixtB8AYqoxbh8nNo373aEJ/NKk
	 5SiA+gthOZknernUOJYhFpNTQGY3Pf15LeyOqTHcCCnSXf0zp45MCsISptLQukY2A/K9N
	 FVvU7xNvIuIFA7xldLlG96SGVj3OOZldsWO3t9Kiwltmii0tuQnK4QpjDOxZta69Pfxgh
	 bH0yjtbqfKeFPHpoeWU3fP667uQStKjDwkD0FxT0+f3xm2RJxrGa6TtF0zfvyUmEHMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEA6Zy6n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRSk7d3S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBA9606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEA6Zy6n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRSk7d3S
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADs2pX1715581
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:20:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=; b=lEA6Zy6nW5e6gfjJ
	cvv3lUsqo7sccOPnoKWGNB8fyklF2uwdOuTdpVKCLoEQ677xQ6JrkLje/Q8kyK4Y
	gRHvTEUBlY3R+/2DQl0VQE3ND5hsoRpFW/KoW4ivyXzmBeA6rX/QWdOKVlMQQMrU
	g5yCBZS/Ok3dsXjweCJdjiajdYy2ShtV9Mqkgu4wANKbXsyiSC0U/daAb3C7Wott
	S5+X21zmxXHHHd3n20xNdvCXaQeI/WQKtbjnA6JaP/kWWdZijhU/o8Pdnp0BFzrn
	Uk04kyPkJ68yAp0BhdmoeQdlqDBtC/yXhNUGQtUE5UQdIiquIpLlehVBGMxyOQrj
	GhcixA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8db6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:20:03 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923d5f78210so15025126d6.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 07:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796916003; cv=none;
        d=google.com; s=arc-20260327;
        b=sQ21o/ej1uD9CJDNfLKFjiDk41bdzdzalyoWj+7rjlG0Bo3HB8auME0/gMTKUUZXpJ
         W4PNuJzsQR5ICvFb4C/BBWMOIDI24CaHJxkz7AJWSph08wg5WKwsVmCsvt0Wfee+ytCL
         SZ8lkkgDXvkLdUayVAVuRO79I2wUG+/DIvysRdRwFqxpOfP8qBsHQ1t4VO59vDMEysIt
         tpQFcR4MXKjOFSJdOy4HKzGJl0Noo/RWJvGkJbv6Kzf3X1OeAxT/26FUbOMyg1jCmsGc
         E4ZfceYtq+Pw9AA5eTyONLFoREcvYb1nx0A7F2u3LL/C53NhN0lXwbiNoitKkiSyI9Dg
         LCBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
        fh=0BokqDWY6GuQkMGFQuyApZzTPMk9vQaI4WIhB4ZlTSE=;
        b=oo22J7y9V67+8WWfpzLg8tZJ6ew/9pMlgzL88TWZSTlJFIhiM7+ISY5zA47+dtgKtZ
         4/E/gE2M0bBSNuuWY5A7URVwNENSfRDsDUE5OPlNhne1OJvTEnGVJPeuhwF+cjrLVqDB
         ccrwkskYr+LlzjwlZHFDgn9vwJz0sh1oen1QtfBmFvC8oNyJfghS43fVaGg4rW0Cq10V
         ZZalLGCq6gokXtGPTFr/f+gVNmeFbPIl4dLWGJVrqtXf4Z5ZATU1u2k4NZGsU0oFClqV
         FSc6jbyAjGIHOIXMmOMMEx872Q1P3yPEGcNlEAzUmhz26GUyOhxk3jlEfu9zs/GY4yFs
         wsNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916003; x=1797520803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
        b=dRSk7d3SIMySiYxr19iphZfs+6KWzfEWIBmRCxCpgNrRF1Qx8h6BDv6UVPf/3NvsXq
         zZv/1ML16U0ANG4NHBHnbJ34BW/UrnHvNQNCm57kJ6nE2PTJI15c03Hyy2FafBD3ApHX
         aoFS8laX295JuKWZvNt1ruG64wXc96Swq2gYpC6nEZLV5vWeox0JAOs5HU6Oi9z0ERz3
         PsUkbWwDd6aOc382Z4Awncrt21VQ3+2YJE2daKVjSxE1Z5qHvQdxdwQv1PktD7/eP2EH
         /ueXrFQQ9ridd/gWowv9M1gf/B/tTDqzFD1gdbfyBkNBvSQCJPyJHxv+3+e/j+E115Dp
         aZpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916003; x=1797520803;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
        b=Rf3GtYYg3k8TcA/UcByRTve4AU2JLxIwI5UvXlz6jZ1ac37yKHuDS4eqZHgMsgGlPG
         fOwSTtav9wKXlVoUCMo6Sy/27ebv3wTN1FGGVPg7uIOshPmBtExfcAmn/5gep7SW+qWM
         fIyFaMwm3qsAFTXppc0yhsckNsjsEt6Slle0UdFkHmcFdNOvTGes4X9zGrgDfqtsTPAK
         smt1taUjb4fZ5tKrBvY/4sgM99eYXyvmLtfhJLPVtqTpdoKN63tt+TNycUhjnK3ptix/
         f15jNksK79Gi6gst+tNdTPPho1TtMTByVAT8onW1OuIICIzzE+Whfk8hte2we/oZWj+6
         0nkQ==
X-Forwarded-Encrypted: i=1; AL+hErH++nr9aR9C8QDYmRwWpvSqLpkV4YF2DH14ZkmuGkxRZL+0w8mIp6k8EmfTHXM5TGxm2nX+b6SG8fY3iA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvUtSlUjMntpJXO7SzNMBDcp8PMLtr4x6XX2KVGO66SAd1YNYU
	Rj7FxPSWoqnvETzLUXFiMpUzXdFSQX9e3fiC8yPJsyMwhXJEO14yZa+BDmapSK+QOXg/eHDdTTx
	RSU8u9DDa3xNnLuUWBTdoANrYHuLByhVO2JCuWjmqeFuPBg9e4kVY2JC05aslrOVxxAfLBV86j+
	oGVmE5NmPBQi4g35IQfSe8dXGpQvbV0+VjE/KNi/Kk
X-Gm-Gg: AZFdTZdOaowOlihLcdWF9UMzKXqrLEdVGlxUieWO/LO3t8zLucmw/9BDPPJYtrf/0TX
	VEHPfMMBrEfNOB0bEQsl2j5q6EqabwJOOewnLupyApsZbfKV0sH4vkJ3F55DuOMGVupJj+jsvFg
	lTT908GqkKfQqAhzGCJyg9OeuVS2F77riLbEbcSkNVKkAOFctWya58Yk4nR/V2N9xRJH+Akynou
	/u/sF+mJBB6eoClTydTRg1Rz8VDjlOYY4+mVFbwNKd7NObVGjpLBBWEZeElRg43yMyQUR6nxkKC
	eZSHxIRyW6BMfSk5pWeb7Q3advVU
X-Received: by 2002:a05:6214:29ee:b0:921:e1d5:9e53 with SMTP id 6a1803df08f44-923c3709a1bmr99232716d6.40.1796916002498;
        Thu, 10 Dec 2026 07:20:02 -0800 (PST)
X-Received: by 2002:a05:6214:29ee:b0:921:e1d5:9e53 with SMTP id
 6a1803df08f44-923c3709a1bmr99231906d6.40.1796916001878; Thu, 10 Dec 2026
 07:20:01 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
 <20261209215855.4142856-1-gabin278@gmail.com> <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
In-Reply-To: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:19:50 +0100
X-Gm-Features: Aa3M54pnq1pS7X3zm5hA6cc-KaudbOv8egBXUJGTEy80az61yZf8OJayc2-uiW8
Message-ID: <CAFEp6-116rrC-kOGPQANXzdRQhGcr8HaxxPvCbcsoYLZSEF2BQ@mail.gmail.com>
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Andrey Derkach <gabin278@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
        Gray David <3059305632@qq.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: -dNdX7eta087s8pFxAVTEBBOQnEJdoUu
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ac323 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=ep4P4OGwIJwnF_A5NEgA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXwK9o4OAo7DgO
 TzLvGEJ15kbKJeV45AV0IDItT7IBYrSjiEuKp/5s1C8tm9sAcELa+AuuBFb3fUVmeE61xReYgUT
 2GFuER4b48OKYRxmMB2sPf22/QvVk1o=
X-Proofpoint-ORIG-GUID: -dNdX7eta087s8pFxAVTEBBOQnEJdoUu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXzvxafjX31WI/
 PIhaNHhchTf1YAMEGWkyfFxmiqEAld30xpCwL+FXEF0lSjNpMtn7I+Bu+qsLql/XbN+MThXGpcJ
 Tl37oqYfYZCiyU0sLShalnT1NUhelFpjKnpCjRHS1SFb5Ff7j87gB5tSzlBge6Y67zPiU2ZXOsk
 /W6lGOz1O381+ju/XUFPGym3A5L1UJrnDJR9yqN2fYPnAfRwuds7Y0eqE/eumDIBxijjHbx+A4h
 MmWGqYi9jqkLcV8W/frKR7VoqGL5PjvrNEJdDgo0yzdjL8ksfW43jz1GneCsrRT+r2raxQq6rde
 mpA84b62bAMTAi61SImJrMI2GYULE/RUMEraA8yNuw5KS0ZSIjM8rMdVZ9NxCGFEjh7g6VdubzX
 SvPYg3vZ99GACVHGR9c9/tRvx2RSzcX0Z/3pLPzXNO6X+nfLjDwFs94q22eag/jjwOw5rxc2+Iu
 1wyuofmTJDl6T2UFk2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060

Hi Shawn,

On Thu, Dec 10, 2026 at 4:10=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Hi Andrey,
>
> On Wed, Dec 09, 2026 at 11:58:55PM +0200, Andrey Derkach wrote:
> > On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> > > However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> > > buf->fl pointer without holding a reference on fl. If the dma_buf
> > > outlives the device fd (e.g. passed to another process, or simply
> > > released later via delayed_fput), the dma_buf .release callback fires
> > > after fl is already freed.
> >
> > I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
> > "misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
> > compute-cb devices across channel removal" backported. Stopping the
> > ADSP while a FastCV client waits in an invoke with exported dma-bufs:
> >
> >   Unable to handle kernel NULL pointer dereference at virtual address 0=
000000000000000
> >   Internal error: Oops: 0000000096000004 [#1]  SMP
> >   CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O     =
   7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
> >   Hardware name: Xiaomi Mi 9 SE (DT)
> >   Workqueue: events delayed_fput
> >   pc : fastrpc_release+0x30/0x6c [fastrpc]
> >   lr : dma_buf_release+0x40/0x9c
> >   Call trace:
> >    fastrpc_release+0x30/0x6c [fastrpc] (P)
> >    dma_buf_release+0x40/0x9c
> >    dentry_kill+0x118/0x278
> >    finish_dput+0x14/0xa8
> >    dput+0x38/0x3c
> >    __fput+0x18c/0x2dc
> >    delayed_fput+0x44/0x58
> >    process_scheduled_works+0x1a0/0x308
> >    worker_thread+0x29c/0x3c8
> >    kthread+0x10c/0x12c
> >    ret_from_fork+0x10/0x20
> >
> > The faulting load is buf->fl->cctx->soc_data in the inlined
> > fastrpc_buf_free(): by then both the fastrpc_user and the removed
> > channel are gone. In this test the stock 7.3.7 driver leaks the
> > in-flight context and the user with it, which hides the bug; it shows
> > up once the v7.4 fixes free them.
> >
> > Your patch fixes the oops, but the reference cycle that sashiko-bot
> > pointed out is real. hexagonrpcd loads the PD shell into a buffer from
> > FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
> > fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
> > user is freed, and with the patch the dma-buf keeps the user. Every
> > user PD leaks again, about 30 MB each here(MemAvailable -36, -68, -98
> > and -128 MB after four CDSP runs; flat without your patch). Gray
> > David's "misc: fastrpc: hold fastrpc_user reference for exported
> > dma_buf" takes the same reference, so it should leak the same way.
> >
> > The direction sashiko-bot suggested works here. buf->fl is only used to
> > reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
> > fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
> > from allocation to free instead, two ADSP restarts with invokes in
> > flight pass without an oops and the leak test stays flat (0, +3, +1
> > and +2 MB).
>
> I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
> that goes one step further and needs no reference at all. The channel is
> only needed for soc_data->sid_pos, to strip the SID bits off
> buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
> in the buffer and passes it to the DMA API directly, so the dma-buf ops
> touch neither the fastrpc_user nor the channel.
>
> Could you test it in place of your local fix, together with the compute-c=
b
> patch [2]?
>
> >
> > Could you do a v2 along those lines? I'll test it.
>
> Loic,
>
> Sorry for the overlap! I didn't notice your patch when sending [1].
> Would you be fine with going with my version instead of a v2 of yours,
> if Andrey tests it good?

Yes, perfectly fine, thanks!

>
> Shawn
>
> [1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@os=
s.qualcomm.com/
> [2] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss=
.qualcomm.com/
