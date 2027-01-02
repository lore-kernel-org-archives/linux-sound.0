Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855074;
	b=yOFIm1AEmMHv6TNu/t4Z/6JaTqKQrplJlPQ1ydtMJjCzKjmql+MGIZpI3ryQFnZ7uIpx
	 bjSJ+FidK5TnlYC3Ot8JpYWTAnK9+TtWWg5byjEtKRb0LXU38nOXcDqqscREZNGvVn6Ke
	 Bhyg5+cd+JeCrDoHifH3dfIrHnGCxVqSrz2/PJTaACpy4oHeFnBt9jLI/sR4BpqSGfDhL
	 rkoAfolCCk80H8CWPlEn2wlznWxHcYxtJbrsUsXEsIJQe01jrXMvs7MWuXzZ78+Jwlc/8
	 h7JOlxOrLwoaRYGsKS8BterlB0ZaaexftDcluro46g7R7/m/qBkFBrnfb5Pk6ibyZ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject;
	bh=IFioQnlC4O/ld8QK10aNH2/J3rZlbFqDJ3o1gmeJ7Xs=;
	b=FRZyjSgCpM1U2IRCKUc/fMn95yaCiSFmzzv3Zr6DnFnxL8i4R1e4cOPpNF96WZcG5Nu+
	 pyO683Hp/xJkUxB09IJaCqW15Dq2agoHgcmnY3c7UqFyN+csyJLGAVn+Q+Fg4Hr8A62Ad
	 EnUydn1OEdeUY5dbFQ1fEaSFhWPHVQa2grezhfAXg0q4kHhVqxxQuQH/5p119a1QRlCE7
	 OA2jcMVzAv2AcSQeC7dYzbL8Ao5AkZ8RISfenn+XZlH+EwZtdHH26k5KCeohg7axPAknM
	 GDGewsyBB7u5sXl5vdmyfdOxAezuRFMA/UHgWqnvxDFbtfaSoqkFWtoIAMRxAIsTSeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X+H/O99u";
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33372606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 01:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33372606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+H/O99u
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5624bc0023fso46425241cf.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 17:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798855073; x=1799459873; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:message-id:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IFioQnlC4O/ld8QK10aNH2/J3rZlbFqDJ3o1gmeJ7Xs=;
        b=X+H/O99uuHGQF1dD/oXckgehec8u20fgUW/18ueh5MJ1X5Xmtpnbcjw9O8DrzBSnnf
         GD5NsAFG6029mRKB9WDcbVcy4NW2y8L4VHWx9VfPtZCx7ry95TEqSl7ZEA2dyLsMCVPu
         IvW9pm/gCU7eKjhGnrs1aNlSFPJJRyztmW0MDXkwzyUTUWi7RxGalfB926d7ZiQcDR65
         QfYBEcwFubwML5mF7TqdFi1w9dowO1QNf+QbTM2AUsYtYy4642sL0SqFadaFrB0Q1n0W
         xJVmoWKAVPYrJrOXKEvirUqv6+nuO9WQC8od5iA+g3UT8AsKfeDzK/R4Qwxkaqfa+uRI
         LudA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798855073; x=1799459873;
        h=subject:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:message-id:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFioQnlC4O/ld8QK10aNH2/J3rZlbFqDJ3o1gmeJ7Xs=;
        b=ikhLfnKwGVOLl3tt4weBqbmiUWO7wziWaQjK+Y5geImEZ+btqy6YHlrcQFo32izop3
         Q8wM15rIrlv/NYzioNkEQuaakiCU1PO1i+D97IUnQv47kLekFE3kR90st8/qaFwnhQ0M
         CapXCjJ/uhVHrgF7n0601IvGGN5ZZh8V9bcRY9Dr03yZiA5VfvAp4gdX9uZBVcTknShe
         SL5Qu3ciVrhlapPLqzmPD9az+R8fd7J0ja2h7krcvWcF6AFW3y0jv+P5es6sggruyod1
         dYhaLUM+Slk316Nub9H8VIO88Gko6wbUzflM+NoQIrhTPNJ1IGCgtE1y+Su0NEET+zrR
         sLFg==
X-Gm-Message-State: AB4q+uEAWvQPq9mGOHbySn82/t6RhVW0NyBVBwOTvotoTJ29KpfE+HPp
	iW3nUnRSOEr2lUG+LQmNuZu1HwiSBDnYbG9yDmDIMSI4hpIRRQSeI3ep
X-Gm-Gg: AZFdTZfjUI+Fr4T+f9OQm6LWK9gJY79eejlv8J97mBe3lZg1jkYf8hhZW1bWR6yca70
	wfK4NLxW3UISsW63l4Y+u7RdfkEPB6mbCpypvQa+EjZnzmPCyccibE6+BSfvLiv86Umu8nO8rb0
	vG79EtsK4qtIp/LjNLoIYVrOjbQHf1rN4x2BFeYzM/KmphtXFmClv+n8AeP+XQBAqtkZAABEbm2
	NmDld7utCbj4JYTLR0nf2Lo7Zj/uWyQ+S5ufDnh98jPIWil8fJi14/TOm9N4+Mb9dEQnp0a59eg
	3N8+x1uF0Do/Tz51G2t9utXIj/vXJPAYrxUn8mpulH19Kt3QeT34YordH8z2pIKlmR3Nqi0+sUV
	ONlK8rIqEnsR1JMXMkZpLGR6CL/d8mTf0JL9tpzWiuW1tzdP91GJzPpR1vWWHmVQgEvQkTPAhg6
	C7ZyFIMfAj+N2Ql4w1HNYwO5wccJ7kRTEGAi12sHM62FmRKQOtBr0IynRuUzMVo6p0M11L9DXh8
	KuwZ0fk23/ZoB0L7NmBWTCgIFvCXLua6+o/KXvnUlUXDo7bwgdjlSHHva73vKIUj/6IQwW22G7a
	JWNhom55TxGvwQ59YVPVOklfev0YtWdV3lINc7MLzuv3ON0DGtHStSfpmkf15g+1
