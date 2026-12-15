Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370031;
	b=l8uLTELbu+TQDf9W/QKl0HDANrbXWfcF7bYjGXGUiZh+9VBT+xtVs3JL6ySjBJb6vQB+
	 Fjm0OgGUxwaKMXzulTvtAujs4FZ76f0mD6jjQehjwqyGzSfRBNprzvH+63Y9xpwPkUkw8
	 YFrAQxKeYkFbEf3w96rjSkEiU58SbWUHvx8/0ewJE2Axy6fTPqH1XeSEWW8U3mf69is2i
	 FrYSGPX8ZYFXCq8YoL6gLvyekSlqjeX51TBoqO9ngLSUO43IDMgry50O6FmRO55cbNi1v
	 lopE/ZekFtojZRFfgCKtqLfkUe3VO3LyD0gq5hBga5KJ2E+4A7kcw3OS3yAv7TckMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370031;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RV3cCcfxMjNH1M+yOb4Cp10o3mFuP21dvsSTHvi+geo=;
	b=rdCGV/F4InjKFV85gekV0YpmJlYoNRSnOYlPV1yDbnt60d+n6laT6s/R2VpOCMuB/5Pr
	 uwc+hoMzPU05OQU5/DYQxP74bmsIY4il4hNu85HQFFJNEZ/C/ZtOp0U1SyxpVS69VQJv4
	 jXAjm91tcXrXa2eTieOdicDPJg9D8DJg1lxNwoWr5kHeZOLy2IEC+ulfLPpncKz00mh7B
	 MCnEVb21Wn+nVEk8awpyUfkA82FGIm7OOtBhBUnLGG5gWaQCyowxvpkVsgTQp452JT0VQ
	 QiE8LoT8lWCk3ulPthhqJz3NLMyKrLj6fkvu7LvVq/dmvImM06YHCIGAhMpVa1F2aFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b="4eA/cXi4";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="b+L/MsJc";
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2C3606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 21:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=4eA/cXi4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b+L/MsJc
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 026FD1D00095
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 16:27:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 16:27:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797370029; x=1797456429; bh=RV
	3cCcfxMjNH1M+yOb4Cp10o3mFuP21dvsSTHvi+geo=; b=4eA/cXi42maV6TuGFW
	skm1z2zBfVHy4YVN+TtqzUV0BcM0dlC5mcW1rKGH97wlyZwDKe/KPWw2c3peJozR
	IThYLdPV5bADDhVYRDghlfBevNAsG7gDe/LWsqceRbBoGPPn7sC2CUXfOV01rZyn
	NvA1lInmvQw9p/jODhkyMANIdaZ2yVH+ePoprMJbsqz27Z0yuZyGDe+1+rcEsKPQ
	YrwnZw7LchObKuGVIz3KFmVxrCFG2dNvkkoLkONCOahGIh2XB2pk9ZgLy4pwjuER
	CpKFQq47XDPRcl9vn6/bdmnDLHt+yYvTD+yZfAqgoM9IcNEmc0BGGnV3NYcrTCAm
	uzrQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797370029; x=1797456429; bh=RV3cCcfxMjNH1M+yOb4Cp10o3mFu
	P21dvsSTHvi+geo=; b=b+L/MsJcHJXtdVOO1s9bAjiNLhFIZmlPf3FHFKO6Unjf
	eJNIuWTSdpq0y2Z+z70WvvsM+YuWEir5z3G8lsVbPa4+W1dg4eX9v0hGb7cEU9nO
	HE3+zpLT5dmZ3c9m3xinIlULBxcCVDo9OCvm8eswBbm+61bWczbbaMDQNCTKEEhF
	78gksMPvnCasFJ/HgyfzcTDDgi7iZRnItpeSMG8I/jyNNPEmRoEJTpzi+oCWlPnq
	F3OZ83xoSFokt34i9XuIuUnsJ7wHN3MhWwdvs/cIvDs6UK7hpGL07UBy83jFw5hX
	2BAVIGXXhTOpCl5AB8gQ2vyWZUgqJGD3dF+bjRulXQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797370029; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:JP1273x7fRgOKUc6ipDW4ZkSO7de9T4dwclmBh9y9pcYh0m
	eUSep4WelH8fGMIqo0NTzvuIZsfwhjGHr1iEinMfF1ymwWBrAJtYb8AUK2hO6R/r
	Vu4tnNOFLQ4OJhEaKYJUxQqSXj+NqjyX2flZ20kn9cJ/wUgMTQTi3sGCzcIlYfb7
	GaGEqJa+XxO5d33XSmFSJOlgQrOi5XMAlCO/P/TcGzh/J+1BuojDBtZMMSuxiI1o
	ZRNVIVNotSIXnoWnu5smQnbYGpHb6TxfCvbtNQs6XE2p9LCMUpN4C0Nf77EYbuAN
	DeulGKG8+aLGqm0d8DC84z+F4qbuGv4Xd4Ptd7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:++STaF4ngLNDUX5AbQfZUrZLkm4SX5FKxxSA4w7v+Q4=:NuZjO69XwgwHlrrcAzBf20hyemb0gBlVlporcVFd+8g=;
