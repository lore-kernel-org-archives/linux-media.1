Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466519;
	b=pmFFwmIPOVbWGmjoYXs4W6KnUoGzUlrqG2AVmQpPYmNM3jpaasMeOEEVAHTxxElj9Vf0
	 ddAQ0aZGuDj7ewGKILsQOHPH4kotJwyhKfGlKSW1qymWJog4anVi1tFoq3XRSqSPweYuv
	 lAQhnOYVZ7xxx2mQOseJHLzG0PoIqUuEi3GiO4S1j6mhkwfJb4GKI+GYWMSGsUY2rnhF2
	 rY9i9DPqPYIs6v76Pm+xDzEWLYC2xoFF3TdL7nT18LiflCv0qR1/mgMOBb/grVdoovt4Z
	 GlZktKKPUVZJ0D5SML/0EcGVSK0Ac0jMqUxk6tnjlWYveXFu5Fe0DGJMGJCOL5oNrog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZoMI/A8XEY918ZwQD/jyOy+sAl94Tx0tL4hbbKMI22k=;
	b=AEiFaRIxFxb0Fv8geAVQ1A2orEi1SmmdN8KJvJz11tvzkmT/OOIHl3gXx6qrEZcAN6SO
	 b+f1q8IxtxPo/tTwMcg1c2EeXf7Pv2+JEnfJe7dV9i/Ot4tpr6JfNQXkU0Ih7mKMMbcfR
	 WijRJoo0pKposQTcRw6i2aNUY7XlgV2CRN6Xrsd+nR4xjCeVOFtJAoXiHkqVA47o49wmH
	 gqQJuu44tQ4UZNiy5kz9pez4twrcX4fBdoziXmbo7G4fNBLHEYcj5R5q6xUJvdKTjdCiI
	 BpiKsAJiDMsC1PMiwdurUikvciXxsS7IRHlj/gJ6mh3t4f2XMaFQilycv2cmyzjopwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM5k1Zly;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5997606A681
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 10:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5997606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM5k1Zly
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so1411601f8f.1
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 02:28:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466517; cv=none;
        d=google.com; s=arc-20260327;
        b=X09j3HhqUGoX8xcJgmwUPVWCtcOcPbYUCJxzblH7wTzYq65x9sh9wdbCknAKdMOdxZ
         WqsRPw9nURTWt7+6BSaV0zibdvgZpe/toa2j+rX0TCt52IYwA9Y52Yv4lpcR7N9lfkHd
         Gxfnx0fGuI09Rni/vYw+ILE481L3cPCeBnUN1ExDqvDFjuDSTnTftaZUeKHv4sGHVssX
         MEWJLTbUdHCt0wblgmA006G5KWWdSZmOxLRyzvMLKrPvNFm62BBBm0C+7cjMybAFWtDL
         lRyiIFUQgp+KOF6YoU2lCGRvV85fEM2pRHC+L54g/LTQSqT31IIjXTrcstr8gGLsiGpo
         FHGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=ZoMI/A8XEY918ZwQD/jyOy+sAl94Tx0tL4hbbKMI22k=;
        fh=SjyELwJrfUMN7bSF/NgS4pCZ7AhM734UqRcWYPQvWjM=;
        b=E2LaVjKzXEKu6EWPW/z5ClsPSaSP3Auo+aFeI+xAeE//Yv6MJ/ogMD0uguvlYWEv35
         3h2fuQZANUN77nX3ra2PAqTNNlhPuJuG7kroKxsiVFA4tw4qpBvVsdzYYYsxx69vkMlJ
         9HRbvjukfrYq9j4L8i3Vl9z4lYGjkWcqy3sfZZExrg5IWiFKAhkDxtqICdId8vRvtfiB
         +qUz7z4gQAYS3uDj81ZhRpZaHy5P4s+LDRcxgW9WAXslZWFF3f9RH3bjhGFJj7oHez9l
         7rYjJtrE5oZyypqGq5OvyUjlQ4VRb8JtZdQZGx7zig/sp1OwuMDJEEH8cXHapTnkjxv0
         phKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466517; x=1797071317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoMI/A8XEY918ZwQD/jyOy+sAl94Tx0tL4hbbKMI22k=;
        b=WM5k1ZlyTBWQ6t0R1miHYTmex0kSgWHgbaExtDOE6MmmZ/kj54MFAugPDxQEJ7mKQr
         Sz4udjFCklqHGcu8zSvhNGHeZiei8VCFuKClNmthw8lBpPSeLdAIietTC6nem9PEJZsR
         deaaiqEekC0FtOhRiXk5xotUQvbNTpRZU8D/UbNrRs6m6yMo9Z1Iz7bFKoWsUlDIta93
         HYtOfrZMOIbI4zIzHBF/H2LIkS0tf8D/dtd99OVypetiflAPjA2W0kOWpQE0yVFzunat
         v9u1+hMViFjgz2zNzkI6/4EBIm/XkSCZlR7Go2t4y/ALboarim7Zq4+MH7xO6JO14njN
         4mfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466517; x=1797071317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZoMI/A8XEY918ZwQD/jyOy+sAl94Tx0tL4hbbKMI22k=;
        b=QQvdXUpzYYwmdYmYQD0f1whepQwlXdgBdRm5OqmXGS84ZVszE15ZryATTFHb5eBZ56
         cN3gSCar3CUGlcY/U8iuLgClBhwynl5oFo4LB/NubV66Us0RQV7fBH7aYW0sR6jeK9yU
         j0B7mhsTmeNpdCrwVZxtK3jonNbK4MnOtE4wfmXN/3W6GziNeE9/WdVnmWUbmAuZSBLb
         yRzyD2mcPFwjZDFiwn91Z7Vfr4dhWScKE2+XUHQjJUAy1DoCUSEYQZlvPcgYJmG5wyFG
         NTWbVrDjKLWWoCyrv1YJdTM214qarJ/S2z8bmQvwWq3Qsi0Mu8d8ukQJaAir8WIevNu0
         oFOA==
