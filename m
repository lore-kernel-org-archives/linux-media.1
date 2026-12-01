Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136080;
	b=OFjxdNU+FQt086acU9GEPVDJDVM1bZxlHQsTCnICuFezyNFIj94Jlr64LXdnPn/tsmMt
	 9Sx/B0BWdBGCg+cBnQbWncgqgHkqbcA85VhmbiiLQtdODxE0RFljDP0FntGhinTlDVGSO
	 8MT+MV455eu9QyOdqso30d+k3j3GVRxdA6G/MwtE4fYMItAldEqZhzwIW44lubDPBwUln
	 X/41wPFHkrLNMHcalGGQAoRzG3tGgLH4KhRZuOU/ox3ZzKiXWFGrBDXm8VEOr84ssDgM+
	 SJycR6o0SwoBd3JHKvP+KokVkLnfBE+YJ/LKYCGWUQK4S1UQpDSXCVM4s7ZNcz3kcJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
	b=J4Xx2Dhvn7NAj3Id66wD79O0FqlsY3e3I/BK6U7ptBUva4Bj0Jh/AW803a6tfSpVqOYx
	 EmHR3YRWeJg6Xq24wEqpnxYy1KA968Bag8u0qnNUaeneB1LzjLN64FIFIJYzEPxx1jqVR
	 vVPDla+VtmW7zqZCy0OUfMKwkm2nw6D5tZGq0N0yXTbc7UnkYMZfm0xHll5f/M1zosFkm
	 +5g90rczgmUdQgBDEc+KwmYAlxbTmDA8BjkrFAt9ubgZZ//XgdgIZNa73AJ80uyLYJX8t
	 YlFU+OX+4r4dpx4F7l3g/lLy03FkwJLgxNH6qpqYYnlwTUOXwYUUIiG0GWbdO6uSsuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATYGrrvv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6Ku7bVa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E352606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 14:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E352606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATYGrrvv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6Ku7bVa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1aro006812
	for <linux-media@vger.kernel.org>; Tue, 1 Dec 2026 14:41:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=; b=ATYGrrvvpBzf4coU
	sIDd+1uZWeaESShxgVenyzimWsZfLumL1gFAuk8osXkEh6U0r+8iZ+sguiPHk2Z6
	vzRuxSzk7tbXkOIXs5IktGMYlsoah2jKcOP/t32wKmZvSpWPdy6/OEuRctaqo8qa
	rMg4aI3E6QFLHFxhSOWM0ujjM1MjToCxHHw4VJ/o+cOhJEqP5Jn99J18Brktas3m
	6CUEH/uZjvcmlvyvGhLAsKkj7uBNfQSENG2Z16ONu6f2Ga5jswldzCConQJXW4iq
	vp1B1myxyaCTHcVfmfIrKBz6WM4WEIlUcY2g8cLWa98MuZYolzlmJdaKgt9okvwN
	w94V7g==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1k3m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 14:41:18 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e937c5bd4fso10513646b6e.2
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 06:41:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136078; cv=none;
        d=google.com; s=arc-20260327;
        b=q1JLHnBnwIR3QjyLax11tf4QVnRdE4Gk7ioY3qQMypzQR2G+VIHoTFBkpZi8iqSJqw
         0Q5UC9wSKs3DVT1vMPZrNJ50ak2Bpl5L0qoMWsZZ0W2vbKG6os8N414X/tUIGzrZcsVl
         S5byBwCq0lft6FbBXpzM3wpUuOpgsVxvYrL2nxKMLRPwbsS6DsrFPoQ6wNrAt5mZqjJC
         TO6hzfItORzc5cHJTFJHgP/YuLdpG9Lba+tWSmCmVIQmqWNxkHz/LpWpqPIS4Hz2CuOj
         BGOc/Upmu29bIcav5I7ZbLVqWDSSq/nXQ0ios2Jt+BrTPMEteN/Zp3WrW4Wpqb1s0fRv
         zj2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        fh=7QYSNDjbYzkbgONSYcnRU69YLbP0LzJrq8BvIUKBZ7Y=;
        b=iIycCRY+n/UpitRM38VA3GX4zP/wbFUp9nckA2Q4bqkdck9TcHEqvV8t1g8PbsI0kG
         fak63zFIjnTndq+q3rOz0SwxmiIuDHmp762lSyf/Fko+a3NKlQHrFGKz3RW7hD9JuWML
         f78Ee+rmLX3qDQiHhtPofkVhwzpTpCjk2Z4tqZulwgqVcrg/qdMCx6u+6w4VSWgDUhd3
         V5iPHzMQGxJX2Bl3v0hH9MkyvvrYvKQWPDHXKdF5MmPk22VjTfd4m2+Kg1kKxAp2bCPE
         AaplsvurWldQADI5YMNTzPDgX1Li/6s0rGc0f8k+/7mQrdvzeWyihukS7uvwtdp/UuXa
         DREg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136078; x=1796740878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        b=O6Ku7bVaRHtsoinj2uFyecICHltilmkEdmnPShD0qFXXQIN/6DfVGffMFRwy9dqUeo
         O9iuC6vuuG637zMhWQjBb8UMTFfr1H7n6VZ6YsQgt2PG81jGTCoWvsFmWuL5OzVSCeQt
         Cn138LWk9VYNKAdjcPw2z+IIM0jvj6b4B1PFoxUzzJHaO1W2Xye0lUy5JuVu7iXL6Zqa
         B2kAeGZJH0m36YqtA5JXIgh2LZPX19KWn7Z9UdK/H20Tdi2/e9S9H4vsSh1H7Z6g/XaX
         MSTmtKAHa6qG3Qkp6HbKvYt4cBlWlXlUZ+DkOcUEoVohEshX+wXTBl8RN/0dAex2EDIF
         iFhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136078; x=1796740878;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        b=TYgq94nJH6nPH5IY5ui6r9MlIDpQuSMgogRgJiiWV5zuA8JQSicgE1/1j/Prs8MbRj
         UwwvDmuFTeIzZSKMrs6DLsZ5KRniZovMzE32c98miUWxXvGownusLs0kEX2PwfIG6PuR
         FOuWYeQ3sFy5IfVroQvnCmgWP9kuDUga47+hT22iaIVkukuuB3x0t/8sX+yHxVJNhlAI
         ESm5xoOIANuNuyfQAyzGpuVO/TOsBU/U6jJihECF43tRalGeNSDKnggFc4WXyaCRuPqu
         CWJzTXvfkD9jnI8OGoNMYpJMLdv/AHry69DHQaYr28MCUIa5HgHR3XdLnBvH9Ma3gFXB
         0P9g==
