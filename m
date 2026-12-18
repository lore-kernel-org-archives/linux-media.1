Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602725;
	b=WGVPW2kk0F5x+X0Cl0BvfTyfPRoWsnEUwaGat5xV7jL84nioIRDDX1TEX7aptamxB/BI
	 XvRRht7nvyACORgap6kfWn3wOMyvfZo6w0BjVP1bybgedY0lXnxyBXUo+tL5uF9B4uW3i
	 imqLaxj+BMix++tTgXhN/pyJbZZ6A2+bW9oZ7+d/bRejruuO03br+9bS6JdqpIxQJixZh
	 cCE8WuO8mSK/klP0SMeVmlQDWH2kISBaXbq4KYjZ2CMJgoLsBWNeXADEz2EAB8EfcelqT
	 Xbzl4rrk3JX93Rp7ZAS0d6h4+Hmy8xOW7jgrrUanttNz+0msI+VsVk2I3sWV/ZVxTNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wxuxyKD8RetN/IMtzNWR3TCHEB4XcFZUW/lrqOzsFgk=;
	b=QFT/fR2nv9FEOLRqSjUAYVCQCTGYn8bHhLHkQYSuiVEvj97yBjY+C1/2plUjP7iTvh5I
	 014o3ueTUa/zmfJX7zESG8qKBF6YR5O6DiKNlxjFvy5oVRSwRHaWNAi5oLdsnVsbzTlsh
	 NDGWH7jV9iRGqIhnYDDTLpwR0+lpaDbgJDSpQ7UaJt25PlbVDxYpSkuEqd8yfd73XjVEw
	 LqF5AtlHyuwWXx02tPuuO9PUtuuXr+qB0xLI/to7DJ1OqvBn0TphRRkURgr7W21+DRKHR
	 aiWzbtDUNcJuVyQrCFWU36QTI5awTieKfCyhLhMM153VQh/6i8zk/gwpRRR68JO3fog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TETiROHi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nffb5li3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0D7606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0D7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TETiROHi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nffb5li3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnAw3235499
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wxuxyKD8RetN/IMtzNWR3T
	CHEB4XcFZUW/lrqOzsFgk=; b=TETiROHiGFKaE3/1m1sK5+lVGn/bP33rYRefeH
	R0M4mH/u9ScgqAckS8NT45+sbzDm0YH3jWzzNqVqwP9QIco4adBnoAFuKlPuewY+
	sY+pTZIgC6b61PuALd99xBTdBkrH3Irr6wJ6Cppz1YzbIVSnNT8obpKjIGji880f
	Z3m30neuEb+0baW0F/9XSoONpnaB4UcBIquFHg55Adi0OApAY03mCilk3faGsdnR
	QTuzl3f119oHIqEgFGOrnSp6k3xBoiFZcVfW9tMYeV+JlYVPMzVW8QXBz3jyS6O6
	CAzhhlMmcUopPs9TzAxNCmY/hYaKQeH6qnpwATYbSJtW1Xuw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2rygwmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 14:05:17 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd75cad546so283951137.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 06:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602717; x=1798207517; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wxuxyKD8RetN/IMtzNWR3TCHEB4XcFZUW/lrqOzsFgk=;
        b=Nffb5li3Qy1TQcYCDY+mJhOkhhMd56VzrRaB128gzBbvzaEDRMmNxTA1isG6yMtxt3
         4dLmxDKHc1qMlYgtqsu+P1Lfs95847932Fwp0R3Y7DLb2BdEq0k62T07j9jPDmYDnW4v
         2gM0unX96T2m6ps+lVnGCc+zm/NHPyQ3smztfhktSaiWb/ntBkdFARB4oATrWVMMCCpx
         Ij1Iga/9IB5QKdT3qaMnfKnVtsgDT0umKn5Tc+kwo3ORV3kAric9ZHeQSwfNfvunlutj
         DO80804cn8s3SaKq8QIDNinecf/rUwkgfY+8GMeD1GpGLEyEUwhmRvIji4TcFau5a0b3
         YeYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602717; x=1798207517;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wxuxyKD8RetN/IMtzNWR3TCHEB4XcFZUW/lrqOzsFgk=;
        b=kquiz+hgcP5XsDeZaDmdr0EI3GAgXX2rouk5KXKh1NhU4tiXpVq7Ot8mg7S60Nw9JV
         mEpaM9Tg0Y8zqVx0chhJuLXt83zYKGquZunEsKKuaJ7qS1KiIJlVEsVJk9wfkjTtwtCu
         73kE69XAiBR82jVUe+2WJjuxXy6TuPkoE7Ozx2RsjGIgTWtRlcpd//HNPsF6emPXAwgs
         H9kH6lb7KGCj3kfNNWYHdrxpnRB78i7jK7ZRaivSSMbgaNGywSxWYX/aEA36f8kCh3Rx
         Tm7euNyZQWsQZ7zDQMAj9N/flCC7KkTHQoHxhzpuFCRDlft4Pt+VEUxWDNvchVCDPaxr
         7Vlw==
