Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915402;
	b=VgGfwd4LO89WhqCc0ayZBfTTqpusikw0mqJ/fiRY6rJxoZ7bS6nGrdmgj70WKYiheIP+
	 /lt5Em5aP2Ixl8LQkW7hiuRAGTfazv+ZWIBxZHd/4tm87mkTgKIrdqrKvZoZ7w1asOxrs
	 JDaSQXG3JzZnY+5x58Adwa8usC2O5MkegBE8pIodhEE4Alh2hAyOzzBJYoTh+SCjYwiUS
	 vZwETF82sbx+ZG/6oki5u2w60x25HWnOvwgFitHKi5dRe2u7pQ49Adt//06m6SmHnZfqG
	 DzHv+lL1Eqe1gseJq5PerKaVXTC3qSUOzhayN4T0Y/JR6ocVWV+4s2OISirlo+aJNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
	b=Oxzc+7jPlm8zF7TN+NbOpStqesGcEUubSpakIlqWIRiCFSQG3kP9r8GLejBQfW7jbQTv
	 mPJwhfLjc29z5OXqC3Fh5bliaZ9zc8tfTXSGSq7Ijj5bqMrhc1ozKuZeKp2cdpkAg2Q1i
	 dmUUOsEZts2L3YtIQttbaZmMIyFJv1V6kAGeK5hHj4lU5LyK3KizFAEYBfOFo2UwOg2op
	 1SsXt8kN/CXIaoOcBTzU8iJ4+xR3ra7BSwYowcqQHfoq9bxe+urJFwA9VzeIIVBYTwtvp
	 8k5w6rmnsNl5mxxQitxhBqfus9D6oLpWNKLGs9pQsMBu+ykb1geuIVINFlSDNlRjgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i6nadyMB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHwXd9cn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E464606A325
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E464606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i6nadyMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHwXd9cn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWwIH3228277
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+bCD13TyNpgibQHRdmzGWVX1
	ZQw10jMLiGojGKdu2lg=; b=i6nadyMB4F+Pmzzz8nZQRtFnnMj27lTykjmMn1UQ
	fmox/I4kMyNqLgd5y+wPo3E/+dTMTkXn6Bgft3kAIUIs0yJxqpO/PCdkgPoew40j
	4yPD39KifdN6HlolitEHizw1hhMFlYEh4V+uVY3cVaxsNVb78sH8UFq2bryh8IHW
	uzLr5poJJL81Em1apAQDSqhrsTRXmQ1Tr8gNMwK0sQqePkhWm7co02oFoFGI2DSg
	TGz9iHHVtt1RTfeox8QZmhCdkYbQmB7BeXh9JxTWwPyJC52+xfoByQKUjG2+EqDH
	9MOhJUoyEoFlRBXti4SignJNWEt4KhlrcFPepfkjP5cTCg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg85k3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 15:10:01 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1720648c88.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 07:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796915400; x=1797520200; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
        b=NHwXd9cnqIsPGAnFjwQ15CgE6jkt1LVqJcoWt1UqI8kJ21EKUT/ahdTw/Z86krN5NG
         1puRg+2JhiXbJX37SL1J6Jvs6O8R/tsHBkor+22yHExqeLh0Ite694ouXvtA+c9mefRf
         7bMOFv2k/XwCI6tbVsZ7Kir0+tURfLMjf5v1Rsknz+1CjUxuGS89tvFW1EWI7Dq+4ACu
         SLEF2jCwWgs0CK2hY8bV6OBBfrm0hxCMKdqC4dx5JeKYisOjpX7/D9dgPR1PQQ9qslNT
         rrW3hH8dcMUNcR0NapHmaqUnlfiJr8pvAIjqPJzFS2w08HUOcCd20b2H0H6P8/RpKhqK
         sDIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915400; x=1797520200;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
        b=0OHT3hJM7aWBc7opsjzqKmgZe7jj1MK5hrqAUkGxYP0NRjK70wZnU/PZL4AodmeS5/
         u0IUT6HNjIINp94V7l2jqu5Q/DbzdTi8whRitDlavWIzx85f3ZxBSIl7uF4Rzf0kzDK8
         sWnMm/oHSW7R/JROKkArmzxJ/IDgT4CJVfOIIAHKIAOUfxWtwu4En8WoBlT0ZXGmk43x
         HLKYQKxKW2dzPKzcxm7Cbl2+o0N9iUUG2FUsmI2oWiAg2bfGJcxxyrcqNgY7skxek8x5
         Q/DVon8+s+3/cu6d8gqbP+7pKKPXIocxBtWUl/V95rrtqmuMA+stFmf+WCXT3zBebWCM
         e7jw==
