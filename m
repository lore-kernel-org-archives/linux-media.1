Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796457344;
	b=Q2HGxczOARzOALLBUWEQHIiLuAkhPXPudxLnulfxf1YkYPD0zvnMJSMZtmxWYczDer8b
	 wV3Il6WeSuWlTGsTKrRh5XtavWVnWxRV6ijABc4Q8r1Tb9+cvx7A92zh9roNNRurNspT1
	 dJjrgorl2jNBOg3kcd5sHqPcQlNsFYkyF/RrNSOe7xNHqKIBHaPfmAijmG4i6JysG9Oul
	 70dNdnF5QUaoR0iiJN0AClOxQdCBn53dkDzHXjnBoQqX0qOCjFU6I7PJdeK2C+gJ737nm
	 qyDJMXWHbaQ91EbpzaMf1xli7L7nN4FrGDpW0G4U6LAzVqFnsJbQZFDZg/C/XyF/m7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457344;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Fubyrd6k0GAGAXFMRQkZymwly4zFlfDujJ1U2RX+xUI=;
	b=li/v0G6SshTNcv/iBWS0LkTBKkcUSldvAtvlUJUlz5f5BtPlbpmELvzVvTsdiMdW0hKS
	 7xoJt1HFuRahyBjdPKGy36xJWEWIEvOFXf94hivIyEuwO3iyd6JkPCSL0FvO7KvR9t2D9
	 vraak0VxEfzm7y8XcDuTgc+cD0z2IKRpYOF185ht7vWUyZZbRn6eRRjN32UE0dHbQdniu
	 ivZEhHd1mLd8BqN2IQuoBOMSv3ij3yQqlGDmWt/RAofNIcBmHe7A45uUsLgfZzlmisDRh
	 bcEeD7cFBwMeVW8FZfM2wI1jb7Gvb/z8qdKHUjk86PeVwoEmaVJej1lpZ6pkZ2tME4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=mFCpNHgn;
	arc=none smtp.remote-ip=91.218.175.129
Received: from mta0.migadu.com (out-129.mta0.migadu.com [91.218.175.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC58606A322
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 07:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC58606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=mFCpNHgn
X-Envelope-To: linux-media@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GythVWv20blGs96OveORBJftM2on/EZsJo435GsYk0Y=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796457341; v=1; x=1797062141;
 b=mFCpNHgnQVclKO5PRTU/xIy5m17EOHasz81BsZobslmw+3YcihJ80MeHio+bzD+ohmAXsp+g
 zTZ+kbP2vnJg+HYiaCAfZpEQG4zgdfSnob0MVV6mP5zg3dng238AcCLMp1XpN/zI7JjFSXskGDe
 2vesfEmv7fZEs91QVhDq8Oc5755gUT9zvQK5XhZPdxM4KMn8CtebnqmJYjxm0MO8Xg+4IhDdhq/
 5XOKSw1TCP1kz5FdCNwk4rniO+7TJ1s7mUBEds0qLN+HQpKSfIbEvj9/wNz3OmP29qBcQiQ1yr6
 pNEXt2dMxDowmPj5szu3pc2Jf0gqWWTuvtYcoW8VEfkCA==
X-Envelope-To: linux-media@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 211fcd2b058722b9;
	Sat, 05 Dec 2026 07:55:39 +0000
X-Mizu-Trace-ID: 211fcd2b058722b9
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	"Bryan O'Donoghue" <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Stanimir Varbanov <stanimir.k.varbanov@gmail.com>
Cc: Val Packett <val@packett.cool>,
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] media: venus: prevent OF node refcount underflow after unload
Date: Sat,  5 Dec 2026 04:55:26 -0300
Message-ID: <20261205075529.450472-1-val@packett.cool>
X-Mailer: git-send-email 2.56.0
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

of_find_node_by_name calls of_node_put on the parent node, which results
in a refcount underflow warning after the 2nd load-unload cycle:

    OF: ERROR: next of_node_put() on this node will result in a kobject warning 'refcount_t: underflow; use-after-free.'

Use of_get_child_by_name instead to prevent the underflow.

Fixes: 687bfbba5a1c ("media: venus: Add support for static video encoder/decoder declarations")
Signed-off-by: Val Packett <val@packett.cool>
---
 drivers/media/platform/qcom/venus/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ad10d9746d1d..710dded3bef4 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -306,7 +306,7 @@ static int venus_add_video_core(struct venus_core *core, const char *node_name,
 	if (!node_name)
 		return 0;
 
-	enp = of_find_node_by_name(dev->of_node, node_name);
+	enp = of_get_child_by_name(dev->of_node, node_name);
 	if (enp) {
 		of_node_put(enp);
 		return 0;
-- 
2.56.0

