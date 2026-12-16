Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390796;
	b=bs134Limu1A0sHcJPfPqN3MeqIlCwfrptGMqTMQsBlOPYFRIPItw/zEqF7DkDjQd2WbI
	 aGr+D11Q23dc2rIws7Mw+7HXKGbGuwTGbGTsiZThws08E7IB6d9hjD57NjIotK7KIx/8m
	 IOr25hGsWkovH1sBC/LLYazPrc67rwaR7FlYnz7L+zDTrNEtoHKJ6YTeHFBEfisZ+LGmp
	 HeZZPtjpx+qtJPaUxqTjjm/cMhFWVNxMnq63CJpsrNsW0NbUdyqsCWQKbacVGudxLPsRk
	 tdQYt8c1MBdu2uipkUGAvxCQ2BVYobyWZCoq+Xj1WuiLppsNEEZXgYPMyfRsMVi4hsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DLj6YsqB0BlVFjACbR56e7jrk4XVZsLteMBqltQSQc8=;
	b=v9q93CrBVn77jxbJB4+i0XEZj0g88RsZS0GJvCmFxDaocd8++T5JblHNUY088NJtMf0E
	 JCBzgLlfhZvjWVfTY22sN9RE+fR4uuM9ymxtxLhzcraNmepfumSY53vZqDa8F7zWy6EU5
	 pfBWCVVuamSww6fQWJhrf2pI/g4vLNlzsYc79zE4KRWopLuJjwgoMpQRP01nitiEdhev/
	 hdzBF5hGB6RI9y6WI2kHuSoTGT3ngc5DpSMEY7/dllVUJSYxX5fYoYDJZro1x7V6HEBQG
	 BZF62fu59XjmEZcB4hEhw/ZgQ0AYdEK4v2F9erEoUcqEhfiCB4klGUKfU4J9Xbcav+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlN+lPLg;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DBD606A32F
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DBD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HlN+lPLg
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4cd576f2aso13886497b3.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390795; x=1797995595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLj6YsqB0BlVFjACbR56e7jrk4XVZsLteMBqltQSQc8=;
        b=HlN+lPLgel2JaR+tP2mlaWOwT05Ia5OzEZbx1PC5svo6ug/yN8Wdbcvin69XMKlIue
         Mpd13NKRy0jRuidZb5nXCDnzT2bzgCR9obLD0GbrcD3oNZIqEko+z1GPF3H/hwZ4c58j
         Js7s9DOXPwyjPrZGkLqf4gyjfHrQGtaKqDPRBVn4Myf0/Z90te18tylPeoMcy97flHl7
         r0UuCfsHuTD+sr3Dw4qG/rwj5sDmrOtBxO/U14VBTieE1XZvkIJYsrP9hmGZBs/AuLdG
         qCec8kPfjP/VOi1whDFYLBVrIDrjeWBWyjJtRdt1LwWPoMXtUm9Ss0+MplkDtR/a0EH+
         L9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390795; x=1797995595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DLj6YsqB0BlVFjACbR56e7jrk4XVZsLteMBqltQSQc8=;
        b=laGXv1hHKoMjZEgUwm9F/aSsjgDmS++SlJRE36KlUmqAb8+FuFw/ucFimZd/P/hENQ
         UGyQc+kVGKqNlNbUltbZRCIk6+YMbWoFaC+sHMmcQnBtarzVwAAxsC/F8NZpQP6/rN9P
         jZuoGJSBqNGpKCw1O5SJ9gldHuTU6goROpx1zIRkm3pvgYvEs96WGIgp5e76SYBAxzEz
         V5tQh/zll7+RmU6mcOLqWGlBQuxKEriywACSb0fFsebzEN2Y9PFdwaySgDkXeVsDK7J6
         JMQrWPNDG7FTyTCSe9sUrtz+w5ov+UCJLVImgid3qpyeqmHcPC561up5VMIO9k+mGA4Z
         L0EA==
X-Forwarded-Encrypted: i=1; AL+hErGDKdixDPgVjXiKR1EIEE3CONzjk3qeQ47CJ5rCg7YQjsQgbGxYvlQ0n+3l9lHeqvFBM5ciyO372/HWxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFyU1SmJ6xiGVortYWEAlBYi+f2OeGjW0hzXN0wOYA/jl/Lu5WJ
	GPDjYjfEDkaqAE7ZqCt9ukh720CjDRPSRXh1HOzjU51nyWwUUsnlNFhn