X-Gm-Message-State: AB4q+uFO27mJdD3Wv1enBStWpO+KvKOlJUeNX6D4j3FdjlDAwU87Da3c
	UqnkOP2tU87Ik4QqL76PSP/5yxkpQhoJEn2WL+4GrayvZ/BFug9fmo7qhqaHvIHoeKGbTs1Rr+D
	Cu0nmvLb4WoAfMYBP4F9AH5Rd4gfyLIimzy6c
X-Gm-Gg: AZFdTZdz0AUZoGkYSRw+cVJyQw2D8eKDz6HucYb/ew6JOMyhsK5L8Txhm2vY/U1hhLY
	oWJDNcW3F9Q9/iYQgS5qw2Kj/4dc92MgIXM+n/VJKdEmQ2NsY7M6TeeRuDRUqkCXzsPr/iOKJqk
	dUnoq4qzclbr60qvGc0r7eldhsoBY6oErAH96tEZ6yX/lf0E7WI86GtRei2EU5MDaMLnEi5rc1D
	E0j4utGlFD1ieQTA2+vTC76qWBQo90pkKp9W+pezDogQQW8SHiz+o2R32vd7Y2PhTzTcGscNZ9P
	60w6hvl8mLgnLCqmFGLx/4Po7raglVKKplHLFm3nL/M50If6/ouIEln+WXad6UYtOB2iUZ1n8iR
	MuAOhuPgi1S/LpBAsF45iylq/T9av8GGTb2vN3RneTrS+M7KaPtiNlSE+mBo0CP60B8yenIJqUN
	j03EI8UJn+7abp/upAY7Ir+Vc2xeMAQGbU/bcrKi0Ot3VKOnK3
X-Received: by 2002:adf:e00e:0:10b0:4a5:1789:90fe with SMTP id
 ffacd0b85a97d-4d1ea1d5fcfmr6278040f8f.32.1796466517128; Sat, 05 Dec 2026
 02:28:37 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yudi Kurniawan <yudikur245@gmail.com>
Date: Sat, 5 Dec 2026 17:28:25 +0700
X-Gm-Features: Aa3M54qP1VlA9IEHslFtcQcTUkNYaasPgGPs83Pj51VzP5xZS8IoTYgk0nQD4jM
Message-ID: <CABWqakMcXs1d8DQZ_Tascptkkjg2bP7te9zKObEFF=U5pOAjrA@mail.gmail.com>
Subject: [PATCH] media: dvb-core: stop the feeds that did start when a PES
 filter fails to start
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org, dwlsalmeida@gmail.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

dvb_dmxdev_filter_start() starts the feeds of a PES filter one by one.  A
filter can own several feeds: the one created for the filter PID plus any
feed added with DMX_ADD_PID.

If one of them fails to start, the error path calls
dvb_dmxdev_filter_stop() to undo what was already done.  That does not
work.  The function returns right away for any state below
DMXDEV_STATE_GO, and the state is below it at that point: either
dvb_dmxdev_feed_stop() already lowered it to DMXDEV_STATE_SET earlier in
the same dvb_dmxdev_filter_start() invocation, or the filter was never
running and the loop runs at DMXDEV_STATE_SET from the start.  The feeds
that did start are left running and the driver is never asked to stop
them.

