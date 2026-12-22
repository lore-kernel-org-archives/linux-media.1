Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.108.111.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939109;
	b=ExMYPLVvnlrAeWz0G0mtHU4bBglPMnSUx4+Jaf9vBAXT350QEWqWvQgGfuhB7sOyP9r7
	 un3tzeOge8KijSomGh/FbAXH+ECDzlWe0rrnPj/mpW+J+lBRILDu7dHDTpF2jQJKStd/c
	 0+Bpz3giNdE+als1ojE7/aFISRgiDVrrOKrybDbLMcEbnIGwREgfJr6MN2nJ+rGoNlFhm
	 WpXlLYObbgoXA4AFhe2ksGla5oPwlFrwXnAFfSv+ZYbaRXVA9s7hJ/RbJuXLPXQFnwbkb
	 vbUoh6iQR0YmBJ9co8DH+Cj3xF8keL+Beu0Ui3eHGYUedYsD1yQvWyHoMk1xcJzttsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939109;
	h=DMARC-Filter:Received:Content-Transfer-Encoding:Content-Type:
	 DKIM-Signature:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Originating-IP;
	bh=YUvvspMO4aL0ivVMTpkU9rNJf3BScAPLhkgedxkm2xk=;
	b=BXTT2OoDpVPRpr6JR9visdinYurl9l6hRW6ypYYjzrumCLS1Gh/o2Pi/CojPsdUbKo0e
	 pdlTCryIFkzO99WE2zYcdBpsvVQQJRlEQvly+Dc/YNJs5arSo0w9crHuAZxCw/TYhCr69
	 aPDyPxjh4y8GVXtKlJh3XcesVPPNbistz0yje1+R00bIBRRJQX3FUgnO0KA/E3/2URFa2
	 CX2HH6CVbSABeIYY6tbSLxDR9Z80z04YpgfmCZqf5RMZCGhGO5xfUYPOkTe2Xbqx1NDpF
	 H5Gyx/WcE+7ipXQiysKjwTJDajXXvdUAWmhpEPSnqtEa1tlQvx3a7V4AiAlEU+613RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amicon.ru;
	spf=pass smtp.mailfrom=amicon.ru;
	dkim=pass header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=UV2R+9dw;
	arc=none smtp.remote-ip=77.108.111.100
Received: from pmg.amicon.ru (unknown [77.108.111.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7712606A333;
	Tue, 22 Dec 2026 11:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7712606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amicon.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amicon.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=UV2R+9dw
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
	by pmg.amicon.ru (Proxmox) with ESMTP id 047A510157F;
	Tue, 22 Dec 2026 14:31:39 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
	t=1797939098; h=from:subject:to:date:message-id;
	bh=YUvvspMO4aL0ivVMTpkU9rNJf3BScAPLhkgedxkm2xk=;
	b=UV2R+9dwaQpINwlvwCMVXs8qNC20v2+RmxKjh7yDZNzKg2pawi9ktStfXdJrtlm9Txhw1bB5Q6e
	PyuijsbBXSg37Nt4ELhTC9cbH2340jggFN4eYCCE928ZZeaSdPtZj3VWwWQ8zdoNCP9Vya92b5Vr6
	IdPXZGj3+JHmqHCEI/+DaZpWJno10+cpCflDORLH2ZI/CUN0Dl8P3k1yUxdXSRXUfZowv3A6C9EqG
	1w7/JfNysXzkrciabnPmNYjGd6fM+Qx469ZvfraUeieQGL9xhSWZJeSa4emfz3iXerFLNBaq6eCKg
	GscBELptogSFXCINgYBP8+ZwbNjJKJL6ckyA==
From: Artem Novikov <naa@amicon.ru>
To: <shkiper325@gmail.com>
CC: <slongerbeam@gmail.com>, <sakari.ailus@linux.intel.com>,
	<mchehab@kernel.org>, <mripard@kernel.org>, <jacopo+renesas@jmondi.org>,
	<linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<lvc-project@linuxtesting.org>, <empt1nesss@proton.me>, <bonenooo@gmail.com>
Subject: Re: [PATCH V2 RESEND] media: i2c: ov5640: Fix potential integer overflow in sysclk calculation
Date: Tue, 22 Dec 2026 14:31:23 +0300
Message-ID: <20261222113123.1223628-1-naa@amicon.ru>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123134104.12152-1-shkiper325@gmail.com>
References: <20261123134104.12152-1-shkiper325@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sakari and Steve,

I'd like to follow up on this patch.

The same changes received a Reviewed-by from Vladimir Zapolskiy
back in August [1].

Could you please let us know whether this fix is queued for
inclusion or if any further changes are needed?

Thanks,
Artem Novikov

[1] https://lore.kernel.org/linux-media/31a68e05-0200-4ef9-b31c-1f0e4ec1def0@kernel.org/

