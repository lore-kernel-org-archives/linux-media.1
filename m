Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098164;
	b=ltdSXT5HDuZ0O3mlNeC3FMNyHdlWBdjRBZ5yRbD6H8vQsTnf+SsFg3LCzCM/C2TaoMQA
	 7dL6CgmAb8r/8nmWcCL+vPf64plV9a6Z1rXdH0MUvBiIK1am0orKnqaovV0l7cO6Ytp6K
	 ucUftaRO0hTQlzyC4qAKTH9iKaEBE387El7rGKWNCe7pbT5sfqonQ9Gv8m4iLrzbe0zko
	 xdTzF2Xgz53tV7T2itJ/wC9NfAA5vG3rLktdLgaOJDsrT9dSRP26xR8U2/z7EOvr0v1jH
	 DZgzOxN3jzYAS4gVxn5v9d2YqAUYPr6Xq5u0qLeLQvbImzrNPO6z63UFPgJMBIRejJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098164;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=TESS1OaiaBZnp6LMY3mBq7fItiWVE2Bis19Pqk1HU+s=;
	b=5diNihOBs8PbcFuDdxGswZDiIVNfqbGK/+RmSurCeFgS5LQ8r35ALjIG7k5GGpyLgUaS
	 ecr/XpF91eKxn2a5ccb53nMpcTgC60g2FKBRgYmN8NC+ffgXnJbixQrXgz1zFr7dzFwJv
	 tvgBYjxxEnsiEaUX95Rr/pbiJRaALCyxiJZkG0/xAo8qgM0sfDRN0BqGKNARjvPSbB1id
	 21MxZaUK1dQCGBE+ct2O106S8bio9Aoq89zuFFAoGLrbyRV5O8+zGEDnlhjTaGDb8PQuH
	 pNY2bbbJBf7Ke9hEZ+CrmnHWUyay04r4UxA0D3djO/s1pTpviaKTJVorgGuD+CGW88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=6Y2kQv5+;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=EpPxAe24;
	arc=none smtp.remote-ip=23.251.234.61
Received: from e234-61.smtp-out.ap-northeast-1.amazonses.com (e234-61.smtp-out.ap-northeast-1.amazonses.com [23.251.234.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB1C606A336;
	Tue,  1 Dec 2026 04:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB1C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=6Y2kQv5+;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=EpPxAe24
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796098162;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=TESS1OaiaBZnp6LMY3mBq7fItiWVE2Bis19Pqk1HU+s=;
	b=6Y2kQv5+IuNymBdlqAIaJ4PKL4R7vT5Xb+BFjqeU4zANZsXaiS5F1xsJFjBDY0Im
	LmiiG7fDqNq7U/tpG7UwwsaLs4tOj0rvMjWq1nHbTmIaATlXGeTxkGT0nnoukz9fcOz
	uWRTtn6hE80/b1T0SPQGkUBffA+3bjjOHr/5/EY8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796098162;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=TESS1OaiaBZnp6LMY3mBq7fItiWVE2Bis19Pqk1HU+s=;
	b=EpPxAe24iRWyqVmpowSTicbtqKT2qBQq2S2M72Amf1Ccwr/GFHlM91t/4+Yboero
	fPDysEH0TfVXIT5dkZFTpRp5audlXtBsBntkYDazCYKjBsUyhBKpKQRpHIGtk12MAW1
	LsuCDemh5Tf70a34DJZfHZhujOOPwt3wdlJTdQUk=
In-Reply-To: <179562159984.462348.2671149389120627765.b4-reply@b4>
References: <179562159984.462348.2671149389120627765.b4-reply@b4>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: allan@fatecpompeia.edu.br, xiaqinghuan@mail.ustc.edu.cn, 
	loic.poulain@oss.qualcomm.com, hverkuil@kernel.org, 
	todor.too@gmail.com, gjorgji.rosikopulos@oss.qualcomm.com, 
	vladimir.zapolskiy@linaro.org, mchehab@kernel.org, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: qcom: camss: stop started subdevices when
 stream-on fails
Message-ID: <010601a22fcafd70-cace0eed-bc28-4f36-970d-f9b5a7b1b84a-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 04:09:22 +0000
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
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.01-23.251.234.61

Hi Bryan, Allan and Qianhui,

Thanks for picking up the start-failure fix =
as 9f90b69f3f55. I checked
media-committers/next at 95c189b26efb. Its =
unwind already continues
past a stop error and returns the original start =
error.

For normal stream-off, Allan's v3 3/4 applies cleanly to that tree =
[1].
With it, my software test of video_stop_streaming() reached the later
subdevices, stopped the pipeline and returned the buffers across 80
combinations of missing stream operations and injected stop errors.

That covers the remaining case on this tree. If the shared helper is
revived, its disable path should preserve both behaviours.

[1] https://lore.kernel.org/r/20261111135338.27008-4-allan@fatecpompeia.edu=
.br

Thanks,
Jizhou
