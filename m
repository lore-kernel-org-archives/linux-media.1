Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921565;
	b=BIrAOpnTicYF8O7UvDUzY4cQcAri9+cHN6wgJflz/dJqF94EtWiFdu08LXWpARwncNYk
	 7zqOkzw0Uqo8G9kSTnmgeh7NsjBXelNcFfirAKlw99WKkVTIk/D6YqA8Sp6dvhnpAE6uy
	 tbygui5dZVI9wObdEZtWG3z2hjofF7dp3oZ/NzaQKw7kfU1N/sLtwfrqcZrcc2xYQwNlZ
	 zPLGBj9xxOu9pqm2ktIWFizZTPdePmvp6GhNb2trdrYZaRK8Mh2dnnrCUZhOs2kqGPWbY
	 2Y+vES1yuKX9DtYSyzELnYQffxqUCSl/wXIzSjv/iKfZeC9+H/DJ/bteHtVhq/ZHw4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c2yfz1/pasB3TahsoY8+TOqfUft7RrUQXuoNY/kJiSM=;
	b=yP3i7iVkDmJRoAjDzrAPXUXr1is1ApLC6qLeQFBIsRZDmVUj9N2zHcdgB2rUh+/tvH6a
	 zawyPg2tzI2Sbc0BneBggg3OeM4UCK6zPvAJU91JGA1QMU64Nf4zRwtXB7xnAXdgQF4ZA
	 rtqQ12xLxA7s4o+nv8esvrhYwybi+hzm8tRAyjwyHfW6z0lde9wQ4AnRE5XhfpBUKHMq3
	 8vXs7r8MJwpHBnrYaNTyUJuXf/OfoMekjstggjA7HVNn6f3BK+O30lAFgolpLRFKplpdM
	 BkE7ei4u2oD3odYGscxc5LD3kiFiK3wm9rw5u0sIhLqOigYa71iiLjUERCgfDhBvSVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0AvgXUp;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE4A606A327
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE4A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0AvgXUp
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5df1f13so92131c88.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 08:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921564; x=1797526364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c2yfz1/pasB3TahsoY8+TOqfUft7RrUQXuoNY/kJiSM=;
        b=d0AvgXUphrVjeemkCgjOSOWfmdJATFrB4DQwqRBJzODOBovovGQoKH8rExdn8Y8ZQc
         JvE9hUMBiP04eXPvRB8lc5YdKBA1fDXcHvsRPcr4H6KxrnRRzGIUODxHPxnDvgl9gcYh
         tnl6L9CyEaO+aTuKbs30g8Rc8DV3pd/E6ci1U3VHt7zXNiW6oO9zpz+DcZ9O/tCgWifH
         cmH5f7LGXJWD7Nvk4OAL37A0oPA5Hci7/GqK4tlP8WmOD/1bFjRz9wLtO3mRDmhqe+R8
         Vle4RqA8c8JQUTN/lHOl/VLO1I2qMor0t5dpYmZInm9s7j01JV7my89n35wzfu5D566K
         P1fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921564; x=1797526364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c2yfz1/pasB3TahsoY8+TOqfUft7RrUQXuoNY/kJiSM=;
        b=U3yU0sZmmpVVkb3d+f0BVwQc/jgUd2CggZfyun0fXDlvuxKP2+y5cxHEYkiFl/Dohy
         ctuGEEhyKsmC2rlESsEO4pDSs5//mT4uPnkvfGfswUbSkRaYwn0vBVX1YnEZ3jNClXBt
         1xwu3ge/dlt5/PaevKar8KVkPjdpUoZDdAhkGzF3/Cl/+YK6sBNb+IY5IMkKBfNz2Xpf
         01A3ZvqT14TQ3NhDF6+QHXHcpwmGk/1r6Wkh62X6O1a1+TDfoPFXZI4LR2YnC+RCXEL7
         357YtEM2mbDd+gj/6lpyObp2eRWf5n4sktRHY2iaP1d3mnIxMjFDBCIRsTLvT6dy6lRz
         ZI9g==