X-Gm-Gg: AZFdTZcfBtJRNOLjE1RDdmFCkFFezT7VNFi4jxXwQWHKVKiFrKJDaUEgSYhpNpFcQNK
	BviEpsiG2lRjLghqJRe8to4k81omd9vJjyHoOMMRu6ZFEn9UZ1UIQqObciM/hrEie+JRK1AkyYp
	wNXZ5bJRnvAmAWGk1yfhuNpamb5/Gb7B/y8t4fyosazYKr/ZqR4mX3kg3n3/5G4mpIQ77CDYnew
	a2TQh6qGmHEnJzUGJj+W5nbSIuUiSK4um+PSnV9OvyubjVgCKJDJlcfVOkQ4SbWBmhg6/K7gKWg
	QTpvp76Xoy8aXFw6+yLf6inNfMbojdlyOCM4Nvpb7fmZe9zUX2S+/15tGdAi1wtOmJwTvF57vff
	TxQ5a+vJwUrN488YhCjm7vERg0I08GpcjlmmpqymyipbWefDzauAarjotEo+5drlEmBYdTk4AV0
	s59iLdrXUrwM/hBT4UchTfXJslgniqGM4jIjgBbvGYm0YDhWHp1BG8Yrbj8H4jDsUufrhblzAzt
	x9xp71l1BdX3uIWdX38eHXSNCm5mGC5usD28p4xiNrnCo3mttHGz/jWzAIX7iOI7JBYg05i3899
	t8ZU7b7ifKa5q08/BTIFc0e2pReBWgEjfCGxLSL4H/HLYRiAYdIFzg1rXpdshNlqFNIfIcYbeF3
	zS0iDu+DksgWVZzvpmoNWAryLL4pyX9OsAZWOch6SEJ/4qzpcGw6+oDX4QhA2E8dwxHuDpuAJOW
	Aoch8nIIs=
X-Received: by 2002:a05:690c:448:b0:8b7:6ac8:5b73 with SMTP id 00721157ae682-8b7bf29efb3mr2664447b3.58.1797390794798;
        Tue, 15 Dec 2026 19:13:14 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.13.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:13:13 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 11/13] ALSA: jockey3: Add power management
Date: Tue, 15 Dec 2026 23:12:12 -0400
Message-ID: <20261216031214.1454822-12-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216031214.1454822-1-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add suspend, resume and reset_resume callbacks.

Suspend stops the URBs. Resume programs the rate again and restarts
them; reset_resume also repeats the initialization handshake first.
The URBs are restarted even if a step of that fails, so that the stall
check reports a device that did not come back. A failure leaves the
rate to be programmed again by the next .hw_params.

The card is set to D3hot for the duration, as snd-usb-audio does, so
the ALSA core holds every PCM ioctl until the device is back.

SNDRV_PCM_INFO_RESUME is not set. The device loses stream
synchronization across a suspend, so userspace has to prepare the
stream again.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 119 ++++++++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 39bb491c0ffa1..3e18eb05c9069 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -1565,6 +1565,10 @@ static int jockey3_set_rate(struct jockey3_chip *chip, unsigned int rate, bool c
  * not assume a sample-accurate position.
  *
  * SNDRV_PCM_INFO_JOINT_DUPLEX: both directions share the one hardware rate.
+ *
+ * SNDRV_PCM_INFO_RESUME is deliberately absent: the device loses stream
+ * synchronization across a suspend, so the ALSA core should return -ESTRPIPE
+ * and have userspace re-prepare rather than issue TRIGGER_RESUME.
  */
 #define JOCKEY3_PCM_INFO	(SNDRV_PCM_INFO_MMAP |		\
 				 SNDRV_PCM_INFO_INTERLEAVED |	\
@@ -1812,6 +1816,7 @@ static int jockey3_pcm_trigger(struct snd_pcm_substream *substream, int cmd)
 			urb_stream->running = true;
 			break;
 		case SNDRV_PCM_TRIGGER_STOP:
+		case SNDRV_PCM_TRIGGER_SUSPEND:
 			urb_stream->running = false;
 			break;
 		default:
@@ -2698,6 +2703,117 @@ static void jockey3_disconnect(struct usb_interface *intf)
 	usb_set_intfdata(intf, NULL);
 }
 
