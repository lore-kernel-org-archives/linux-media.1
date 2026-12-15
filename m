Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328209;
	b=HZG2+P5FKnX+Bp53eR8aIQQ+EQpmqE5ZTCruCSloKcFPhzi/3ljOve11Bb01OaCwoaYm
	 hlTFZ6KdpORFxxHD/CnYRZOCMCRyrhyw4ztsmqqDonSY94gzdoR7Ger3XYz5ydPi02nq5
	 fBjaoiBBI4/zfIRbKEccSQY0G55YrRr8evo5Be5mtyJU99ccl0MEPCYxaEOGIACvECsOc
	 HmspX35BlOa6jpuqMm+zbiYqYdLLxWiMeXJMo5kn9489k657VznK9Iwk+gX/UgudQYvBg
	 Do12okrRbI0YF1/BSoOQSXQEswQ+hE5LSNCYG0ZifBeXHSDt9rhg46wICsHQniQD2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328209;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AD2j0Ao6Od820cfdxRUKu4737+P5OvIZI4LU9MoYkhk=;
	b=HkejIK14d5pwn5ZjKSDy3x4ck1X+jm4mvITZi2WTDjOgWKflunShdmOXRTTTMV6hqSrL
	 njJ2bc09sCrKpod3MBJsuekLpgEWm2xxySl07BjMzfdh2zaOvOv5XL4zxTXFBbckpFTNz
	 VzGCfI+TNh1Q1iPOe/n259mut/eC572nCUrXER+LRiOwWj7IyDg9YIrE5M91WqH5MgGdl
	 5lbzAU1nBRsVZeBCJu7xu/Y7Eb/P9EyZHFmHo2tjONZCXL/53/IwCu4BMtAluv/QrD1PT
	 K0LdX4hhbx8uZ7xnZeCOCCMvgQMo/ZNGCBYeueakF71S+enjT5qzp81JXcYMF06EImg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EpSfDfWz;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BCE2606A32F;
	Tue, 15 Dec 2026 09:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCE2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=EpSfDfWz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=AD2j0Ao6Od820cfdxRUKu
	4737+P5OvIZI4LU9MoYkhk=; b=EpSfDfWzuEfPca2ViLhcyeRE0Jyu57htvHfWr
	0OABvlrapbVAjixhQ0YqLkK8RV0fxCf5vff4p3y7XgUN0gfkbSlxc6URlN9/DJIH
	BJBu4pXi4ToLvZuh5bW8TlwTTMDGvvZ5y6WRd8pKEodOrAeQUmJieAHVw5EenQOZ
	+xC5zU=
Received: from [127.0.1.1] (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3bzQ+DSFrCX1mAQ--.583S2;
	Tue, 15 Dec 2026 17:49:50 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
 Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
Date: Tue, 15 Dec 2026 17:49:49 +0800
Message-ID: <179732818987.2283109.9290228283533765433@mail.ustc.edu.cn>
In-Reply-To: <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>    
 <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>    
 <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>    
 <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgD3bzQ+DSFrCX1mAQ--.583S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tF4fJrWkKF1fAFy5Xw45Awb_yoW8GF4UpF
	4Ygw40krsrXFy2k39rZ3WSvry5Xa1fWwnrtr43Cas7urs8tr4qyFWfKFWI9Fy8AFZY9F17
	Kr4DG3s5AFy5t3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvYb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkI
	ecxEwVAFwVW8uwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_
	GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	jwZ23UUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARECB2sgfCU-hwAtsS

> Stream stream api support address this issue. And i think is proper way to
> move forward. I plan to remove legacy support and enable stream api in
> all the targets.

The 06/12 CSID accounting covers both halves: with RDI0 running, RDI1
propagates nothing upstream; a stop reaches CSIPHY only when no source
pad still uses the sink stream.  08/12 and 04/12 undo on next-hop failure.

> Please check my patchseries, the v3 will be posted soon:
> https://lore.kernel.org/all/20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com/

That link is [PATCH RESEND v2 00/12] from 2026-11-25; no v3 on lore as of
today, and v2 only turns the streams path on for SM8250, SA8775P, SC7280.

> Concurrent streaming and routing on one CSID with multiple VC was tested and verified.

How did your test pass v4l2_subdev_enable_streams_api?  It is still a
static bool, false, in v7.4-rc6 (v4l2-subdev.c:59): S_ROUTING returns
-ENOIOCTLCMD (1073, 1097), QUERYCAP drops STREAMS (717).  Does v3 set it?

Your 09/12 rewrites the same two camss-video.c functions, on the same
pre-image (0852eb6f1315), as my pending v3 2/2.  I will hold that patch;
my v3 becomes the csid_set_power() leak alone (parent_dev_ops->get() not
dropped when pm_runtime_resume_and_get() fails, v7.4-rc6 camss-csid.c:697).
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

