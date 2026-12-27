Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374285;
	b=U6aaR0a9GwEKTQ2bdttqL1DKA0+sqopZI0C0+s/kJltpnX+ijFtd6N7GNGmM2KWLPvJf
	 LLBWAB3g8KKOfLwt5LLkk/lnzA8idLlg9WRscTIi5O6AsdVeOPpHT1pMwvvOeSz9o2HiW
	 1X4/7tZMyc3sJonLzvlsmgkfoZT/iddZ1pa9DPlC8YMS1vdg0myQvWGWPun5BBtl+lHG2
	 uTXDqLvAGAnvhqbC6fHWPOMyhuDdZXs8iM1mzwjsPR0UZavzR+d5njIgmj3mYSJmxwAEv
	 EdPb01cE/F1O6igjxYnZClO2Y7G24Hw/YUeI7lQVgf2V7I4wK75bEIbpzsvnrDSOGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374285;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailru-Src:X-7564579A:X-77F55803:X-7FA49CB5:X-C1DE0DAB:X-C8649E89:
	 X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=etVt3OSVxnfnlVv5i5RJGdXIuW2XkAXTLPIM09+RAg4=;
	b=2SdFdMwAVYNQG9hBreKBYOMlEyv5tYMADH/7R/hU4Ggp4by0q3KUiYF/PbXjA5DjDOuf
	 AJHbzLcTzpbelfdFXSo21pvyFuQZ8Lo7IfI9tjRbvl3fsSnLOQblco3CzGpuym/BSm1os
	 v6Z8FSH+2s7eLxbbLD0aVBFBYQCOBE6bpifQ0GVi+wyUEPHTxn5haQfaTgaMiHCkDnL6S
	 TKlIaMlb9W7Rq4CIMQonAx7/mxDcIV+F/51yvJirPerwoSiVqJhLLZUmSV3W0CW57b2O0
	 4omZTRX/mVoDTg/p2Q5tGgIg3SI/Ih0v6KvVNX3lK7tSOiacnNh/M2tq7voZekpJubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=d7RPGQu8;
	arc=none smtp.remote-ip=95.163.59.116
