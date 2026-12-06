Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.82.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585208;
	b=RsZCGAab5rbStxd2y9z4Lb95JI/ofnTDf8ECyclBkE1QoU3KwBTUOOov5+u3kC+2feIs
	 0hQ54B72ZsKLz/uP51JqSe0HUdwhoxJGqEksSB8Thp+E4zowXBpYp7yiUDfLKTqxaBaYY
	 7PrAed/q46CQsjEmA0o9PBmekfpL1aOOIDm/tbh4odRqndwB7maR8dqCO9bCw6fWY25wM
	 amwD1lV6BANLa46gBc+Tu+l63Imh4NA8zWwxdZKPWjR1H7DBozs3gjpdfM/wrD/JqZhXb
	 HcPtUygNRfJcz+OwRzihmd6pN4rdFe19QM59103sgT7GZwubyt82Xr3I23shBhQFlsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585208;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:References;
	bh=fgmsonItgQIoeAamJQDoKc7D6itTqWk1I/3LflPfjH4=;
	b=5a6ch+Sf0Acn9LQy1SFKQpJdqjBurxfy6/zuKThuboLUVe9xwec5SnXiEQpfT6D/Go+b
	 7LD043y/WCXr1la6JZZKdW6jUwFjIN7S08+wcnQ+MFUklywp8jmcfw5JblBXfNfydvD7W
	 j5JJv1Wh6qHm+/G9vPh1zM1sWPhnpCUw5XIjc+eTxFvZZkXRaNUKtdXbjDtVP1DhMsckS
	 28p5CscH7HojRKSC7trxIIHYdY1L1N7DSAmkTqq4wKpcDp1MpRqSfWYIjVtiak5oByUDr
	 84yT8m/HTdkDEnljJaDAFifWc41znMNzAqlrMAtv6K2rD9eLxmOOFUw/rbRX5Qpm5Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.co.uk;
	spf=pass smtp.mailfrom=yahoo.co.uk;
	dkim=pass header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=Y+oArgIn;
	arc=none smtp.remote-ip=34.2.82.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe1-0017.asd.mail.yahoo.com [34.2.82.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09D6606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 19:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=Y+oArgIn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s2048; t=1796585205; bh=fgmsonItgQIoeAamJQDoKc7D6itTqWk1I/3LflPfjH4=; h=From:To:Cc:Subject:Date:References:From:Subject:Reply-To:Content-Type; b=Y+oArgInrqwfHgt0ny1wrSz/qK4FQ69YOdM6DgvA6veut1pxA8MWcWfX1XpMUCWyb+RkgHUdi2FdTJ1kHKdk7yp0Ckt7FPLWHAfyptg2gKk5FX4AC05HHH0MAHj6SsSrjBr9vXb1yUbmR23rqDt088SLia2NMLgVHD9acBkg+xf7/pha/tZFAPhAx3Z/9EWlT/P7It0jF3r39kXsiEuPvwdH2V49lE4CabJ1SlD9HbFDBHlAQ4824YJxDnf01gRmdt/xRsgTon4WkXFSaKMH3UnfbGPK3G+Q8TC9rFm8K8pQMyOg16eMqEOVGggZyijFZRp3WX3HIEyHobGjHTBWoQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796585205; bh=MJ3vHnxvHGuITOGzbWkZsCz0pwdN69LtqMtzpdkJapV=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=Zf+yQkwdNPFBb3dtWV2sL5JZFKu8F0ZoiwDIUvP0vunNPa7K6mLwZh3rtAdIRxAii5s5NuX2PLOJvPvZc1Xh5OJzEiosRwNbuuajZBmHs6T2nVGx8nhAQqs8c406q77g1fuuchXuSz03l82JR30eLjkxPbj3Ku++Ag7iw6w+55KtStJDWjcQYNZ8Z/Rev97lfJ/r2fKkn04XLzut/+NjX8SbVYi23ksCah4Ffh8SqDlnn+6fpYDg8vICVGVl7cnoxbDL83RpbVn7IWFTcBluNsCpRIDAY1XKlYGwrl45mbxbN+hqPW+i6BMa9frZrdzx4bJgH1aGCbFjyA5qtazqYg==
X-YMail-OSG: _dgr02YVM1lo4.DzN.wmZw8QV15dSFD.dqBIsBwRVJiigPyf40EzUDlH82W6OzN
 XnqadnizYP0QXSfp9p5FM0Wl8W2h.12zIbOmTXSnW7hz8m3EoxDKBs8VnY7g6K6ASv7SvrJXuGTk
 toKD.ok4QcvfnQhRBeHqFc_81660.jYRgnGH.zAvdBWYp_C3B5C7uoI.1.fcRy4WmV9KQ5yLN4Lt
 wGrL64AuOLvmkc2Q5d.bCWE9DG9FQjsiuPO20qWabUBDazNdbObdfSPiX8vFMNoADfEjpXCeCHio
 22i2HpPPvWazj8aFYyPXV4Dxa36dcHi6d2suTNm49dli1qDKqtr_RKANkLUBPqXTYjT5dSwQQSxJ
 lPCKAPbj9VzU8DHpMSoLbBBMPDibPqjfoZ.fhK8_93MzT1Gt4EzV_SiOYiS1xP1TaPqNeshRyxja
 8tg2PVZ2s1RJrzYODHT7UFBKgjHGO9lfbceGyltVLT6ggrEi1bDJ.1dCghyGEjfQXL2jropCdbCW
 HAw9k4cEvLjO4vJymuDF98CSMgB_dz3dGd4hWYBV.qWmQS.1Cut4okGM_fQWXSxqgHPNSIOXtkCb
 R7dUnkGNTP7Z4qCHu9jfEic8.NwMTgokBGXSwlBkdGphbpFlfTHdDZyw5Ar8Vc0l2FX5qDHIbkFu
 ojLGikbX2SlurJCkYpTKjY0ZsbClJ1VroOnTZsXmU3GG2BMeOnA0G_rMX9ieFNFyeJHffTBSCnx.
 5hLkogeVl.H1pc_E6pN2bZQ6RXwBbgMxE2u_rNYU16tw4qiXX5TyvXq5BdmQaWeNpLXTpjWR5YVM
 YUFBB76Wg7OyT6U0ISmsB_NwEIvPWeNIPYLy9PsJgbWbpu7AVb5HHbOSA5j1EdUXEBVE1gDvMQTy
 s0HpmIUMTwKiYDcNOC5cZHNSdhpFuYeJAj68b6MFCYmnVWItRZ1iGeSTlrwtlXOfjeRZDklv6flx
 rTTIZaNThsPaQdL4kg3h5MUbnw6dPaS0UPDQh_3fcXtfXT3w1h7aI5il57AIHEkt4hrUs1P0o8X3
 OnF3pOGEQg02rhfAHNfIeN3H_tB9aQoyAsjuJ9eVgi59BtlV4ztbNXfCpDhN_Era.mX7iBEXoeGe
 2m5LQ93kaZCHQVbf72iX7LCp1b.GcbAvwqz5ThGArbUvOfsr28_bFCU3KlLj93v6zc4Tq9aPpTMu
 2INlIgoo1WWwp8dDD_sYzjoglOJlL6Dh0kiSSyOOOhwbh93LwYnR0B0KlEKzc0HInY9vyqXflzMo
 jK653QpAZTxDJxe3u2cbZkWIeZkAt2uuNDlHNeEhuZ54Ssz_p4_VFK.aCSt7AlOLwAW6aJ.Bju2.
 JZM9E2Y5R2N5qWCnIiNgA7KGTmyG5TcHAsZKKCgcXy_X9I6oATx.oRR.Gc011Arq6y0s2e_RFs54
 0lIME7Bg3LdbTThj6oEtWZswQLjgB7YEWcJwZo9fhPmKCpkX94UuN9wF96.XubMifraxlYOND.OM
 GZpPVqmrat.8bbCF_twEGmzU_mp2gHVgy1ksfDHvzKUw8uzWgN6LhpfN9AYZ6YX1jGBaxGOGYI5B
 BJQdFdJoEW4gxDEDIOvsp_E7sIcUXgcVkZcTIDfsWZ59yfZ7dxt2Iu8MYudFP1oNBstFkW8jUwHH
 cWK_8akZE6OsHxtpt1ZT6BXMUFJK85Ed7HJxId2UGUywUTL9bB9k8nQl67xkW49J1rhBJicZoinV
 5fc_vUQ2bOWGjIXoZs5._mmPWLB97AhPxEQHmjjLrqOIUsiT0ddjLer4wRBgMcWjCLZGrFPkQu0t
 DYT_ImBuZf.xgi9fTGxPcDAkuwYT100ltjZBcSIl0f7tzVDIYQ_8gwuVHfFiZFnDED8sOPY_t6xF
 sveLNm8duiXg7IKDstqMpoCZXQQ0CJfucT7nhYcokQwokkLp5eVOc6vH_rMzW1zjtJ4570cAx4CE
 qTFSxXTrJXW2TVQd1HCYzGjMawSsH03H.KoyvdG5f3nabDxbP9yXs4HtW1XupEDGWrFI0G0qffed
 _BgzUnyIkErgCA49FFXliB0XpUFv41wrYG4.vLxfgXnRowDuSzN2afw--
X-Sonic-MF: <zackary12389@yahoo.co.uk>
X-Sonic-ID: 3004f4a4-aeb8-495a-8b0c-130d6249491f
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-101 with HTTP; Sun, 6 Dec 2026 19:26:45 +0000
Received: from dip97.lsn.ir2.yahoo.com ([87.248.99.106])
          by hello (SMTP) with SMTP ID 40bfa106b8f2aeec31b9f2bfada7d1d9;
          Sun, 06 Dec 2026 19:26:43 +0000 (UTC)
From: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
Subject: [PATCH 0/2] media: mn88472: fix PER counting, add DVB-T BER
Date: Sun,  6 Dec 2026 19:26:15 +0000
Message-ID: <20261206192617.189296-1-zackary12389@yahoo.co.uk>
X-Mailer: git-send-email 2.43.0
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
References: <20261206192617.189296-1-zackary12389.ref@yahoo.co.uk>

Two small changes to the MN88472 DVBv5 statistics, found while studying an
Xbox One Digital TV Tuner (045e:02d5: DiB0700 + MN88472 + TDA18250).

Patch 1 fixes block_error growing by 65535 per poll when the demod has
sync but has measured no packets (the PER registers read ff ff 00 00).

Patch 2 reports the DVB-T post-Viterbi bit error counter at 0x9f-0xa3 as
post_bit_error/post_bit_count, the same way mn88473 already does. Benjamin
Larsson found these registers in 2014; his patch used the DVBv3 read_ber()
callback and review asked for DVBv5 statistics.

Testing: Xbox One tuner, Ubuntu kernel 6.8 with the patched module built
out of tree, UK muxes, 10 one-second samples each. Deltas are from the
DVBv5 stats; the raw registers were read over I2C alongside.

  682 MHz DVB-T2, locked, no TS packets (PER regs ff ff 00 00):
    stock:   block_error +1245165, block_count +0 in 10 s
    patched: block counters stay FE_SCALE_NOT_AVAILABLE
  482 MHz DVB-T:  PER 0/9728, BER 0 (0/395639232)
  530 MHz DVB-T2: PER 0/9728, BER not available
  634 MHz DVB-T:  PER 9728/9728, BER 3.92e-2 (15515200/395637600),
                  equal to the BER computed from the raw 0x9f-0xa3 values

Each poll adds the most recent measurement window, and the frontend
thread polls about twice per ~0.9 s window, so the absolute counts are
roughly doubled. The ratios are unaffected. The existing PER code and
mn88473 behave the same way.

Not tested: DVB-C (not available here), and other MN88472 boards such
as the Astrometa DVB-T2 sticks. Both patches only touch code shared by
all boards.

Both patches were drafted with an AI coding assistant (Claude Code) from
register captures taken over I2C on the hardware above. I have reviewed
them and tested them as described.

Zack Eckersley Pallett (2):
  media: mn88472: ignore PER readings with no packets counted
  media: mn88472: implement DVB-T BER statistics

 drivers/media/dvb-frontends/mn88472.c | 39 ++++++++++++++++++++++++---
 1 file changed, 35 insertions(+), 4 deletions(-)

-- 
2.43.0

