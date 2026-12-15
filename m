Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370043;
	b=DuQETTw/hadn2EH0fStIBSKDmUN2x3MIQJP0kjE/dDPw19ZrJU1oXuF2Vul61xPsTB/K
	 P2mL3UgPPA5g+5dYNdQyqCLJ6o+onMfsODidO49Maa5eHv1DOH+7YrgbB2boh8cG5QIiL
	 ntOWMD+iburLVLJtsRHbepF3hYBI44aB6zBxlzrOruuPpyON8d6bzGhKfjbRM/55VQvax
	 MlMFTQ7QZSR51N6LzSs2COvKGIRiFQk9wqHtxnWJX3QQ36Ai8NKroD2DdfWoNQDCQfRRo
	 S18+20/LWw7eH/9m5Xf/iYAw1vRS0dxv2CNk8RZt2ELeouVmYe/OYbMt1CuLiJzKBvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370043;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EC/O2f1YsOg+J8L5kDl5GHioldN2eUdL6fv3fTxsnNo=;
	b=uaH157fSsoSOa6BUAvVOpKzZaOnCq7GivPVimMD3VwT5n/h3DW3zORQtC4+6sbesf3JA
	 oZSYBw86lohFAqius7txkqSvjkaRhoMo1m48l3WwFeOs8G8i6we5ltrlPM1l/2XMejJUd
	 rIB1zdl6uBDktO1hGuvpyC/VznDm7SWzFYiRxDTf7bDY8fjvlVb+dNDAEan7GZpWfaeHj
	 TPYOCs5Wbd/9HteInQuV+0iEDuVJZ9kGz+1LfrLWfsBF7t60sfwe0jv2YioySQkUdnLSP
	 gl2vHfJLOVhBRQluYa2nro5uVw+dIz+1rv4ebO8lRdV/prkmgEdPKrkAEeAwmY43LAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b="5RfuBp/t";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rBWDariJ;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0D9606A31D
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 21:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B0D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=5RfuBp/t;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rBWDariJ
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 9237E1D000B8
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 16:27:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 15 Dec 2026 16:27:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797370042;
	 x=1797456442; bh=EC/O2f1YsOg+J8L5kDl5GHioldN2eUdL6fv3fTxsnNo=; b=
	5RfuBp/t7QhuiqovXooqVyzc6Vx/9s6DCCOedH0zXkoB9sSBYtyB+wGkYfjLaoy7
	HJECJvw7fzhYsnKxtzFl/LGjCgKxDWUwgUqeNTXCo0m2K3gC5Rpak/4rsRWCWSHu
	MGgkuyAxFPlAYY4a3X74NPWYy8HrzdFtOV49i09Qc2zDedQvQi1Po+NyljZu4nYC
	TYliltww7kaONQGstOmH0bjpnyUZEmRzQ6vruWC2bi77q3RnvSgdNqmhy32il4CV
	41Zqug8hiHPfItTIMZ2j6m76b7O9GIlUPLVoN6UhsFq9KkVgTZZ59/qHIM5EP+0i
	lxNr0A4P8LggRkzFSYHcRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797370042; x=
	1797456442; bh=EC/O2f1YsOg+J8L5kDl5GHioldN2eUdL6fv3fTxsnNo=; b=r
	BWDariJ5R369BiVfwiPPCrjF2P8+GuMUPR2heJxniTnk7wO9M5bnJQRITtqFbdMf
	zGQAFHvagdho1FJ/gNKHBMxZObur+0wVF2pD1QwgNs9/YubpvZhuYvJtE1/hsKNj
	dAVBqHJfyP+jJBA8cIcauFCdQQrlck3tw4U/nEBRkChoqdDTNKaGDhQ//wf9crs8
	wyBbSjm8cxvo0/pHYVcbOuxlyUq2BI6IOyqkjz1gs3sA9G1R2toPT2RlJQBVoLdL
	XcO6vmiikn4lWBAuxn4PE7DsJf5IRMa+rekx67lNLXNMPSJWcUEOCbZR5HjjAJPl
	LICClbqSvm606Wrzgv0Ug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797370042; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:y5rYs2z+N2/Dax9sw07vCpIDdBwTbm6DR9+rikW04auM6ay
	qhwm8wjZO69UNUIbKi+GB7a5zKQFG2MpVDGTpVO6ITQoMoouagobFGd3xNSep/9e
	nmvamOV5OfXhpZ8hSBGFExRy+qlZXP9Vm1s2ItdWheG+BOova5cUSjPSZs6kYQFB
	E7DyfT87N05HudNvdznymHJMs9UKqFAmjB+Fy2PA7tpUzvftQv6PkB19e5NZ8XY2
	ZVsOy3z14P7n9tBFszDYFKAxEUdhB65MxirBfoInkDuZZRbVoxR4ugF7/KMiKgnj
	FOz3JDtF2Mg9WjWosZLh2U/ko6VPcBhIsdAGfKQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:smTZAajHuEnl/a5299d7Bq/8DOd7zrPil9DDBLwXmIM=:7w+5qtL0rIvHivfzijmFe3n9zSJhR22Ilzt4F63Fins=;
