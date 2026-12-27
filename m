Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.221.237.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798401508;
	b=O6S10TfDO5BAaVzGvitnwVi2QmjD0SZARLGyjzASXMmzTYx1ivEuNoa3zEOI3hYJmTAB
	 EWnOBHt+kNJ7lr3qHAQoEuuuYtsRIR6yo0O+3m+1GSF//g6V/xamE/ScENWiVPwfll7HX
	 TUFQzPLS34Ua9PuHCd7jKtQCLpDnt+C5XY0yuHx8dYQWghNUAlRXUriRIKuAhfsQuYuq4
	 mREmDkSw2j8bz4kN+Mmq1lGOWPjgoMcibmJ+RAC5vrUxM5Q/WGHTXOKG5q9tSS/Bm0KoR
	 h3RC9BkMF37ULBxlGKSryDJ8na8Xm717dWZB45AGkcXSZV8mY0UuMJBZFeseGzGoBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798401508;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=neF6ZpP0EGRK+dLCN4RBJNXUWUpYRWEqUUBN0hevR68=;
	b=i+fvIYTF5NdZpNH/YE3/XcrMpyb54Vs4s9Xt6mZw3/TT4pSME7NW+d1c8uWX23ME0q0t
	 O5CtNVak3NAV8dYn3BR5QJClmqgPC18gEk01lAvxrmoLGZFS/AwBVDC1UE4T1Ni6nwzj4
	 em6qWT/9ApoliL/BLzlQJUf4Sh96mXAvq8xwLekk8M1SHvlpH46hU4i5H1mNjTNClZN9G
	 o2X67CWj0u7FiW7kC0XmZ8wAovAiy1fCXHmr+WfoCvK0tENDNl/eY1H5zXrBnvfFi/NuP
	 4SZwqHkK/DUmsbl2E6gsqiHHWOeeUdlT4c67+cvpxyYpIIsutt5LZfsfXx2B8+2k2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=o+okAnIJ;
	arc=none smtp.remote-ip=89.221.237.244
