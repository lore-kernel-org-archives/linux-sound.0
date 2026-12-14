Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272541;
	b=iTgkwIuHJ46TbcAqRBI2vUd/k6RLa+oxlnGSUErcj6PZC0LNvvWb1eCle2vHqOBMnGTB
	 2hfBaBud0XbFMfMQVE4IGBGLA4/9jXhHU8UEvBRSvnm4A1xgexcvCSb82edmiWmYEQOzi
	 u8JbvC8pGa266/ex7AXHzG6OTLbLSrXoLwZP/x2Cxg1EEnTCZiBmKieKk9Pn6ciCdXjWr
	 w4d2hMu8NGrpQ2CPhdneVaebLcA2BzQTch7D0dWsd4IVGO9kjY+jfZeGxV2Db0Uj5gH54
	 UXUw8/SVDPw3sZGHiX0go+a5KKOC98nuHcT8TP786MN+zxHzB+UOUGDZuXfi0c59zDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hM2aTZAuJu6wOO/PgwCDduEDj55rxgNaFqdObYJP+vs=;
	b=W+E8Ek60LXJvVY2SdQRpEXLKaX6UJ/LAF4UPt9uuB91S7mMVCNbK0+yekT5w2EUnUr2o
	 Ov0Z5KjBXKQ7lDxDcY3dfMs5vp9yPaybzSPFYck3rLr0VJ4ns60LLmCISldg8Z73eX6N0
	 3F1/lJseIsZ0UClJLognO3RjG7uTVZz1I1nVqbHSzsPs5cEFuk6RQp6Tfw4TMR0WdZj2L
	 bsL2lilKVBGeQNd80NBbQ0cdOAvbpsRphmL4wcheTgekSpR5bPzkeIjjWn5Fk1+J6lt28
	 N78V8/wU5U/fHEV3aCh+OcK8vA39Z0TBSPYs0cwwgSgJDTUK9DxsS/jZUjcj93spv5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3KYySKw;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A5F606A32C
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A5F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3KYySKw
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67da564d9f2so4419261d50.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 10:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272540; x=1797877340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hM2aTZAuJu6wOO/PgwCDduEDj55rxgNaFqdObYJP+vs=;
        b=o3KYySKw4x88GK2cLXhRP4ist3uOsY9boeSchq0WSSa77JpxIc/gEtzZn2zCD39epb
         +kxKriTzg26ifPhwRbNRxWGQzPfFvTA4EKT4z4zgY9OGMhBbcmcSQA99wRB9SDchy+i5
         JKHvjFYGW7DFuRUVe9NY0+BM/hFnEDtqPCuBWOUbycwLm45J73tdy1/VCI0Ex6lXZh6J
         57VOi/KoYPXaxJdMHnRRlbRdkrmDLZL+eXB1j7+TYFj3E2p9vYJwHPKdK96C1HZSSpDf
         LkHAcx701WUCBLxbcbOCnkVk+8gPlDD+xG44XNE+/ueIuMGi+1s5SJ+WyTe6o3ZV4Nd9
         Mfyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272540; x=1797877340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hM2aTZAuJu6wOO/PgwCDduEDj55rxgNaFqdObYJP+vs=;
        b=Vxhl9uYKgUp7JbbcXkWybgYuhkvOg9/uPEMN79MJGdWX7Hs+yim9lpkdViO7buhya3
         HoLTpB6J399LMh9VYZC12XoQftA1ba4HYqQoY0FZXU0wTinVgUrtJGAnPQ7If6vPqxlL
         LyG0OXwDCvkmvmfUXZbLYEkuzv45zmEE7fa/Bk9ucqcqc1E34I+y+KLEFCtxJqER73m8
         amPRYsiFudwB4sDLNmaU4yzytmdigihBSsFSpv2XvZPF35cXaX93a7lPJ1D8pSbNMC4n
         4WCp1Do1NlmlnUGEXhh69fP+a4L6AG5773pbqR5gVI4og92xpcSxFxhNgWBIwSF9d4zb
         dubw==
X-Forwarded-Encrypted: i=1; AL+hErE3BnatciLY2rE3LGQf+w67fOyFVw3ofJ+V23rc3qOv5XYPcUq5DNTRfR0M65W8554VZ5CyWIJhmz/JBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGm56OwnJNn/VP3QED+J2HWjnTRwb0WsTfo2ZUgYWUVmSaRejCD
	im45ZPXrveKJNRQ5VVCUKfkKPaMza6oB7fJNEUc0TJ8CwCEMyCiWLR5i