X-ME-Sender: <xms:q7Aha9cM10lee3CATcDYbIa-IhQ8P6nqt9VMvSDA2Hpa6cA2RbuwYg>
    <xme:q7Aha5Cvbcce7Z69me6z5QnzceMjwzH2SjhlTm_nhvm5xBOTA2FArYTvu4FXgIc6P
    70uxDBhG0IZQ67qChpNryn7Djm5jLklYuOVSbubquVhYMW7hLQu0kx_>
X-ME-Received: <xmr:q7Ahaw9WcNuUg-jzpDz0jpec4eJYscC7AfOE7C4VjmwfSx6tjHJpDg1WODUEhaC1xXHtI-Xo0GQU5tY9NTsELZOyWzWT3Go>
X-ME-Proxy-Cause: dmFkZTFF3TXbqtdfNH7hUVFjkwRPzm6CLihhKDBGjyCbybw7ffcgGYozl7ZU3SRGwXfPiP
    Gw6Jcei0Sl9qPgIKlyWozlqGhy+qpqfaNRSpbeIvIyY3Ky+PervcilB6vF3m1T8Rns5QIB
    MQV+Ks/al67IxnW9GjXnR/D83sTjlMtN03Q9r+o6pZKiL9BlthhXmWTrZRioWn8mB2y6Z3
    QTnsNIjUNh9TGs/+ZvjYnWxm6hK8N3ANhysGpvdYkTE9rGv14HGJ7aLp914D7TrqVgWEBv
    2yjhSSGNH/2ep3dbv7PR+1H3wSrLAZUedbv8YkCAQ7VrNVPQSeSroZxGEEVITt5t8L/kKe
    c2ocuet68wwEzEeVn+ANPDdcvqLJorKT8WN+EF62/+jgJJqmI1FQercvIGHIyTAf9SScKc
    N4zlSQMxjLVIS7fCLHW4OweSBCluecX+GGsld3GMlY+kRHaLBJiMrlsMkTZ6RPtFIgKksJ
    QI3I8TdfeKE2M+B7UZqSp0UlsfeYJH/otwe/9CHx9nG5PwuPJOmuhXzHEshD3sVXKH+I9A
    YnVUF1FZJ+ejeJ8PR5W0Yyg9bCHXcY3J8eBj7DFwIveD4CRp6Zxx6PErfKhnAcwA6lUTJ6
    AlKQyLptg5iGbbNXQVyvk2T80XJu2LsDLjxTi4TPFisjyheC4LB5lm+OJ4dw
X-ME-Proxy: <xmx:rLAha0JskAIxlPeogDiB0y1H-QqZpgW5MZMM69kzuP0Ysgv5OjiQrA>
    <xmx:rLAha5h3hGlT8-0mu0dSOrf5XyFH-wnEd0ZDaoBIK8cYApl9Teh4kQ>
    <xmx:rLAha05iJhxAb46Be3GtXXukcWEPJ5-2UkX4kpac2UOfSmPy6v7y-w>
    <xmx:rLAhaxaCpF8OJIYx4NKg2B4tseyLVRJR_vkE-zAJxE5HnaeB2cB1TQ>
    <xmx:rbAha-8pQ5dgH0sY4_P5TvnyETSndgJbUjV3isT6yZgHDkHfVljSTUIg>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 16:27:07 -0500 (EST)
From: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Subject: [raw2rgbpnm PATCH 0/4] Fix stride handling
Date: Tue, 15 Dec 2026 22:26:23 +0100
Message-ID: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

If both the size (width and height) and stride is provided for an input
u the calculations for how much of an image is data and how much
is padding do not behave correctly as padding is still added based on
the total frame size.

This makes it impossible to correct for padding at the end of the frame,
for example frames coming from hardware where the buffer is larger
then needed. This can happen for buffers being shared between devices,
or if a device have constrains and needs a larger buffer then the
minimum to contain the frame.

In order to convert such frames both the image size (width and height)
and image stride are needed. That way the padding at the end of each
line, and possibly at the end of the frame can accurately be considered.

Update all pixel readers to allow for a strictly set line stride (data +
padding) together with a specified size. If the input frame is larger
then stride * height it is assumed there are padding at the end of the
frame.

In addition this restores the condition that the data coming out of the
pixel readers are just the image data, all padding bytes are stripped.
This allows us to drop the explicit stride argument to raw_to_rgb()
which was added together with the --stride cli option.

Niklas Söderlund (4):
  Align variable name for frame stride
  Move padding calculation out of read_pixel_data()
  Improve stride calculations and image data extraction
  Add help printout for --stride option

 raw2rgbpnm.c | 163 +++++++++++++++++++++++++++++++--------------------
 1 file changed, 99 insertions(+), 64 deletions(-)

-- 
2.56.1

