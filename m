Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796462671;
	b=TxJOk3vTKMdHtBOufCettGUrlX03w9y68bhF06vVKAWFm4suRS3PHgpYqg9G1WbHH+Hq
	 uVRZTMibA4sJHUkLyO+I535gK8h0wWC2CGHMOUS8yICquuPK40+Qi2cVNJZ6Ru7O1uDHJ
	 6KR3xSbUPiHKYETlU/ixm/fz51r/AbD7CWa0z0RSP2Zq4VIpIftjqxLCTeeeXEhRLoa6o
	 8/OSVrNt5BvgQV7mrDwyQLNlkKYHe1EbVbyV7v54TgeMpsPHvIv+fBSGh4cLSp22TbExb
	 t/Zl/tD0gFcFarLPoljO0BHfHqg2ev+Uk0Wo7bKv2PXYeZA+Ai/cmXlTbB0mTNnhslA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462671;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=f8WcOXocy0yhQsaYk6XWbBSddcyfthx8KKyzizSE0h4=;
	b=Lxu2c1ouxj7VshzPon0zTcq6DgF4EuL1dQb0ybXxBaSdh+gFTdCHFNnP5S3pgjOna5Kl
	 Cd7ZNvKVN11xkpWzXo2KSvPsZWhy3cEmPYidGIwQZd9O3A/qLfUIuj8YeWLypMKONuJYI
	 1YLF/ChkCkJ5R2KAGSyL1XmF+t2aXHjnggTWmD3wydUw5jMsEpTAMhWeTI0OqiKbPLJBs
	 xAXoHpK4R4xeNqsULOaLkt46YzgcUTHzy8sxpCzJ0wo4d/LYrSquwCYLCI45W9ineb6Gj
	 MeyUTPlQk4x617+xt/xw5kku5S4uoTfjb0fB8qwMO+ehPwVYUkwWPhPGvBR/9QWrExw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAhYZNy0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BA5606A322;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAhYZNy0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796462671;
	b=SlSBSbzeyCfEChqTH1Rt99OZw6pK1CGWsKxhjzGvmEtqZfZHqtmQxAV20d5bvfF5GQXI
	 EqS3tAKRDW0lrgtLPllm/qMdAknAs4fH/3KNaNS4aWR4UauoxR8iFM8vyHGKy9SygG4NP
	 XguoS7beMqZiDSa2SjvjybWhIvPwIUrACqyal7ncYmO5yTgpUTC3zGV3T4u08PHWB0MO0
	 Lv3DsFisBGM3N/tpF+mLVyIE3PUH7hnmXj0K7S4UZqtTkZFT2cKRD1/LYeCsktIQ6A2va
	 5U3XGjy+PFC12+hXtOTwS0qwHw1nWeW83HoFAbzsUS4YdOEUigeZwsqtkKpBzoKG+PQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462671;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=f8WcOXocy0yhQsaYk6XWbBSddcyfthx8KKyzizSE0h4=;
	b=CZL44NXUwZuG/6wr3eNubE437t4acqzdY8yIxIJOUOsZb+ZxAGwaMKXIk/UC9VkhYOct
	 h2/0tOPMnDGfaQFAqUBfKBCb37Iqc9oZAbyXJgLuxQgkVvLECy85Svpg8nyGdOa+ecAli
	 BSxMMWWBKLfZv+VYbMPBMA0GRjPGYHbvKGO7cjyd8yMSQvF8MviFsUvz31SoFdRlSoMz5
	 PA9BT4EYoAddH0y+M0iT4DjDDipfOJLW0o6oKTDyFFrf8fhI4k1oed67JERkAuJXhEhcx
	 PuCJw7Z2qiTQjBPFkxLUkdKP80rJlp8BlXev2omTw9buSCJMxuPcKO7ewrrJmORhTtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05EC61F0092B;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796462671;
	bh=f8WcOXocy0yhQsaYk6XWbBSddcyfthx8KKyzizSE0h4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YAhYZNy0vYpmhip+yqbSq0hY7uIQy1vczZh0PX6Tg9Ss2pocgG/Y/o5c72UwJzutZ
	 5MA6/+CCs34TizQ1y+/golCeyt+kZePKQP0DgUN+miFpprcWQMIGa3tpGZAYiaR4Kh
	 zibOsmXkM8wQ32Jas18xmMKs2HH2jePjWSBe3JXtVY5aE8/IOatFjhb90QH8hMlhW3
	 abPBxROHl8hjySOq810hr9vQicB7di0SePYYTualPBFIR8LBLb/mQ7o0UJc2YciPih
	 ZCkFgwmBfUTDunt4ku4txVNZiAqmNI5PipgMsiFyH1zLRrYpXS8l86gST5ZNVukM6o
	 7YFwoQgkq2TJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D40950252;
	Sat,  5 Dec 2026 09:24:30 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] media: v4l2-jpeg: fix the segment length handling
 of the DHT, DQT and APP14 parsers