X-Forwarded-Encrypted: i=1; AL+hErEkq1iinBPVcEu5CVkh7vf7J68/I6zh0KQZldPjikZcIqOrLRPTVPzpDIehP+VAP5wfby4dzC43cF+10Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/MKPFRBBPnlPk1ruTFXGrgs6AHCawOtrHqIm8Q0dEOYeOLLpT
	tx2waSegABO7Hkheusvpyc6lLG5++jt2QcnhMJYIpDxFUiNcJ0lJk6RZK57eLIDCWs/Pm5VRch/
	+DnkF8vODl/+rom2FYQEkHpqf1AQSwz6H19ZY0oYvQWzjDRXi3V/49Ghj8ZcQLhLHJw==
X-Gm-Gg: AZFdTZdmbjKA38Q4C1vNsCsWr6D4CaCHKnALti2CWj0+fscA3DuRxUy13al91dGrc+i
	ssw6azsHdHbY2d5bY+RsAE9UysmeQk0MYNIc+a5/tzYqixuL5RHq2E3m5jvGj/gpjEloTA8u+Nw
	TYzn1GizFfjI3aIjNBMSLp2VZC2RkxqvQLuEu+OY25WYot1ZNGhRIrSlNxvD0oMVAJAdarJmhyY
	itZ6d5nYMr9AmYpzAEMyIofWLlZB+auhYPaMh4/CAAm+n1qAIggQCHnzWEbcObaDOYgv0GsdYcR
	rfPjSxCXk8ZLKJt8T2P4h9ybLX/VSMwWlwxa3ICtWtOS8F3Cm4WQT/OGDRZAoKEnvphEJjbShjD
	8zNs7WWpOBsNbU7u6KryQtupxV9+xgxELvLjpARJ8bXIg0Zy4HKIxwMScqpI8a2Ebi5Ut0DFZMj
	iSmTHzh0NwHEOcTnew4mMKilgZZOm2tq17OzCjNYbnnrUlIOqL8j1DtGJa8WNzOY+9O4adoC+N
X-Received: by 2002:a05:6102:162b:b0:7dd:7e4d:92f6 with SMTP id ada2fe7eead31-7dd7e4d9433mr681633137.23.1797602716947;
        Fri, 18 Dec 2026 06:05:16 -0800 (PST)
X-Received: by 2002:a05:6102:162b:b0:7dd:7e4d:92f6 with SMTP id ada2fe7eead31-7dd7e4d9433mr681558137.23.1797602716409;
        Fri, 18 Dec 2026 06:05:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/8] media: add CI for V4L2 M2M decoders
