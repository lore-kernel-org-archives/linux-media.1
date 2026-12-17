Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797547247;
	b=CvrFOAhh2t9Sr3lliM/qrhn+6tUDryZOiEW8mSkCXeT2ryFTya/SIxTX7cagY8FW6orn
	 hpWO6RuphemvnAQ0iZ16pbs6bOlI+rdqNQOr9Zs/+LZE8vFOlfyxXW6bBTgJxsLmursIf
	 WOvqeu0FQxLRCF0idd/evFRbFzWxZtQ5Zvwtx9OjrJsqD3B8aAxDsSOP2140WroSzdW1d
	 DFeP/cqiDtOp7cczVZ1tnEjdZRPlJ4CEWSsSUf+Lb4pGrPjgiuLBzP+BM3V2Ar6+agGLz
	 2xj9vak1zrWkUCa5Zc2ZpfZ//N8e6XrqtpeSzMnRyMcRVMOUz2bKmBnWpzjx9c67OyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547247;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=e115xRWlGEMyaSpr4/r0GYxQ75qTmKuB+t/V3MKbR+w=;
	b=xyCY839wxVPvQBBzd5i0d2bmHBXzV7WVPkAaYphkzbrzBctjT1CfAgaR8TeoxLJjUcK9
	 8vGvzVJvExbze58GJUytyF/lALs+uk12D1YYLV2ktYmKcpeywUtuvBxwHRUYZPySKbheA
	 3Xcjbjwc/jDTakLzCMnEwE6bOuSa7C2avZ40lgRnNHtnv5dwDtTo3VjnXj6PNKDZtHVeA
	 Bwm+kO1XPgkyhAsmZAXzX8OJIfnDc5U6GqFP6Cxgi6HLCl30xCuGJN2pKo+d6T4RFoSdF
	 g8v3Uwk6cV8M32WR4M5V7ycq00rYLg+1iknDDxE3Hh4IhDmC+ki5qJB5nGkJrB/QZyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvvQDPQg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEE9606A31D;
	Thu, 17 Dec 2026 22:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvvQDPQg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797547246;
	b=JSHedXh/uYlswEi0AJdRgYYukJ2fNP01VIRKChAduPhsrJ9DoRpyTEYsx0/YmYyBQ555
	 CLI5UZMioMIihuA4mefmQBY9HjLEA6HiEGA8bRtqUJdT+u2j0E6sM9n7Hz/cm2+8DKc2U
	 6tumU1qgUwhozZgMSXQtWxXQ75zunLqv0gYkA9GvqQ5ml0WOaPhvVNgo32Kw+xUnaCMEu
	 OtyH3djg2hCMw4CYSwDZLmpFDZ5QLhPWG2fuQ61PXaP0Gzlee1sWY7pl5loIS5THn+jWS
	 coJNbe4sBTg9+mCs2uAQYMB0+A0/Mm4TrnOPBkRDLj8GeOCrN/ijlyRiwyVbd8SW8BA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797547246;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=e115xRWlGEMyaSpr4/r0GYxQ75qTmKuB+t/V3MKbR+w=;
	b=Oi8sbsoWX0sWZTEjDwwg9CIacAebyq1YtcuEJYMw9EYQfhorOgkVYbgc4UpT+nQBM38v
	 yRCnKLNSCfc9aGp/qRzk+nZZwEVNfN8MJbY5QeJvr5CGcuv+PtizYTuDWlsxlkvSN+LYJ
	 EVc+jY1RhWIY4llJJqw8KrJDqtQL6CT6mAwHmyqsYg0ixMM1kPAJMniYqYVnjhxYadEbJ
	 c/GpsLvVOH+r5XYUAl0ghvRcAoC39vs9ZAdwK3dHgqcGTX6uKrGBrL7cSppg3cxuAjXed
	 gLL2cj7kfC+rk4pWXzFrIRhsuPEGNBPs/5RClgnDUWrelQ+6/M0XxTFkjqTJyXsh2tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 261221F000D9;
	Thu, 17 Dec 2026 22:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547246;
	bh=e115xRWlGEMyaSpr4/r0GYxQ75qTmKuB+t/V3MKbR+w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TvvQDPQgR7UvVR6uIIZinFbYJuIsqxp9F/Ww664Ks5Cnehw6MBkwYtKtrxBaGVWLn
	 I0gGWyaItaKdIO2yxIIBtv2svcWL08uYdj5FsVkdPBQvzzCn5Kj/YH184Gc97HRNPd
	 wK94DJmIgCT8CxhaFU6Kd9wGKO8CG4hrkmQrEVZJ581MK+Q+65ArFIEkUEzNDiq58D
	 kr/TmZv2zXh2FRDiFz2GnKViLpimUsWj9wzgPSqlAjvhkS/XbCUr4/pbY7R38xxpgt
	 BWB4PPyF2weNbwiw5W/S3+JQ2IxektoMBfN0F/4tWoyuE0Yz+w/h6QY7b9XJ/XdQRr
	 DIEmdAKJFZlQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B604412E7;
	Thu, 17 Dec 2026 22:40:45 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH RESEND v3 0/2] ccsify imx355 and imx258
