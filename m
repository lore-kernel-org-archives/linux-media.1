Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308686;
	b=MuGqY4aC3vsRtkruQ50GuYUyJnEp/iXllaw1Vo9d3NZpZxR1T+f7YmsVVyzoGZCMQs2o
	 bSPtTUhYiFoN9732g6U7K2M6uugyNPM7gwL64xhVF26ZJ8llz64J+TEfu5qxzvtyxxR/K
	 mEs7+BR9w+ydLm1uCT9qfSgAwwlsWdZgCpRRB3H7SGtf4qWGEolMeVj9rtXD3irjVEzHs
	 5jRDOWDd6D7235ZY6KzitYsdvDPB3O+fWeOt7DyeMqkdpDBBXIXLKez/Kxjn3oFmHapIO
	 p8o3h+DAT5ftJs1x3U1qN/xzvQiLo3m+f9msqiQ3elnKAAq7PZBN93uCYViXqmSHKdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308686;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MglQHv94OfOpnnO5DzRjTVhUg0ufYuB2e8wK9a2KcLk=;
	b=R4W8Xse1Ki7il7xHrHXq+IeMHb66sl6+48TPnMJrSQuuCNUSYpS6eblAZlGOsLmrpCYN
	 1wiw17ecBswIg50PmudB6RFrqxyrwUKyx2BC34iEYU/OYrrbhd/GDbA3+UqHyoZpIp33e
	 Ogk3dguc01ORkPaiOuDLu3lGXaucIfGqQMJMFF8SOgukdW/86uSu9EwLfDbW4zth4Tk/W
	 lZ57X/NsxQ2fjVjAykULBfTAy/S2nop+Z7lE6vOT2w8576m1dJpYjsfv9KEfdW9JDOzh3
	 QfQKMSqrdlobqXXQce3zCmKP7LyLdmEp99iFp6cVaefEpLiGNtK6d4xUcLwBBbaG5fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OqUAgsiL;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BB8A606A32D;
	Thu,  3 Dec 2026 14:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=OqUAgsiL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=MglQHv94OfOpnnO5DzRjT
	VhUg0ufYuB2e8wK9a2KcLk=; b=OqUAgsiLhGK3aGCE0l25ByaxB77jscv3tYef7
	NqcIfdNUVSJ9R+oXUX+W7c9dkXbrLUqtYHxTrlWGY2hGb4LjrwVIMRa+B7ZtVP5t
	fPpC8mruP9a9RHcXThM3Qb+Tpf7Rg5EHdUawufC004PuOAJbb3n9Ys4UQcWng/3F
	xECZE0=
Received: from [127.0.1.1] (unknown [114.214.181.162])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBHuCy9fhFrgoMjAQ--.651S2;
	Thu, 03 Dec 2026 22:37:49 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
Date: Thu, 03 Dec 2026 22:37:49 +0800
Message-ID: <179630866936.3175234.9569113122711398222@mail.ustc.edu.cn>
In-Reply-To:
 <CAFEp6-2PjOg6wJ5SotsdGkkOvqeDHLbZo8w9s746LgfJTnpfvw@mail.gmail.com>
References: <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>    
 <CAFEp6-2PjOg6wJ5SotsdGkkOvqeDHLbZo8w9s746LgfJTnpfvw@mail.gmail.com>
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
X-CM-TRANSID:3pYKCgBHuCy9fhFrgoMjAQ--.651S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Xry3JF4kZF4kWFyrJr4rGrg_yoWDGrc_ur
	W5Kr9rG3WqqFWqya1fGFy7uFZxKw4j9ry5Jr47Aan2k3s5ArZ8G398twn5Zr1xtayIyrnr
	XrZ3G34Ika4jvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb28YjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCF04k2
	0xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07je2NtUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREKB2sQqiJ67AAVst

Hi Loic,
Sorry for the late reply, and thanks for reading it. Point by point:

1. Shape of the walk: taken, no change planned.
2. The -ENOTUNIQ case is worse than a loud error: it hits the plain break
   at camss-video.c:284-285, so the walk ends and the helper returns 0,
   with nothing started, stopped or logged. Every entity on the walk has
   one sink pad (camss-vfe.h:22-24, camss-csid.h:21-23), so the helper is
   correct as used today.
3. A VFE with two enabled source links is real for the pixel-path work,
   but that loop is Bryan's series to shape and I would rather not guess
   it here.
4. Merge as-is or handle it now: still waiting for Bryan. If he wants it
   now, v3 is three lines at 284 - treat -ENOLINK as the end of the
   pipeline, return any other error - so an -ENOTUNIQ graph fails in
   video_start_streaming instead of half-starting.

No v3 has been sent; v2 still applies to current master.
Regards, Qianhui
---
Prepared with AI assistance (pi coding agent); reviewed and edited by me.

