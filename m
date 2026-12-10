Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914713;
	b=QRfg9X/Xyr4rudCqs2+OR1O65rLkRPwDQQV9rzmMhh/1+3Ez/WA87SncfA4eODxxCL8s
	 +vPlCD8m7sOPH3LWnAsQru9auVQ9B4pwLDaxA8/pBW+uXQOg/rTrxlHFrC9lU6UXFbuHY
	 kwYYAUDi9nR9r+PRA52/NnWc4feUlmLgCcLEina+M+viUeBO4ehvp/zQ90Odu4SQoY4an
	 aHJBvjqCtWIzqinwIEZlzqBjDauHaLTimctExSagvnZ2zTdZy/KXXj7VULRAbW0O9f/NL
	 JkdbzSf93z9yugSzRnouwzPmiUOsLpdBrJ8K1IGzjBcXzuAMhmCfg0Uet3RbFhIOkxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914713;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QkYWdFBlywA7wf31o0rJJR3LaqS4F1x768it4dWAp88=;
	b=0JhWtIETVWzyJREdc05gmZoa2vQ3bcZF6hB+ktClrxpTAcmaQ2PEhowMpHjcvZoPrSZM
	 kg2OphCHoj0iK17pVLVFnQ2JojWIeVZ+uNG1c/7QBChldtKi9vzBklgFmSIYKr2zWCLDm
	 1XIf8RSIb2b2O7W+k9xKTRGzpN1e7hNd056maAcIjWHA9rj6rwEEMOsFj80QLu4oaTZ/n
	 7uFqlVy3TKsrvydPIvnHe1XqP9wXMF6grWWr91U7SQSnl/Y7bdZ/Z2Y9fHo3JocFMuqF6
	 a5N2xsv7CbQs8r+Yhbo4OFDd3nlZpmXLrqjNzFehIQpWdrlzQv6At19lMF/BLf9KyYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4sWDwhd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0102F606A689;
	Thu, 10 Dec 2026 14:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4sWDwhd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796914712;
	b=VHVKkkmKaRBAlUcQK+DXFYh2sGHvsUdJxeblS7VJtXqcI0yQOQYARjFur8+InQexNTSY
	 rrkaYtvXZJmeD2Y7EkHZYrZQwHcTtczF2+KoXOymEvTJVq/wleG2MaR9/N2DEcp9cAqMt
	 GChMDZ5MSPz9gpPPXlbd7o/G7qGiEPDXAPn9Pw/5di4cC+SokWDGfiSFIZlnHQwTtk9LW
	 ZFQo3KSWsoclnQ9ybuPU/KjAiIXokPPf1ZmByjIGYPfAU74fsXN2R6OMQ4RF0AwaZdCLE
	 vl1BR+zgYmVaP80ypC0tbZ+Crb0dyD2bLAKoEr8X4F/CPuRA76AvBqYD4tfR9VTbupQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914712;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QkYWdFBlywA7wf31o0rJJR3LaqS4F1x768it4dWAp88=;
	b=ujm6qEiFQ1VhjdZp8hJXpoH2bTDoF8m6A+R4Yj8X3+9LMFXKmYWYvo5IsMIwOp3j1eT4
	 CPxrjM8t3grKNFFGO62g65/p8xc69UdqpOa9RyyBVHIexykKFONA3nf9oLoI6VR7abuqQ
	 nfIT3TrihPAQ6k5qlfdkuUUtuxM0Ymi/k1sEwqsrsyotm4UVL6HHrfS4A3MHlQpIspqcD
	 MLscDWj7/glh3omgrLZt2gv1OfD6VeUJOTXImflE5CYFHyE0EY9fwjYDywNNGZDbHMHdP
	 FPs+E/uViruWUHpzP4z+dv/xi1QgiweLJccEEhu+8EUzX1R/LwHtRm0p5oiHCxaIP6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91B1B1F00936;
	Thu, 10 Dec 2026 14:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914712;
	bh=QkYWdFBlywA7wf31o0rJJR3LaqS4F1x768it4dWAp88=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e4sWDwhdoIehsEukWmRXQPUjQ4LpRxR+h38Lc1QyVQsuP4huDBIMvDY8ZikYuA67l
	 kPEFEfyjVJDo4JZtUZ1GYNFRiyzXqF0gtoO83H4xJOPu1Ka8qVsu465UUwo/hqYBTD
	 93csDiKP9PjXdeUecCR6DAMDQB1Pga4YRD0x3tgv8D5L8+cA7c+yzJm3ZDcaimXlul
	 NJe7lfyPF6qgPeNDlyz4XcVXM2xhpEjxcMOURyJJFnaPiS7LSox3MEpLWP3Q8/4DkF
	 19miZ8wY2aAANgEELw0gMcua3mKDav0vwuLFR7S7jLaB/AbYkl0WMYaKLMwYxtW/hI
	 ItVGNGPlEjMew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1DBCF52106;
	Thu, 10 Dec 2026 14:58:29 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:58:27 +0000
Subject: [PATCH 1/2] media: i2c: alvium: Put the endpoint fwnode after
 parsing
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
Message-Id: <20261210-alvium-ep-v1-1-62c4dfbc2289@gmail.com>
References: <20261210-alvium-ep-v1-0-62c4dfbc2289@gmail.com>
In-Reply-To: <20261210-alvium-ep-v1-0-62c4dfbc2289@gmail.com>
To: tomm.merciai@gmail.com, mchehab@kernel.org, mhecht73@gmail.com
Cc: hverkuil@kernel.org, linux-kernel@vger.kernel.org, 
 sakari.ailus@linux.intel.com, linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796914707; l=1086;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=iEJXgSwLo9mbfz4kLKOz4Q5k129jeeHsZal6kjBpYPI=;
 b=gQ407HABVDOoB1oxhP2ltug//ezdkVFvmTZEa/ceKu3GXcJic8pilzCcer0JReSLf19YP+a8P
 XoRrZanocc4AdA8Kg+K0D3753A6R0qCwG8otZA/Qp4OSUmqCieJkdOX
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

alvium_get_dt_data() gets the endpoint with
fwnode_graph_get_endpoint_by_id(), which returns a reference. The
reference is dropped on the error path, but not when parsing succeeds,
so every successful probe leaks it.

The endpoint is not used after v4l2_fwnode_endpoint_alloc_parse(), so
put it before returning on success too.

Found with a static analysis tool and checked by hand.

Fixes: 0a7af872915e ("media: i2c: Add support for alvium camera")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/media/i2c/alvium-csi2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/i2c/alvium-csi2.c b/drivers/media/i2c/alvium-csi2.c
index 1fc8c5e8c86b..fa6fa342130b 100644
--- a/drivers/media/i2c/alvium-csi2.c
+++ b/drivers/media/i2c/alvium-csi2.c
@@ -2364,6 +2364,8 @@ static int alvium_get_dt_data(struct alvium_dev *alvium)
 		goto error_out;
 	}
 
+	fwnode_handle_put(endpoint);
+
 	return 0;
 
 error_out:

-- 
2.34.1


