Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910829;
	b=GK9av6YBou4ltZELJZxgfBcdP2pPVa4bHNNcSS3rofyyWpLkyPiUSs0Z3SngQyWc1dQM
	 9UWY3ig3QHyCYlW8dBs/27YWivECxyEkFTBstNmSSFnZNE2HZutp3SAnS8MYFK3bniuZp
	 1LQ8fVaFvKgaiDyvOxru8j3B48huinS5JcvcDE+RG6EXbwSxlDsya9/9NB39Ri9b5AXGS
	 BNTfuvJ8Vj23+0cKwB46lPxYYitgaWPmVfxjxuForZgbfs6Got3NMsp4EIj/vTbPashCz
	 9n+tqxbitCQwrBxxH5ANJsnk0eNcooYgD25VAguMQngAEZa6pserH2yDOcflYnPMp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YtGSCVd1fxmAgWsikK9pnQ3KuC0w5zkS41ChfTNtOe4=;
	b=vDqwWe5YDHFsREIOlrxfExZbXdXMRIAHGkv/EZ9jYko3o/KV7kKbNEKDtLs6IO9GjxNU
	 r7Ry7c53TBE+NQWrMdJ6G1Pj23jtAdy2jt1jWlzu4r6DTojemRDFjaKxm9XJl1HsMSBxu
	 95HKGWofqFwDmQR/Y/XadGiqyVMiBgSsRQCwS1cvt4WrEEL7E1N7DKzkvnd2GscxJiivB
	 /CYy2REI6vtuedvy/OoAsjnUgvrk2gZh53jZMD6d/qYPxx58boa7dt8y5w0TZLXkOq9RD
	 gP/sUHM0S2ANWfvxpezere2TWm5sldBqzh9yiLihvKKbvBseCGbcFSxIznn95aNomoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egtKmHzy;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB603606A329
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 13:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB603606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egtKmHzy
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-53634b8328eso6468731cf.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910828; x=1797515628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtGSCVd1fxmAgWsikK9pnQ3KuC0w5zkS41ChfTNtOe4=;
        b=egtKmHzy049j1zmYS3/3U3xn51s3BQL6xqcMR4ZSXBX1g551L0AHUocSUijMiwjz4y
         2k4DJ1Y+ZnCFaP09S2Ks7RkZW235SSjqkpxxXbdkuNkM2nXgrFaPazwmfeHHxTzP7nLT
         YHMPYQNr5GK66mbpHoORsCH2iHBuMA4RE0nITL/NNadaoi3sN3UUP3Zp3duMKJV3OuzP
         nJAEe+8yFqR9qyHDj3c2Mx1SrWAoLhxx5/aMto8lxwN+PIL53sOXmBA3PHi4rnGt0w/J
         qGylFke4xckhlWMekUPFawkvK62PpykmRFviMBu+pI4xfCbDWFNULYSEnVoj8OUfreXY
         900A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910828; x=1797515628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtGSCVd1fxmAgWsikK9pnQ3KuC0w5zkS41ChfTNtOe4=;
        b=uYOqpqRR1lVaAGUZrrxcqgj+8zBHE9/G2foJAggX6NZtPxbiCwVDWHl7qXgopvFwRC
         hDM0/jNBE4LN6DzriqpNE7eFn+HVyIo7fRgf9kS3C5xhfPw3fhW2yQmWCCrkPaYw1ZI6
         I2gv+a3Xq0Cc8hfrpJcNXTIDG2b5kYtjKQofPp9M5ZpKRIPNEosrnOmsByhfHp2U9/3P
         Rsq03sEOVLZltXR9CBkMT3hxcAj90cspD7REtqUasm3I09iqvYZhd/D8/hxYCH5tNaUu
         ccsL657GlC12jBupCvjjNW421CaiGZgCUWoBNy8/TYVwIqqa29k+MvHTtq9So89qQ+uY
         OurA==
X-Forwarded-Encrypted: i=1; AL+hErFSWn+r4VqjSD5eSGlgwuARdne+1yx0PFANoUF3sK1YP0v3Q8pGxr4esuAodtt50oQaCi1QgprVBMXMnw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/okFEPirZ3pA4Zqr9XQVXrHkz4y6mlfaEmqfITlein/B6z/KmL
	LpnjhWCVKQoIhd7Tpz7ncem8zqy7P6lrOOzQBrJDqSGeVpUvrNWZ1Anb
