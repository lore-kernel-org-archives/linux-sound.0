Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837360;
	b=vNHCcUvJrF4BW/LIOfVg/H1i7g2/FMK6oEyqkmqHh7Png4ReJK5e2pGotDd/R0160uL3
	 nTgtc8eLGrd3LiYcijLx4870Q+i5cvuvlRkTTAOFCI9wX2VEGlTEqxwTZJIkt1MTrnglE
	 l1Ub5a5m6xqdN5owrB2dms5DQ+PMGZopfQDMg6wJkCCLB7uruZnRyYwQymTt/f6xFFMOG
	 VHG0FUIJv1/fw8/1sJXjHIL8+hDq/sJP93lnlSK9e8UIGs/50s0Svm2z35bj9TnlI0pKb
	 9q/RRl1U1kcYPDR2Os9tgJQdgjaG7XTu0fvytd6h5T9RMMpM89BVo+szHYVbq8WF7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837360;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P8n/jt/QFhNp2h4OEuKw69a4Py8+DuPNP0dLUc5aOoY=;
	b=fc3W/8m5w3T8K+eJVgw6KvlpOWw11Ha+kjEZ2cW/LPmTyb5REX7tK4vrCj9ZhlMk7BL1
	 LqPuWiGP7V5au6lT951cG9RFRc6yZeyRAU9dc/Q1XjFMeSQqpIQGLXTVruIDhseoniQku
	 VUAp0P58HxHGCD7a+jDV6kHFLQmbPp03i342wdbrT2I5rHf5vHkd75vNYcvFbdkstzz16
	 2qlfn3h62DTz/HY5aAI/va+yWlWZxUx2KYLHUlnVlme4Slx7IIdCy/61IiH+IfP1Sga8p
	 405XEHCWdUv7SaNiNQw3G+uZ8v/GFD9lD5pMzl9+2gFHMhFs3el6fGjCcbieXoOh7bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B6960A2603
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 17:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B6960A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso703542f8f.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 09:29:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837358; x=1797442158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P8n/jt/QFhNp2h4OEuKw69a4Py8+DuPNP0dLUc5aOoY=;
        b=OxVrDdWBubJDA4L/BwvB7zxPqt4zKRYL+C7nWUUw1CTivxRAxd4hQ+tN9CJwHLjBOO
         nV8sNpxburu9osppLDPAn95USsXltth4d2+NJJQr1JY3qG9r/RZ1bBbhwq5fFFrcr+AV
         P0Pr/bTM0EIJJ+OYBfVnPkYXmdyTN/Q9GPB51WxrbF+LSbQdMbxI1OuuMKZtePiA/Zsb
         BydtatJHj6r6IN3t7cGFp3MbcG7iIZh/Blfz58JvLJnU0SfAqYDVyFCHMNF83ULDELD6
         qZVtWy7usf0ah4ku13UeIWiiJgXojj7Y74HsaX7rWfZm7nevzmm5DehMP079LzDv6AwW
         2hRw==
X-Gm-Message-State: AB4q+uGIYZqmWZ832DtdYeELtcXUl2oU9s07Uf2eLPE8rYdhsZgZqZkS
	tlkgT3mySQW4NTM+ef/jrKUjhrL+HnhL+xxRiYNkuD/8CLXPCmjd9uYuKFl+Fjff
X-Gm-Gg: AZFdTZfSZ2Abr+Q+q976sgmEkew98Z02vgbtZ4IhVPPWRg2st6R9Mb/OIDykeFzOAM6
	2WCTNexXtyAdLbr0nfnu3dcES9RdDvZZZq//dCjcQMqNVBq8FTGYA6M898FIlMY6VZBmgy+kV2U
	Cmgm3OGLg0P63FglrRUleBoVhdksNKJhO7tB+1zZr0Ylo+kzNi+GCyXEjj8OHxX2LdWpm7pD7U5
	oy+b0XZfaWPk7D60aaChnzYAuDWGFtkxG7sw6Ae3aKuqvk/WpedJ4YbAcMu9ofYRUC2FvXRnqwM
	g34aJuXFVYStrBG4uQ8Qdo5xWgTB7h5pz+JvPRvYsg5Dx2xwyyGFkDW5d45SslLcNEmuyefx3qX
	0Fj4flHbU7SOoqVlKDH44Q7wyX4PaLYeN+HxnDOnD5SuXez1TevOAtrmEmHTxMbpgTkb0rnrkVx
	FcDyFx8udqJkAhbDqQ0X2qcfL9VQJgIXN/lP5dn8F32MHsog6kPh7XTePRQKzq6FIV4hdVbqGo8
	0POr96Ahe91gid9k/f8WTFqmd/wOqDKpl8jA8tl8xbMjH1i3FH1IaroAPXzlhChVTxfkT6KehlA
	bBM/MY5SP1ciFdNyUjO+jT92ChIDhoXP2H6i9txZaVpsGdThDu/KBJdZaa1rgzyG6yub//Jy2zi
	iTtkW57y66ktOyYhfjx0fZbrYPnsXvKSKJ2r9f1JR6T6ch2tBLzP8
