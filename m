Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209098;
	b=zItZDmWN5eisVIN9nKujLL6pz3jSh1bcGe1ACutXy2nJxn7MCjbJ6OHzeNYokFdfl0Eh
	 aWwAopTAER02xA1aHpzo+tgRHuWCwGHcgJtVSFI0BjFWKWQn+R8jAfls2/yJeORaGehb2
	 CA0hdmsbUuI83Pc4OEYrf7fVb0B4ByUfGd4B38YTj3CVf+zfaLBnUgxZImv/vrgb4l1qT
	 bTmjY86cYEpZfusjdYJLHgD3xcxWOn5uLafDOyW4vEq8CW+BJCpKLzv1PRPjc3JIHTCy3
	 Teh05hRDUTZ9wjb9qdN/7sfoR4a5rhMFFJ3NBwtHo1abFqxtfleuUklNb6hfxtTXQ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209098;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=km5k7FEwMl9+3fkqpUOGETU3qGZuZqIZu7bN1Oj2W8M=;
	b=jTdWlxXFzDAkdkd8hQnYnFkRboIQxnsw1gWtUdQrtJYjfMqytKRte1HmtfmzrPV1CsyY
	 puaai5Ww2H1eq+op5Fjm9w0enE37EfueF1wDr1hoNT9v2B7qlJWRcCMKsu2Y3Z2ucNkZo
	 CmqvMTrlMpdhOeQQeIqXWro79sJNGP2GO0m9EGKJdaSRS1agV0bVplUUGw07FwGPwN2S1
	 OH4xy1pnY5R4p176sTrL6l23LIjLKEmXWWlKcCO+b9B39TaT/WQ2xgi47lLePwZBnUNTq
	 Rr8Bq7uX/sz+x3COxTOGnzRqjmfSBcWa3S1MufaMn1dy/iBv+YbMiMroAnEOV3ss4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SyVRVWte;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7608606A31D;
	Mon, 14 Dec 2026 00:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7608606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SyVRVWte
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=km5k7FEwMl9+3fkqpUOGE
	TU3qGZuZqIZu7bN1Oj2W8M=; b=SyVRVWteVhyVCFjN7IC9cbI5WvT63vkvTbxUL
	kNTO2McQjTNBPH3NSEmzqnJ/MBfH72MIyl+qLe50ruD2wSHSlJVmCO4+3r17bJve
	B3OnxdhRnbDTFdBU4pLxVUuCNwCFZ4GijtTsRdWWkjEV6Wp40rr3aicFWtcU/7W6
	BjhxiE=
Received: from [127.0.1.1] (unknown [114.214.176.8])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBHtyv4Ox9rvstdAQ--.3737S2;
	Mon, 14 Dec 2026 08:44:40 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
Date: Mon, 14 Dec 2026 08:44:40 +0800
Message-ID: <179720908085.67379.6290945544189264945@mail.ustc.edu.cn>
In-Reply-To:
 <CAFEp6-2PjOg6wJ5SotsdGkkOvqeDHLbZo8w9s746LgfJTnpfvw@mail.gmail.com>
References: <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>    
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>    
 <CAFEp6-2PjOg6wJ5SotsdGkkOvqeDHLbZo8w9s746LgfJTnpfvw@mail.gmail.com>    
 <179630866936.3175234.9569113122711398222@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBHtyv4Ox9rvstdAQ--.3737S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF1xAr15Kr1DJw1rKr13CFg_yoWfAFgEkr
	WqyryDGw40grs2q3W3urWUWFWjqayvkry5Arn8Ar12yry5AF48GF4qkryfAF1xta45JFsY
	ga4kX3yjk3Wa9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb28YjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK
	82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGw
	C20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48J
	MIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMI
	IF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E
	87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jeT5dUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREAB2sd2SQZSgA7s0

Adding Mauro, who maintains this area and was missing from my
original posting -- apologies for the incomplete Cc.

Hi Loic, Bryan,

A short follow-up on my reply from Dec 3: the four points are answered there
(walk shape taken as is; -ENOTUNIQ silently ends the walk at
camss-video.c:284-285; two enabled source links belongs to the pixel-path
series; v3 would be three lines at 284 if you want the error handled now).

Nothing has changed on my side since then, and v2 still applies to current
master.  What I would like to know is simply whether the direction is
acceptable: either "v2 as is is fine, it is queued" or "wait for the
pixel-path series" is an answer I can act on.  If you would rather I fold the
-ENOTUNIQ handling in now, I will send a v3 with that one hunk changed and
nothing else.

(AI-assisted; I reviewed the patches, built them, and ran the camera pipeline
on the hardware.)

Thanks,
Qianhui

