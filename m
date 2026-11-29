Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.84.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974424;
	b=iqdYdgPGqM4el4m+ZnX6qJyErj0vGmYYOZt13G3RTIzq51951QnvIUBRlVYigUMZptxy
	 MrJo891uhHp8Oram87mvD0HYesxy5IXwgtR56utYayjAAjWpWwL750EW5LYBRU6ldEF4J
	 OWhLxzQnUAlrWdcu7nWLj9IffMdiYQJdHYyXUQVnjsNRm6HK+k6+fUgYBZFNL2MS79k6d
	 cOXEcXat7xleExHHFxo0XxoLoxwDNZDG+c9kcKu8PUv/gOcG060qDVnQUv+iCR4HUnEPw
	 V3ABxbvpAt1lgoYsRK09jbhQigUj4+zObdcfbLhQ9xO+aHSYxqk4shago/mej89eEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974424;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=OgHzalzNW+bJGSnrziMnU2TFtbstB/+Rlu9KV80ofC4=;
	b=mkkxlDlZxSYxnQI0D1ef7At6/CjuqivjLJMfqkdYxZdypQsdk8FzlkzgIjpTvJ4wq6EJ
	 fFxM1PtJD5Ck6S7+5jLxHcFxmzES1sy+wlGa70lhPor3V+35ocyG/GdEto3ONLJcYxS+C
	 5yw+xjxvj0VN/Dga20sRUDajyr6I7ZiDmksgDq51LgdVITbPuo80HkaTBDRelwl9YnE+f
	 gMEBYzIrvxHcmzeffqbLk+xoFF2Ufn04c91ukCKd8IpxI6P6/nO44uHMGDtepWQ5Zu9K5
	 NHUqY3pgaXCj+ojpbhyZnHTlmh8/ZPkBY72n957kpfREDYuTnzszumR+Obc8p8nYEuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fkr.dev;
	spf=pass smtp.mailfrom=em1020969.fkr.dev;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=WCLjuCTO;
	dkim=pass header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b=upyFbLQQ;
	arc=none smtp.remote-ip=158.120.84.197
Received: from e3i197.smtp2go.com (e3i197.smtp2go.com [158.120.84.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52915606A32A
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 17:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52915606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fkr.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1020969.fkr.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=s1020969 header.b=WCLjuCTO;
	dkim=pass (2048-bit key) header.d=fkr.dev header.i=@fkr.dev header.a=rsa-sha256 header.s=default header.b=upyFbLQQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fkr.dev;
 i=@fkr.dev; q=dns/txt; s=s1020969; t=1795974422; h=from : subject : to
 : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=OgHzalzNW+bJGSnrziMnU2TFtbstB/+Rlu9KV80ofC4=;
 b=WCLjuCTOZlso/aiXfS04pWNc/M30WIjpUIFM6LqyvPpwopkPkPHP57qh+iYN9seV4cOoL
 MshQjwIo93RzohO18W3YEbT2mmFzaAqWJIC5+TrkO4/hRWh6OxXbO5n2+OvrebYqLPLY+8e
 O2WJxluYy1vPvQ+jPcv3B71bM/NA/31YbjF9aNeX1mx7ZeceGdafjnetbZ+nCxhzGpJKbui
 sic/nGBXPf/k4Fl96xanIkW5VAO8+rnePAXPpsyUIt1Og3j3frLyVhDVbLdgA6vG1trPoko
 m/R3zWmCeZk9/PkRCKJV7Ge4KE/zoJ1XyXrxPx9AV3IQb7MnpOJAFsvwb7PA==
Received: from [10.244.246.9] (helo=fkr.dev)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <florian.krischer@fkr.dev>)
	id 1xXizF-AIkwcC8xAlW-bZy2;
	Sun, 29 Nov 2026 17:46:54 +0000
DKIM-Signature: a=rsa-sha256; bh=OgHzalzNW+bJGSnrziMnU2TFtbstB/+Rlu9KV80ofC4=; c=relaxed/relaxed; d=fkr.dev;
 h=Subject:Subject:Sender:To:To:Cc:Cc:From:From:Date:Date:MIME-Version:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Reply-To:In-Reply-To:Message-Id:Message-Id:References:Autocrypt:Openpgp;
 i=@fkr.dev; s=default; t=1795974412; v=1; x=1796406412;
 b=upyFbLQQcbDrbgQ4iE3cLspvD7HMy1fZywvP42llE/9KziZsR2qzbHCHOXtK8STsvO/0eoZV
 rxbtDUQkRAXpzYypPnI80zckuXHAsn73ipE+pNfC38+b9H3ks1h0YYnDilydMtgC0s94UChsUb5
 27oARIemcBwynm2ZtuNMzqNlMSvOn6BLoqX3HTZJjH7Dje8TGYgA57BjMlAyxXLwTX098sf0iPd
 7D69qzKtTbyNtiCIvQFRiPJFzuGIURTB1M+EI4Lot0k2mgouHIjhzPmuohec9NBcJlPz3zr8MmO
 liMCKm7FfG5uBxOf6a7UYgnFDicisju/z7oJ/KAZCkiKA==
Received: by fkr.dev (envelope-sender <florian.krischer@fkr.dev>) with
 ESMTPS id 1e308d43; Sun, 29 Nov 2026 17:46:52 +0000
X-Mailer: git-send-email 2.56.1
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1020969m:1020969amTSgpp:1020969s2YCMT8XX2
X-smtpcorp-track: o7cQs0hC20jJ.wbD9p3NgU9rJ.3Qy1hwxm9F1
From: Florian Krischer <florian.krischer@fkr.dev>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] media: tegra-vde: match DMA direction on cache reuse
Date: Sun, 29 Nov 2026 18:46:50 +0100
Message-ID: <20261129174651.4117938-1-florian.krischer@fkr.dev>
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

The DMA-BUF cache can reuse an attachment mapped in a different
direction. Updating the cached direction does not change the mapping,
and later unmap then uses a direction different from the original map.

Match both the DMA-BUF and its mapping direction before reusing a
cached attachment. This preserves the original direction for unmap
and keeps same-direction cache hits.

Signed-off-by: Florian Krischer <florian.krischer@fkr.dev>
---
Build-tested for ARM with W=1 on media-committers/next with the
separately submitted mutex fix applied.
Hardware testing of cross-direction DMA-BUF reuse is pending.

diff --git a/drivers/media/platform/nvidia/tegra-vde/dmabuf-cache.c b/drivers/media/platform/nvidia/tegra-vde/dmabuf-cache.c
--- a/drivers/media/platform/nvidia/tegra-vde/dmabuf-cache.c
+++ b/drivers/media/platform/nvidia/tegra-vde/dmabuf-cache.c
@@ -76,14 +76,11 @@
 	mutex_lock(&vde->map_lock);
 
 	list_for_each_entry(entry, &vde->map_list, list) {
-		if (entry->a->dmabuf != dmabuf)
+		if (entry->a->dmabuf != dmabuf || entry->dma_dir != dma_dir)
 			continue;
 
 		if (!cancel_delayed_work(&entry->dwork))
 			continue;
-
-		if (entry->dma_dir != dma_dir)
-			entry->dma_dir = DMA_BIDIRECTIONAL;
 
 		dma_buf_put(dmabuf);
 
