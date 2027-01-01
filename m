Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798829034;
	b=njzI6rUgk411NxzpSmCDEwJhSZiYaEX7jm8vps68TyFj1ZEL6or6F/YxSn0/Ad2QUSDq
	 WSHaen9pYH643jKDINo7jxC/dOk7i2vfvVdxweL/FsO/mjtGeOlQIRnQHJ857bUTGoGNO
	 Z4LK6SOPJBvMJ9prwhcUsiRKp5vfJdashX8OH0pvbsUJFmz84VuazPx9viXb66YDAY9NI
	 m+h99hIPPaXS9oR4qm3mVhBO0RCnxTxVWfhFI7SxuoBm359FDAoVkrBi/Guww8pQdJFKT
	 0mD1E7RduGsGzFUIOWY6Yiz5ekz925hntddF9bRDwx8MhyeSL4K0co6VLGYpWOsKefg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829034;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wsAG9keB2CApjtFGkZvCW98KAwQb4/O3X3Q0e0AQJjE=;
	b=goy8VI7r3RYh0d3bEYKAZp77Qye9xIrI5WktMT/dfI9oPXmOhPnkT0TzFDoLo/GSryUe
	 Fm7QQHX2FkQ9dswBbrWyKsDymP1V53RlI1EMCKb4mQQn2fjyYv59cY1vMyj5J4q78JT60
	 DwRQOz/puUigiunyoxSWURSoOB3ZIgMl5JW7LOAzMyzE3c51QJ0M5I2LYBH5AtmH6RQGN
	 UAX9H5pXwSVUiFAAkKvfxkqZHCmz4mlFbpwi28Ouq3q2/iUlpiphMmrotuJBjh/vpTQGs
	 3BRO8XK1hUBy+HmHVfHMnAjkdXe8aZcjMmcnBBvBE7JmW0XXGREM+yC11xqEY3ZVGQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUujEQnb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB03606A68C;
	Fri,  1 Jan 2027 18:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUujEQnb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798829034;
	b=PxICRPH70vUIBthDI6ZU4PTgsdHtvhJ5gwW/X5oX85o1bPoaqFGsKv1JQyC8jFM3Fx5M
	 iuJ9UdpUenjVD7Q0ys7/00mah6X2hT88lSWX20LkdAbGu4aBeSMkuIO4I2mOJ37BTa30w
	 u4Mp3HaC1PJmoGJ7oECQuPCDueNoXSubGp19lcycmm+nWY7vfe0M5MZW4Fu3aHLesti4i
	 gy55QcscUR8aKwLJ9v6lmmRm0fsYryNA+0/rjb1aBaYamoj8Y4opa+TYzlfL63NKZhMIj
	 RchYTC9N1TH4+p3xGkET1YwNxs+N9SDMI1Ovf0a7KIYgGGSh3XFDy7Af9ySNymmUNew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798829034;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wsAG9keB2CApjtFGkZvCW98KAwQb4/O3X3Q0e0AQJjE=;
	b=IKlPGCDFGcMs+vSfmFAdtkNNpAh28WeiRdDpgr5gYoq26t4HbjrB2vhbIlJOehXD1Xsg
	 beF6piXFybG395e1Pb4M0SSKBOeWADflcftnoYBy0iB8QhaoKvWvIINy3HS6rtIdzQOCs
	 CTUoM6AliPUjgDQ9ofeRo5Y6YayCo84fPcEqJgG7d8Eoai3SbhOEMQ31/5XqC+g2aBMfU
	 2VQdd6EtGwdbDo0okBcaal/g/7xPfOCgY4H153qJEodDxwh0aEFc/H+23NwpbA2JTfcsR
	 CF8cXnjXd3iMFU5xbsNG6JnTaJ72hjxPdspgP9osImYk3gqW3wsHyI0KAQ3ZURu0Vag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAC531F000D0;
	Fri,  1 Jan 2027 18:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829034;
	bh=wsAG9keB2CApjtFGkZvCW98KAwQb4/O3X3Q0e0AQJjE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lUujEQnbBXidGSdLXj40T7Rc8Hl3GWEXuI8ppVcVxrS/d7Nz5kwHWGtEfqqGZRIM4
	 m7HgleFzsLGf905Z+S2IHmiR5h52h+t35wCsA35aH8eLlehIfou7Um9z8MLVTCnQix
	 VMe7VGT2YfhEeI5fhZFFgGDBw4yJruuAJKHwXbnTIOaQCKqflHWENJZ7vo9dA7dojt
	 znPsfbQOAVXvhVeIcO8tTsH7sNTidOxt2WR5Jv3ZaTy6Xf3miMXmC+tA2sR+W7RRfF
	 HdVXnTxp8rdNyuXza58v+FQbcKTxu+DBwa4XyX7eNwo1W9CQqy18lhRTa4POprT5SR
	 fCwoS8Na0nj2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 667C355181;
	Fri,  1 Jan 2027 18:43:53 +0000 (UTC)