X-ME-Sender: <xms:urAha11kI2WRlro7ygLawBQW0JAzU0Dl63QRBqTNS6WtDyebfBM_QA>
    <xme:urAha55XGeFVO9KhlJ3CY2ZgPyV2EH6pUK3ozWVAN0r6jvj_qDVQ46odntjHvJthW
    vabY0ftYEc8EXfhMQcBsP1znPlpW8c7HA4DBOXpqXKDJWvYQun2OT_W>
X-ME-Received: <xmr:urAhawV4axOcbBRUw4D0pTOC6goVNr0daW4vxq71kVZJzj4jaTXlbnTCze8QHIyliGOwXXBnkJheiTTT1o-Ub-X6gmMHL-g>
X-ME-Proxy-Cause: dmFkZTExroiPXFrKZDgpPQmc6cflCMxQcZg30oWYgzo9cpDCDeiONhO7cKYWAFMIi9pwEY
    HuZIyry9+pZGumtUb8xB4jnLIZsYRPiCGOC0H+5zb6NJtkpGJKIddclnm75njZ5sYB5EPg
    Fvya9meVJjG6zfT/hpXwO/smyrtjSxdlcs9Km8jHBWMiMkVf288w/6Y9QCouNL4B9rBwNU
    DPcnHhtctWwr4xuuP92Mf/buvokKEeYEPZLcouy+VVqrsnVvhYkND+ictE/8QeR2TqBXuI
    wa4//k3+IkxGqZxabS1RqS18vEIE4Mdq45KJgwvyQajCC61vLulT6ruC6w5KEQrOWsIZoz
    b0fFoqp0EFtoYzZVtgn/AWFqsumhwmb9SsgSnDGwcsX0KvHuoq8CIrKOHEwNu0xv6QgLWo
    oDwj2RPHPfyH+XXzo2imaCTzhfW/X4RiN65T+pPgRoyu3wn0kQj3AaZ3a1v1hwTmV6aYOL
    jLUclMOnjjAda92iKntt/jUrIORt9tErYqlsiVvzGeY6I5p9lVVXn+YSkVMyMWY0WZB9oe
    wVzx27hpIt9xFlKMG13PZw5rz6U0wnZnVe8txbTEjvG/fosEzGlHj6CFOaEHMTxkVnTMY7
    VAfQb+uHtsVovNRQWbAc9fK9b+28Vw70XD1kdBDpeZZgNp3LfsfV6yXsjCdw
X-ME-Proxy: <xmx:urAhawDmyBvwTpwwaRxSl0IbxzAHsskqeOi1-Ppo17HP9A67yQs2vQ>
    <xmx:urAha34BGeP_rXQnitFQWL6TNF_xJDFvh-vByFcqqfklbWp9ni_lrQ>
    <xmx:urAhazy9UegzR-N5V8N7vX15L7Tatrpul_cfslrnLA2U-IoYFzHgHw>
    <xmx:urAha2wNNHlf5xM1VO68NbhNp5Y_sY72D1XdQbyXb-fLy0ODpDwA0w>
    <xmx:urAhawVNTKDzrkVu2rwHum1Ikam11R42gJ0Iq-lvJEWo9I3LyY78eBXR>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 16:27:21 -0500 (EST)
From: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: linux-media@vger.kernel.org,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Subject: [raw2rgbpnm PATCH 4/4] Add help printout for --stride option
Date: Tue, 15 Dec 2026 22:26:27 +0100
Message-ID: <20261215212627.3703393-5-niklas.soderlund+renesas@ragnatech.se>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>
References: <20261215212627.3703393-1-niklas.soderlund+renesas@ragnatech.se>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When adding the --stride option it was left out of the help message, add
it.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
 raw2rgbpnm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
index 98fbae92ca64..414f0d0f1c03 100644
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -1104,6 +1104,7 @@ int main(int argc, char *argv[])
 			       "--help, -h                Show this help\n"
 			       "--high-bits, -g           Use high bits for Bayer RAW 10 data\n"
 			       "--size, -s <XxY>          Specify image size\n"
+			       "--stride, -S <stride>     Specify image stride (data + padding)\n"
 			       "--swap-rb, -w             Swap R and B channels\n",
 			       progname, argv[0]);
 			exit(0);
-- 
2.56.1

