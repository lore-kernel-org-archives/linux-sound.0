Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869563;
	b=rNcZ9YXgnjKKbGRAqbKV0/pGswKifEFLkCzfUPAmIZcLXr9m6tM3w8KMhUa2lxlLPJ21
	 pdxw4A9QPVod2RBA8CawcjedsiR9FwCUFD229T1V7YdmlJqNDK5Abn+udR64s9va2GBvb
	 wT+IbfxK8VBEqp8bwGQQPg7sgcQ/FIG9zVE5+MbI5iejqWXH8VHtDdMTjpJTQQsOtYoFa
	 NmxeIcs8XJOMtwh4JJ1GasrzUAGKeSCFsWDaQxAd+JYVo+3EMnCdearCxjCipk0e1ys+G
	 IZsJBZFxRuzo5QuZBrzvOzWy9NbI6+49NPGgltkgYKb/eBlXo28tXJUj/oH/KCw9e/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rlCMGAVjr9ilwdlk5DUMNIMMLOXy/wYu4e2yHeTHdw8=;
	b=dcrFq09x3KcxfKb2e1jmelwTmiz+3HsgZFqtDM6HoR7WPoCH2iaFM9RgZVKL3O9BN1tY
	 uZVCT71/3lhsH5n2cviO5phBSEtuNuBSqqojqOeMgR0MEF0HThoHAvcCUq03E4QWCUGqk
	 ERjAfMVuYPLwiKxU/dibFqZdxHPhrd2PXGxg9SVJwpkAImmJ/O1t85KjbmonLCDnwkT9m
	 l2E7FzK/PsbGRMoth+0wlaR41+qKbuA649Tk8j/xx+0Ls92F6XLMbiVESQyKb2cA8zU0D
	 84aSLGnNzU+pWWgn+O18DLDyycPpPHOoSQCfJpBbC9TK7ApZPZVrSxjHXqWEE1Zy4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAUbiezM;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEAC606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 02:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BEAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAUbiezM
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53644ab1f7bso13053201cf.3
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 18:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869562; x=1797474362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlCMGAVjr9ilwdlk5DUMNIMMLOXy/wYu4e2yHeTHdw8=;
        b=sAUbiezMW2fx67MeJD/E2Wb/3KZ1DZOZGofNH63UHhlv7DuXKvMEeH+74daNV22oad
         tAiW+EPEK9Oll7g+Iztgfyo2lYvwt2o8i/Gax0Y35u+S655tlwL6kDX9ap1dj759Ebh/
         Y9ey6yWlTalTIWLRNqgNFQymxsEXZTWZbsye0nEtMujwsM8+fBopbGKwuMqDLfsBdYju
         RC6oFjVcBk0tgeenrZL5M+xwvlzKOq1XoYEALYS6aYd+QN1U/0GUE5mhgKBJCN9YPdLs
         n2B39WTI8actYVpNPDeJHpGZQczCh4/q4NqQv6O4OCl3XwjnqZ8SP45KW6kZv9nSDuRp
         eUng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869562; x=1797474362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlCMGAVjr9ilwdlk5DUMNIMMLOXy/wYu4e2yHeTHdw8=;
        b=z+WZAqBBD/AC/Lf6RxVaCp6KreeaWMbeDB0fNTgcadd9lZFTi3X/hexftoWsBE0UJe
         PBWJh20Dxn6PxxKxoiWZEKBXJQHl9mj5OGSIxl059HZ+HwaKR3OI+oDFru4PfiT97Vkx
         U6R7jffc0v9MG+V4sDrIyiZoUB1uM3/KTqlMCCwSUdTheAuFtYPPdC5N1q91jgjxW+QQ
         +cfbsXw6AbvQoLERl3lHdipbNHdaKYPUH9DASAkNs86O8xuN3HakPJ9WQvrlAuh7fgPf
         l4Vdu/p4iZaOCd80+Vp8fgI4DJEI5V7DqhIXIATYkirCmt9xoVqhIQn/v3J7Y9x7mBJT
         Svhw==