From: Vitaly Babiy via B4 Relay <devnull+vbabiy86.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:43:52 -0500
Subject: [PATCH v2 2/3] ALSA: usb-audio: check the feedback range before
 snap_fb_quirk
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-d90-feedback-v2-2-72a424a36c8a@gmail.com>
References: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
In-Reply-To: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Dimitri Wegner <d@zerovolt.org>, 
 linux-kernel@vger.kernel.org, Vitaly Babiy <vbabiy86@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798829032; l=2536;
 i=vbabiy86@gmail.com; s=d90; h=from:subject:message-id;
 bh=71RqALNbK/tAwehrRPmGOEcpfeRylMg31Xbr/63UJtM=;
 b=aEICltATrgqOLkA+Zl6OhCeW8rKHt6D2W30jlTTJu46+LIhBq4xWLxmQVn9brEEcKJFVZrS//
 FhCDX0HR04yAhw9FQyQxFeiZ3tgv+r72ooFiIvos4hmEEVm9CNDY8kV
X-Developer-Key: i=vbabiy86@gmail.com; a=ed25519;
 pk=C5vwS2dqUOSYoYcu+sm5CIMKNJCGxzm+SJ9z8Y/Ecno=
X-Endpoint-Received: by B4 Relay for vbabiy86@gmail.com/d90 with
 auth_id=2050
X-Original-From: Vitaly Babiy <vbabiy86@gmail.com>
Reply-To: vbabiy86@gmail.com
Content-Transfer-Encoding: 7bit

From: Vitaly Babiy <vbabiy86@gmail.com>

The feedback format (ep->freqshift) is guessed from the first feedback
value of a stream.  If that value is bogus, the guessed shift is wrong,
and the "out of range, re-detect" check is what normally corrects it on
the next value.

With snap_fb_quirk that check is never reached for a wrong shift: valid
values shifted the wrong way are far from nominal, so the quirk catches
them first and replaces them with an in-range rate.  If the bogus first
value itself lands within 1/128 of nominal once shifted (for example
0x0.c100 << 3 = 0x6.0800 at 48 kHz), it is accepted, and the stream then
runs at that rate until it is restarted.

Do the range check first.  A power-of-two error in the shift always puts
a valid value outside [7/8, 3/2] of nominal, so the next valid value now
resets freqshift and the one after it is decoded correctly; the quirk
then only sees values in the right format.

Fixes: 0572664718e2 ("ALSA: usb-audio: Add feedback snap quirk for Mayflower ARC AMP")
Signed-off-by: Vitaly Babiy <vbabiy86@gmail.com>
---
 sound/usb/endpoint.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index db052dcf5..5c57b0a75 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -1911,6 +1911,15 @@ static void snd_usb_handle_sync_urb(struct snd_usb_endpoint *ep,
 	else
 		f >>= -ep->freqshift;
 
+	if (unlikely(f < ep->freqn - ep->freqn / 8 || f > ep->freqmax)) {
+		/*
+		 * Out of range; maybe the shift value is wrong.
+		 * Reset it so that we autodetect again the next time.
+		 */
+		ep->freqshift = INT_MIN;
+		return;
+	}
+
 	if (unlikely(sender->snap_fb_quirk) &&
 	    (f < ep->freqn - ep->freqn / 128 ||
 	     f > ep->freqn + ep->freqn / 128)) {
@@ -1928,19 +1937,11 @@ static void snd_usb_handle_sync_urb(struct snd_usb_endpoint *ep,
 		return;
 	}
 
-	if (likely(f >= ep->freqn - ep->freqn / 8 && f <= ep->freqmax)) {
-		/*
-		 * If the frequency looks valid, set it.
-		 * This value is referred to in prepare_playback_urb().
-		 */
-		guard(spinlock_irqsave)(&ep->lock);
-		ep->freqm = f;
-	} else {
-		/*
-		 * Out of range; maybe the shift value is wrong.
-		 * Reset it so that we autodetect again the next time.
-		 */
-		ep->freqshift = INT_MIN;
-	}
+	/*
+	 * The frequency looks valid: set it.
+	 * This value is referred to in prepare_playback_urb().
+	 */
+	guard(spinlock_irqsave)(&ep->lock);
+	ep->freqm = f;
 }
 

-- 
2.98.0