X-Received: by 2002:a05:6000:4b1e:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4e04c02125emr6655752f8f.30.1796837358308;
        Wed, 09 Dec 2026 09:29:18 -0800 (PST)
Received: from cachyos (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm7545440f8f.59.2026.12.09.09.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:17 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-usb@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	=?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>,
	David Fredman <davfre@gmail.com>
Subject: [PATCH v9 5/8] ALSA: usb: babyfacepro: add S3 suspend/resume
Date: Wed,  9 Dec 2026 18:28:58 +0100
Message-ID: <20261209172901.61994-6-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209172901.61994-1-ismail@ismailbahloul.com>
References: <20261209172901.61994-1-ismail@ismailbahloul.com>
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

The device loses its registers across a system suspend.  On suspend,
move the card to D3hot, let the PCM core suspend the substreams
(applications get -ESTRPIPE and restart), then kill the session's URBs
before cancelling the stream work their handlers queue.  On resume,
re-run the cold init, replay the cached mixer state and flags, and
move the card back to D0, also when the resume fails, so that control
and PCM calls return an error instead of waiting.  A resume that
follows a device reset goes through reset_resume instead of a re-probe,
so the cached state is replayed in place.

Autosuspend stays off: the driver does not set supports_autosuspend,
so the USB core keeps the device awake while the interface is bound.

Co-developed-by: David Fredman <davfre@gmail.com>
Signed-off-by: David Fredman <davfre@gmail.com>
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
 sound/usb/babyfacepro/babyfacepro.c | 96 ++++++++++++++++++++++++++---
 sound/usb/babyfacepro/babyfacepro.h |  4 +-
 2 files changed, 89 insertions(+), 11 deletions(-)

diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/babyfacepro.c
index a7c33ebb4..ccc8b6d53 100644
--- a/sound/usb/babyfacepro/babyfacepro.c
+++ b/sound/usb/babyfacepro/babyfacepro.c
@@ -3,7 +3,8 @@
  * RME Babyface Pro / Pro FS - proprietary-mode USB audio driver
  *
  * Core driver: USB vendor requests + cold init, interrupt-URB PCM
- * streaming, and the card lifecycle (probe/disconnect/module entry).
+ * streaming, the mixer-state replay after a resume, and
+ * the card lifecycle (probe/disconnect/PM/module entry).
  *
  * See babyfacepro.h for the shared device state and register map,
  * and babyfacepro-ctl.c for the ALSA control surface.
@@ -198,9 +199,9 @@ int bf_pitch_write(struct snd_usb_babyface *chip, int pitch)
 }
 
 /* The cold-start init (cap_coldplug.pcap), verbatim from the user-space
- * reference (protocol::streaming_init).  Run at probe, where the
- * device state is unknown; a session start does not need it (see
- * babyface_stream_start()).
+ * reference (protocol::streaming_init).  Run at probe and after resume,
+ * where the device state is unknown; a session start does not need it
+ * (see babyface_stream_start()).
  */
 int bf_cold_init(struct snd_usb_babyface *chip)
 {
@@ -267,8 +268,17 @@ int bf_cold_init(struct snd_usb_babyface *chip)
 	return 0;
 }
 