X-Received: by 2002:ac8:5984:0:b0:560:288f:bac9 with SMTP id d75a77b69052e-5608f4c3902mr503815761cf.20.1798855072991;
        Fri, 01 Jan 2027 17:57:52 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56077113824sm315570991cf.15.2027.01.01.17.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:57:51 -0800 (PST)
Date: Fri, 01 Jan 2027 20:57:49 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270101205639-aloop-period-9a6685ce811f-2@mail.gmail.com>
In-Reply-To: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: [PATCH 2/2] ALSA: aloop: Constrain the period to the tick of a global
 timer

With a sound timer as timer_source, each tick of the timer moves one
period, and loopback_snd_timer_check_resolution() stops the stream with an
xrun if the period time is not the resolution of the timer. Nothing tells
user space so beforehand: rule_period_bytes() only makes the second end of
the cable follow the first one, and the first one is offered any period.

With a userspace-driven timer of 1 ms at 48000 Hz, hw_params offers 16 to
262144 frames where only 48 can work. aplay and arecord choose 6000, get an
xrun at every tick and fill the log with "Period size ... is not
corresponding to timer resolution".

Constrain the period time to the resolution when the cable is opened, and
the period size to whole frames. Applications that leave the period open,
or ask for the nearest one, then get the right one. Those that insist on
another one get an error from hw_params instead of endless xruns, and so do
rates at which the timer's period is not a whole number of frames.

Do this for global timers only. The resolution of a PCM timer is the period
time of its stream, which may not be set up yet or may still change before
the loopback is started.

The period time is in microseconds, so a range of one microsecond is
allowed. At up to 768 kHz that is less than one frame, so at a given rate
only one period size fits. A resolution that is wrong by less than that is
still only caught at the first tick.

Tested on 7.4 under KVM, also with KASAN and lockdep: aplay into arecord
with timers of 1 ms, 10 ms and 21.3 ms loses no frame and has no xrun; all
558 combinations of rate and period tried, each with its matching timer,
are still accepted at both ends; a PCM timer of snd-dummy behaves as
before; the aloop and utimer selftests pass. Not tested on real hardware.

Fixes: e949df0b021c ("ALSA: aloop: Allow using global timers")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
 sound/drivers/aloop.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/sound/drivers/aloop.c b/sound/drivers/aloop.c
index 824d320b6..1ef1222e3 100644
--- a/sound/drivers/aloop.c
+++ b/sound/drivers/aloop.c
@@ -1372,6 +1372,39 @@ static int loopback_snd_timer_open(struct loopback_pcm *dpcm)
 	return err;
 }
 
+/* One tick of the sound timer is one period, see
+ * loopback_snd_timer_check_resolution(). Let hw_params know that.
+ * call in loopback->cable_lock
+ */
+static int loopback_snd_timer_constrain_period(struct loopback_pcm *dpcm)
+{
+	struct snd_pcm_runtime *runtime = dpcm->substream->runtime;
+	struct loopback_cable *cable = dpcm->cable;
+	unsigned long usecs;
+	int err;
+
+	/* The resolution of a PCM timer is the period time of its stream,
+	 * which may still change before this one is started.
+	 */
+	if (cable->snd_timer.id.dev_class != SNDRV_TIMER_CLASS_GLOBAL)
+		return 0;
+
+	usecs = snd_timer_resolution(cable->snd_timer.instance) / 1000;
+	if (!usecs || usecs >= UINT_MAX)
+		return 0;
+
+	/* The resolution is rounded down to nsecs. The range of one usec holds
+	 * the exact period time and is shorter than one frame.
+	 */
+	err = snd_pcm_hw_constraint_minmax(runtime,
+					   SNDRV_PCM_HW_PARAM_PERIOD_TIME,
+					   usecs, usecs + 1);
+	if (err < 0)
+		return err;
+	return snd_pcm_hw_constraint_integer(runtime,
+					     SNDRV_PCM_HW_PARAM_PERIOD_SIZE);
+}
+
 /* stop_sync() is not required for sound timer because it does not need to be
  * restarted in loopback_prepare() on Xrun recovery
  */
@@ -1463,6 +1496,9 @@ static int __loopback_open(struct snd_pcm_substream *substream)
 					  SNDRV_PCM_HW_PARAM_PERIOD_BYTES, -1);
 		if (err < 0)
 			goto unlock;
+		err = loopback_snd_timer_constrain_period(dpcm);
+		if (err < 0)
+			goto unlock;
 	}
 
 	/* loopback_runtime_free() has not to be called if kfree(dpcm) was
-- 
2.56.1