X-Gm-Gg: AZFdTZdE6NpJUBgvP1ZbDt3o0aClvrgNtHc2E7QejzecjDDnkXzGg2NNsUVOYSnlTeC
	7bACRBaW67e3SbEUYaqPX1r/iNmGZ+hO+QEVBcGr5Pd0DGk1+BI8LQcWlSYMdek3tAAFfS0N0Fd
	ZaZiATjgdJf9e7fjTKUWC7pgTwe36dUIRrU5ncOI8c7/qVcouEN573LvMC7r0SnsMdH28s7SYuD
	WyZrnnEvdThAN8RO0rZE8diwc374b45IfRXHmSiChn9AbfT8Jam6sGz8/BvB/+70EqJyyjlBaS7
	sGte1dDmtCfAXuNWw2iJ1+pEkp7mLd+h6teyC3+ZjY+/D2fHAT1HuHVixGji6Tv1g4rv1i+08YB
	TtzzBRprDEcD35DcicFSo7Ruq+sVKIeuFJugiN7Xt/4bPckbjnOIoSPSeGLU/Fp5uiO6fOdEvrY
	xiwNukUbzpiXG3Iejk8eD89sMGDsJyAkbDzZgy9Uf+BzgEBSr5twpRxfhCvetiJuo6Jpwy9hDxU
	ZzlgIGGBAyDB+8CNY08yCG7ZJz/EtPiNa6LnR3/zC7ElKPapbOPtkcw0vw1exuka9fwGKYo8fTy
	UfGfROb6S9ByeK68FDVPb83ZnJo1SXQ9sGKFYKEBc5k42sp9UJ+1wuOl8mZaqpV1c5ZZVzyLxFP
	BZMN+GOyyMQlkyr78BZmxCOquLWNvcHm4Fz1BqrVjtlOHJiW0DgE=
X-Received: by 2002:a05:622a:e199:20b0:535:d4d8:eec2 with SMTP id d75a77b69052e-55e7d904534mr61999991cf.4.1796910827567;
        Thu, 10 Dec 2026 05:53:47 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c43b6a0sm46716811cf.11.2026.12.10.05.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:53:47 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH v2] ALSA: usb-audio: Add native DSD support for Creative Sound Blaster AE-X
Date: Thu, 10 Dec 2026 09:53:37 -0400
Message-ID: <20261210135337.567806-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87jylh8j60.wl-tiwai@suse.de>
References: <87jylh8j60.wl-tiwai@suse.de>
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
DSD64 and DSD128 only.  Send the mode from snd_usb_select_mode_quirk(),
with the format and rate of the stream taken from the data endpoint, as
the audioformat has no rate, and set PCM mode again when the interface
is closed after a DSD stream.  The AE-X code is kept in one block that
the quirk entry points dispatch to.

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
Hi Takashi,

Thank you for the review and the clear pointers on how to structure
this; v2 follows them.

v1 -> v2 (review by Takashi Iwai):
- Keep snd_usb_select_mode_quirk() taking the audioformat, as before;
  the AE-X helper looks up the data endpoint for the format and rate of
  the stream instead.
- snd_usb_endpoint_close_quirk() and snd_usb_dsd_audioformat_quirk() now
  only dispatch to creative_aex_*() helpers; all the AE-X code is in one
  block in quirks.c.
- No functional change intended; the card tests above were run on v1.