X-Gm-Message-State: APuU4Z+UmRMtHBqNEJT3mLrl3ZAv/GB9JY6D04lggAJui5fhqKHlOZ9C
	3jD6ZTKqmmLOmWS58Dm2yolLycb+vFQGvNlW7yWu3rdMMYhYgKth1N5ScJX6xHC3
X-Gm-Gg: AZFdTZfoMO8nEBd8Hu8Sq8y6rh9va5SuKKRC/oe82xsIiCsEIjEtYmhy07ZXCF+BqUL
	gKOf9D3UZZ1vU90uO+AmXw9wM+mRrm/JrCiSuwDz8zUMjbrs0I1fH3qsF1tDBE6vLjG22UcycAf
	Os5HZ8htOBdW86wQV+wPv5jRZyc/DlZkoFt0SOhOCwUPH+zPq2cwVZixmXl28FBwm1955IlMOiI
	C6tQ5i5HW+1ihonXObfiApvL5p2gkS/64kiQiQWm/ZA3bj8XE7BAGxoPW5M0r/TizSg/ebS9YCk
	Fn4XwnS3xvdA0eP083DpZgs961HXnbCWB1+kvEXXkxoX/bIgdOjdAhOM0RCBIzPrnLmA7+nTyux
	qCnz/RQUf/4Q6dHOwovBcM7XArSqLRGyehRlF9HX2QCgitk/1bNq5AdTUTaolXW5wlkZV6AaP61
	UMaKtvaqy5Tz3hnlSdFK08+06Htv963sdt88aHLYEynSUWGFdL7vzabw1aAFFzaBZrv8hYgKfhb
	tfDGp9+Bx5PZLXkHOIPeYGbiQ7QNqj1Oi/JEzeHGqnfUqsmhuhyRFXD4gx7nzTq9E6UBjQ6+6B9
	qSSmJhh9HPdXvQHd8ZFe6YwlUjZGqojJxB/HxRSXAdRdjEUrXgLH4ORSwVfxLH5Y+c8WUIrqRib
	xGpntvQZSIv2nqywWJsZRNVDt9s9Y5J3aJ037i0DjR5OW56APxE0=
X-Received: by 2002:ac8:5711:0:b0:55d:13c7:c231 with SMTP id d75a77b69052e-55e7da1556cmr71110511cf.58.1796869562142;
        Wed, 09 Dec 2026 18:26:02 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36127481cf.17.2026.12.09.18.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:26:01 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH] ALSA: usb-audio: Add native DSD support for Creative Sound Blaster AE-X
Date: Wed,  9 Dec 2026 22:25:39 -0400
Message-ID: <20261210022539.1982695-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Creative Sound Blaster AE-X (041e:32b6, Realtek ALC4082 USB audio
controller) plays native DSD on its analog outputs.  Altsetting 3 of the
front panel (interface 4) and rear (interface 5) playback interfaces,
the 32-bit one, takes DSD in 32-bit words at the DSD bit rate / 32 once
a vendor request has put the interface in DSD mode:

  bmRequestType 0x40, bRequest 0x6c, wValue 0, wIndex 0, 4 data bytes

The data holds one mode byte for each of the interfaces 4, 5 and 6 plus
an unused fourth one; 0xff leaves an interface as it is.  The modes are
0 = PCM, 1 = DSD64, 2 = DSD128 and 3 = DSD256.  The Windows driver sends
the mode when it sets the format of a stream, waits 50 ms before it
sets up the stream, and sends PCM mode again when the stream is closed.

The altsetting still has to carry S32_LE PCM at all of its rates, so add
a DSD_U32_LE copy of its audioformat that only has the DSD rates 88200,
176400 and 352800 Hz.  The front panel goes up to 192 kHz, so it gets
DSD64 and DSD128 only.  Send the mode for the PCM format and rate from
snd_usb_select_mode_quirk(), which gets the endpoint instead of the
audioformat for that, and set PCM mode again when the interface is
closed after a DSD stream.