-/* Re-apply the whole cached mixer state to the device, whose registers
- * the cold init cleared.  Caller holds chip->mutex.
+/* Units probed since the module was loaded.
+ * The SELECT selection is not in the readback, and the values alsactl
+ * restores right after a probe are the ones of the last alsactl store.
+ * After a boot that is the last shutdown, the newest there is.  A later
+ * probe of the same unit (a usbfs claim released, an unbind, a replug)
+ * may follow SELECT presses made since, so bf_panel_select_put() needs
+ * to tell the two apart.
+ */
+/* Re-apply the whole cached mixer state after a resume (the device
+ * lost its registers across a system suspend - TotalMix does the same
+ * re-apply).  Caller holds chip->mutex.
  */
 int babyface_restore_state(struct snd_usb_babyface *chip)
 {
@@ -729,8 +739,9 @@ static int babyface_stream_start(struct snd_usb_babyface *chip)
 	/* A session start is what the RME Windows driver sends
 	 * (cap_audio): the trigger pair, the URBs, the arm.  The device
 	 * keeps its mixer state between sessions, so nothing is cleared
-	 * or re-applied here; the cold init runs at probe only.  The rate
-	 * is written first: hw_params only re-points the speed multiplier.
+	 * or re-applied here; the cold init runs at probe and resume
+	 * only.  The rate is written first: hw_params only re-points the
+	 * speed multiplier.
 	 */
 	ret = bf_clock_write(chip);
 	if (ret < 0)
@@ -1597,7 +1608,8 @@ static int babyface_probe(struct usb_interface *intf,
 	card->private_free = babyface_private_free;
 
 	chip->dev = usb_get_dev(dev);
-	/* USB autosuspend is untested: nothing in this driver holds a PM
+	/* USB autosuspend is untested: babyface_suspend()/_resume() don't
+	 * check PMSG_IS_AUTO, and nothing in this driver holds a PM
 	 * reference while streaming, so an autosuspend request could race
 	 * a live stream.  Disable it explicitly rather than ship an
 	 * untested code path - full autosuspend support (correct
@@ -1865,6 +1877,69 @@ static void babyface_disconnect(struct usb_interface *intf)
 	snd_card_free_when_closed(chip->card);
 }
 
+static int babyface_suspend(struct usb_interface *intf, pm_message_t message)
+{
+	struct snd_usb_babyface *chip = usb_get_intfdata(intf);
+
+	if (!chip)
+		return 0;
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D3hot);
+	snd_pcm_suspend_all(chip->pcm);
+	/* The URB handlers queue the work: kill them first. */
+	scoped_guard(mutex, &chip->mutex) {
+		if (chip->streaming)
+			babyface_stream_kill(chip);
+	}
+	cancel_work_sync(&chip->stream_work);
+	return 0;
+}
+
+/* The register state of a resumed device.  Caller holds chip->mutex. */
+static int bf_resume_locked(struct snd_usb_babyface *chip)
+{
+	int err;
+
+	err = usb_set_interface(chip->dev, BF_IFACE, chip->alt);
+	if (err < 0)
+		return err;
+	err = bf_cold_init(chip);
+	if (err < 0)
+		return err;
+	err = babyface_restore_state(chip);
+	if (err < 0)
+		return err;
+	return bf_state_apply_flags(chip);
+}
+
+static int babyface_resume(struct usb_interface *intf)
+{
+	struct snd_usb_babyface *chip = usb_get_intfdata(intf);
+	int err;
+
+	if (!chip)
+		return 0;
+
+	/* The device lost its state across the suspend; re-run the cold
+	 * init and re-apply the cached mixer state.  Suspended PCM
+	 * substreams are woken by the core - apps get -ESTRPIPE and
+	 * restart (prepare starts a new session).
+	 *
+	 * This is also the reset_resume handler.  Some hosts reset the
+	 * device on resume; that needs nothing more than the cold init
+	 * already does here, and without the handler the USB core unbinds
+	 * and re-probes the driver instead: the card goes away, open PCMs
+	 * fail, and udev's alsactl restore then loads the mixer state
+	 * stored at the last shutdown over the current one.
+	 */
+	scoped_guard(mutex, &chip->mutex)
+		err = bf_resume_locked(chip);
+	/* Back to D0 even on an error, so a control or PCM call fails
+	 * instead of sleeping until the next resume.
+	 */
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D0);
+	return err;
+}
+
 static const struct usb_device_id babyface_ids[] = {
 	{ USB_DEVICE(USB_VENDOR_RME, USB_PRODUCT_BABYFACE_PRO_FS) },
 	{ }
@@ -1875,6 +1950,9 @@ static struct usb_driver babyface_driver = {
 	.name = "snd-usb-babyface-pro",
 	.probe = babyface_probe,
 	.disconnect = babyface_disconnect,
+	.suspend = babyface_suspend,
+	.resume = babyface_resume,
+	.reset_resume = babyface_resume,
 	.id_table = babyface_ids,
 };
 
diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/babyfacepro.h
index 18bc7f005..bd26ff8a8 100644
--- a/sound/usb/babyfacepro/babyfacepro.h
+++ b/sound/usb/babyfacepro/babyfacepro.h
@@ -12,7 +12,7 @@
  * snd-usb-audio quirk.
  *
  * babyfacepro.c holds the card lifecycle, the PCM stream and the
- * mixer-state persistence across re-probes;
+ * mixer-state persistence across re-probes and resume;
  * babyfacepro-ctl.c holds the ALSA control surface - the hardware
  * mixer.
  *
@@ -401,7 +401,7 @@ void babyface_pcm_stop_both(struct snd_usb_babyface *chip, snd_pcm_state_t state
 void babyface_stream_work(struct work_struct *work);
 extern const struct snd_pcm_hw_constraint_list bf_rates_constraint;
 
-/* Mixer-state persistence across interface re-probes. */
+/* Mixer-state persistence across interface re-probes/resume. */
 int babyface_restore_state(struct snd_usb_babyface *chip);
 int bf_state_apply_flags(struct snd_usb_babyface *chip);
 
-- 
2.56.1

