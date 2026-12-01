Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163011;
	b=PXqEqzLqC2arPuo/52VWXSbPBmmPOiBXFwLWrXgMMvW1u/WUP6bEm3nzU9VS/GHeS48G
	 FeV7keWx0MCYoeVnlk3B7PgNZeP6rT0aYST++JQM9YprDpTrDQdqzOaKOjBvC3QbqOwrC
	 MWPFfBljvY2yjjgcv65D5I078osEMf6pkFSw7nzGM6a5M9yRu7I/heMdFW9VSOm2Nprpk
	 nxjlDVh2yKCbDEs6zXuSzv9A1ekOrl6JtsViCD7VAuLhsq8bQdojJL46cYCpYIwyIWnVx
	 7uZVy8EybivxleaBeNYEesqJQ5dSMZY6ooy4YNlz5aAG/TgkT2WtLop0enCUgJQ4zDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163011;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kqizKnkzXASxpDywdp4v0HBpo1LEiS0QuzeIZ+DVXM4=;
	b=AjjmAHtN5LPGn206wymmARctu65l1skQrGNr+mrANH0oGPHkGxHoaDD5KBBHInHE1M8N
	 zDAlbvScooTn/eP3AxRdtwd0/mCYxlhB04YbLFO/hkbsu1hdAh2jjjaJiQ6Xx1lg3Sdm0
	 S3P5RIBahlsnUx0vnX3SSCPKPj+f9hFEzmibWx10kYJ6I2dYsO/YX+g8cFpt+qs2HLRC3
	 4FzcSeKeozPCsi/hi6gI9PqN05AxI5quiRamqW7UrSj2MwYDZoCvJGlqT6XtAPmYv1Xtp
	 5kDuQ/5rLwYoERnRaCTSOkox4QeoLfynyDIJ3x9/SWChu6R7JQTy5wqELB5YbOljPiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=seoypCyh;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F16606A323;
	Tue,  1 Dec 2026 22:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F16606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=seoypCyh
Received: from killaraus.ideasonboard.com (p773008-ipoe.ipoe.ocn.ne.jp [153.242.130.7])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 95BD79A4;
	Tue,  1 Dec 2026 23:07:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796162849;
	bh=G0eG31jkgH5/lkatZC93Z7WNceg0Yii1NS4BfvQDY1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=seoypCyhzIAFOPdtsmNYGSnNkq2prjpQkby6uS2Zkn5ygK9PaGtOS7xZH117g5j9V
	 YmTvwqGFVJvobdDi2kOMMWpGDRoj4rxWB+6gyoKWB70LL3iZywR6OxGqR/sGQzeYzF
	 /e7nlPvdGMDfZwPDW8o72dN1btPAsXKrACzGqMuE=
Date: Wed, 2 Dec 2026 07:10:02 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Anthony McGivern <anthony.mcgivern@arm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-media@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Nayden Kanchev <nayden.kanchev@arm.com>,
	Konstantin Babin <konstantin.babin@arm.com>,
	jacopo.mondi@ideasonboard.com, kieran.bingham@ideasonboard.com,
	dan.scally@ideasonboard.com,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 13/24] media: mali-c720: Add Mali-C720 ISP driver
Message-ID: <20261201221002.GA321099@killaraus.ideasonboard.com>
References: <20261124-b4-initial-upstream-candidate-v1-0-0cb9bde1bd30@arm.com>
 <20261124-b4-initial-upstream-candidate-v1-13-0cb9bde1bd30@arm.com>
 <179559694752.14607.4218343265884065337.b4-reply@b4>
 <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
 <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>

On Tue, Dec 01, 2026 at 07:40:41PM +0100, Linus Walleij wrote:
> On Thu, Nov 26, 2026 at 4:54 PM Anthony McGivern wrote:
> 
> > Although the documentation mainly discusses hotpluggable devices,
> > our device is not hotpluggable, so this is primarily to handle
> > the case of an explicit unbind, for example via sysfs. This was
> > added for completeness, but I would welcome guidance on whether
> > supporting this case is necessary or whether we should simplify.
> 
> I think you could simply set .suppress_bind_attrs on the device driver
> to make the AI review tools stop complaining about this.
> It's probably best since unbinding is not intended.

I don't think that's a good idea. The next logical step would be to drop
support for unbinding of all platform devices to work around stupid
fuzzers and review bots. Unbinding is a useful feature during
development (and even in production in virtualization use cases).

-- 
Regards,

Laurent Pinchart