Tested on the rear output with this patch: aplay -f DSD_U32_LE at
88200, 176400 and 352800 Hz sends modes 1, 2 and 3, PCM mode again on
close (also after an interrupted stream), and plays a clean 1 kHz DSD
tone through an analog loopback at all three rates (52-56 dB tone to
noise); a DSD rate the card can't take is refused; S32_LE PCM on the
same altsetting, and PCM right after a DSD stream, play at the normal
level.  DSD_U32_LE (oldest DSD byte in the most significant byte of each
little-endian word) is the right byte order: with the bytes the other
way round the tone to noise drops from 52 dB to 12 dB.  On the front
panel output, DSD64 and DSD128 send modes 1 and 2 and PCM again on
close, and a DSD tone sounds as clean as the PCM one on headphones (by
ear only; there is no loopback for that jack).

The mode request was seen in the Windows driver's USB traffic; the DSD
mode values were confirmed on the card.  The code and this message were
written with the help of an AI coding assistant (Claude).

Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
 sound/usb/endpoint.c |  10 ++--
 sound/usb/quirks.c   | 136 ++++++++++++++++++++++++++++++++++++++++++-
 sound/usb/quirks.h   |   7 ++-
 sound/usb/stream.c   |  14 ++++-
 4 files changed, 160 insertions(+), 7 deletions(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 02f0049cacf3..87c2724c90ee 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -965,9 +965,11 @@ void snd_usb_endpoint_close(struct snd_usb_audio *chip,
 	usb_audio_dbg(chip, "Closing EP 0x%x (count %d)\n",
 		      ep->ep_num, ep->opened);
 
-	if (!--ep->iface_ref->opened &&
-		!(chip->quirk_flags & QUIRK_FLAG_IFACE_SKIP_CLOSE))
-		endpoint_set_interface(chip, ep, false);
+	if (!--ep->iface_ref->opened) {
+		if (!(chip->quirk_flags & QUIRK_FLAG_IFACE_SKIP_CLOSE))
+			endpoint_set_interface(chip, ep, false);
+		snd_usb_endpoint_close_quirk(ep);
+	}
 
 	if (!--ep->opened) {
 		if (ep->clock_ref) {
@@ -1514,7 +1516,7 @@ int snd_usb_endpoint_prepare(struct snd_usb_audio *chip,
 			return err;
 	}
 
-	err = snd_usb_select_mode_quirk(chip, ep->cur_audiofmt);
+	err = snd_usb_select_mode_quirk(chip, ep);
 	if (err < 0)
 		return err;
 
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index ab149b22778f..e61383775a23 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2155,12 +2155,72 @@ void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs)
 	}
 }
 
+/*
+ * Creative Sound Blaster AE-X: altsetting 3 of the front panel (4) and
+ * rear (5) playback interfaces takes native DSD as well as S32_LE PCM, in
+ * 32-bit words at the DSD bit rate / 32.  A vendor request selects PCM or
+ * DSD64/128/256 mode; it carries one mode byte for each of the interfaces
+ * 4, 5 and 6 plus an unused one, and 0xff leaves an interface unchanged.
+ */
+#define AEX_REQ_DSD_MODE	0x6c
+#define AEX_DSD_MODE_PCM	0
+
+static bool creative_aex_dsd_iface(struct snd_usb_audio *chip, int iface)
+{
+	return chip->usb_id == USB_ID(0x041e, 0x32b6) &&
+	       (iface == 4 || iface == 5);
+}
+
+static int creative_aex_set_dsd_mode(struct snd_usb_audio *chip, int iface,
+				     u8 mode)
+{
+	u8 buf[4] = { 0xff, 0xff, 0xff, 0xff };
+	int err;
+
+	buf[iface - 4] = mode;
+	err = snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0),
+			      AEX_REQ_DSD_MODE,
+			      USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_DEVICE,
+			      0, 0, buf, sizeof(buf));
+	if (err < 0)
+		return err;
+	/* the vendor driver waits as long before it sets up the stream */
+	msleep(50);
+	return 0;
+}
+
+static int creative_aex_select_mode(const struct snd_usb_endpoint *ep)
+{
+	u8 mode = AEX_DSD_MODE_PCM;
+
+	if (ep->cur_format == SNDRV_PCM_FORMAT_DSD_U32_LE) {
+		switch (ep->cur_rate) {
+		case 88200:	/* DSD64 */
+			mode = 1;
+			break;
+		case 176400:	/* DSD128 */
+			mode = 2;
+			break;
+		case 352800:	/* DSD256 */
+			mode = 3;
+			break;
+		default:
+			return -EINVAL;
+		}
+	}
+	return creative_aex_set_dsd_mode(ep->chip, ep->iface, mode);
+}
+
 int snd_usb_select_mode_quirk(struct snd_usb_audio *chip,
-			      const struct audioformat *fmt)
+			      const struct snd_usb_endpoint *ep)
 {
+	const struct audioformat *fmt = ep->cur_audiofmt;
 	struct usb_device *dev = chip->dev;
 	int err;
 
+	if (creative_aex_dsd_iface(chip, fmt->iface))
+		return creative_aex_select_mode(ep);
+
 	if (chip->quirk_flags & QUIRK_FLAG_ITF_USB_DSD_DAC) {
 		/* First switch to alt set 0, otherwise the mode switch cmd
 		 * will not be accepted by the DAC
@@ -2234,6 +2294,18 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep)
 		ep->snap_fb_quirk = 1;
 }
 
+/* called when the last endpoint of an interface has been closed */
+void snd_usb_endpoint_close_quirk(struct snd_usb_endpoint *ep)
+{
+	struct snd_usb_audio *chip = ep->chip;
+
+	/* don't leave the interface in DSD mode for the next user */
+	if (creative_aex_dsd_iface(chip, ep->iface) &&
+	    ep->cur_format == SNDRV_PCM_FORMAT_DSD_U32_LE &&
+	    !atomic_read(&chip->shutdown))
+		creative_aex_set_dsd_mode(chip, ep->iface, AEX_DSD_MODE_PCM);
+}
+
 /* quirk applied after snd_usb_ctl_msg(); not applied during boot quirks */
 void snd_usb_ctl_msg_quirk(struct usb_device *dev, unsigned int pipe,
 			   __u8 request, __u8 requesttype, __u16 value,
@@ -2361,6 +2433,68 @@ u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
 	return 0;
 }
 
+/*
+ * snd_usb_dsd_audioformat_quirk() is called from stream.c for devices that
+ * take native DSD on an altsetting that carries PCM as well, but only at
+ * some of its rates.  It returns a copy of @fp with the DSD format and
+ * these rates, or NULL.
+ */
+struct audioformat *
+snd_usb_dsd_audioformat_quirk(struct snd_usb_audio *chip,
+			      const struct audioformat *fp)
+{
+	static const unsigned int aex_dsd_rates[] = { 88200, 176400, 352800 };
+	struct audioformat *dsd, *ret = ERR_PTR(-ENOMEM);
+	unsigned int i, j, rate;
+
+	if (!creative_aex_dsd_iface(chip, fp->iface) || fp->altsetting != 3 ||
+	    !(fp->formats & SNDRV_PCM_FMTBIT_S32_LE))
+		return NULL;
+
+	dsd = kmemdup(fp, sizeof(*fp), GFP_KERNEL);
+	if (!dsd)
+		return ret;
+	INIT_LIST_HEAD(&dsd->list);
+	dsd->chmap = NULL;
+	dsd->rate_table = kcalloc(ARRAY_SIZE(aex_dsd_rates),
+				  sizeof(*dsd->rate_table), GFP_KERNEL);
+	if (!dsd->rate_table)
+		goto error;
+	if (fp->chmap) {
+		dsd->chmap = kmemdup(fp->chmap, sizeof(*fp->chmap), GFP_KERNEL);
+		if (!dsd->chmap)
+			goto error;
+	}
+
+	dsd->formats = SNDRV_PCM_FMTBIT_DSD_U32_LE;
+	dsd->nr_rates = 0;
+	dsd->rates = 0;
+	for (i = 0; i < ARRAY_SIZE(aex_dsd_rates); i++) {
+		rate = aex_dsd_rates[i];
+		for (j = 0; j < fp->nr_rates; j++) {
+			if (fp->rate_table[j] == rate)
+				break;
+		}
+		if (j == fp->nr_rates)
+			continue;
+		dsd->rate_table[dsd->nr_rates++] = rate;
+		dsd->rates |= snd_pcm_rate_to_rate_bit(rate);
+	}
+	if (!dsd->nr_rates) {
+		ret = NULL;
+		goto error;
+	}
+	dsd->rate_min = dsd->rate_table[0];
+	dsd->rate_max = dsd->rate_table[dsd->nr_rates - 1];
+	return dsd;
+
+ error:
+	kfree(dsd->chmap);
+	kfree(dsd->rate_table);
+	kfree(dsd);
+	return ret;
+}
+
 void snd_usb_audioformat_attributes_quirk(struct snd_usb_audio *chip,
 					  struct audioformat *fp,
 					  int stream)
diff --git a/sound/usb/quirks.h b/sound/usb/quirks.h
index 38b3d1344525..f3a830b6b000 100644
--- a/sound/usb/quirks.h
+++ b/sound/usb/quirks.h
@@ -33,18 +33,23 @@ int snd_usb_is_big_endian_format(struct snd_usb_audio *chip,
 				 const struct audioformat *fp);
 
 void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep);
+void snd_usb_endpoint_close_quirk(struct snd_usb_endpoint *ep);
 
 void snd_usb_ctl_msg_quirk(struct usb_device *dev, unsigned int pipe,
 			   __u8 request, __u8 requesttype, __u16 value,
 			   __u16 index, void *data, __u16 size);
 
 int snd_usb_select_mode_quirk(struct snd_usb_audio *chip,
-			      const struct audioformat *fmt);
+			      const struct snd_usb_endpoint *ep);
 
 u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
 					struct audioformat *fp,
 					unsigned int sample_bytes);
 