X-Forwarded-Encrypted: i=1; AL+hErG0gh5q/Q6MVuzIaq9mzJlY0cjwUT2Mbf1dQZ2MonebxoTTxI2rUj/nnSyLDrXoaCWGtcVXfSZsCQ+0KQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9p7D3jx3eMvkbVq4GtNyQpNBzwtixTs9fxo7xOpvgSveiYM+61
	L1/Oo/4qNdS6h7BKvZbdyG1BK0vdKMMj7nZ7se4VNRzbyAY5WmZlGw4y0v7ndxymU8A=
X-Gm-Gg: AZFdTZfrmGQxO/luMyxC3SVjvkohSp35zo/KcRTbpLndIkZTLGzrrCJ4ZPamNqfOKkC
	Gtv6tm3rOw8tGLipzjWHOodItmhyl5t135D0C/EyuSDu0lL4rMkFSiAITb/AH624dXNuhBbzb/O
	pR8Br17j0GBzpCJv2lCahfSoH5SwAEstMefNcp3LRkjp3v6JRL3oa2j8A0zUPLF9GBGJHE/Andb
	2yjmQ/V4V9VEpjO2w7PfOlpoGTpkcNSwVQ2QI7ek9vjvGOXgalVMcPgytc75xNQipAUPzfE1gKX
	1Rib6LPTkcfoX8gaj7XsZ0hx29hJQ9ns1fvshheKT3r1AT8AXCmkGAjPgoEdNTrhuEKKm+if7Wo
	byjfQTMU7stDeeUmZG3ZR6yXtxHIAa8FmD4UoPNJBqcMubAb3sXRe5IcXy46cWQdA4l/8heAZl+
	11rc9eW7GeUKg9cyJvhg14qmaTOwfDk8X402g9NzgBok/TXKcgK9YBsfBV6HMmT3uL4HNJ1YUXW
	U3jHmijhR55KhrFiGFOrohCAEaVzH9HiKWvz+qm1DwloDL5/vsjCGhXClDlAL4hRN+0OHJCD+fp
	TX3n5DOMxqvZdt1X3jq4e9QdIeIIe+1mBsjlw7RQKKiEUUnX0EIF
X-Received: by 2002:a05:7022:29c:20b0:184:992:c9ec with SMTP id a92af1059eb24-1b614dfad84mr139032c88.38.1796921564083;
        Thu, 10 Dec 2026 08:52:44 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:52:43 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org,
	akpm@linux-foundation.org,
	kuba@kernel.org,
	sumits@kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 1/2] mailmap: Update Sumit Semwal's email address
Date: Thu, 10 Dec 2026 22:22:26 +0530
Message-ID: <20261210165228.111290-2-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210165228.111290-1-sumit.semwal@linaro.org>
References: <20261210165228.111290-1-sumit.semwal@linaro.org>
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

Updated to point to sumits@kernel.org ID instead

Signed-off-by: Sumit Semwal <sumit.semwal@linaro.org>
---
 .mailmap | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mailmap b/.mailmap
index eea09e36f852..e4250c2fae9b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -945,7 +945,8 @@ Sudarshan Rajagopalan <quic_sudaraja@quicinc.com> <sudaraja@codeaurora.org>
 Sudeep Holla <sudeep.holla@kernel.org> Sudeep KarkadaNagesha <sudeep.karkadanagesha@arm.com>
 Sudeep Holla <sudeep.holla@kernel.org> <sudeep.holla@arm.com>
 Sumit Garg <sumit.garg@kernel.org> <sumit.garg@linaro.org>
-Sumit Semwal <sumit.semwal@ti.com>
+Sumit Semwal <sumits@kernel.org> <sumit.semwal@linaro.org>
+Sumit Semwal <sumits@kernel.org> <sumit.semwal@ti.com>
 Surabhi Vishnoi <quic_svishnoi@quicinc.com> <svishnoi@codeaurora.org>
 Sven Eckelmann <sven@narfation.org> <seckelmann@datto.com>
 Sven Eckelmann <sven@narfation.org> <sven.eckelmann@gmx.de>
-- 
2.53.0

