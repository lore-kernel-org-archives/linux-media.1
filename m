Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975992;
	b=GBEha2QOn644I5W1gGHw1Xhjz17EezjIrla6pmNADeeyjvtrNUuBDhYgESgB22vYrPya
	 hhb4CcnAtstJz9YUGhF3HqCvP/AxlyrvohewkcE7LwxhjfXMqIPlChhTAc8zE8XQpGHFH
	 Ck1f6esqeySS/88KgYYOVPCYaOFzI/Jh3r4j2iezs+SzVd1afW1xpPFUbxazWkuTFv/Og
	 gsCcSd7gpAotooxjCcwYKgPW2CZhI6++Js5x4EB9kY2+0C/lojdHQ8Ik6HZS8W0jc34G3
	 lhVupMHcqc7h7SKnJ7k+P0cu8U0f9o8E9A6HxUz3Jlew6q2Zn5FNR4XZW5KVun6eBtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975992;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YCXCpD4yOPy4fxrmD95yIHDCRinDbN5hCyYOamtcZgY=;
	b=rroFktdP8eU+j7ErCjP85Pw4oODnCx7uaqnJop5MswlDyQ59K3NwuxbfEF7d0O5zA/4i
	 vO0WGw8F8IxbDokRRK2AcqtLLk3HW68AL7fY3ZQH4VaCYa53XF3kXkOKntmTWu2ogrhkd
	 N78+kXN1VeDfbtUQAIRedAzojhsYcZ52n/poGAn9RMOfLp+rMadt+GmZMlvlXPB9bZj2G
	 Bdk/B6SQkPGASimKFd5JhCc/RNA/se20PBCAGitnkDyjNC0RAArgkPBKsGzFtIK02TJK5
	 jY6k6BTIz/NhmLvXovDP7/7EnnmOhBlWyV4byrLdQWep9TirjXXLH8SCCQTcVWioeZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=L6Fwsx4T;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E08606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 07:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=L6Fwsx4T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796975989; x=1797235189;
	bh=YCXCpD4yOPy4fxrmD95yIHDCRinDbN5hCyYOamtcZgY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=L6Fwsx4TdsK31hBcPuqEj+xVG824dedASik5QgXQQXGN/RhXDTG6o/v90GZzMqYeh
	 Fyd4cL6Ex59Y0xumch8s3J9Qbfd3YThXfvQ8rlfxcM27R+EAChKjt7nQxXCtAQvpAs
	 b9JppbrRjtMAdxBhpgfJdx8H0WD07Gsq+SjdnGxDKZ5vNzKCOdg6a177XZTqqvjlRw
	 HhnKZAIxY8Zd26wxVdmxUqr3qruFIOQJoowWLmaGJQKM4bgFEIfsDjKmIAGlxLWea5
	 VI8SKvvJR0I7uT5o8CFiMf7DHI4Y6FG5V10XzpwuYjpreQ1818qPTerQmEQDHqKfmf
	 gxKiZnLK1t6Wg==
Date: Fri, 11 Dec 2026 07:59:43 +0000
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, =?utf-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>, Kieran Bingham <kieran.bingham@ideasonboard.com>, Naushir Patuck <naush@raspberrypi.com>, linux-media@vger.kernel.org
Subject: Re: [PATCH 3/5] media: v4l2-subdev: Extend V4L2_SUBDEV_FL_PM_RUNTIME flag to cover VCMs
Message-ID: <20261211075938.87757-1-lsa.uz@pm.me>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: d13a1c055921a5f2c3b245b8cacb3d10e4209bbd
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
Content-Transfer-Encoding: quoted-printable

Hi Hans,

With 5/5 on a Surface Pro 11 (Intel), ov13858 with a DW9800K: the VCM
and the sensor are now powered only while streaming. Details under 5/5.

Tested-by: Sergey Lebedev <lsa.uz@pm.me>

Sergey

