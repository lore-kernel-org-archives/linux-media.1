Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733840;
	b=iH33NLq4QU4oLNVviGU019gfrlPW222zq/JOyjJa/ZkGDCsQYspjcL8PGbuEZ/HjOV+l
	 BqPqH6ngldhZ0dJwMkq5dtX6+hT1fsR7GcaltCIgCq3cdjw4XN657T/uExeClgKGqEhvG
	 zFmjXj/Hd17ADW6ijysBy1ZC3++hlkN6v5N9f4616v+te292D+ERoQYEXtKXK9J4CH9Do
	 gXC1CUCj3mpSzGRk5INLcv9Y8V/wii/VP0UlCpjjZFZ9ReStJg7I0X1vF1xLtkEXfxQgs
	 AehG7ZAKewgdvu+EtP9/xImwNDrxOFLxUdaL9Pr383i9LIi9nJfF8c5gzZjL6VI0CSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733840;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7UJhSKb0FwJfivTSR3T+FHxDiCxbp/5PMIhk/fFdUMU=;
	b=ESjG70Or3M+RGb9mjkarFE7Y79h8E4vV7Rce/2jeahBQhWD6Gy7CnRzKJWN7xEg0WjD9
	 mQcNVpBndreM8adCQwjhVaUKz6U07huoxTr63ZbAV5iTSrQ8zRTDZvKLOkouTz0V17/hN
	 Z9arjTeY750uy1UG40OuWasV0gYzX7flg68TsJOdesVEOUIOvawxTJTcyv5XCbHeLWdUw
	 RWJHwNvngTAO9nzmiCyiuc173M3hgfPzJpeBkCsh14mUSgFP3CDiiZHZFPnkWPUGcjWzf
	 r30wP70Bh3VSZB7evlwyHG05St/aL38KoPlxemNx466srJtpqUg0SxgdQpRhNBW+pfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qfcd/kJk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6108A606A339
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 12:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qfcd/kJk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796733840;
	b=IsGpm/xPqy9I3aagJV29kVvEs9cgAMR813FPmdLjk3xWknS5ys8jIkR4aPesUQKCieWy
	 bo3LSaKVf1CqpArWUwywvonhb6mwACvLdxS8/oHcZpW8r9DpNKvVkLbSQVnbgztShPyPy
	 ztTf0w5BPh0YoDpdgJ7wPXHjYArRb4oyhnZ7AQgu767Oul6+lCuHYGfBebUTp6XgN7n5Y
	 9VU0xfCgQqbTB9pdXto41lWPh5Rbgn/eiVQXLg681DR7enPJ4LuowvzqXf5X47G3IS3kL
	 07XQbzEynpvF1xW+NeVTfGRxLSIy+c/Agt3oumSe8H1GiDrqfchauOwCvPdHPVjp9vA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796733840;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7UJhSKb0FwJfivTSR3T+FHxDiCxbp/5PMIhk/fFdUMU=;
	b=vU6DNxD3HRqRzo8HaNwMiYULhgRJysPjCltg74bliqxErXW770LbsHqT9OyMIheNIJ6l
	 MQPXIkVAba1t0/WoIcdLHL95l7RBIP1omq0uA79Xa1n5nfS+h1Nkx04mYL8+LCgY40BqN
	 9IIEZ8/H1b18aeI43RJn9X1/DR9kV0IMcZ3FRtTndTp78gxsMFYLyJoBEjFao2AeiKFYh
	 Sy8dpKmL5haUL3ojZsYA48eYn6PrDWWbqNlayhpxViVxsOaj609Y70fB/JctEWLKOn2DG
	 yKIGnoGcSrRYi8BzrbKQl9HMBhLVd3Ruia0kgpyfDo8ctjGsjJuLhpp9J1ZMzRqN9yQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E8251F0092B;
	Tue,  8 Dec 2026 12:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733840;
	bh=7UJhSKb0FwJfivTSR3T+FHxDiCxbp/5PMIhk/fFdUMU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Qfcd/kJk21ndnNJtLk6W9oQmh5a+5Abhz6nYMmY7js45obWZzX+ZoDfRSOW73Dmtz
	 EqpXgGT9Hxe6FGmcbYgeCFToaojhOgvjcnfFF1GG+sRDQBYs3kUE2BQBecQEBPask3
	 XXuEbChH8JljeNWMkVvvkUkGCRB+Zt6A7iezaNM+RQLeWyKcHu6KxKSDIeM9Ka9740
	 aaWJGBVLGOI4k8Ybq7MM/Gb2P4Vd22AX1NXEPnfwcw7JPgBg1xQLRGUT84LWqMm05f
	 L4+caHnn2Dt1rKxskXdRtsrxsFFq7EVvcEgsfJNWCC9OQcL4/c781rcU4rjGcj3RRc
	 sx30MHMZGF4Mw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F32BB51344;
	Tue,  8 Dec 2026 12:43:58 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH 0/3] media: chips-media: wave5: Check three values from the
 firmware
Date: Tue, 08 Dec 2026 20:43:57 +0800
Message-Id: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAI37F2sC/12MywrCMBBFf6XM2oG2JEX9FXGRpDc2IlEybSqU/
 ruJ7lye+zgbCVKA0LnZKCEHCc9YoDs05CYTb+AwFqa+7Yeub4+8mgzNfuVsHguERwxa6ROUd4r
 K65Xgw/trvFx/LIu9w81VUxfWCNgmE91Uo39hrWnfPzC/FdKaAAAA
X-Change-ID: 20261208-wave5-fw-values-de65459e4fc4
To: Nas Chung <nas.chung@chipsnmedia.com>, 
 Jackson Lee <jackson.lee@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796733837; l=1296;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=4hI+s6YswSDIBTQNP4OBHFJ8k6zuHXPP5W/dFBDiQ/0=;
 b=o7W2cwGz4Jq0Nl5xsVaEcTV8IIIFa0RiSkvr2HDyAJB5YGfbO9Avq0axMH+NbiIAFh6c7pIEs
 nwt07roHUjBBoGI0IibJe0gj/C34p42YIZkVAiHfiUFSEHGD9qla18C
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

The wave5 encoder uses the frame buffer count and the source index from
the firmware without a range check. The decoder checks its frame buffer
count only after wave5_prepare_fb() has filled the arrays. The patches
are independent.

Patches 1 and 2 fix bugs found with a CodeQL-based static analysis tool
that we are developing. I noticed the decoder bug during an LLM-assisted
review of them. Sashiko had reported it in June. Each case was
reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harnesses and these patches.

---
Maoyi Xie (3):
      media: chips-media: wave5: Check the encoder frame buffer count
      media: chips-media: wave5: Check the encoder source index
      media: chips-media: wave5: Check the decoder frame buffer count

 drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 3 +++
 drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c | 6 ++++++
 drivers/media/platform/chips-media/wave5/wave5-vpuapi.c  | 5 ++++-
 3 files changed, 13 insertions(+), 1 deletion(-)
---
base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
change-id: 20261208-wave5-fw-values-de65459e4fc4

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


