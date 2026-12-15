Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340333;
	b=EN9H9JLsUEh3EEqu8n6AEAimanmOfU7AmKbCynVlSjMxeIjpR3fxrthe7HYZ0sOMorXN
	 djeWoixYVR5wAspqbxrzh6fxi/Dk2BIrey8X5rAQ71leHGExl9AWoeajgMDGM6OhyV8aJ
	 M49t9WBaanvohvtHkmg+5orBQ3cuO0iKzkccY0hUIZ9w9kouddMtFGJPiy7w4eMucRIZk
	 ARLY343t51oYnIZLQXDZAdubsU8am2g5hchafRTmNtHMwJF8Z2iYBRhieTfJxUz2Wn2lV
	 gi9diwBnyllFloI0PXa2YaTov+y3U/iRvx8gwrlywtyCxMXce7Y7KTY8U1Y0SK9/zeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340333;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I8Z5mlFHqfDWyJWryc+jh6c5YBwn2mCx5G2t14cZrns=;
	b=yayDJkfBphDndUXWjXoDc1ipXkwrP8zZsoo6tgKY6Uxe/h7R66QXlR7fTgboixddtGbA
	 CDzSYWo1s34RmTTk+z/EumCSKFK3tH+mSira/QtRnK14Dz4gSS5AzWP4emW/BKtPKaxLG
	 UswkKwKGdm5S4zehvljbd0foia+mPT1OHH+hO0WSuuV5MZIm3SRv949Ue03S8GTBcNZzh
	 7B6vhYBDE2yXAxTVy+uvkU+HOKIT837EN24IBEXW2jXUv71MtjDm5bFgFHXUdvnM8al57
	 OqPERpIBeLVHAXpJ3f2H5sX3F88UYJXk/TMueKf2kFgnVCzl38efB8JLFMuFXpoFP4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOFUZRL4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9EA606A31F;
	Tue, 15 Dec 2026 13:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOFUZRL4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797340333;
	b=E7kOqhrYGZRJoRoq246c7JDSURHvGtToqqdws77wvEeKvMYlOVhDErojduc3zK2I7dIq
	 O2QKW3dhA/eYjBhlCMild1Fu3uK+2b8caZ6o/cxMKK05UzBxoFAIJHWWkWfamOkQx3nrF
	 X3shFALqlW0tRvkT6oql5yNq5A2t1gegOLvQ70fFKNaReZaOYWM+PQz5ZqknyddoQXv72
	 /PSoJm17PXPKbHsPOLdpNTftBLWMABheeMQaEFjReAf2eyaCAMHgHgigoGsmS7L3DLwE3
	 TGVbFsSLvh2ftUjjACRkpFw3tf1n/3VVGqk4XC+vqp4mpuuxMbmtY03QuN567KD4hsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340333;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I8Z5mlFHqfDWyJWryc+jh6c5YBwn2mCx5G2t14cZrns=;
	b=dqJsjfxd7N+DXtYCpp0NWDoD7qv57AMx8h9nwoAaeZ7LiOTOy9xWWIuzNKOYOMR4zCUb
	 kRy6L3hv7UkjZ8gNVBz7+HaXf+C+W35FTMrW2qOu6PoOkL7Q0wRuNEQg1Hzx0ZDacPOAe
	 jJdnKq6ThWw14viWfaQXCAIQbqAP+q9C3j9+MQGOtLyahfdas3wEZHLrI8HXT/+R852yU
	 7GZ/t8YU/sgXE6iry/E5+8IDnKGJ/U/GhItCUeRD86j6ZE7OvRoy4w//8kcmmss6lXRHX
	 kcPx4/vMbKxT1UyLR0yTE5BQXhjhI6/QghhWU0GwU31WZ4wm9yhibT9OTkNCVKTR3qA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A962D1F01564;
	Tue, 15 Dec 2026 13:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340333;
	bh=I8Z5mlFHqfDWyJWryc+jh6c5YBwn2mCx5G2t14cZrns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SOFUZRL47oQZQSF3/MaTzPX9zOhOiEV18TN6d5Pm9ZJIala8dv93VN+5Lt2/v4tdG
	 GK+J8VFsyFZyEqxgLGNJvarXgfxCSXyIJ66jXDsLEeXVv78bLnwFH2p1eUMkKIP8K5
	 yCD0AOCrJAKq3A1JGWkcf5nFgVkkZVf7J9H/yYJ6JBVaepiMup/AAZGP2h7RXQk9mV
	 lVFfWmnvvyDoQQnNo1dXE9pjhVrZEnJkAaRTjZ7zS+6x5pTQwkRc4JoylMJiE2bZoY
	 tHP6PQav1FVf+jImgri/6ad96G84GZpM85b5QpL8htDyRfWaylMJacyGy30ccaYjd2
	 3veDuqaRVyO7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37AE55415D;
	Tue, 15 Dec 2026 13:12:12 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:12:12 +0100
Subject: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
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
Message-Id: <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340331; l=1441;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=qwqj0DrQ9TUPXd2wUqSJLFUHaAFr2V6Jd88OKsBUyZ4=;
 b=aQnpIxfju2DR/+9C+19lWpTFIXJQgDZu0dRKDHZ6n9EE5mave7j4ULEpeRC8R37rguUQwl0v8
 FUwVXsBSVUAAbXSRWZhcqcuMZ/nKIUx1j1ARg5anNCbMvEJJGokUE0N
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

When icc_set_bw() fails in camss_runtime_resume(), bandwidth votes on
earlier paths stay active. Runtime PM leaves the device suspended and
skips camss_runtime_suspend(), so nothing clears them.

Clear the earlier interconnect paths in reverse order before removing
the CPU latency QoS request and returning the error.

Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration support")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/media/platform/qcom/camss/camss.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada..f0125792e 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6528,13 +6528,19 @@ static int __maybe_unused camss_runtime_resume(struct device *dev)
 		ret = icc_set_bw(camss->icc_path[i],
 				 icc_res[i].icc_bw_tbl.avg,
 				 icc_res[i].icc_bw_tbl.peak);
-		if (ret) {
-			cpu_latency_qos_remove_request(&camss->cpu_latency);
-			return ret;
-		}
+		if (ret)
+			goto err_icc_set_bw;
 	}
 
 	return 0;
+
+err_icc_set_bw:
+	while (i--)
+		icc_set_bw(camss->icc_path[i], 0, 0);
+
+	cpu_latency_qos_remove_request(&camss->cpu_latency);
+
+	return ret;
 }
 
 static const struct dev_pm_ops camss_pm_ops = {

-- 
2.56.1