X-Forwarded-Encrypted: i=1; AL+hErE8Y4OKvAi9vH6oBxLa4iXMUAJv2BaZMXUVjarOaQ0CXnwuszx/xB184tOj5mLEBvR/bpsgVY7Q7oCN+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9536cDG47uuyZqEL9bDEymHZBqRFIzNTslYDGlhYMiardLdFDK
	3brj228Hl6HaLLmm6f8Qx7nV3vF+vywgLmAb8CSxw9JXQVfrYVHOowq8A0/jhUra4RxZfgYgS30
	F3WVQF7C5UBaQjEAyPlTQLlYCsBwPNNslohckATblQ+ShJe55cRJtRq+fJWD0OfTCbw==
X-Gm-Gg: AZFdTZdYqd2cQfgzi2MS3Ga5/dbJYTvhpDXlor8OeMAjdP3cXG4ziqgru0SflaCn4q8
	PYomosxUUKgYdCpk0EDsxkpT8YvgTs81howm4OSus9soFrXNyWIDjL5JVhoCzOjG/VBTMzKA8eX
	cLmWqHh7Z7G4SHtJnEBTRjyzx4QM8I0g/zQo9GMIvqtVo6xFDXY2WXZFUaSfBFRS95P/9UmQJP1
	K4vd1u/sH/GmgF86tQASz/d8Y2ULi8qltPDiQcxqlgaAywlZDSF4OJYnO/IqxVgg/CbVkn1JR6h
	zTXC+E5nynpup9YF4QwDVt7o0QmjzHA4XxG4TT/LQKqWoOGEp7f/YKd/nypzm908UrXycN/KIBZ
	bHKItaOJ2t6iO1olzEd7HvIM2rAEcFeb+Q4FvpQEJUKz/AHZ6Vz178gk8bKIW1TNwIh/hnsg7hT
	M2b26PAdt8w5QqG3Y=
X-Received: by 2002:a05:701b:42cf:20b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5fe890c48mr5394947c88.20.1796915399913;
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
X-Received: by 2002:a05:701b:42cf:20b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5fe890c48mr5394917c88.20.1796915399377;
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm25433c88.1.2026.12.10.07.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:09:59 -0800 (PST)
Date: Thu, 10 Dec 2026 23:09:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
        Gray David <3059305632@qq.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
Message-ID: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
 <20261209215855.4142856-1-gabin278@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209215855.4142856-1-gabin278@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX72XewmO7D0kJ
 E7SvO2vVRWDOsgj/lAG2NYYNg3408sxrSV2f6FdA3kRTIzIWbDhWcX3PH1qwulrlC15uk2sWYik
 EUQbooc6xsKSgwTOonLzjG9GkkwycIRWD7m0qJF0w6xUR4C7jukD/mvMW9Yp2KvZG7j3IFJqXm5
 55s/iYkOhlVjuN/ksVwBvLbstNtkH0d34rGxhJBZI1m3y+iCU2+lO5ongN2xVP/w18MNLI2oJoa
 LDOsmCA6VE8ttVcCM00ln6tdQH0cyAm3NFPTkxDE0FE6H1OguSyZoIx5QUGLlycyEJrEmJ9jy7P
 QqkoHyrhhxALqmo/TRCqJTVA+KcO4DrI+bTZIZ8gcxBrk1DALCHaeHY3HdUozRP53qiymuCPQ+l
 qQYdTgFPW65joswQSMX3mDAHG+tGU0yd/Tl1lkGLN4NtCBzzLF4VFcYHPW7AUyvWyo90+SL+ZwW
 wzKAwnfC0rwsiKhOTrg==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac0c9 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FsV0zD2-Yl0jNc7E0ZAA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: q68Psd2800FTI7-MqSrfe_gN4shfkFw0
