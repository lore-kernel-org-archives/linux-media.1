Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606871;
	b=ChcQiS0UKXr6DFgqFMeB6kOkoAwa69mOov+nk/TEy8Yk0gHJsfkBV3/77aQQX858Or4i
	 WLXyc6BQULXXp3W7fECoOd8J3DTbKHNQ37D3G4kJx0sET8VpiFL6ziwnxxHdcxGw/B2h+
	 cT/5LwpbixUvAdVk/+zq9wnRv3xnUTilpxrA5PCkxZv98MPHEtnY+ClcPf/2fABSiIs0+
	 ugzhK6H8v7i1n0CFDahNk/tM9ZMcsFU6217W1XU27r/E+KVVUO/F6wD5JzvJ6Ro9B+NJl
	 xVLmgTeO2JJHtGmdptuhFAjTDPY974QFllE8RjGunfotvgBvkWZjL3aBjBl/5FNvJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=maI6+4altnhgrFA9KTxhhfYosBbBvfUHwc2ERPXE0Kg=;
	b=wBazmXy2p3zvIHBHtd7qnIkdV6mQQCH0xhEBoc2uJ92qLShIM9j9tBg0voJhm/FRVEV9
	 lePY9GL5E2Wmwe6BaoCGsyIqPvqKBNxfRvh/uTmc+NA8tEh/2WYP2j9Cuwq9RuHKvgmbz
	 XaT2qZOIeKq4+/p5ehUeZSO20PM8+rBoCBGOHmU7s780sZf97R+ojuZSEuCaIw9v7tkzT
	 xZF13Ch5cwp6aM4chsmRMkDbDcbSWuUMFDNLpcsRUhTmAk3XqWIqbpFXFH+D9tCJ+Lsrw
	 U5VkTbq/6KjWTwNdmKlDL42lqNZFicLVnvFciNw28IVSdbLxe5ModgIFdRDRmeonGlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AQA6wHU0;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8B87606A333;
	Fri, 18 Dec 2026 15:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B87606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AQA6wHU0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=maI6+4altnhgrFA9KTxhh
	fYosBbBvfUHwc2ERPXE0Kg=; b=AQA6wHU0ZlZNxxtFeZQH2dZefJ4Sz1oMpuhA9
	JE+Zerl+XiaOWCZJWqsoexSwB0lXNsS8heCXCHDM747lr1rYMyk2F/syIJmp8W1x
	NivePkVz5Nal+5cuq9qUrC5G/qmTKCMNRKPYCosx0u+wENyYBQuoR0nVacs85ad5
	n1oihI=
Received: from [127.0.1.1] (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgB39DjJTSVrCMJ5AQ--.829S2;
	Fri, 18 Dec 2026 23:14:17 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, loic.poulain@oss.qualcomm.com,
 vladimir.zapolskiy@linaro.org, vijay.tumati@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/1] media: qcom: camss: csid: unwind the power-on path
 with one error label
Date: Fri, 18 Dec 2026 23:14:17 +0800
Message-ID: <179760685730.2015804.7178522551124367482@mail.ustc.edu.cn>
In-Reply-To: <7b8b55ab-2e62-40fb-b838-47783a91ce26@linaro.org>
References: <20261216042310.3583631-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>    
 <1d0a96dd-39f5-46c5-b5fe-5d256af86945@linaro.org>    
 <7b8b55ab-2e62-40fb-b838-47783a91ce26@linaro.org>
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
X-CM-TRANSID:3pYKCgB39DjJTSVrCMJ5AQ--.829S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYo7k0a2IF6FyUM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j
	6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxV
	W0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAa
	Y2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4
	A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCF04k20xvY
	0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07je1v3UUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREFB2skcKVb0QBLsJ

v3 is a duplicate of e7c03fedf123a already in camss-next.  Please drop it,
no v4 is needed.

The only differences were the label names and the parent_dev_ops->put()
argument, which e8afdb0b moved to csid_index(csid).  The pre-send duplicate
check missed camss-next and the lore search by function name; both are being
added to the send gate.
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

