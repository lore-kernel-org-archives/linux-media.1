Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911884;
	b=29wVP8f2yMnZm+6/qqzn48vMYSgjDVnXK1czmzj5YK9muJ3TUgOOfZ+zh1HouZRXRfA6
	 4DyAVC3DKz6LWrxvWP8MMpvgpWchi1x048waDTrswgKtS/nyiGQZV+Y9STbGRtlCsdYyR
	 I3SvY2P3dRydAkg94bYwRkYh7Xn8wAXpxarMcPKo6Om3y56fYacx7nmF906Ct8fSpU0H7
	 SknLlag7prZBYBUjCaqcXyfBihASFPCLSSWA2/XQ4wT5l0KNWvoDz5KMvOrnvzKZRRBrR
	 HBuuYvSochlBQdfy9peLUxpPaL7lyVHJSfio+QMLzg3zl9ixtTqc2IESt2ZUikkYxsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911884;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=PYq3bJzsD3Nc5BRAjnJRfljXLCxvSUkj4mpjqWE3joE=;
	b=RHoQ1PmNYlIu6HpEtqWXrPepymwZL+ZhJnZbSF23uyCX6eYNY/iM133JEuZkBCQgTe77
	 OPukZVh/IG9uTAqci0CT1547VgmsrTf5Gye1PBWpOnneZBa/mNOLZzdynAns9EV3LDA/F
	 aYHPAzD7mjGBOru92MZQUiGopH9/KVdwHMtqb7yBl8NXZF5s2bJTrAbgcpoX3Z7BhSsx/
	 eo083ngM+I5WlkZHn5hQQqWWH+IwTNwaXl1p/yT62uNDV+gL4Mdex5GVprHcNiRRYah7Y
	 bmZJEvPJAf9y81DNHtmx+U25VjglxH04x7JSALiD3FDHIxGDbUWIPEr+bKEU9KgHE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="hBOI/Oxm";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BE5606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=hBOI/Oxm
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C2924270;
	Thu, 10 Dec 2026 15:08:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796911716;
	bh=JtyCcXA8rvjnbMrhZ3/6C+loZxzm49robwyMSxT+Gzs=;
	h=Date:From:To:Cc:Subject:From;
	b=hBOI/Oxmu1UxH/5DLdaWI8MyotU/9wZPq0rkYfM4Y3tMAUQpy6QJPk9/gmEd0xigv
	 Fb3sLocF7pbI61/VsDKv4QZG4D+3gKZFlOLHw7HzwCT0jxu+oSBfs5tuNHEdOpQPBm
	 b3WX5SxSmjf7XAuaKK3mCncrPYOa+l9JDkJVhVUo=
Date: Thu, 10 Dec 2026 23:11:16 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Hans Verkuil <hans@jjverkuil.nl>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [GIT PULL FOR v7.5] Renesas media driver fix
Message-ID: <20261210141116.GA1693850@killaraus.ideasonboard.com>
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

Hi Mauro, Hans,

The following changes since commit 8fd1cd28e9f96e85d2381a046ba2519dbd46c606:

  media: mali-c55: Keep IRQ requested during suspend (2026-12-07 08:35:55 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/linux-media/users/pinchartl.git tags/next-media-renesas-20261210

for you to fetch changes up to 14ad36b41bc6475b7a855c533c16c330d2f688f5:

  media: rcar-fcp: Request the shared reset control (2026-12-10 21:48:58 +0900)

----------------------------------------------------------------
Fixes for Renesas media drivers:

- Use shared resets in FCP driver, required on RZ plaftorms

----------------------------------------------------------------
Lad Prabhakar (1):
      media: rcar-fcp: Request the shared reset control

 drivers/media/platform/renesas/rcar-fcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

-- 
Regards,

Laurent Pinchart