Date: Thu, 17 Dec 2026 23:40:29 +0100
Message-Id: <20261217-imx355-ccsify-v3-0-b622a513b5c1@ixit.cz>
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
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Jai Luthra <jai.luthra@ideasonboard.com>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=966; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=euxbKYk+nBnHPC0CiSxjippgMA8R4qOkrRMHD+ffXks=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrJGTsJWrvkuOVVfjgUECw6NkYbelHjfP1CREEm
 657xKeXy6eJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCayRk7AAKCRBgAj/E00kg
 cnOrD/9dn0duqcfzIVMh0fRNSScAOwwzM4/ksuPRmmwjBs6CLfLdA8H8Vc2bvr7L7ZM/1CsYkuM
 KrmeRr15mXe/1VdnSUkUsSK+m2M3z/efYkFR6p72Rch36Annshfy0pfnbxFru08/FYVHq7ptqgK
 gP5jx1Q+FPSn0qAgV4HYVUAHMJM6DcueNjJZzFHEp8W+TwMsKmePl3VnyxhOOF1cUk8j4KIG5ef
 dwVEmYUDU/tq37RjSaV3Bl6ku3k6QL9bP13igFqa2zWlfAotBTQtygNxCY+udOCup/Ip0MTmSKL
 jSDF4wxo9RUZTKpQzDCyqJdtGmvLoU8/l1GSWcRUZdHErXXo7gW8pFZg6x1nN2Lx7uhr0ANphQ7
 rWIKBG37Ja8SyBPXcpEi0xfZWC8nf859wRWxQI8RYl3+LFTGY0h1v2GaYl9AF4jmkgtEmoAo6YK
 TsxZahxPQG0Nka3WJ24eURWN9xseyL+Zyk9R+xdEjS6RtHeENnlxAs0dMaNx7IOA7q6d388VX+Z
 GOkQEKq9pKOLQ5lF7QdrOTwmF+fATmXQvhHddEbi/tNfwL7ZuC/L6BT/SKdAoB3KzBXmj6pKhbB
 rWy00BvY2JD8GrJ0edumyMhm/bpixjdzrbNeHhqWwxTB6XDbmjrwgfHv0AQX6iSfTdCpghEVDbq
 gQyVHwoGCprCRHw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

Makes grepping easy. Makes stuff more unified and deduplicated.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
Changes in v3:
- Use the ccs regs on imx258 too.
- Rebase on top of next-20261105.
- Link to v2: https://patch.msgid.link/20260827-imx355-ccsify-v2-1-3a97bc708315@ixit.cz

Changes in v2:
- Replaced all occurences with CCS ones.
- Link to v1: https://patch.msgid.link/20260819-imx355-ccsify-v1-1-0b6cef77e340@ixit.cz

---
David Heidelberg (2):
      media: imx355: Reuse existing CCS defines
      media: imx258: Reuse existing CCS defines

 drivers/media/i2c/imx258.c | 218 +++++++++++++++++++--------------------------
 drivers/media/i2c/imx355.c |  84 ++++++-----------
 2 files changed, 115 insertions(+), 187 deletions(-)
---
base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
change-id: 20260819-imx355-ccsify-856c850575f1

Best regards,
--
David Heidelberg <david@ixit.cz>
-- 
David Heidelberg <david@ixit.cz>