X-Forwarded-Encrypted: i=1; AL+hErFllHoxAD+aRwEjieg6xvUCOB1izaZxyARChsJzU4Mhtx/LolEHC3Ugg13rtcGWOi7E9ihboM7SmBzq6A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZCTD7CzOcTo7Tbt/8y4ciz3QqJAEc8Clxi6knScEWyWVRFZTi
	Ow2y3w70emLzRPsPOWVjKAlusanw7UXJSToq7awbMwb50cuIYL7/ZYax0q8K3qnH5EuDgoS8Dgs
	6MLftyZpSnreTLKZJ/vN1CodD/DfpNqiEq+sfn2C4sLhimfVRp89g5OyE5f4w850wRzZOlm2ga1
	/z59+QT7M1xGEHK5QXVlXfOerYD14DtRTdw+niEUUG
X-Gm-Gg: AZFdTZeCeNrESex8RG+FwmQgm9/f0hopNV0v8KtM45Pnfkx67S+uefOugz0k9UEggdW
	68qBzaJlD3jczCC4vcTUQkqZ+/EH21K8C9GhDMd5g6pk/1Of/nRrjBx77/VIY9Dtdu4FGyaM4m8
	gybdpb5NqnxCAgWT6YkJ4O4HLm2333Z9t5KdE6vqUKtaZ93xTWFdEWaNhwBTQkihpVUxKgb64nE
	YwrJQp5vDfEt/Hg910TWAsR58QY/k1dB3sK4IcBnezZvy5v6/JtOI0lYjCRO7RDeaOjjF8iBl8=
X-Received: by 2002:a05:6808:19a8:b0:56a:716f:e239 with SMTP id 5614622812f47-57a0a10c7c8mr38267285b6e.12.1796136077722;
        Tue, 01 Dec 2026 06:41:17 -0800 (PST)
X-Received: by 2002:a05:6808:19a8:b0:56a:716f:e239 with SMTP id
 5614622812f47-57a0a10c7c8mr38267266b6e.12.1796136077233; Tue, 01 Dec 2026
 06:41:17 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-7-e4b6ad98ce9c@oss.qualcomm.com> <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
In-Reply-To: <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:41:04 +0100
X-Gm-Features: Aa3M54rG77FoYU5y1n3Jms9UV85iR-q-nmPGMtO09rU5yhjpGlBO5IWCA0LQeUc
Message-ID: <CAFEp6-0r_Q8c2neRF6=ttA94xwNR_HD27jctX5-yGFpS9Zx1rQ@mail.gmail.com>
Subject: Re: [PATCH v3 7/8] media: qcom: camss: Timestamp buffers at start of frame
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: eCmkJqMZeedQjHqXGOb4tAFab0TRN4vd
X-Proofpoint-GUID: eCmkJqMZeedQjHqXGOb4tAFab0TRN4vd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX69BGv3aPX4rl
 OaPaBJ56jnilJrYX+754G4+oBEOMbOyGThv8ezPcZOzOw4bcTNjRZb+7AIemXukTIuGf1YWito1
 ld+7/8lT2o2QsLy4NAKo2PT4FQ7oawmRPtFiL0q6NjEEEDYa5kKROvDbtp5+JSOo9oP/PO4RVhe
 W2+bfK7/Ud5QeAXitbIbcbi/7gBDzRcQchBZAi/w0yh1IhXYNCqzRxhVgTO6hRYk0bYfl+it26V
 Rnzd9sfZyaIzJyVBTcKcdDEr+ZOilPDbYbD/87AoGSzfeCbnpivsu0t7tGJbO8RZjLYmvS/hKZp
 bQLuzag3JQqIlsNWQykKEqq6fessvPX1tCJGl7YVrauHuMHH/9ErPtmUeJGHGi0U99vih8HEVHy
 TAac5Hx3aE6ZqHehvWwzXdSE9ADSDrbHbfV8YxAOK5H3zwGKoBz2d70IGR8QrJGHPN3GMxQV7/h
 I3n7mxtgeupbxvrOvWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX6usddZD+G6CW
 DKmF/s6gRb/zI+F6FDtK31gaTEXzhHBWRxOxWBDErdA5T3as2fP+P46qhDlxt3+FofODs/yx+ky
 0weqlrTMRMA2RpuzooX/6SicSYatUCc=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0edc8e cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=61eosLWR6pIHzJddI_8A:9
 a=QEXdDO2ut3YA:10 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On Tue, Dec 1, 2026 at 12:53=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 11/27/2026 6:11 PM, Loic Poulain wrote:
> > Buffers are stamped from the write master done interrupt, once the fram=
e
> > has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> > the time the first data byte was captured. Use the SOF time the CSID
> > already computes instead, handed to the VFE the same way as the SOF
> > sequence number. Hardware without SOF tracking keeps using the buf done
> > time.
> >
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 7 +++++--
> >  drivers/media/platform/qcom/camss/camss-vfe.c     | 8 ++++++--
> >  drivers/media/platform/qcom/camss/camss-vfe.h     | 1 +
> >  3 files changed, 12 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/driver=
s/media/platform/qcom/camss/camss-vfe-17x.c
> > index 4972d3ab65078387735ef2e853bf1c9c3d82baee..6b8df1f6e2a731ccd0e739e=
daa82221c18203f74 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe,=
 u8 wm)
> >       struct vfe_output *output;
> >       unsigned long flags;
> >       u32 index;
> > -     u64 ts =3D ktime_get_ns();
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > @@ -490,7 +489,11 @@ static void vfe_isr_wm_done(struct vfe_device *vfe=
, u8 wm)
> >               goto out_unlock;
> >       }
> >
> > -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> > +     if (line->sof_ts)
> > +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line->s=
of_ts);
> > +     else
> > +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
>
> I am not sure that this correct thing to do. WM done can be received
> after the next SOF in pixel path. I think that i have commented this for =
the sof_seq as well.
> The proper way is during SOF or RUP or EPOC to check what is the current =
active
> buffer (which is filled) and fill the sequence and timestamp there.

Probably yes, The assumption here is that, under normal operation,
WM_DONE is received before the next SOF, so the SOF timestamp stored
by CSID still corresponds to the frame being completed. If that
assumption does not hold, then we likely have a more fundamental
scheduling or throughput issue.

That said, I agree that explicitly associating the timestamp with the
active buffer would be more robust and would avoid relying on this
timing assumption.

Now, the question is to find a reliable way to identify the currently
active/filling buffer from these events (SOF).

For example in the sequence you describe we have:
SOF0 SOF1 WM_DONE SOF2 WM_DONE SOF3...

When processing SOF1, which buffer should be associated with that
timestamp? Is SOF1 received because frame/buffer 0 was dropped, or
because it already corresponds to buffer 1?

We would need a reliable way to determine which future WM_DONE event
should be associated with a given SOF event before we can safely move
the timestamping logic there. Otherwise, we may simply be moving the
same ambiguity from WM_DONE to SOF.

Regards,
Loic


>
> ~Gjorgji
>
>
> > +
> >       if (line->sof_seq)
> >               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >       else
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/me=
dia/platform/qcom/camss/camss-vfe.c
> > index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..ab4edb14ed7486724f12fbd=
024e0600d70f8355d 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> > @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >       struct vfe_output *output;
> >       unsigned long flags;
> >       u32 index;
> > -     u64 ts =3D ktime_get_ns();
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > @@ -474,7 +473,11 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >               goto out_unlock;
> >       }
> >
> > -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> > +     if (line->sof_ts)
> > +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line->s=
of_ts);
> > +     else
> > +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> > +
> >       if (line->sof_seq)
> >               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >       else
> > @@ -532,6 +535,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >
> >       csid_pad =3D media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_S=
INK]);
> >       line->sof_seq =3D csid_get_sof_seq(csid_pad);
> > +     line->sof_ts =3D csid_get_sof_ts(csid_pad);
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/me=
dia/platform/qcom/camss/camss-vfe.h
> > index c37526caf9a6fc052c3f4ab4215e635167f6da95..8eda4592257169d04027a9a=
3c45233ac937eecae 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> > @@ -95,6 +95,7 @@ struct vfe_line {
> >       const struct camss_format_info *formats;
> >       unsigned int nformats;
> >       atomic_t *sof_seq;
> > +     atomic64_t *sof_ts;
> >  };
> >
> >  struct vfe_device;
> >
>