X-Gm-Gg: AZFdTZesUmfBfBFpgn6tBRFzFxitoP/2m9ARmORowTUIIbsYHPQKCZKZgwggrdROtrd
	dhEd9/baWNsEhgplALoo6zs0PtNJywc+borR0xu5QdeFgqW4p5XDD97BNVF6c9YFCEHnb0A2Rdb
	kTs/mNQsk7nrPzSCcbuFTIyz/U1aiLtg6vvNAgcTdFjiW5G7TnpvOvJ7zdwrJCHEBU0PPeY2Tl6
	l7m3edxp8DULMmcslyJMRU9e5oLV/+6VkGEa0vKfYptZ9f9TsRmMcIxqM8NG3ebeumunBEQeK/M
	DvaT4iodMKGYn5p1XX1x+gcpNdr38aK186BFfSBgSmcshEOhzmWbfc0nMGf+/LnwIjt55c4L7aY
	YbHoBMml+LwmK1uHjAJrq+qfE2qTLUJgHfRRExkZ1XvMUDCFlvH32tgTZOgQknGjLPAjibUe5bg
	8AC8+nIH9o9EiJhuW2vpR/g2YOFyvreUY0+/KVtUQRqtLJHdYb/s7lGdOtRaZHyypAPZ2KOvenN
	2UxfHZEwwizv/WP+n3a7PNoi6mj8khbHuQoLKzbsTobecEotgIkGx3+dxrwbJoN0MWVUPESeXPN
	y+J3Y33PE/GhuG5IrrNUCHwn2OpHuRwE/Qz8UKQ0R6dQTbxOG/GqbP9K1RwxTOUOO5UgKhyElCP
	XqtXvrdwxPBQ7OZweXBhGLNOCairB05fhyh2TR/jM4LAncH2iiq6qeLMl4DvUsg==
X-Received: by 2002:a53:ac98:0:b0:680:4dff:f4c1 with SMTP id 956f58d0204a3-68067e506fdmr3308673d50.75.1797272539929;
        Mon, 14 Dec 2026 10:22:19 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:22:19 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 11/13] ALSA: jockey3: Add power management
Date: Mon, 14 Dec 2026 14:20:57 -0400
Message-ID: <20261214182100.412414-12-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214182100.412414-1-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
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
check reports a device that did not come back.

The card is set to D3hot for the duration, as snd-usb-audio does, so
the ALSA core holds every PCM ioctl until the device is back.

SNDRV_PCM_INFO_RESUME is not set. The device loses stream
synchronization across a suspend, so userspace has to prepare the
stream again.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 110 ++++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index e076fa6f62c8b..5a889c44f90f0 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -1545,6 +1545,10 @@ static int jockey3_set_rate(struct jockey3_chip *chip, unsigned int rate, bool c
  * SNDRV_PCM_INFO_BATCH: the hardware pointer only advances once per completed
  * bulk URB (a whole Ploytec frame group), never per sample, so userspace must
  * not assume a sample-accurate position.
+ *
+ * SNDRV_PCM_INFO_RESUME is deliberately absent: the device loses stream
+ * synchronization across a suspend, so the ALSA core should return -ESTRPIPE
+ * and have userspace re-prepare rather than issue TRIGGER_RESUME.
  */
 #define JOCKEY3_PCM_INFO	(SNDRV_PCM_INFO_MMAP |		\
 				 SNDRV_PCM_INFO_INTERLEAVED |	\
@@ -1782,6 +1786,7 @@ static int jockey3_pcm_trigger(struct snd_pcm_substream *substream, int cmd)
 			urb_stream->running = true;
 			break;
 		case SNDRV_PCM_TRIGGER_STOP:
+		case SNDRV_PCM_TRIGGER_SUSPEND:
 			urb_stream->running = false;
 			break;
 		default:
@@ -2649,6 +2654,108 @@ static void jockey3_disconnect(struct usb_interface *intf)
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
+ * Return: the first error, or 0.
+ */
+static int jockey3_bring_up(struct jockey3_chip *chip, bool init)
+{
+	int ret = 0;
+	int err;
+
+	lockdep_assert_held(&chip->rate_mutex);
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
+	return ret ?: err;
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
@@ -2675,6 +2782,9 @@ static struct usb_driver jockey3_driver = {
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