Date: Fri, 18 Dec 2026 16:04:47 +0200
Message-Id: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIA9JWsC/3WQ3U6EMBCFX4X02kmmLS0tr2L2oj9TrFpYKRCTz
 b67yJLohV6e5Hznm8yNVZozVdY3NzbTlmuexj3wp4aFFzcOBDnumQkUmguuoVDMDkIG7yoBqui
 llNo417Gduc6U8uex93x55Lr6VwrL98jZmOlj3UXLo/bj6ZvDgtxCqcVYa2Afg/A+hbcKWiqFy
 vjgPPYbZ78vPEnBu4PYUQ0bjWsFGaxPZD2GpP6jUEGec4WBRg7H+dCh6HRMFCyafhN/y8zpGOD
 q5gLkUJjWEncoT9XxozCVkpe+SSStVwkVYmtsjIZIGu9aF3lrA8mIhqc2OXa5378Awwp1rpgBA
 AA=
X-Change-ID: 20261216-media-ci-base-05db33368aa7
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9695;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uRHvFRXxVrPtGTQExBxUxWEQKytDKzPwyFOf5xiHqs0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2Ps5K8su3b80GkBxpzW3Zm2sl29kHIfyiLb
 2NZUs7zvEyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9jwAKCRCLPIo+Aiko
 1WRMCACuWW1I3eEnwy4vGciNG0FOBvGD9f9PJOIU8PubBfaq54o8IcA5hiw+IJDw6RqCaN0Wg2H
 TXQ1n7OXtfUlPIkylbaftelPuqwjZTn8mkPVKXuWv0XPR+rfU70WAx2tXP9lwjQUN42c15bOlMq
 uxZpC/GBzeF87lrnteXhmpkBzsaQVEeOwzMRrzX+2DTz7b7blfzw72egX96CSb1wszWkvciqx7H
 R6LvclRg/1jt+TyhfRF2jBWo7IXY0QBVyDhAxaAEECv8SAg71wX0mxqH28I8pd33zSrHBJJqcAP
 6xG1pgO5SPNp1SHklfHENUhmQZlTYMvsQGiPK12jE16Rdxul
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: gSKUF3AE1lyDimHeWcnrk9ASiiLxCPA2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXxYl/dA3f5vy3
 C9v8Y5RQMbOwgFyajeD14h1KIbclQLg0BnL+v1DsWayOzWXVOJ+NxpDWg7qJOa6vxFI67l6X3mx
 4pQ8YQmgK+qg31npIstGtZXOeAwOFdSAg42xJUw6iijgJ4hX9FlqXjt0OSvnFMX9TfhmF135UgW
 axNSNqVr46S9Vw5i7OIOMy2/AGJDznhTLIWxNlG4xQZn/ZTSXhttCHi1GbiIgRqA4brbJ1Wiyyg
 ZQiQshLnF5FTArGUMLQlNPRjOcjykMx/ZUZhR+cM65UEUu2aTwM16gO85cJe3FRq5wS5fMFnqKD
 l59TyaQvCZ3Nr6WceZPAGACMlsTa1vdadSGst+aJODTxQYk3PChJQ46pe+N6ZTrsx97Ug+dr8hE
 PpbvteoM9haFLwTW1BX7FrOX2xWyEtTQyy60Var8ON4RTWw9KwWHtzlZDFdMrGibvAIJV2o2/z4
 oA5tmUoI3DG5vO/Y1+Q==
X-Proofpoint-ORIG-GUID: gSKUF3AE1lyDimHeWcnrk9ASiiLxCPA2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfXzR2BH59khZYl
 RNq+A1Z7pEOz2JeC3aQ2hAnP5xdS6Tc0diwrhFsrRSIRoENiBGnyk1uu1jeoe0zSeZj9z5es+rY
 aXOto87nhJfpjzWH/gPelcLktTTJwHc=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b253d9d cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=K54USakIv08DUFsc5NIA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180055

V4L2 M2M decoder drivers have no automated testing on real hardware, so
their regressions are found by hand, if at all. DRM has been running IGT
on boards in the freedesktop.org farms for a while through
drivers/gpu/drm/ci. This series does the same for the media decoders: it
adds drivers/media/ci, which builds the kernel, boots it on boards in the
Collabora, Qualcomm and CI-tron farms and runs the fluster conformance
suites through GStreamer and FFmpeg, with deqp-runner comparing the
results against expectations kept in the tree.