Received: from send149.i.mail.ru (send149.i.mail.ru [89.221.237.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24309606A31A;
	Sun, 27 Dec 2026 19:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24309606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=o+okAnIJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=neF6ZpP0EGRK+dLCN4RBJNXUWUpYRWEqUUBN0hevR68=; t=1798401505; x=1798491505; 
	b=o+okAnIJCDEX/oGGdC3YVkAOFW0WbtMdhbupvwBkiE7OWvQSM9oATAmNuGvDYdpqB4vvJdFfSfY
	6Wkcc2kExdTq4DcHL71C0Itp/tc0Jpff8SG9vPKJSYJ4ruirGal0wJ5p7yLOnP3iiwEZPBNZr/auS
	ZvA8/yXINorMZ4oJC8SV5e0fzugoiC5/TQB3WOk2nQIH5NFhUsM+9mW3KFhpnPzoPqPjm6OEVVcL2
	/AJConVw8SeIyGDT1CvTHVN1Bjjkp9UBV6yrMFk9719bbnw6hb+PL0zAdgtLXDQeWRAqGOK0HpUYb
	uu68VCh27Dll/GyC3mweEbd6q/xfqa1OOhGw==;
Received: by exim-smtp-canary-10-798dd88865-2lhpl with esmtpa (envelope-from <zeleny@mail.ru>)
	id 1xhuNl-00000000H8q-1NuU; Sun, 27 Dec 2026 22:58:17 +0300
From: Andrey Lysyy <zeleny@mail.ru>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Andrey Lysyy <zeleny@mail.ru>
Subject: [PATCH v5] ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)
Date: Sun, 27 Dec 2026 22:56:13 +0300
Message-ID: <20261227195613.57486-1-zeleny@mail.ru>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261227165912.30701-1-zeleny@mail.ru>
References: <20261227165912.30701-1-zeleny@mail.ru>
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
Authentication-Results: exim-smtp-canary-10-798dd88865-2lhpl; auth=pass smtp.auth=zeleny@mail.ru smtp.mailfrom=zeleny@mail.ru
X-Mailru-Src: smtp
X-7564579A: B8F34718100C35BD
X-77F55803: 4F1203BC0FB41BD9770EFDC1F02A81D015051AB15E46B0B7DA6DDEEC2BC88A27182A05F5380850408AAFC29FFD8F52E83DE06ABAFEAF6705E386386F91F57EEFBD8710F3D35C4D67F618F6F9AC73237B
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7012137A818DEC7F7EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566FD20B961626AF44B5D610DAB46FD2D4D12114AE8458B5C29460EBE451E65F1678EEF46B7454FC60B9742502CCDD46D0D5FF72824B19451C6F6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0ECC8AC47CD0EDEFF8941B15DA834481F9449624AB7ADAF37BA3038C0950A5D36D5E8D9A59859A8B6322AD207363670A176E601842F6C81A1F004C906525384303E02D724532EE2C3F43C7A68FF6260569E8FC8737B5C2249EC8D19AE6D49635B68655334FD4449CB9ECD01F8117BC8BEAAAE862A0553A39223F8577A6DFFEA7C468D16C903838CAB43847C11F186F3C59DAA53EE0834AAEE
X-C1DE0DAB: 0D63561A33F958A5EBA46D9084449C2A5002B1117B3ED6966FFCBBE80924813992212597CCBD6D77C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD8214201309F6546CB2D1C9E48B6DC60AE2A7E19323554B12AEF7A422EC9C26710986AC6E22B3140D4EAF44D9B582CE87C8A4C02DF684249CC203C45FEA855C8F
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6591C6B179D0923026C4D8B1D5AD8D23405A98CADAFB845637CD746A2E7B4DCE79264921339F059F600B8341EE9D5BE9A0AFBDAD04CCAED3E47E3A28767D217A8065F194A6117CFD96139A4D55D2591C6014C41F94D744909CE2D958F13F8058CAE091EA8FB27AC4815CC2E138FFB4ACBED
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWFbz1g7SAT5MnNR0l9D9uPM=
X-Mailru-Sender: F16D9CAFEEA6770EA3D4B067A01E27E74F9BFA8BAF7B72F9B951B70A5BD4BD8EC7B3EFDBB7605A785487183757F714DF8EF46E01E1C2E97AA43594BA92CE0F192534E55E77FDB38722B820C1B2086D890DA7A0AF5A3A8387
X-Mras: Ok

Add native DSD playback support (DSD64 through DSD512) for the SMSL T1
DAC (0x0d8c:0x0062), which is based on the C-Media CM6632A USB audio
bridge.

On this device, interface 1 altsetting 4 exposes 64-bit slots per
channel (16 bytes per stereo frame) for raw DSD streaming and requires:
- Exposing SNDRV_PCM_FMTBIT_DSD_U32_LE on interface 1 altsetting 4.
- Halving the nominal sample rate programmed into CS_SAM_FREQ_CONTROL
  (44100 Hz for DSD64, 88200 Hz for DSD128, 176400 Hz for DSD256,
  352800 Hz for DSD512) when raw DSD is active, and explicitly issuing
  SET_CUR before SET_INTERFACE (via QUIRK_FLAG_ALWAYS_SET_RATE) to
  switch the internal AK4490 DAC into DSD mode.
- Quantizing outbound isochronous microframe sizes to multiples of
  16 bytes across all packet sizing paths so 16-byte stereo frames
  are never split across microframe boundaries.
- Repacking 32-bit interleaved DSD words ([L0][R0][L1][R1]) into
  64-bit per-channel blocks ([L0][L1][R0][R1]).

Signed-off-by: Andrey Lysyy <zeleny@mail.ru>
---
Changes in v5:
- Move <linux/usb/audio.h> and "usbaudio.h" includes inside the header guard
  in card.h so snd_usb_is_cm6632a_dsd() has all required declarations.
- Perform CM6632A DSD bus rate halving inside snd_usb_set_sample_rate_v2v3()
  (covering both stream setup and validate_sample_rate_table_v2v3()) while
  keeping nominal rates in clock_ref->rate and guarding locked shared clocks
  in init_sample_rate().
- Reset ep->phase on fill_max in synced_next_packet_size(), hold ep->lock
  with post-carry clamping in snd_usb_endpoint_next_packet_size(), and enforce
  strict 32-bit / 4-byte slot and stereo channel checks across quirks.c,
  card.h, and pcm.c.

Changes in v4:
- Include the full definition of fill_playback_urb_cm6632a_dsd() in pcm.c.
- Move snd_usb_is_cm6632a_dsd() and snd_usb_cm6632a_dsd_bus_rate() into
  card.h after struct audioformat.
- Handle ep->fill_max in synced_next_packet_size(), hold ep->lock in
  next_packet_size(), and track odd-frame carry in ep->dsd_frame_carry.

Changes in v3:
- Quantize ep->fill_max packets to even frame counts in next_packet_size().

Changes in v2:
- Only halve the nominal sample rate when fmt->dsd_raw is set (DSD64..DSD512).
- Restrict DSD format matching strictly to UAC v2 interface 1 altsetting 4.
- Place DEVICE_FLG(0x0d8c, 0x0062) in sorted VID:PID order in quirk_flags_table.
 Documentation/sound/alsa-configuration.rst |  4 ++
 sound/usb/card.h                           | 25 ++++++++
 sound/usb/clock.c                          |  2 +
 sound/usb/endpoint.c                       | 72 +++++++++++++++++++++-
 sound/usb/pcm.c                            | 50 +++++++++++++++
 sound/usb/quirks.c                         | 14 ++++-
 sound/usb/usbaudio.h                       |  6 ++
 7 files changed, 168 insertions(+), 5 deletions(-)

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
 
diff --git a/sound/usb/card.h b/sound/usb/card.h
index f956bcf00..467d97229 100644
--- a/sound/usb/card.h
+++ b/sound/usb/card.h
@@ -2,6 +2,9 @@
 #ifndef __USBAUDIO_CARD_H
 #define __USBAUDIO_CARD_H
 
+#include <linux/usb/audio.h>
+#include "usbaudio.h"
+
 #define MAX_NR_RATES	1024
 #define MAX_PACKS	6		/* per URB */
 #define MAX_PACKS_HS	(MAX_PACKS * 8)	/* in high speed mode */
@@ -108,6 +111,7 @@ struct snd_usb_endpoint {
 	unsigned int packsize[2];	/* small/large packet sizes in samples */
 	unsigned int sample_rem;	/* remainder from division fs/pps */
 	unsigned int sample_accum;	/* sample accumulator */
+	unsigned int dsd_frame_carry;	/* odd DSD frame carry */
 	unsigned int pps;		/* packets per second */
 	unsigned int freqn;		/* nominal sampling rate in fs/fps in Q16.16 format */
 	unsigned int freqm;		/* momentary sampling rate in fs/fps in Q16.16 format */
@@ -226,4 +230,25 @@ int snd_usb_register_platform_ops(struct snd_usb_platform_ops *ops);
 int snd_usb_unregister_platform_ops(void);
 
 void snd_usb_rediscover_devices(void);
+static inline bool snd_usb_is_cm6632a_dsd(const struct snd_usb_audio *chip,
+					  const struct audioformat *fmt)
+{
+	return chip && (chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
+	       fmt && fmt->dsd_raw &&
+	       fmt->protocol == UAC_VERSION_2 &&
+	       fmt->iface == 1 && fmt->altsetting == 4 &&
+	       fmt->channels == 2 && fmt->fmt_bits == 32 &&
+	       (fmt->formats & SNDRV_PCM_FMTBIT_DSD_U32_LE);
+}
+
+static inline int snd_usb_cm6632a_dsd_bus_rate(const struct snd_usb_audio *chip,
+					       const struct audioformat *fmt,
+					       int rate)
+{
+	if (snd_usb_is_cm6632a_dsd(chip, fmt) &&
+	    (rate == 88200 || rate == 176400 || rate == 352800 || rate == 705600))
+		return rate / 2;
+	return rate;
+}
+
 #endif /* __USBAUDIO_CARD_H */
diff --git a/sound/usb/clock.c b/sound/usb/clock.c
index 74f9923e5..6bd3049c2 100644
--- a/sound/usb/clock.c
+++ b/sound/usb/clock.c
@@ -621,6 +621,7 @@ int snd_usb_set_sample_rate_v2v3(struct snd_usb_audio *chip,
 
 	if (chip->quirk_flags & QUIRK_FLAG_SWAP_RATES)
 		rate = swap_base_rate(rate);
+	rate = snd_usb_cm6632a_dsd_bus_rate(chip, fmt, rate);
 
 	data = cpu_to_le32(rate);
 	err = snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0), UAC2_CS_CUR,
@@ -708,6 +709,7 @@ static int set_sample_rate_v2v3(struct snd_usb_audio *chip,
 int snd_usb_init_sample_rate(struct snd_usb_audio *chip,
 			     const struct audioformat *fmt, int rate)
 {
+
 	usb_audio_dbg(chip, "%d:%d Set sample rate %d, clock %d\n",
 		      fmt->iface, fmt->altsetting, rate, fmt->clock);
 
diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 4e92c4db9..f4bee3b0a 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -170,6 +170,24 @@ static int synced_next_packet_size(struct snd_usb_endpoint *ep,
 		return ep->maxframesize;
 
 	guard(spinlock_irqsave)(&ep->lock);
+	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
+		if (ep->fill_max) {
+			ret = ep->maxframesize & ~1U;
+			if (avail && ret >= avail)
+				return -EAGAIN;
+			ep->phase = 0;
+			return ret;
+		}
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
@@ -188,6 +206,36 @@ static int next_packet_size(struct snd_usb_endpoint *ep, unsigned int avail)
 	unsigned int sample_accum;
 	int ret;
 
+	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
+		unsigned int base = ep->packsize[0] & ~1U;
+		unsigned int rem = ep->cur_rate > base * ep->pps ?
+				   ep->cur_rate - base * ep->pps : 0;
+		unsigned int step = 2 * ep->pps;
+
+		guard(spinlock_irqsave)(&ep->lock);
+		if (ep->fill_max) {
+			ret = ep->maxframesize & ~1U;
+			if (avail && ret >= avail)
+				return -EAGAIN;
+			return ret;
+		}
+
+		sample_accum = (ep->sample_accum % step) + rem;
+		if (sample_accum >= step) {
+			sample_accum -= step;
+			ret = base + 2;
+		} else {
+			ret = base;
+		}
+		if (ret > ep->maxframesize)
+			ret = ep->maxframesize & ~1U;
+		if (avail && ret >= avail)
+			ret = -EAGAIN;
+		else
+			ep->sample_accum = sample_accum;
+		return ret;
+	}
+
 	if (ep->fill_max)
 		return ep->maxframesize;
 
@@ -221,6 +269,19 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb_endpoint *ep,
 
 	packet = ctx->packet_size[idx];
 	if (packet) {
+		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
+			unsigned int maxf = ep->maxframesize & ~1U;
+			unsigned int total, carry;
+
+			guard(spinlock_irqsave)(&ep->lock);
+			total = packet + ep->dsd_frame_carry;
+			packet = min(total & ~1U, maxf);
+			carry = total - packet;
+			if (avail && packet >= avail)
+				return -EAGAIN;
+			ep->dsd_frame_carry = carry;
+			return packet;
+		}
 		packet = min(packet, ep->maxframesize);
 		if (avail && packet >= avail)
 			return -EAGAIN;
@@ -1163,8 +1224,10 @@ static int data_ep_set_params(struct snd_usb_endpoint *ep)
 	 * USB high speed, noting that ep->freqmax is in units of
 	 * frames per packet in Q16.16 format.)
 	 */
-	maxsize = (((ep->freqmax << ep->datainterval) + 0xffff) >> 16) *
-			 (frame_bits >> 3);
+	maxsize = ((ep->freqmax << ep->datainterval) + 0xffff) >> 16;
+	if (snd_usb_is_cm6632a_dsd(chip, fmt))
+		maxsize = ALIGN(maxsize, 2);
+	maxsize *= (frame_bits >> 3);
 	if (tx_length_quirk)
 		maxsize += sizeof(__le32); /* Space for length descriptor */
 	/* but wMaxPacketSize might reduce this */
@@ -1455,7 +1518,9 @@ static int init_sample_rate(struct snd_usb_audio *chip,
 	rate = update_clock_ref_rate(chip, ep);
 	if (rate < 0)
 		return rate;
-	if (clock && !clock->need_setup)
+	if (clock && !clock->need_setup &&
+	    (atomic_read(&clock->locked) ||
+	     !(chip->quirk_flags & QUIRK_FLAG_ALWAYS_SET_RATE)))
 		return 0;
 
 	if (!ep->fixed_rate) {
@@ -1609,6 +1674,7 @@ int snd_usb_endpoint_start(struct snd_usb_endpoint *ep)
 	ep->unlink_mask = 0;
 	ep->phase = 0;
 	ep->sample_accum = 0;
+	ep->dsd_frame_carry = 0;
 
 	snd_usb_endpoint_start_quirk(ep);
 
diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
index d4db7ac8b..85c5bc01c 100644
--- a/sound/usb/pcm.c
+++ b/sound/usb/pcm.c
@@ -1473,6 +1473,52 @@ static inline void fill_playback_urb_dsd_dop(struct snd_usb_substream *subs,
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
+	if (WARN_ON_ONCE(runtime->channels != 2))
+		return;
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
+		buf[i + 0] = tmp[0];
+		buf[i + 1] = tmp[1];
+		buf[i + 2] = tmp[2];
+		buf[i + 3] = tmp[3];
+		buf[i + 4] = tmp[8];
+		buf[i + 5] = tmp[9];
+		buf[i + 6] = tmp[10];
+		buf[i + 7] = tmp[11];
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
@@ -1632,6 +1678,10 @@ static int prepare_playback_urb(struct snd_usb_substream *subs,
 		if (unlikely(ep->cur_format == SNDRV_PCM_FORMAT_DSD_U16_LE &&
 			     subs->cur_audiofmt->dsd_dop)) {
 			fill_playback_urb_dsd_dop(subs, urb, bytes);
+		} else if (unlikely(snd_usb_is_cm6632a_dsd(subs->stream->chip,
+						   subs->cur_audiofmt) &&
+				    ep->cur_format == SNDRV_PCM_FORMAT_DSD_U32_LE)) {
+			fill_playback_urb_cm6632a_dsd(subs, urb, bytes);
 		} else if (unlikely(ep->cur_format == SNDRV_PCM_FORMAT_DSD_U8 &&
 				    subs->cur_audiofmt->dsd_bitrev)) {
 			fill_playback_urb_dsd_bitrev(subs, urb, bytes);
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457..8fbcca1ea 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2260,9 +2260,16 @@ void snd_usb_ctl_msg_quirk(struct usb_device *dev, unsigned int pipe,
  * listed here.
  */
 u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
-					struct audioformat *fp,
-					unsigned int sample_bytes)
+				       struct audioformat *fp,
+				       unsigned int sample_bytes)
 {
+	if ((chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
+	    fp->protocol == UAC_VERSION_2 &&
+	    fp->iface == 1 && fp->altsetting == 4 &&
+	    fp->channels == 2 && fp->fmt_bits == 32 &&
+	    sample_bytes == 4)
+		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
+
 	struct usb_interface *iface;
 
 	/* Playback Designs */
@@ -2689,6 +2696,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x0d8c, 0x0014, /* C-Media */
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+	DEVICE_FLG(0x0d8c, 0x0062, /* SMSL T1 (CM6632A) */
+		   QUIRK_FLAG_DSD_CM6632A | QUIRK_FLAG_ALWAYS_SET_RATE),
 	DEVICE_FLG(0x0d8c, 0x0102, /* C-Media CM6206 */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x0db0, 0xa073, /* MSI MAG X570S Tomahawk/Torpedo Max (ALC4080) */
@@ -3019,6 +3028,7 @@ static const char *const snd_usb_audio_quirk_flag_names[] = {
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