+struct audioformat *
+snd_usb_dsd_audioformat_quirk(struct snd_usb_audio *chip,
+			      const struct audioformat *fp);
+
 void snd_usb_audioformat_attributes_quirk(struct snd_usb_audio *chip,
 					  struct audioformat *fp,
 					  int stream);
diff --git a/sound/usb/stream.c b/sound/usb/stream.c
index b2c5c8198281..795788e4376b 100644
--- a/sound/usb/stream.c
+++ b/sound/usb/stream.c
@@ -1118,7 +1118,7 @@ static int __snd_usb_parse_audio_interface(struct snd_usb_audio *chip,
 	struct usb_host_interface *alts;
 	struct usb_interface_descriptor *altsd;
 	int i, altno, err, stream;
-	struct audioformat *fp = NULL;
+	struct audioformat *fp = NULL, *dsd_fp;
 	bool set_iface_first;
 	int num, protocol;
 
@@ -1234,6 +1234,18 @@ static int __snd_usb_parse_audio_interface(struct snd_usb_audio *chip,
 			return err;
 		}
 
+		dsd_fp = snd_usb_dsd_audioformat_quirk(chip, fp);
+		if (IS_ERR(dsd_fp))
+			return PTR_ERR(dsd_fp);
+		if (dsd_fp) {
+			err = snd_usb_add_audio_stream(chip, stream, dsd_fp,
+						       NULL);
+			if (err < 0) {
+				audioformat_free(dsd_fp);
+				return err;
+			}
+		}
+
 		/* add endpoints */
 		err = snd_usb_add_endpoint(chip, fp->endpoint,
 					   SND_USB_ENDPOINT_TYPE_DATA);
-- 
2.56.1