Each stateful decoder has two jobs, one for GStreamer and one for FFmpeg.
Both fail the pipeline on an unexpected result, a firmware crash or an
IOMMU fault, except for FFmpeg on db410c, db820c and sc7180: there the
firmware crashes at random or too many results still change from run to
run. Stateless decoders only run through GStreamer.

The series depends on four other series, which the expectations were
recorded with:

- "media: iris: fix decoder firmware crashes and stalls" [1]: without it
  an iris firmware crash or stall breaks every test after it. v1 crashes
  the firmware on some 10-bit HEVC vectors under FFmpeg, so v2 is needed.
- "arm64: qcom: msm8996: vote CX for the video codec" [2], which makes
  the venus core clock on db820c reach its full rate with a matching CX
  corner.
- "clk: qcom: several fixes for stability on MSM8996/98 platforms" [3],
  already in linux-next through the Qualcomm tree, without which db820c
  is not stable enough to run the suites.
- "media: venus: fix stale deferred buffers and add G_PARM to the
  decoder" [4], whose deferred-buffer fix keeps the venus jobs from
  hitting vb2 warnings and oopses when streams stop.

The series is ordered as follows:

- The CI itself and its documentation.
- The boards, one per patch: iris (sm8350, sm8650, qrb2210-rb1), Hantro
  G1 and rkvdec (rk3288) and venus (db410c, db820c, sc7180).

Every hardware job was run four times in
https://gitlab.freedesktop.org/lumag/media-kernel/-/pipelines/1825055.
The two GStreamer flakes it found on sm8350 are now in the expectations.
The sm8650 and db820c jobs failed there only because of a lockdep splat
during boot, with no unexpected decoding results.

I have added myself as the maintainer of the media CI, but I would be
happy to co-maintain it with the main CI engineers.

[1] https://lore.kernel.org/all/20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20261019-msm8998-fix-clocks-v1-0-370949e4d8a0@oss.qualcomm.com/
[4] https://lore.kernel.org/all/20261218-venus-g-parm-v1-0-17d9e7dda228@oss.qualcomm.com/

