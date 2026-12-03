Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299519;
	b=rXZowDCYzaMqKDT1N7Fa7aAUSeIzB5sfP3cRbHPZMkWlsUYV6Iy+323UgVyWQJibNIwy
	 gCNFiiPTpVOyppU2sxlLcERGGm4xpNlirQWUKg3903VfERlR3t9mAlu+DCHohfaDqilzL
	 H0nAlYiICv8+MQSjYoJqcsWg1jOTxUVdzvPaSvHq+rZ14ioTbe5ufMt8sDApRj3s7QEMq
	 zQBSK1PFa+HZxfb+hj8j6mKsdOstsfzQiTXI8qwpKbn5KQQzhaxI2Az0dXv4i/nIfuipR
	 fbC2pqpPULqMuvmRa3QEiK8G1LASRreImL6UJGMnobhdD0Dmhf9TWGy3SMyBfImTgug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299519;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NTseC+PQXpszWsZzvhSW+umAj61nbGLc1vElADcT+k0=;
	b=KSbkA4PeMVmfYKAmWHrP5RcnDlD2BEGpwa/QMSxl62LPWnKv+WJezJoBVwvtGmyOdfev
	 RpSFSVV5dsOM2KhDCEyxyI9BHLFkOqvcqmbT+qa+a8iKrbnxXNdGrlXMQ5vyQ2vifYkSA
	 Iosadn2/esbKWBwav5PrnUbSC/jyBjqP3qJ+h6/YG4fMgWErzGYKp9TtbHHffb9KQBrAx
	 KXSQkCpkEHtqxb+WEFKuL3NkdKpppyFSqnduuuiC6VevVGllgeFUuib2PRM7sa/Jlts8Y
	 zZgtRai5dT+KNd9ljljZpaKUMAE8OAfxL7GZo54Fa06XAVsCDAaLdhxFO1/JX3Hecqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SNFkVELO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38B2606BCF6;
	Thu,  3 Dec 2026 12:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38B2606BCF6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SNFkVELO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796299516;
	bh=qZ3kZVE4xDTiIxW4eCow61uvoclXEMhhjXCKnpoM1j0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=SNFkVELOumAOqDbVzNkGSr493cyUQygxgAbZfEX+LC3J9BgInJ0Rtcb+nosqmvZmG
	 bI48YiCTI2NIt4Rc7VyqEeaAmKl/5byUtuSh/WEFXRbP0wO9Xebmo/2AdDG87o0uw0
	 JI724OXl0N6PdeTocx2q3zdtv/+gIf798KYBfvqNcixqxN8BEyY/4DmH2kZSv/iuM+
	 AobjBqyeQYH8ywfebwuHYgn5CNnfrxkge9ZfUp8W0kSdHHgkstZyt9SYOgJcNLUixR
	 BiK9tQZPNKOSvjHkegBoi6uZ+4fVonrpmybv9YIC5LcA933SvISD/ztlyOLHcwL17u
	 BuJ9Fjrwhyl8w==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id DDB0217E05F2;
	Thu, 03 Dec 2026 13:05:15 +0100 (CET)
Date: Thu, 3 Dec 2026 13:05:02 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Xianzhong Li <xianzhong.li@nxp.com>
Cc: Tvrtko Ursulin <tursulin@ursulin.net>, Steven Price
 <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, Akash Goel
 <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, Lukas
 Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Sumit Semwal
 <sumit.semwal@linaro.org>, Christian =?UTF-8?B?S8O2bmln?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>
Subject: Re: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at
 insertion time
Message-ID: <20261203130502.3956873e@fedora1.home>
In-Reply-To: <PA1PR04MB12199827939B2E9933752769C924B2@PA1PR04MB12199.eurprd04.prod.outlook.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
	<20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
	<287283e4-261b-4ebb-92a5-14d5d2a2b443@ursulin.net>
	<20261203103833.0f99048a@fedora1.home>
	<20261203111718.76144d52@fedora1.home>
	<PA1PR04MB12199827939B2E9933752769C924B2@PA1PR04MB12199.eurprd04.prod.outlook.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 3 Dec 2026 10:38:54 +0000
Xianzhong Li <xianzhong.li@nxp.com> wrote:

> Hi Boris,
> 
> I finished patch v4 patch verification with glmark2 on NXP i.MX952(GPU: Mali-G310-V2@1GHz, CPU: 4xA55@1.7GHz),
> There is 7.33% improvement with patch v4, a little better than patch v1 and v2, see per-scene improvement as below
> 
> TOTAL: [1591,1596,1593.50] -> [1708,1712,1710.25], +7.33%
> [build] use-vbo=false: [1512,1544,1528.00] -> [1497,1523,1510.00], -1.18%
> [build] use-vbo=true: [2797,2818,2807.50] -> [2877,2945,2909.25], +3.62%
> [texture] nearest: [2813,2835,2824.00] -> [2907,2966,2941.75], +4.17%
> [texture] linear: [2794,2798,2796.00] -> [2905,2972,2947.00], +5.40%
> [texture] mipmap: [2848,2860,2854.00] -> [2931,3032,2977.50], +4.33%
> [shading] gouraud: [2131,2138,2134.50] -> [2416,2431,2423.00], +13.52%
> [shading] blinn-phong-inf: [1939,1941,1940.00] -> [2209,2211,2210.00], +13.92%
> [shading] phong: [1497,1502,1499.50] -> [1671,1676,1674.00], +11.64%
> [shading] cel: [1355,1358,1356.50] -> [1496,1501,1499.50], +10.54%
> [bump] high-poly: [873,874,873.50] -> [936,938,937.25], +7.30%
> [bump] normals: [2914,2950,2932.00] -> [3021,3084,3057.25], +4.27%
> [bump] height: [2773,2843,2808.00] -> [2880,2906,2893.25], +3.04%
> [effect2d] 3x3: [1115,1116,1115.50] -> [1214,1220,1217.75], +9.17%
> [effect2d] 5x5: [418,419,418.50] -> [433,434,433.75], +3.64%
> [pulsar]: [2392,2425,2408.50] -> [2507,2540,2521.00], +4.67%
> [desktop] blur: [326,326,326.00] -> [423,425,424.00], +30.06%
> [desktop] shadow: [1067,1073,1070.00] -> [1189,1219,1203.00], +12.43%
> [buffer] map (non-interleave): [204,208,206.00] -> [205,207,206.00], +0.00%
> [buffer] subdata (non-interleave): [202,206,204.00] -> [207,208,207.25], +1.59%
> [buffer] map (interleave): [324,330,327.00] -> [321,323,322.50], -1.38%
> [ideas]: [577,580,578.50] -> [559,563,560.75], -3.07%
> [jellyfish]: [760,760,760.00] -> [800,807,804.50], +5.86%
> [terrain]: [56,57,56.50] -> [58,61,60.25], +6.64%
> [shadow]: [1169,1175,1172.00] -> [1387,1395,1391.75], +18.75%
> [refract]: [163,163,163.00] -> [174,177,176.00], +7.98%
> [conditionals] 0/0: [2678,2702,2690.00] -> [2788,2863,2829.75], +5.20%
> [conditionals] 5/0: [1934,1934,1934.00] -> [2194,2201,2197.25], +13.61%
> [conditionals] 0/5: [2679,2705,2692.00] -> [2799,2842,2819.75], +4.75%
> [function] low: [2384,2387,2385.50] -> [2565,2596,2578.75], +8.10%
> [function] medium: [1501,1502,1501.50] -> [1669,1677,1674.25], +11.51%
> [loop] fragment-loop=false: [2351,2355,2353.00] -> [2558,2573,2565.75], +9.04%
> [loop] fragment-uniform=false: [2354,2359,2356.50] -> [2553,2576,2562.00], +8.72%
> [loop] fragment-uniform=true: [1562,1562,1562.00] -> [1746,1752,1749.50], +12.00%
> 

After a few more runs on my side, I can say that scenes with relatively
high scores are just too erratic to be a useful comparison point
(significant diffs between runs on the same setup). The most
interesting ones are probably the ones with lower FPS (terrain, refract,
...), and on some of those, I can definitely see an improvement
(terrain, for instance, seems to get a 40+% boost on my rk3588 setup).
I've also run gfxbench(gl_manhattan), and got a reproducible 6-ish %
improvement there. So yeah, I confirm the container unwrapping is
helping some GL workloads, and for those which are not helped, I
couldn't spot a diff above the usual noise we see between runs.
