Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.157.154.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643429;
	b=AVq9pyCSfabvxwHgahYb7ACf36S7IWgHOJi35vbs1ttxvkJ+0epwNXR63khlLFyA/NZi
	 8IEimZtGJKLroWHmQ4xgDAWgFQ7ht7YDdOcSLhm3ilg9XgNont3PWJIPzxhx31fd2y+3n
	 +0HOFPVXbqj3av5LEgg/R12pktCo6SNp2R+8WqLAHJXQAdHN+vQLA9l5w7TzFJNngk3HC
	 y+vJ6/YPa1MJBDeH6iXqKtqe4sNlO0QrTC4ubIMIcgR2SIaXQNNsYoYWgAGlPVFvLyp75
	 LCrRaVRoUOh5Ai2RmeSpVlaRLsLxF0qE5f4XOwehV9SvB9/9B/bWdS7V1h5F2WX7YgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643429;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Sh84shC06dvaEuVPsvOov4qLCXkH/y1F+yz7iwHPr10=;
	b=suQKupPkmGrkDaGaavLzZTYRiuvHiTxnaYc54cRMBgGKnsTE3vZJ1jP2UM5CrTot+jmN
	 leOsM/Uir3o81mPdrdx0adxaJfxlJ6pZ96VYJlPviCPormo0f58S1D9N4KGiWVP4fT5Fw
	 gTxRibGqpoqjOB8X1tIyCAdk2B8TKD76+gfxvmX+r2CVeQmxShhA+RKSz9uZkP8mvqrMk
	 TWnSkS6bnEFRxUUTlUgziLezlxg5OqJdjiVuw4evGvoC/IrJJXZ6dL6bdjApvC2KMA27w
	 DbX1PA4ncct7NOG+qDbyGwrGpNZsN/uPuE1J8p5YowwKydO+UoqrIqteFdQGSHrmcAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cdrolet.dev;
	spf=pass smtp.mailfrom=cdrolet.dev;
	dkim=pass header.d=cdrolet.dev header.i=@cdrolet.dev header.a=rsa-sha256 header.s=default header.b=OK+q3oH6;
	arc=none smtp.remote-ip=216.157.154.161
Received: from opentek01.opentek.ca (opentek01.opentek.ca [216.157.154.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41720606A32D
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 01:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41720606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cdrolet.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cdrolet.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cdrolet.dev header.i=@cdrolet.dev header.a=rsa-sha256 header.s=default header.b=OK+q3oH6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cdrolet.dev;
	s=default; t=1797643428;
	bh=Sh84shC06dvaEuVPsvOov4qLCXkH/y1F+yz7iwHPr10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OK+q3oH62iMtRrfbMFU1crAj5CNQcl/VOaKt9koG5AxwxZ23Vy/NdUWB4cdMy3c6r
	 htqa+Guyco+tsTU4bNsXLvNu5TBbVZq2Qq1zUx0cj2c3yi6f7r/l31+/3uns2R+iMX
	 QTsnB7fojAtOsHbs+t++mrYCvZ2Wrynzvr2pGbkz6WEU3Qdo+awlLkVT0S+Cea2xn4
	 2MLAYRbZscYVh1g1t8dtIlKEKIkT8OxZJgAtOorThe+gS62B7oPFUJgEZmIWfKUz6r
	 2R0HbYb4OiqLbVG4dtamSGTjBEYTXm8m4d8Gi5badWZJj+C06P5/8df26Ab+5uaABm
	 4vgyULWevF7+g==
Received: from localhost (unknown [142.170.219.32])
	by opentek01.opentek.ca (Typewire) with ESMTPSA id 0347A16A1167;
	Sat, 19 Dec 2026 01:23:47 +0000 (UTC)
From: Charles Drolet <linux@cdrolet.dev>
To: johannes.goede@oss.qualcomm.com
Cc: linux-media@vger.kernel.org,
	sakari.ailus@linux.intel.com,
	Charles Drolet <linux@cdrolet.dev>
Subject: Re: [PATCH 4/5] media: dw9714: Modernize pm-ops handling
Date: Fri, 18 Dec 2026 20:23:39 -0500
Message-ID: <20261219012339.9246-1-linux@cdrolet.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216213611.417299-5-johannes.goede@oss.qualcomm.com>
References: <20261216213611.417299-5-johannes.goede@oss.qualcomm.com>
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
X-Scanned-By: Typewire on 127.0.1.1

Tested-by: Charles Drolet <linux@cdrolet.dev>