---
Dmitry Baryshkov (8):
      media: ci: add fluster conformance testing for V4L2 M2M decoders
      Documentation: media: document the V4L2 decoder CI
      media: ci: test iris on sm8350-hdk
      media: ci: test iris on sm8650-hdk
      media: ci: test Hantro G1 and rkvdec on rk3288-veyron-jaq
      media: ci: test iris on qrb2210-rb1
      media: ci: test venus on db410c and db820c
      media: ci: test venus on sc7180

 .../driver-api/media/automated-testing.rst         | 122 +++++
 Documentation/driver-api/media/index.rst           |   1 +
 MAINTAINERS                                        |   8 +
 drivers/media/ci/arm.config                        |  16 +
 drivers/media/ci/arm64.config                      |  74 +++
 drivers/media/ci/build.sh                          |  98 ++++
 drivers/media/ci/build.yml                         | 140 +++++
 drivers/media/ci/container.yml                     | 196 +++++++
 drivers/media/ci/container/build-fluster.sh        |  76 +++
 drivers/media/ci/container/build-gstreamer.sh      |  95 ++++
 drivers/media/ci/fluster_kmsg.py                   |  75 +++
 drivers/media/ci/fluster_runner.sh                 | 193 +++++++
 drivers/media/ci/gitlab-ci.yml                     | 372 +++++++++++++
 drivers/media/ci/hooks/qcom-iris.sh                |  29 +
 drivers/media/ci/hooks/qcom-venus.sh               |   7 +
 drivers/media/ci/image-tags.yml                    |  21 +
 drivers/media/ci/lava-submit.sh                    | 117 ++++
 drivers/media/ci/suites/fluster-msm8916.toml       |  13 +
 drivers/media/ci/suites/fluster-msm8996.toml       |  17 +
 drivers/media/ci/suites/fluster-qcm2290-gen1.toml  |  13 +
 drivers/media/ci/suites/fluster-qcm2290-gen2.toml  |  13 +
 drivers/media/ci/suites/fluster-rk3288-g1.toml     |   9 +
 drivers/media/ci/suites/fluster-rk3288-vdec.toml   |   7 +
 drivers/media/ci/suites/fluster-sc7180-venus.toml  |  17 +
 drivers/media/ci/suites/fluster-sm8350.toml        |  13 +
 drivers/media/ci/suites/fluster-sm8650.toml        |  14 +
 drivers/media/ci/test.yml                          | 306 +++++++++++
 .../media/ci/xfails/hantro-vpu-g1-rk3288-fails.txt |  86 +++
 .../xfails/qcom-iris-ar50lt-gen1-qcm2290-fails.txt | 473 +++++++++++++++++
 .../qcom-iris-ar50lt-gen1-qcm2290-flakes.txt       |  17 +
 .../xfails/qcom-iris-ar50lt-gen1-qcm2290-skips.txt |  14 +
 .../xfails/qcom-iris-ar50lt-gen2-qcm2290-fails.txt | 395 ++++++++++++++
 .../qcom-iris-ar50lt-gen2-qcm2290-flakes.txt       |  17 +
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-fails.txt  | 298 +++++++++++
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-flakes.txt |  77 +++
 .../ci/xfails/qcom-iris-vpu20-p4-sm8350-skips.txt  |  21 +
 .../ci/xfails/qcom-iris-vpu33-p4-sm8650-fails.txt  | 284 ++++++++++
 .../ci/xfails/qcom-iris-vpu33-p4-sm8650-flakes.txt | 129 +++++
 .../ci/xfails/qcom-iris-vpu33-p4-sm8650-skips.txt  |  60 +++
 .../ci/xfails/qcom-venus-v1.8-msm8916-fails.txt    | 259 +++++++++
 .../ci/xfails/qcom-venus-v1.8-msm8916-flakes.txt   |  31 ++
 .../ci/xfails/qcom-venus-v1.8-msm8916-skips.txt    |  21 +
 .../ci/xfails/qcom-venus-v4.2-msm8996-fails.txt    | 365 +++++++++++++
 .../ci/xfails/qcom-venus-v4.2-msm8996-flakes.txt   |  98 ++++
 .../ci/xfails/qcom-venus-v4.2-msm8996-skips.txt    |  21 +
 .../ci/xfails/qcom-venus-v5.4-sc7180-fails.txt     | 587 +++++++++++++++++++++
 .../ci/xfails/qcom-venus-v5.4-sc7180-flakes.txt    | 315 +++++++++++
 .../media/ci/xfails/rkvdec-vdec-rk3288-fails.txt   |  10 +
 48 files changed, 5640 insertions(+)
