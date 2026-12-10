Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906713;
	b=Uba1daHsJYQeLTP6eaueG+Y1w1ktZIAG2bAZVVRU/xud3ZWGwp8wDs10/n0zze0v0SDX
	 JSAGwkmyyk6n1LjkDDVux0FZIfmxcdvclHbgi4o0cmm4wy7rRae2eoZIVr6hvORcMTwTb
	 0E17L0hAFVH/itTh/XacrVQ6PF11FeOdkWEb+w4aeNn2Jc36vA1E4zY00soY9PHRJwvU5
	 eD0H3h/9DaGZZP6aani0BT0dsVYtJ5smtI6ejE7hRRDfl6azpvRZvqopBGn1AHe1elhc7
	 SbFcgWNVK4WsZntUaQajc0+8F3KGbh/iZ3EQjvb3dR89AQNWca87h16oaOMFjn23IOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906713;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=kGYyhosBkqIA6Z1HQwRZzgBqXPfHvXhgtVxGB1CYAdc=;
	b=VJfrVPJs6Y7ZudtpiBL3q7MpejE5vNtgEF+vT+VwofRAqJUve65bsQQ2Ng8A/VxXSQ3y
	 W9q1X3dcBebnTN1R0uvngF6mINKDTlIn5T3EmRAzk4Jem6oC2GR6y7Suc2s2NSwY3hEct
	 jfJYX1vGxfilz9x+/rTT4Gg1XieinaKBzJCJp/OBA7j6TYI2sHQksyvRJxrGKSz772nVh
	 EE21/gmHnVAq67MlRjMzhkAcXQNl2NF3xpXNNMRgPiBi+BPO1r70PIjwg5FdxsirPtEzY
	 OLUQVjUQqFq2EJO1bQ+13AJJvRVjf0MySF57fLEIbAYyBtEljl2zjth3HYibazl0RGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="RNTx+/Cw";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DA7606A32E;
	Thu, 10 Dec 2026 12:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DA7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RNTx+/Cw
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076a0fce;
	Thu, 10 Dec 2026 20:45:08 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andriy.shevchenko@intel.com
Cc: andy@kernel.org,
	hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: atomisp: Fix potential firmware leak after partial loading
Date: Thu, 10 Dec 2026 20:45:07 +0800
Message-ID: <20261210124508.151073-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <awP20Wbc1Fh2dWpN@ashevche-desk.local>
References: <20261120173523.3923967-1-liguangshuo@mail.sdu.edu.cn> <awP20Wbc1Fh2dWpN@ashevche-desk.local>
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
X-HM-Tid: 0aa25ffc6f7a03a1kunmb18f508693377
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSR9LVkwdSxlCTUJKSBlPTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=RNTx+/CwLJmoEJmPRVRNjcHvk3nsqF9RhIQFAtfd8LJwMNYa37aNv1d7jhi2BQYKIT4tXGidswf8Naxe+iQKwnMhhgmdPKV3mAnyoHwtdCAk/ZkgM9SiWotTRDEjCoJl5i8fDZ2FJQQleyUSxeaPh5COvyaae76+d4BTFyi2pPo=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=kGYyhosBkqIA6Z1HQwRZzgBqXPfHvXhgtVxGB1CYAdc=;
	h=date:mime-version:subject:message-id:from;

Hi Andy,

> Please, test on a real HW.

Sorry, I don't have access to a machine with AtomISP, so I haven't
been able to test this on hardware.

Thanks,
Guangshuo
