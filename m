Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.11.75.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471389;
	b=TyElyRRWwAinkVApA5t/2mWzBUl+Sol+Ij+jmkuIWugAP4ixdeAdDS1O3hJi1CkZb0cH
	 UBhHFBw6y6+sGutIl6S0L/XFWYADUvvq7tsE5PvpEl2qP3dpYpa5YvnKf4HljSrUcs6xY
	 10DackBQPyYa4Rvwlb8i63xeGiA37JZRwRYS4FftkXtVXKRm/NS1N6zAVD08T6/GZnJb6
	 lP2HvILt43J1W1ON77i1bTpMczWlk1WVHSLB8/Z2tEMJKMDy9DY47Kx74ruHL81upkFUu
	 5YXWlBDQF/Oq/XElnyL6Cz/kCYb1H6kMC/TpUL2ZPvZBo1SGLyRL0xBJC3AvdxiGNLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471389;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:To:
	 Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:In-Reply-To:References:X-Originating-IP:
	 X-SpamExperts-Domain:X-SpamExperts-Username:
	 X-SpamExperts-Outgoing-Class:X-SpamExperts-Outgoing-Evidence:
	 X-Recommended-Action:X-Filter-ID:X-Report-Abuse-To:X-Complaints-To;
	bh=P1ZBWjYjT2t3G8daBOa79SjxaGb/8PqTpXCXjApFl9s=;
	b=vIf6sdskaH189p+IyEyHVo6+K7tMEUoq5xe2JYW5ncauZPqSf3tM3zlkFqMfoI/fAFLB
	 8dixtoJF0E7Y5w5BINyg9u352aetOiKHKO43vFRYswBUCQ1tSeYNvETVKT+Cg5UdFQxrc
	 X0AVNwQSE4gZJGj7L2tYDjGMVIjfVZiD0PPKTxxXj/Tu+1eBY4803U9J77Eg93ZYRMBAI
	 eyAdRQhoeVleVTZYKm7329LR094yeZg5nQUeXycOn41a4src6BhiEnrrLItYK+vHP3khS
	 McyEnvaDURfjZSZrHH7fJAv8iWyK14QfCTHyaXbnRCEo7nWlq88GRWL6o2qgsh+JTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yudikurniawan.com;
	spf=pass smtp.mailfrom=yudikurniawan.com;
	dkim=pass header.d=spamexpertfilter.idcloudhosting.com header.i=@spamexpertfilter.idcloudhosting.com header.a=rsa-sha256 header.s=selector1 header.b=o9Lg9YyI;
	dkim=pass header.d=yudikurniawan.com header.i=@yudikurniawan.com header.a=rsa-sha256 header.s=default header.b=YG97o9h+;
	arc=none smtp.remote-ip=103.11.75.22
