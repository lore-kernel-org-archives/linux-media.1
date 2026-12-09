Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.19.78.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809418;
	b=vy4gRDJnKu2+V3jZhIalRLvzpLj1WxfP+KLTI/ZTQtSOMurcLBVsLGQTIqmKm9p92Quh
	 zychAUTigx0KcOWaEE1wJ6Y+L3lAXeBCO3pcU98WNy5J5Td58GQY4HYHybqLBfjMcN/+A
	 srZMca/bzzkPZBim06v+cpKxCjCQH9T2gZpsr6wM4OQzR7UIRuRdlx51rR7MFA0exHyEe
	 FDg8dzj4de6g0M02+GFbcBeBr2kZItIYmN121dghjOszTZEXiYLpWF34tIpBOOW8Y7Yx9
	 NwoGEVE4mR7K3T8D1u96zOjm5R02ggX6WflfuoilmDQ519E7urBSG8Hux3vnXpna1XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809418;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam;
	bh=Hc/7oOJMH8erhctQ9YBNqUxm8Mqz21nk5UHTixhZ+e0=;
	b=oDVW2XngrHrDFVPiC2m0hK6qI9CuTY3Voh4nJnCtX+YZ1GMoCCbOxNZ+RGJMSmd3QIeK
	 4oEtYDrxitkxamlGA7AUuMy4sh38rnkQAZft+QQ5mkQ27+eTitiqU1uXv6Hjp692lcql5
	 d0bzapeChOeyKPR+3NCiwk+2NTuSQISGEVif2qYd2TLq2uXV/DE5hPJx6uutMR9efKuWA
	 jReQsznspgwKPpOK+l3lqmzrqdMTkNkouPf5bYbCiPDx0yuTLkpS81E7I1vvnwMdKmVU2
	 9H/sDQjywnZo8UpuSOJ+Df341OPgmfXHjof6wRMr/QLq4gKWxGK0/3K9lr8uKAGOZCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rambler.ru;
	spf=pass smtp.mailfrom=rambler.ru;
	dkim=pass header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=lapLT1H6;
	arc=none smtp.remote-ip=81.19.78.4
Received: from carlos101.mail.rambler.ru (carlos101.mail.rambler.ru [81.19.78.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4210F606A31D;
	Wed,  9 Dec 2026 09:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4210F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rambler.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rambler.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=lapLT1H6
Received: from localhost (localhost [127.0.0.1])
	(Authenticated sender: minimumlaw@rambler.ru)
	by carlos101.mail.rambler.ru (Postfix) with ESMTPA id 0C424120794F;
	Wed,  9 Dec 2026 12:43:29 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
	t=1796809409; bh=Hc/7oOJMH8erhctQ9YBNqUxm8Mqz21nk5UHTixhZ+e0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lapLT1H6GqX4dVAU8Q4UHfzrFlfTRF6iQlWSX70enc9UiBpxk/JiC9T2kvTQSmG8N
	 tiasN9eVJN3rLgg26lW+2Uid5ZjcY8pUvYaYIUhiLiiKHIOypQjbzRF0/5qg5fvg7q
	 3yPc6JHte2rZHFNPxoWLuzcZ+DHIQYqLU+lJxMJU=
Message-ID: <72ed4979-2f8a-41f6-846d-496a6f577ed2@rambler.ru>
Date: Wed, 9 Dec 2026 12:43:27 +0300
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] media: rockchip: rkcif: remove unused subdev state
 lock in rkcif_mipi_stop_streaming()
To: Michael Riesch <michael.riesch@collabora.com>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
 <20261209075211.77450-2-minimumlaw@rambler.ru>
 <840b5ec3-e4f3-48fe-9bd6-12e9d3a00bc7@collabora.com>
Content-Language: en-US
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
In-Reply-To: <840b5ec3-e4f3-48fe-9bd6-12e9d3a00bc7@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam: yes

Hi Michael,

Thank you for pointing me to Daniel's series and for looking into the
YUV422 issue as well!

I hit both issues while testing MIPI CSI-2 capture on an RK3568 board
running stable 7.3.8 (where Daniel's spinlock fix has not landed yet).
Guarding the shared interrupt registers with a per-interface spinlock in
Daniel's patch [0] is indeed the proper solution, and it resolves the
deadlock on my hardware as well (so please drop my patch 1/2).

Regarding patch 2/2, I will gladly test your YUV422 fix on my RK3568
board and report back as soon as you post it.

Best regards,
Alex

[0] 
https://lore.kernel.org/linux-media/744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org/