---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261216-media-ci-base-05db33368aa7
prerequisite-change-id: 20261019-msm8998-fix-clocks-6355058bcab0:v1
prerequisite-patch-id: eed6bda66f070257be14a25c0f686d6b8a16a6d5
prerequisite-patch-id: 47f2f5e6a2faa745975f96e0c12b3846017f3694
prerequisite-patch-id: edf604c59d7cafc28ade115bc6d78a49e4065388
prerequisite-patch-id: 32d783a247a7074bd64292b4e12f00ed56e9e72f
prerequisite-patch-id: 356a9df1ffe9b5e93e2d8bcacfa0880a8c1d9fb1
prerequisite-patch-id: 04ca93e1a752d82e908a350ea218b8160b3608ea
prerequisite-patch-id: f6dea2606c36d559b45b78eefb55cb0d5d91d71c
prerequisite-patch-id: 886f0939cf9926ea26e0f45efc5276f15a36957a
prerequisite-patch-id: 958cc4163ed1a576c5ef870882f0d110f9994fb5
prerequisite-patch-id: b7eb8ae735b1bdbba02862bc76ecd57cce6bc942
prerequisite-change-id: 20261217-fix-8996-venus-3c9bfe9b0cf5:v1
prerequisite-patch-id: 8355cf89fb2ae8573bd03b405927fb75875642cc
prerequisite-patch-id: 68eb467b49e70bcbecdefa7a9b30d96bf835372b
prerequisite-patch-id: 1bd425a1c3bdbed1c298c0e5ed27a9a7c77e3ee6
prerequisite-patch-id: c6f092f967cfb40cc6f04a072b73ca0f32ce78d2
prerequisite-patch-id: c0e9ceb1f8509e3cfb0944e69ec89f13f660383e
prerequisite-patch-id: dc63c5082420d901935945211083cc9debfee91d
prerequisite-patch-id: f77101e461f394b27ac436855ae19a22ce5188b9
prerequisite-change-id: 20261205-iris-gen1-fixes-70276dfec908:v2
prerequisite-patch-id: ae1109a67ca47e49535037c3480e470e4ffa0828
prerequisite-patch-id: a6f460d99e02b120f459c892256891bba797be3c
prerequisite-patch-id: c9a8d21cdd13ac15501a46b6e3853d6540491bf9
prerequisite-patch-id: 4a063884051020d510b6ee6b3ae5468b34939fe2
prerequisite-patch-id: 966b687c59d5da304dd53a6997bfd3d4e758fd1c
prerequisite-patch-id: 21cfd212754b86d40c159bffe626adc36a2b2f79
prerequisite-patch-id: 48ad18b8f7bccac0e791642ecc92faa0f549a9d6
prerequisite-patch-id: 5ccb196f1ae71a9ac0d8e729989c3dd77e40bc64
prerequisite-patch-id: fb12f270063e44f43a88bc9ebbad81dd43113437
prerequisite-patch-id: 0ed59576aa4ff5538feb98c55e60af6d61f75972
prerequisite-patch-id: 6244db182cdc1b74c7d8cb058a6eaf76b663079e
prerequisite-patch-id: ea1bf5cda00a2eae45b802da82be895568f76908
prerequisite-patch-id: d92da75989dc95d67503f5af791c143dfab63255
prerequisite-patch-id: 53ca60cdb9707a49c90c9f6d6c65c54399cc778e
prerequisite-patch-id: 64391f09af2960f7e95ba01e2075d8adbb05174f
prerequisite-patch-id: d1b7d395b566ae26a915e2a2a7d44c34c744ec19
prerequisite-patch-id: 2472df36c2e40606cc50d18c6c86587dc9807b6f
prerequisite-patch-id: 977b3bb30bf2c4970aea7d324121ebb84189f9f3
prerequisite-patch-id: e574bf2591de34004cfde5b743cdc3215de5ade6
prerequisite-patch-id: 4e2b2d811bcb4014f943deecda5fbe04daddbbfa
prerequisite-patch-id: d7b61e259222a9cfbd36bc0b2416e800220d3521
prerequisite-patch-id: 844246024aab22adeef9e64e495a20647478503d
prerequisite-patch-id: e3dddf14d00d6b80557f40db159f8b7d4195d1c1
prerequisite-patch-id: 00aba5bfdb54b608ff74c0d5dfa05539efc96626
prerequisite-patch-id: 2da1c115d9e9436b7b6767c868b30c5ea245703d
prerequisite-patch-id: 9706ba86475e6be25109813a514817744c033854
prerequisite-change-id: 20261218-venus-g-parm-ea02849e1a03:v1
prerequisite-patch-id: b1f3665c947f3b157ed6dc1e6f5a73f01707b59c
prerequisite-patch-id: 9888b44910fc67ec36b25e2f85ae773e1c4276e4

Best regards,
--  
With best wishes
Dmitry