Received: from spfilter-3.idcloudhosting.com (spfilter-3.idcloudhosting.com [103.11.75.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7482D606A322;
	Sat,  5 Dec 2026 11:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7482D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yudikurniawan.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yudikurniawan.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=spamexpertfilter.idcloudhosting.com header.i=@spamexpertfilter.idcloudhosting.com header.a=rsa-sha256 header.s=selector1 header.b=o9Lg9YyI;
	dkim=pass (2048-bit key, unprotected) header.d=yudikurniawan.com header.i=@yudikurniawan.com header.a=rsa-sha256 header.s=default header.b=YG97o9h+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=spamexpertfilter.idcloudhosting.com; s=selector1; h=References:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:reply-to:sender:bcc;
	bh=P1ZBWjYjT2t3G8daBOa79SjxaGb/8PqTpXCXjApFl9s=; b=o9Lg9YyIn0KHdSGUePzWFBsjRm
	2fDl3Z6qrt2gYFBckIdTabzs+FZjhkqSGfGwdGJj2qSkYw4rT1ywfNWbu/iyzshR788vgjGrn/DmX
	xiLx8OUBqr9a0JgX5V+rP1phzo5g87IsKtlAyz40+5cj7Xnr/WEC7ReXPFpwQrZ1OQlWO0x/H72+/
	5+WEahoZvpfrLre1tNGU8+g75WZjn4yOr7+b8SdPMQzdJPtVCq2/rDhR45Lzb7uBpgWQvFEtVWbUT
	yQiMe7LJlFVdNe+YsBE3q4iZyXcvQkkhJozfS4eSf/5fjzLriQUIbOc0bh/7Fgn8A24GPmygAcONC
	/L9qgvuQ==;
Received: from sc135.idcloudhosting.cloud ([103.229.73.15])
	by spfilter-3.idcloudhosting.com with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.94.2)
	(envelope-from <kpatch@yudikurniawan.com>)
	id 1xZoGb-009JwO-4z; Sat, 05 Dec 2026 18:49:38 +0700
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=yudikurniawan.com; s=default; h=References:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
	List-Owner:List-Archive; bh=P1ZBWjYjT2t3G8daBOa79SjxaGb/8PqTpXCXjApFl9s=; b=Y
	G97o9h+Fg+byKZIWvkhIhr2DVwT1jxyYt30+ToTC8COP3OVo5WT4DbD9MR0/wa8CbBnyJwA4rDL1X
	Zb+R9o8efIMkrOdAWoxwWmCnvZdScs3kchs0HzOw718XRoFEsRT6VI2y9oH0JO4dVWWVIRi5Nnndt
	uAtdQP2VgE54rA1CVOxxG/kmTErWdnfca0EncxidhaVnI+zwNYHIW9XivDghry9ivnUn6icCJSQMn
	CytEJuDPzKi/cJPyiiF5/ff+pcTluilaRKfAQpghxPLSK68BrtiBnanzQJoyCwmPHbEKOUo4TJPPr
	uLbCTb+eJ+3q6hebi1wkAzmqB7C3ye6LA==;
Received: from [112.215.238.61] (port=55693 helo=yudi.yudikurniawan)
	by sc135.idcloudhosting.cloud with esmtpa (Exim 4.100.3)
	(envelope-from <kpatch@yudikurniawan.com>)
	id 1xZoGa-00000001y0w-1JQq;
	Sat, 05 Dec 2026 18:49:24 +0700
From: Yudi Kurniawan <kpatch@yudikurniawan.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org, dwlsalmeida@gmail.com, linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: dvb-core: stop the feeds that did start when a PES filter fails to start
Date: Sat, 05 Dec 2026 18:49:18 +0700
Message-ID: <179647135846.539241.8369050834268106639@yudikurniawan.com>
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
In-Reply-To: <CABWqakMcXs1d8DQZ_Tascptkkjg2bP7te9zKObEFF=U5pOAjrA@mail.gmail.com>
References: <CABWqakMcXs1d8DQZ_Tascptkkjg2bP7te9zKObEFF=U5pOAjrA@mail.gmail.com>
X-SpamExperts-Domain: spamexpertfilter.idcloudhosting.com
X-SpamExperts-Username: 103.229.73.15
Authentication-Results: idcloudhosting.com; auth=pass smtp.auth=103.229.73.15@spamexpertfilter.idcloudhosting.com
X-SpamExperts-Outgoing-Class: ham
X-SpamExperts-Outgoing-Evidence: SB/global_tokens (0.000963351513074)
X-Recommended-Action: accept
X-Filter-ID: 9kzQTOBWQUFZTohSKvQbgI7ZDo5ubYELi59AwcWUnuX5CL/9ZmazEr5AYAv0KRUZiZD9cvT81eE3
 x35OiC5wQSu2SmbhJN1U9FKs8X3+Nt1z7LVKQCxwORkkbTOi8Bw83utpb4wg63MXbEYvhdb/pllv
 AqzwkCViFZF9kFJCk5ToJI9x5PQ7cU2ndxUXEY3wm4o6+OOHG41bxJ7WNm9w/bHsMNslPCFjpAg9
 IRecn+1GBJ86iz33Qh+Mzy03o7No0Xj39ASuwxxd7FEvBhrnQ5RFP/zBMy6U6Mpk6L1ZEn7iTXmZ
 0ZbI/gvEnKwY9iEpO3vuw22hdG9yOaJgC54EVD4DAxeL45KpBW8l4C1B5P0rECC8v20lJaEhz/Fd
 orgVi9XquvzecAQjkxNWwaZ9bF9IlKha13El6tTzAeqsLP6WCIh6nwoBuMKwN8OP5EE2i34V2jII
 g9I97+iHvV/MsmKS3Ym4wNbqAEpVFRD6REjuxK+BUkpJJGBZH9gqPGZ713noV5pohft3vasmyvsx
 pN5+hsWeNghYgQ15SjzgXBKoApRBtvfPCJgYxTFuOJRVl1fDYm7l2/n0q0wae9zborfAvZjgXTjX
 Z7MYLJNQ9qeA+w4aAeY2USOPs/mgk93ryPoL1+OqYW+IZVLENJ4XDNezYqxGMqsKjARq8PBC4qhC
 WO9lEQOyvV+oIXYzNcsJPfkoNwCkLnHQSkAxnXHZXavgqDGc3D5JHfbV9YOuakrUjRRIgP8LddcQ
 1Z/2O3bL1vwcNaiBw6PU3LJLDmvfZFTGkXx1W/AJdj/iYTWr9z+uah3AltqSqBA5fxRiZVe5SLQL
 Vox8zBj36/1/83n+bnbRcrEIrvrHuqwlLVXxjVkEqaDKT3s9m5iAr+zr0icGNDLrHmC03CipHJwz
 b53i3EXKFImW/qBqTMlT5GDzfurN+1T9jpGDp8fcTLIBziSfiwQzKw+6v3CaIMG6s7LqJM/kCFz3
 BDUu1E+DT1QHuOgRjNzTvJIeVWnZcMlgunYp36IiQ91VNfCXxU6dBKw7Mnr7YZ0UGb6qWkMGkBkG
 9hQ8CVsONrMJuGzuoGnKTKcyhP8KbDHOGKXCw8V0d0hoLi3hPdzBYOa+6Cnapgf2svXtmVFNyyDt
 Ou2a7pNEI0y/CdMgmI/bo9IQ38tRXl1DGr0BFnIP76Aotz19u0T6aitkAjuEroQCLhp3mjoUmYEq
 wDw/fxPvMjP1pVxx6dwmfNcTYtz+yzDL1kjv5BIe0FiDNaxchRYJJUhNvac6liHfI5Bo2U/QCL/Y
 rWtGsBkrOLBmLvDIDQyfcKWyfEhcJ7b2OKHH5lr9xXvSM4nM3avg
X-Report-Abuse-To: spam@se01-panel.idcloudhosting.com
X-Complaints-To: abuse@se01-panel.idcloudhosting.com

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

  fd = open("/dev/dvb/adapter0/demux0", O_RDWR);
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

---
v2: resend. The first submission arrived with the diff damaged by the mail
    client's whitespace handling, so it could not be applied.

 drivers/media/dvb-core/dmxdev.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -490,8 +490,11 @@ static int dvb_dmxdev_feed_stop(struct dmxdev_filter *dmxdevfilter)
 		dmxdevfilter->feed.sec->stop_filtering(dmxdevfilter->feed.sec);
 		break;
 	case DMXDEV_TYPE_PES:
-		list_for_each_entry(feed, &dmxdevfilter->feed.ts, next)
+		list_for_each_entry(feed, &dmxdevfilter->feed.ts, next) {
+			if (!feed->ts)
+				continue;
 			feed->ts->stop_filtering(feed->ts);
+		}
 		break;
 	default:
 		return -EINVAL;
@@ -575,6 +578,8 @@ static int dvb_dmxdev_filter_stop(struct dmxdev_filter *dmxdevfilter)
 		dvb_dmxdev_feed_stop(dmxdevfilter);
 		demux = dmxdevfilter->dev->demux;
 		list_for_each_entry(feed, &dmxdevfilter->feed.ts, next) {
+			if (!feed->ts)
+				continue;
 			demux->release_ts_feed(demux, feed->ts);
 			feed->ts = NULL;
 		}
@@ -652,12 +657,14 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
 	ret = tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
 	if (ret < 0) {
 		dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+		feed->ts = NULL;
 		return ret;
 	}
 
 	ret = tsfeed->start_filtering(tsfeed);
 	if (ret < 0) {
 		dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+		feed->ts = NULL;
 		return ret;
 	}
 
@@ -775,7 +782,20 @@ static int dvb_dmxdev_filter_start(struct dmxdev_filter *filter)
 		list_for_each_entry(feed, &filter->feed.ts, next) {
 			ret = dvb_dmxdev_start_feed(dmxdev, filter, feed);
 			if (ret < 0) {
-				dvb_dmxdev_filter_stop(filter);
+				/*
+				 * The filter state is still DMXDEV_STATE_SET
+				 * here: dvb_dmxdev_filter_stop() would bail
+				 * out and leave the feeds that did start
+				 * running, so stop and release them here.
+				 */
+				dvb_dmxdev_feed_stop(filter);
+				list_for_each_entry(feed, &filter->feed.ts, next) {
+					if (!feed->ts)
+						continue;
+					dmxdev->demux->release_ts_feed(dmxdev->demux,
+								       feed->ts);
+					feed->ts = NULL;
+				}
 				return ret;
 			}
 		}