Received: from send277.i.mail.ru (send277.i.mail.ru [95.163.59.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4EF606A31A;
	Sun, 27 Dec 2026 12:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=d7RPGQu8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
	To:From:From:Sender:Reply-To:To:Cc:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=etVt3OSVxnfnlVv5i5RJGdXIuW2XkAXTLPIM09+RAg4=; t=1798374282; x=1798464282; 
	b=d7RPGQu8STpMHu5U77y2xQQ4Ng+jk7hwlneoCXj3yM9TT/VLm1wT26Tn79F8Lek7GKWF0ZvnZ2W
	wFcvHWuY5vo1APMNFWE9bwPEHlx8Z2VuIa2X2jM+qWaMw5uAemMeee5Lc7XF2fcZh2j32nsqTRKXa
	s731eWo0naChzsoXl4tZWy2FwCV8/yW/DshY/OS7N76XxNK4LNWPMlJ1sASE+kCcE6j6uBiSGRvaZ
	N5yrKBJsiBg/WV/FG3s0AQet/BQO7XOL5TV3zYeNkkxnOWWGf7k5JILY/wCIzVxDZ4Er3lExB63L/
	QFVI+Ay4dbmZfQcZ70jlU3kl5TOh/izK8TZQ==;
Received: by exim-smtp-6876cbb55f-84c9n with esmtpa (envelope-from <zeleny@mail.ru>)
	id 1xhnIf-0000000084Z-2gP5; Sun, 27 Dec 2026 15:24:34 +0300
From: Andrey Lysyy <zeleny@mail.ru>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Andrey Lysyy <zeleny@mail.ru>
Subject: [PATCH] ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)
Date: Sun, 27 Dec 2026 15:22:27 +0300
Message-ID: <20261227122227.15973-1-zeleny@mail.ru>
X-Mailer: git-send-email 2.52.1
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
Authentication-Results: exim-smtp-6876cbb55f-84c9n; auth=pass smtp.auth=zeleny@mail.ru smtp.mailfrom=zeleny@mail.ru
X-Mailru-Src: smtp
X-7564579A: 78E4E2B564C1792B
X-77F55803: 4F1203BC0FB41BD9770EFDC1F02A81D06FB32548B4B2B56E78213ED1B62B87F6182A05F5380850407F5413DFC334F9A93DE06ABAFEAF67052F4C05983F9E417CB237BD006640E0CD106F9462B0A16F6A
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE722EA870BBF4AACFCC2099A533E45F2D0395957E7521B51C2CFCAF695D4D8E9FCEA1F7E6F0F101C6759CC434672EE6371C2A783ECEC0211ADC4224003CC836476D5A39DEEDB180909611E41BBFE2FEB2BEF8BCD7FE5C44FFAA3F2FB43480D0F7DE6360CB559EC9550044A956B04CC6F880C819B32DFABC24A725E5C173C3A84C3E3800B164E348C91117882F44604297287769387670735201E561CDFBCA1751F618001F51B5FD3F9D2E47CDBA5A96583BA9C0B312567BB2376E601842F6C81A127C277FBC8AE2E8B3F5FF591A31BF75D3AA81AA40904B5D99C9F4D5AE37F343AD1F44FA8B9022EA23BBE47FD9DD3FB595F5C1EE8F4F765FC72CEEB2601E22B093A03B725D353964B0B7D0EA88DDEDAC722CA9DD8327EE4930A3850AC1BE2E7358CCB3ED2A1DE2304C4224003CC83647689D4C264860C145E
X-C1DE0DAB: 0D63561A33F958A539B0F69DC7EBE8C45002B1117B3ED696FF64AB6DC58CE47EFB820E9FE7BD014CC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD545B104AF56618B9B2D1C9E48B6DC60AE2A7E19323554B12787CBDA4B9FA07AC0339CDA3418F5B8F4EAF44D9B582CE87C8A4C02DF684249CC203C45FEA855C8F
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659C98D267A9361D6619201F462CBA18D6B62463AE6BD2D61694388BF683896F034B97A4809E77B3BEEB8341EE9D5BE9A0A6AA3E5156DF7423E45056AA6FE3BAE0638E035AFDACCBC7B39A4D55D2591C6014C41F94D744909CE2D958F13F8058CAE091EA8FB27AC4815CC2E138FFB4ACBED
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4ZrlAo0bq3TDyw5v+G6YiroYwf5kZU1cOas4=
X-Mailru-Sender: F16D9CAFEEA6770EA3D4B067A01E27E7837097A0D3403FA6B951B70A5BD4BD8E3773A54C0DA17CBACA523AD9247EC42B8EF46E01E1C2E97AA43594BA92CE0F192534E55E77FDB38722B820C1B2086D890DA7A0AF5A3A8387
X-Mras: Ok

Add native DSD playback support for the SMSL T1 DAC (0x0d8c:0x0062),
which is based on the C-Media CM6632A USB audio bridge.

On this device, interface 1 altsetting 4 exposes 64-bit slots per
channel (16 bytes per stereo frame) for raw DSD streaming and requires:
- Exposing SNDRV_PCM_FMTBIT_DSD_U32_LE on altsetting 4.
- Halving the nominal sample rate programmed into CS_SAM_FREQ_CONTROL
  (44100 Hz for DSD64, 88200 Hz for DSD128, 176400 Hz for DSD256)
  and explicitly issuing SET_CUR before SET_INTERFACE (via
  QUIRK_FLAG_ALWAYS_SET_RATE) to switch the internal AK4490 DAC into
  DSD mode.
- Quantizing outbound isochronous microframe sizes to multiples of
  16 bytes (80 / 96 bytes at 8 kHz microframe rate) so 16-byte stereo
  frames are never split across microframe boundaries.
- Repacking 32-bit interleaved DSD words ([L0][R0][L1][R1]) into
  64-bit per-channel blocks ([L0][L1][R0][R1]).

Signed-off-by: Andrey Lysyy <zeleny@mail.ru>
---
 Documentation/sound/alsa-configuration.rst |  4 ++
 sound/usb/clock.c                          |  4 ++
 sound/usb/endpoint.c                       | 12 ++++++
 sound/usb/pcm.c                            | 48 ++++++++++++++++++++++
 sound/usb/quirks.c                         | 10 ++++-
 sound/usb/usbaudio.h                       |  6 +++
 6 files changed, 82 insertions(+), 2 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 75cd43045..33326ce3e 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2445,6 +2445,10 @@ quirk_flags
           versa (same for 88200 <-> 96000 and 176400 <-> 192000).  The driver
           sends the partner rate in SET_CUR so the device ends up running at the
           requested one.
+        * bit 34: ``dsd_cm6632a``
+          Enable native DSD streaming on C-Media CM6632A devices with 64-bit
+          per-channel slots (halved nominal clock rate, 16-byte microframe
+          quantization, and [L0][L1][R0][R1] word ordering).
 
 This module supports multiple devices, autoprobe and hotplugging.
 
diff --git a/sound/usb/clock.c b/sound/usb/clock.c
index 74f9923e5..36ad02083 100644
--- a/sound/usb/clock.c
+++ b/sound/usb/clock.c
@@ -708,6 +708,10 @@ static int set_sample_rate_v2v3(struct snd_usb_audio *chip,
 int snd_usb_init_sample_rate(struct snd_usb_audio *chip,
 			     const struct audioformat *fmt, int rate)
 {
+	if ((chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
+	    (rate == 88200 || rate == 176400 || rate == 352800))
+		rate /= 2;
+
 	usb_audio_dbg(chip, "%d:%d Set sample rate %d, clock %d\n",
 		      fmt->iface, fmt->altsetting, rate, fmt->clock);
 
diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 4e92c4db9..29e6d8059 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -170,6 +170,18 @@ static int synced_next_packet_size(struct snd_usb_endpoint *ep,
 		return ep->maxframesize;
 
 	guard(spinlock_irqsave)(&ep->lock);
+	if ((ep->chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
+	    ep->cur_audiofmt && ep->cur_audiofmt->altsetting == 4) {
+		phase = (ep->phase & 0x1ffff) + (ep->freqm << ep->datainterval);
+		ret = (phase >> 17) << 1;
+		if (ret > ep->maxframesize)
+			ret = ep->maxframesize & ~1U;
+		if (avail && ret >= avail)
+			ret = -EAGAIN;
+		else
+			ep->phase = phase & 0x1ffff;
+		return ret;
+	}
 	phase = (ep->phase & 0xffff) + (ep->freqm << ep->datainterval);
 	ret = min(phase >> 16, ep->maxframesize);
 	if (avail && ret >= avail)
diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
index d4db7ac8b..01bef5284 100644
--- a/sound/usb/pcm.c
+++ b/sound/usb/pcm.c
@@ -1473,6 +1473,51 @@ static inline void fill_playback_urb_dsd_dop(struct snd_usb_substream *subs,
 	urb_ctx_queue_advance(subs, urb, queued);
 }
 
+static void fill_playback_urb_cm6632a_dsd(struct snd_usb_substream *subs,
+					  struct urb *urb, unsigned int bytes)
+{
+	struct snd_pcm_runtime *runtime = subs->pcm_substream->runtime;
+	const u8 *src = runtime->dma_area;
+	u8 *buf = urb->transfer_buffer;
+	unsigned int i, ofs = subs->hwptr_done;
+
+	for (i = 0; i + 16 <= bytes; i += 16) {
+		u8 tmp[16];
+		int b;
+
+		for (b = 0; b < 16; b++) {
+			tmp[b] = src[ofs];
+			if (++ofs >= subs->buffer_bytes)
+				ofs = 0;
+		}
+		/* L0..L7 */
+		buf[i + 0] = tmp[0];
+		buf[i + 1] = tmp[1];
+		buf[i + 2] = tmp[2];
+		buf[i + 3] = tmp[3];
+		buf[i + 4] = tmp[8];
+		buf[i + 5] = tmp[9];
+		buf[i + 6] = tmp[10];
+		buf[i + 7] = tmp[11];
+		/* R0..R7 */
+		buf[i + 8] = tmp[4];
+		buf[i + 9] = tmp[5];
+		buf[i + 10] = tmp[6];
+		buf[i + 11] = tmp[7];
+		buf[i + 12] = tmp[12];
+		buf[i + 13] = tmp[13];
+		buf[i + 14] = tmp[14];
+		buf[i + 15] = tmp[15];
+	}
+	for (; i < bytes; i++) {
+		buf[i] = src[ofs];
+		if (++ofs >= subs->buffer_bytes)
+			ofs = 0;
+	}
+
+	urb_ctx_queue_advance(subs, urb, bytes);
+}
+
 /* copy bit-reversed bytes onto transfer buffer */
 static void fill_playback_urb_dsd_bitrev(struct snd_usb_substream *subs,
 					 struct urb *urb, unsigned int bytes)
@@ -1632,6 +1677,9 @@ static int prepare_playback_urb(struct snd_usb_substream *subs,
 		if (unlikely(ep->cur_format == SNDRV_PCM_FORMAT_DSD_U16_LE &&
 			     subs->cur_audiofmt->dsd_dop)) {
 			fill_playback_urb_dsd_dop(subs, urb, bytes);
+		} else if (unlikely((subs->stream->chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
+				    ep->cur_format == SNDRV_PCM_FORMAT_DSD_U32_LE)) {
+			fill_playback_urb_cm6632a_dsd(subs, urb, bytes);
 		} else if (unlikely(ep->cur_format == SNDRV_PCM_FORMAT_DSD_U8 &&
 				    subs->cur_audiofmt->dsd_bitrev)) {
 			fill_playback_urb_dsd_bitrev(subs, urb, bytes);
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457..138d3936b 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2260,9 +2260,12 @@ void snd_usb_ctl_msg_quirk(struct usb_device *dev, unsigned int pipe,
  * listed here.
  */
 u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
-					struct audioformat *fp,
-					unsigned int sample_bytes)
+				       struct audioformat *fp,
+				       unsigned int sample_bytes)
 {
+	if ((chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) && fp->altsetting == 4)
+		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
+
 	struct usb_interface *iface;
 
 	/* Playback Designs */
@@ -2499,6 +2502,8 @@ struct usb_audio_quirk_flags_table {
 	DEVICE_STRING_FLG(vid, 0, _manufacturer, NULL, _flags)
 
 static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
+	DEVICE_FLG(0x0d8c, 0x0062, /* SMSL T1 (CM6632A) */
+		   QUIRK_FLAG_DSD_CM6632A | QUIRK_FLAG_ALWAYS_SET_RATE),
 	/* Device and string descriptor matches */
 	DEVICE_STRING_FLG(0x05ac, 0x110b, /* VID conflicts with Apple */
 			  "JKY Technology", NULL, /* Q2A */
@@ -3019,6 +3024,7 @@ static const char *const snd_usb_audio_quirk_flag_names[] = {
 	QUIRK_STRING_ENTRY(PLAYBACK_URB_FIXUP),
 	QUIRK_STRING_ENTRY(ALWAYS_SET_RATE),
 	QUIRK_STRING_ENTRY(SWAP_RATES),
+	QUIRK_STRING_ENTRY(DSD_CM6632A),
 	NULL
 };
 
diff --git a/sound/usb/usbaudio.h b/sound/usb/usbaudio.h
index c6d59218d..627a12727 100644
--- a/sound/usb/usbaudio.h
+++ b/sound/usb/usbaudio.h
@@ -262,6 +262,10 @@ extern bool snd_usb_skip_validation;
  *  The device applies a requested sample rate to the other base-rate family
  *  (44100 <-> 48000, 88200 <-> 96000, 176400 <-> 192000).  Send the partner
  *  rate in SET_CUR so that the device runs at the requested rate.
+ * QUIRK_FLAG_DSD_CM6632A
+ *  Enable native DSD streaming on C-Media CM6632A devices with 64-bit
+ *  per-channel slots (halved nominal clock rate, 16-byte microframe
+ *  quantization, and [L0][L1][R0][R1] word ordering).
  */
 
 enum {
@@ -299,6 +303,7 @@ enum {
 	QUIRK_TYPE_PLAYBACK_URB_FIXUP		= 31,
 	QUIRK_TYPE_ALWAYS_SET_RATE		= 32,
 	QUIRK_TYPE_SWAP_RATES			= 33,
+	QUIRK_TYPE_DSD_CM6632A			= 34,
 /* Please also edit snd_usb_audio_quirk_flag_names and alsa-configuration.rst */
 };
 
@@ -338,5 +343,6 @@ enum {
 #define QUIRK_FLAG_PLAYBACK_URB_FIXUP		QUIRK_FLAG(PLAYBACK_URB_FIXUP)
 #define QUIRK_FLAG_ALWAYS_SET_RATE		QUIRK_FLAG(ALWAYS_SET_RATE)
 #define QUIRK_FLAG_SWAP_RATES			QUIRK_FLAG(SWAP_RATES)
+#define QUIRK_FLAG_DSD_CM6632A			QUIRK_FLAG(DSD_CM6632A)
 
 #endif /* __USBAUDIO_H */
-- 
2.52.1