Date: Sat, 05 Dec 2026 09:24:29 +0000
Message-Id: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNyw6CMBBFf4XM2jFt4wNc+R+GRR8DDAFKWqwaw
 r8L+AEuT3LuuTNECkwRbtkMgRJH9sMK6pCBbfRQE7JbGZRQF6mExHTqFLYj1eiaCQO9eHB4NdL
 kQrhCW4J1Ogaq+L1nH+WP49O0ZKettRkNx8mHz/6b5Ob9uUgSJZKrclNIfbaiute95u5ofQ/ls
 ixfKROQzMoAAAA=
X-Change-ID: 20261201-v4l2-jpeg-dht-rewind-7b1b800d9ace
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Mirela Rabulea <mirela.rabulea@nxp.com>, Ming Qian <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796462670; l=2145;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=ZJFgVb7hEcLXfOWxmYF1nFsGcu7S35iLMTqOPWljvOU=;
 b=TsfTNTUHuN8qrX03oK0QBw/5IAuaa8Zkp6OkzCmU6gD54CU0FaahMyErx5uW+94oSnzd4Lihx
 Qw2gTrGmzbLCDXb8xZPShFimV6vb5j1R1T8h+fhWee2N9M86A3dz0So
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

The DHT parser steps back two bytes at the end of every segment, and
neither the DHT nor the DQT parser skips bytes left after the last
table. Philipp Zabel pointed out the right DHT fix and the DQT problem
in his review of v1. The APP14 parser steps back on a segment that is
too short.

1/4: DHT: skip the rest of the segment, reject a table longer than it.
2/4: DQT: require 129 bytes for a table with 16-bit elements.
3/4: DQT: skip the rest of the segment.
4/4: APP14: reject a length below 2, or below 14 in an Adobe segment.

Tested on an Orange Pi Zero2 with the cedrus driver and a JPEG decoder
for it that is not in mainline and uses v4l2_jpeg_parse_header().
Patches 1-3: 14 of 14 cases pass, among them a DHT ending in FF C4 and
DHT and DQT segments with trailing bytes (decoded output identical to
the plain file), and a DHT table longer than its segment (rejected).
This decoder refuses every 16-bit DQT, so 2/4 was checked with the
parser built in userspace: a 16-bit table in a 67-byte segment returns
-EINVAL.
4/4: APP14 segments of length 0 and 1 and Adobe segments of length 8 and
13 are rejected; a full Adobe APP14 file decodes identical to the plain file.

Claude (Anthropic) wrote the patches and the commit messages; I reviewed them and tested as above.

---
Changes in v2:
- 1/4: skip len bytes instead of returning 0 (Philipp); reject a table longer than the segment.
- 2/4, 3/4, 4/4: new.
- Link to v1: https://patch.msgid.link/20261201-v4l2-jpeg-dht-rewind-v1-1-edf8b91a5c0f@gmail.com

---
Arun Iyengar (4):
      media: v4l2-jpeg: do not rewind the stream after Huffman tables
      media: v4l2-jpeg: check the segment length for 16-bit quantization tables
      media: v4l2-jpeg: skip the rest of a quantization table segment
      media: v4l2-jpeg: reject APP14 segments that are too short

 drivers/media/v4l2-core/v4l2-jpeg.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)
---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261201-v4l2-jpeg-dht-rewind-7b1b800d9ace

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