v1: https://lore.kernel.org/linux-sound/20261210022539.1982695-1-jdsangster24@gmail.com/

 sound/usb/endpoint.c |   8 ++-
 sound/usb/quirks.c   | 157 +++++++++++++++++++++++++++++++++++++++++++
 sound/usb/quirks.h   |   5 ++
 sound/usb/stream.c   |  14 +++-
 4 files changed, 180 insertions(+), 4 deletions(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 02f0049cacf3..0aac289feb06 100644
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
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index ab149b22778f..16b099aeddc9 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2155,12 +2155,147 @@ void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs)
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
+static int creative_aex_select_mode(struct snd_usb_audio *chip,
+				    const struct audioformat *fmt)
+{
+	const struct snd_usb_endpoint *ep;
+	u8 mode = AEX_DSD_MODE_PCM;
+
+	/* the mode depends on the rate, which only the endpoint knows */
+	ep = snd_usb_get_endpoint(chip, fmt->endpoint);
+	if (!ep)
+		return -EINVAL;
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
+	return creative_aex_set_dsd_mode(chip, fmt->iface, mode);
+}
+
+/* don't leave the interface in DSD mode for the next user */
+static void creative_aex_endpoint_close(struct snd_usb_endpoint *ep)
+{
+	struct snd_usb_audio *chip = ep->chip;
+
+	if (ep->cur_format == SNDRV_PCM_FORMAT_DSD_U32_LE &&
+	    !atomic_read(&chip->shutdown))
+		creative_aex_set_dsd_mode(chip, ep->iface, AEX_DSD_MODE_PCM);
+}
+
+/*
+ * The altsetting still has to carry S32_LE PCM at all of its rates, so
+ * return a DSD_U32_LE copy of its audioformat with only the DSD rates
+ * that the interface takes.
+ */
+static struct audioformat *
+creative_aex_dsd_audioformat(const struct audioformat *fp)
+{
+	static const unsigned int aex_dsd_rates[] = { 88200, 176400, 352800 };
+	struct audioformat *dsd, *ret = ERR_PTR(-ENOMEM);
+	unsigned int i, j, rate;
+
+	if (fp->altsetting != 3 || !(fp->formats & SNDRV_PCM_FMTBIT_S32_LE))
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
 int snd_usb_select_mode_quirk(struct snd_usb_audio *chip,
 			      const struct audioformat *fmt)
 {
 	struct usb_device *dev = chip->dev;
 	int err;
 
+	if (creative_aex_dsd_iface(chip, fmt->iface))
+		return creative_aex_select_mode(chip, fmt);
+
 	if (chip->quirk_flags & QUIRK_FLAG_ITF_USB_DSD_DAC) {
 		/* First switch to alt set 0, otherwise the mode switch cmd
 		 * will not be accepted by the DAC
@@ -2234,6 +2369,13 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep)
 		ep->snap_fb_quirk = 1;
 }
 
+/* called when the last endpoint of an interface has been closed */
+void snd_usb_endpoint_close_quirk(struct snd_usb_endpoint *ep)
+{
+	if (creative_aex_dsd_iface(ep->chip, ep->iface))
+		creative_aex_endpoint_close(ep);
+}
+
 /* quirk applied after snd_usb_ctl_msg(); not applied during boot quirks */
 void snd_usb_ctl_msg_quirk(struct usb_device *dev, unsigned int pipe,
 			   __u8 request, __u8 requesttype, __u16 value,
@@ -2361,6 +2503,21 @@ u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
 	return 0;
 }
 
+/*
+ * snd_usb_dsd_audioformat_quirk() is called from stream.c for devices that
+ * take native DSD on an altsetting that carries PCM as well, but only at
+ * some of its rates.  It returns an extra audioformat for DSD, NULL if
+ * there is none, or an error pointer.
+ */
+struct audioformat *
+snd_usb_dsd_audioformat_quirk(struct snd_usb_audio *chip,
+			      const struct audioformat *fp)
+{
+	if (creative_aex_dsd_iface(chip, fp->iface))
+		return creative_aex_dsd_audioformat(fp);
+	return NULL;
+}
+
 void snd_usb_audioformat_attributes_quirk(struct snd_usb_audio *chip,
 					  struct audioformat *fp,
 					  int stream)
diff --git a/sound/usb/quirks.h b/sound/usb/quirks.h
index 38b3d1344525..f92efdae7c7f 100644
--- a/sound/usb/quirks.h
+++ b/sound/usb/quirks.h
@@ -33,6 +33,7 @@ int snd_usb_is_big_endian_format(struct snd_usb_audio *chip,
 				 const struct audioformat *fp);
 
 void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep);
+void snd_usb_endpoint_close_quirk(struct snd_usb_endpoint *ep);
 
 void snd_usb_ctl_msg_quirk(struct usb_device *dev, unsigned int pipe,
 			   __u8 request, __u8 requesttype, __u16 value,
@@ -45,6 +46,10 @@ u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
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

