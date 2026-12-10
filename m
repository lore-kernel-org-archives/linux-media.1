Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906569;
	b=BQfRWqJmNXNwjnanhvUjJ9VXz+u7WRnTWHfQFnJJJu5FmLARRg5LwUPbiarqwNHe7Oyn
	 yLtzISdN/p2aVgGcEl+qPOQRqYTe4Ywed7H3LoJZugI96FsFTsGkogxN/1nEtyg7/7D1W
	 v6uM0Vj2PltfHDTbJ8b/C9XmMczJqTKpCfJaxLfg0Cd+JOOesxQWQzj0vFIlHbI12C3Sr
	 gnis07Vqh9XWUxVZqpAZQhaBIH6zkrybpt1Tguuk3bwuiM8cXILUNNlVd+lbBfZZrpxYp
	 d2+TfZRFlVOTwkhybGstza6UYas4gNeLxRS83hj4w7TnOKDuLFl4/olh0tjb7WGTa1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906569;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=J0njxkKxNlJAQcVmS9R1Em9r9hE/egvG5WLVfMtUTPc=;
	b=S70BGuG1V6kArKd8L7cLukTge6ywkEd16LZWULHIFJRmeeOiUYnC+J9kwziiRhftfX53
	 wSZ4rd1VtanbepBTAfws12DjjMa5B4d3jZ1zBJlZHnLyLEDYT+TaMWRrSJWXhdnoKgZJe
	 A3HN0Yh7VJsa0H8/OF1Od382QG7V7vqeBi3NOzfLwdSOGpDEiYT058ghRnZKr2WWMr+C/
	 wZZE00+WXpstkxeefDLa6434B3aACPo3vNPE3wnz4T1xTnymz+c0jMK4OkegEjBv4PZrO
	 3lQvb1lW23AaE5EK15VKDt+kF7Tz2b84livD/HGf05uIOY9rCeuVr00NYc9vFXIJupA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eNuooo50;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B43606A335;
	Thu, 10 Dec 2026 12:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B43606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eNuooo50
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076940fc;
	Thu, 10 Dec 2026 20:42:41 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: Moudy.Ho@mediatek.com
Cc: mchehab@kernel.org,
	angelogioacchino.delregno@collabora.com,
	matthias.bgg@gmail.com,
	nicolas@ndufresne.ca,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: mediatek: mdp3: Fix potential use-after-free on SCP removal
Date: Thu, 10 Dec 2026 20:42:40 +0800
Message-ID: <20261210124240.149163-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <c393f25b64143df0abe0b3e446b63cdba8dd3d54.camel@mediatek.com>
References: <20261107-0d0c29e10a-media-mediatek-mdp3-1@mail.sdu.edu.cn> <c0fc91738531352473bb7c830c4a1b6fb928bf60.camel@ndufresne.ca> <c393f25b64143df0abe0b3e446b63cdba8dd3d54.camel@mediatek.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffa2df903a1kunm295dd14e93157
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSUJDVk5DHkNLSxpDTUlNSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eNuooo5009U6uBiK8qWrHkoPAvx7E5ZSMc/cVrSFYURwZfLvKIcg1Q5CcaDLCxU03F24I9MXKLj5Wkr9SnP/AwLUzz4RX2EiBtJ7pJbj82TKoLS1GA6p1J3Cevyf0/iY5Q/3CYGFDK1Bwdgt/376yUqS3crisFH8V2gitTaYGJ8=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=J0njxkKxNlJAQcVmS9R1Em9r9hE/egvG5WLVfMtUTPc=;
	h=date:mime-version:subject:message-id:from;

Hi Moudy,

Thanks for testing this on MT8188. Sorry for the regression.

> MDP3 probes fine. With it, MDP3 never probes and stays in
> devices_deferred.

I missed the distinction between the SCP core node and the device
the driver actually binds to. Please drop v1.

Would it make sense to start with the video node and job teardown,
then handle the link to the SCP cluster in a separate patch? I'd
leave the locking and firmware changes out of that series.

I don't have an MT8188 board here. If that split works for you,
I'll send a smaller v2 for retesting.

Thanks,
Guangshuo