+/*
+ * Bring the device back up after a suspend: the initialization handshake if
+ * @init, then the rate, then the URBs. Caller holds rate_mutex.
+ *
+ * Stops at the first EP0 step that fails, since on a device that does not
+ * answer each one waits out a full control timeout. The URBs are started
+ * regardless: that also schedules jockey3_stall_work(), which reports a
+ * device that stayed silent. A device that did not come back at all is
+ * NOTATTACHED and on its way to jockey3_disconnect(), so it gets nothing.
+ *
+ * A failure leaves @rate_valid clear, so the next jockey3_pcm_hw_params()
+ * programs the device again.
+ *
+ * Return: the first error, or 0.
+ */
+static int jockey3_bring_up(struct jockey3_chip *chip, bool init)
+{
+	int ret = 0;
+	int err;
+
+	lockdep_assert_held(&chip->rate_mutex);
+
+	chip->rate_valid = false;
+
+	if (chip->dev->state == USB_STATE_NOTATTACHED)
+		return -ENODEV;
+
+	if (init)
+		ret = jockey3_initialize_ploytec(chip, NULL);
+
+	/* Unconditionally, as the vendor sequence does */
+	if (!ret)
+		ret = jockey3_set_rate(chip, chip->current_rate, true);
+
+	err = jockey3_start_urbs(chip);
+	if (!ret)
+		ret = err;
+
+	chip->rate_valid = !ret;
+	return ret;
+}
+
+static int jockey3_suspend(struct usb_interface *intf, pm_message_t message)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+
+	if (chip && intf == chip->intf0) {
+		dev_dbg(&intf->dev, "USB suspend, stopping URBs\n");
+
+		/*
+		 * Holds every PCM ioctl from here on in the ALSA core's
+		 * snd_power_wait() until jockey3_restore_device() sets D0, so
+		 * none of them reaches the hardware while it is down. This
+		 * driver does no autosuspend, so every suspend here is a system
+		 * one.
+		 */
+		snd_power_change_state(chip->card, SNDRV_CTL_POWER_D3hot);
+
+		/* Notify ALSA core to transition state and unblock userspace */
+		snd_pcm_suspend_all(chip->pcm);
+
+		scoped_guard(mutex, &chip->rate_mutex)
+			jockey3_stop_urbs(chip);
+	}
+	return 0;
+}
+
+static int jockey3_restore_device(struct jockey3_chip *chip, bool reset)
+{
+	int ret;
+
+	/*
+	 * The URBs are started even when a step fails. The USB core only logs
+	 * a failed resume and keeps the driver bound, and a ring that then
+	 * stays silent is what jockey3_stall_work() reports. The first error
+	 * is still returned.
+	 */
+	scoped_guard(mutex, &chip->rate_mutex)
+		ret = jockey3_bring_up(chip, reset);
+
+	/*
+	 * Releases the PCM ioctls jockey3_suspend() held, once the ring is
+	 * back. Whatever the bring-up returned: left in D3hot, every PCM ioctl
+	 * on the card would block until it is unplugged.
+	 */
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D0);
+	return ret;
+}
+
+static int jockey3_resume(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+
+	if (chip && intf == chip->intf0) {
+		dev_dbg(&intf->dev, "USB resume, restoring device\n");
+		return jockey3_restore_device(chip, false);
+	}
+	return 0;
+}
+
+static int jockey3_reset_resume(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+
+	if (chip && intf == chip->intf0) {
+		dev_dbg(&intf->dev, "USB reset resume, restoring device\n");
+		return jockey3_restore_device(chip, true);
+	}
+	return 0;
+}
+
 static const struct usb_device_id jockey3_ids[] = {
 	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_ME_PID), .driver_info = JOCKEY3_ME },
 	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_REMIX_PID), .driver_info = JOCKEY3_REMIX },
@@ -2724,6 +2840,9 @@ static struct usb_driver jockey3_driver = {
 	.soft_unbind = 1,
 	.probe = jockey3_probe,
 	.disconnect = jockey3_disconnect,
+	.suspend = jockey3_suspend,
+	.resume = jockey3_resume,
+	.reset_resume = jockey3_reset_resume,
 	.id_table = jockey3_ids
 };
 
-- 
2.47.3