X-Proofpoint-GUID: q68Psd2800FTI7-MqSrfe_gN4shfkFw0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX9dD/Gm4QyPbf
 /8iIt7oXWTMNVGaD+JKfICVFm4FnkQgB/2iP0wk4cAvoZrKSpUZTFBTB12+6FfuY77XRcG3JH8H
 XkVtHytoFQRs0o2klW6wXVqRm8CteTc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060

Hi Andrey,

On Wed, Dec 09, 2026 at 11:58:55PM +0200, Andrey Derkach wrote:
> On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> > However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> > buf->fl pointer without holding a reference on fl. If the dma_buf
> > outlives the device fd (e.g. passed to another process, or simply
> > released later via delayed_fput), the dma_buf .release callback fires
> > after fl is already freed.
> 
> I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
> "misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
> compute-cb devices across channel removal" backported. Stopping the
> ADSP while a FastCV client waits in an invoke with exported dma-bufs:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
>   Internal error: Oops: 0000000096000004 [#1]  SMP
>   CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
>   Hardware name: Xiaomi Mi 9 SE (DT)
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x30/0x6c [fastrpc]
>   lr : dma_buf_release+0x40/0x9c
>   Call trace:
>    fastrpc_release+0x30/0x6c [fastrpc] (P)
>    dma_buf_release+0x40/0x9c
>    dentry_kill+0x118/0x278
>    finish_dput+0x14/0xa8
>    dput+0x38/0x3c
>    __fput+0x18c/0x2dc
>    delayed_fput+0x44/0x58
>    process_scheduled_works+0x1a0/0x308
>    worker_thread+0x29c/0x3c8
>    kthread+0x10c/0x12c
>    ret_from_fork+0x10/0x20
> 
> The faulting load is buf->fl->cctx->soc_data in the inlined
> fastrpc_buf_free(): by then both the fastrpc_user and the removed
> channel are gone. In this test the stock 7.3.7 driver leaks the
> in-flight context and the user with it, which hides the bug; it shows
> up once the v7.4 fixes free them.
> 
> Your patch fixes the oops, but the reference cycle that sashiko-bot
> pointed out is real. hexagonrpcd loads the PD shell into a buffer from
> FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
> fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
> user is freed, and with the patch the dma-buf keeps the user. Every
> user PD leaks again, about 30 MB each here(MemAvailable -36, -68, -98
> and -128 MB after four CDSP runs; flat without your patch). Gray
> David's "misc: fastrpc: hold fastrpc_user reference for exported
> dma_buf" takes the same reference, so it should leak the same way.
> 
> The direction sashiko-bot suggested works here. buf->fl is only used to
> reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
> fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
> from allocation to free instead, two ADSP restarts with invokes in
> flight pass without an oops and the leak test stays flat (0, +3, +1
> and +2 MB).

I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
that goes one step further and needs no reference at all. The channel is
only needed for soc_data->sid_pos, to strip the SID bits off
buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
in the buffer and passes it to the DMA API directly, so the dma-buf ops
touch neither the fastrpc_user nor the channel.

Could you test it in place of your local fix, together with the compute-cb
patch [2]?

> 
> Could you do a v2 along those lines? I'll test it.

Loic,

Sorry for the overlap! I didn't notice your patch when sending [1].
Would you be fine with going with my version instead of a v2 of yours,
if Andrey tests it good?

Shawn

[1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/