The failing start is easy to reach.  dvb_demux allows a single decoder
feed per DMX_PES_* type, so a filter with a pes_type below DMX_PES_OTHER
and more than one PID fails on the second feed in dmx_ts_feed_set():

  fd =3D open("/dev/dvb/adapter0/demux0", O_RDWR);
  ioctl(fd, DMX_SET_PES_FILTER, {pid 0xfff, output DMX_OUT_TSDEMUX_TAP,
                                 pes_type DMX_PES_AUDIO2, flags 0});
  ioctl(fd, DMX_ADD_PID, {0x100});
  ioctl(fd, DMX_ADD_PID, {0x200});
  ioctl(fd, DMX_START);     /* returns -EINVAL, first feed keeps running */
  close(fd);

With vidtv the mux allocated by vidtv_start_feed() then leaks:

  BUG: memory leak
  unreferenced object 0xffff88800fba2c30 (size 16):
    backtrace:
      vidtv_psi_service_list_desc_init
      vidtv_nit_table_init
      vidtv_channel_si_init
      vidtv_mux_init
      vidtv_start_feed
      dmx_ts_feed_start_filtering
      dvb_dmxdev_start_feed
      dvb_dmxdev_filter_start

commit 9fa26c971ca3 ("media: dvb-core: fix feed leak on failed
DMX_ADD_PID") closed the case where the start fails inside
dvb_dmxdev_add_pid().  The start loop in dvb_dmxdev_filter_start() still
leaves the same kind of leak behind, so unwind it there.

Stop and release the feeds that did start in the error path itself, and
clear feed->ts whenever dvb_dmxdev_start_feed() releases a feed it failed
to set up, so that a later stop or release does not follow a dangling
pointer.  Skip feeds without a ts_feed in the stop and release loops for
the same reason.

Tested on 7.4-rc5 in QEMU, 2 vCPU, kmemleak enabled: before the patch the
sequence above makes DMX_START return -EINVAL and kmemleak reports the
leaked mux; with the patch applied the same sequence is clean and the
syzbot reproducer for the DMX_ADD_PID variant stays clean too.

The problem was located and the patch drafted with the help of an AI
coding assistant (Hermes, deepseek-v4-flash). The reproducer, the kernel
builds and every test run reported above were executed and checked by
hand. I could not identify the commit that introduced the error path, so
there is no Fixes tag.

Signed-off-by: Yudi Kurniawan <yudikur245@gmail.com>


 drivers/media/dvb-core/dmxdev.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -490,8 +490,11 @@ static int dvb_dmxdev_feed_stop(struct
dmxdev_filter *dmxdevfilter)
                dmxdevfilter->feed.sec->stop_filtering(dmxdevfilter->feed.s=
ec);
                break;
        case DMXDEV_TYPE_PES:
-               list_for_each_entry(feed, &dmxdevfilter->feed.ts, next)
+               list_for_each_entry(feed, &dmxdevfilter->feed.ts, next) {
+                       if (!feed->ts)
+                               continue;
                        feed->ts->stop_filtering(feed->ts);
+               }
                break;
        default:
                return -EINVAL;
@@ -575,6 +578,8 @@ static int dvb_dmxdev_filter_stop(struct
dmxdev_filter *dmxdevfilter)
                dvb_dmxdev_feed_stop(dmxdevfilter);
                demux =3D dmxdevfilter->dev->demux;
                list_for_each_entry(feed, &dmxdevfilter->feed.ts, next) {
+                       if (!feed->ts)
+                               continue;
                        demux->release_ts_feed(demux, feed->ts);
                        feed->ts =3D NULL;
                }
@@ -652,12 +657,14 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxde=
v,
        ret =3D tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
        if (ret < 0) {
                dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+               feed->ts =3D NULL;
                return ret;
        }

        ret =3D tsfeed->start_filtering(tsfeed);
        if (ret < 0) {
                dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+               feed->ts =3D NULL;
                return ret;
        }

@@ -775,7 +782,20 @@ static int dvb_dmxdev_filter_start(struct
dmxdev_filter *filter)
                list_for_each_entry(feed, &filter->feed.ts, next) {
                        ret =3D dvb_dmxdev_start_feed(dmxdev, filter, feed)=
;
                        if (ret < 0) {
-                               dvb_dmxdev_filter_stop(filter);
+                               /*
+                                * The filter state is still DMXDEV_STATE_S=
ET
+                                * here: dvb_dmxdev_filter_stop() would bai=
l
+                                * out and leave the feeds that did start
+                                * running, so stop and release them here.
+                                */
+                               dvb_dmxdev_feed_stop(filter);
+                               list_for_each_entry(feed,
&filter->feed.ts, next) {
+                                       if (!feed->ts)
+                                               continue;
+
dmxdev->demux->release_ts_feed(dmxdev->demux,
+
feed->ts);
+                                       feed->ts =3D NULL;
+                               }
                                return ret;
                        }
                }

=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=
=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=
=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=
=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=
=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90
