Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393023;
	b=mgPvc7OzWYHAUCweGvbKLVzA05gEpzUGsWIxu4YBlWLINFqBMJl+4xFD4W9pQ7UHZZ0v
	 L5Xb+430/8BSF54/CTU3AnHv/Y7UXE1Z+OsLP5g5bVLmBy4BbFiMHnWdTz5GYq7qVpRPN
	 ZCnGOqa/iiY/0uj/PsORnjvjIICoCZKAkxqqB4ya0DLnxo5Z30mHfnx8zy1RVzJ3rYrjk
	 gbl/URFpxe21zy5nv/qIUjK36nnOHpjdvq8QtiK/Abos/kb8NcGYjtRDaXTZ1fgBAja2p
	 ADSEcQRx28WUzV73OlwCWXFioOfAM5RqH8IsXQroLxyoxLNzNUvQBjPBRpObRuNHuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393023;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailru-Src:X-7564579A:X-77F55803:
	 X-7FA49CB5:X-C1DE0DAB:X-C8649E89:X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=wYg3lWIhcW14NdAkFdPW95cq84MkA3opUL72n0MBR30=;
	b=dRrYQHANbxV91KHG1KlhkAvVn9zVXc0JcnxGz+CBWHueeTbti60Xxn4w8AAPOxoUKT9f
	 AMD6kMRBzSTDxzcRX9RvqbimiPJz+NNh51sO1I3MhMco/0frm1GNMPSie3ePn+0fTmdrc
	 bgElbeIhTb3GSFHOb7Oh28FkLfxKpnJA2bPHeyDxfx0+Zr0OBq6/Qppg7MG9a5ye1+2u/
	 1JRu27oStrq3v+2t03QAqAEnS9JJBy7tzLqk6OBsCy5HIv7QsOIP9U3suvNVTKJVrZgsK
	 bM68f8eAFQnFwYXYVLlGy6T4pUWrp31ZEQMLW8ZccQbitP8Qtamf/ZzykG9A8c7CH+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=S0XJYp8G;
	arc=none smtp.remote-ip=95.163.59.34
Received: from send195.i.mail.ru (send195.i.mail.ru [95.163.59.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B120606A320;
	Sun, 27 Dec 2026 17:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B120606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=S0XJYp8G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:From:Sender:Reply-To:To:Cc:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=wYg3lWIhcW14NdAkFdPW95cq84MkA3opUL72n0MBR30=; t=1798393021; x=1798483021; 
	b=S0XJYp8GdmxoCjhk9f+oH203dl55G5GDbw40vpe8jwEezYRWz9A02Yy7oS5Hw3+yvjtqtYoXDP5
	/iicmIVOoMeU0sQT/FIxpMsyCwpLREwQDKtS1z7+BENvIeZ0SRSD+ZgfwxVR7ChNdbewdTUOPewcD
	5yy9riHhslsX67HZ7312ZEwzQUrp3mqm+f2ghsGHA4ierCR1LWWUt+fIgHYDhHHervsz24IWrVVi9
	ozUnhdtibKvUoOrNll2GvSbMMw/KQv5Km5S/o4Hcs5lUOftmhBdDa+UCsGfOsuX3rWIv7ZD2FuSqF
	N/cCz5QDb0iHyrpvftPSaFv1EpFEfA+gTRfA==;
Received: by exim-smtp-6876cbb55f-9vmfr with esmtpa (envelope-from <zeleny@mail.ru>)
	id 1xhsAu-000000007cy-1zPR; Sun, 27 Dec 2026 20:36:52 +0300
From: Andrey Lysyy <zeleny@mail.ru>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Andrey Lysyy <zeleny@mail.ru>
Subject: [PATCH v3] ALSA: usb-audio: Add native DSD support for SMSL T1 (CM6632A)
Date: Sun, 27 Dec 2026 20:34:47 +0300
Message-ID: <20261227173447.33940-1-zeleny@mail.ru>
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
Authentication-Results: exim-smtp-6876cbb55f-9vmfr; auth=pass smtp.auth=zeleny@mail.ru smtp.mailfrom=zeleny@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9770EFDC1F02A81D0BBF7F1C5DD4176567BF4DCE4F8AA8983182A05F538085040E2E6E5441A5A26EF3DE06ABAFEAF67053FE6A508BEBC0740A6859F8CD594244C7A2D8C9EC3405942
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE78A0D58E4FC2FF961EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566FD20B961626AF44B02AFE2AA5F3462BFE85613D18876C594A315EA418A01F36D8EEF46B7454FC60B9742502CCDD46D0DEDCF5861DED71B2F389733CBF5DBD5E9D5E8D9A59859A8B65FF0BFC5AEE34BE6CC7F00164DA146DA6F5DAA56C3B73B237318B6A418E8EAB8090A508E0FED6299176DF2183F8FC7C0F6477FFE8CEB0151CD04E86FAF290E2DB606B96278B59C421DD303D21008E29813377AFFFEAFD269A417C69337E82CC2E827F84554CEF50127C277FBC8AE2E8BA83251EDC214901ED5E8D9A59859A8B613439FA09F3DCB32089D37D7C0E48F6C5571747095F342E88FB05168BE4CE3AF
X-C1DE0DAB: 0D63561A33F958A57D8CD5F65C7B4B885002B1117B3ED696C80127BE9C9DD969BFF4097FFC9E796FC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD6FE10EEC7C9B359CB2D1C9E48B6DC60AE2A7E19323554B120D859BC32D74B8B53B1184E459A88FFC4EAF44D9B582CE87C8A4C02DF684249CC203C45FEA855C8F
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659B8310D97FF7AB3A3BBCDC27350EF158275FB6D476BED2D350D1819E48B0E8C603955108B91C030D9B8341EE9D5BE9A0A76E7462B12C0C996909A77EF6319CBBE6B39C5C6C9FA8CF239A4D55D2591C6014C41F94D744909CE2D958F13F8058CAE091EA8FB27AC4815CC2E138FFB4ACBED
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4Zrk3igikrdHlWOODE4M063bzDLEd9SnCO68=
X-Mailru-Sender: F16D9CAFEEA6770EA3D4B067A01E27E7A85FE9BC1D4660A2B951B70A5BD4BD8EA4072EE85028C78DF1E90838FFE501F58EF46E01E1C2E97AA43594BA92CE0F192534E55E77FDB38722B820C1B2086D890DA7A0AF5A3A8387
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
Changes in v3:
- Cache the halved bus rate in clock_ref->rate via update_clock_ref_rate()
  while passing ep->cur_rate to snd_usb_init_sample_rate() to avoid
  double-halving.
- Quantize ep->fill_max packets to even frame counts in next_packet_size().
- Carry odd frame remainders in ep->sample_accum when quantizing explicit
  ctx->packet_size entries in snd_usb_endpoint_next_packet_size().
- Unify CM6632A DSD format and channel checks in snd_usb_is_cm6632a_dsd().

Changes in v2:
- Only halve the nominal sample rate when fmt->dsd_raw is set so non-DSD PCM
  rates (88.2 / 176.4 / 352.8 / 705.6 kHz) are unaffected, and include
  705600 Hz (DSD512) in the halved rate set.
- Restrict DSD format matching strictly to UAC v2 interface 1 altsetting 4.
- Apply 16-byte (2-frame) packet quantization across all packet sizing paths
  and align maxsize to 2 frames in data_ep_set_params().
- Place DEVICE_FLG(0x0d8c, 0x0062) in sorted VID:PID order in quirk_flags_table.
 Documentation/sound/alsa-configuration.rst |  4 ++
 sound/usb/clock.c                          |  2 +
 sound/usb/endpoint.c                       | 63 ++++++++++++++++++++--
 sound/usb/pcm.c                            |  4 ++
 sound/usb/quirks.c                         | 13 ++++-
 sound/usb/usbaudio.h                       | 24 +++++++++
 6 files changed, 104 insertions(+), 6 deletions(-)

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
index 74f9923e5..9e001feca 100644
--- a/sound/usb/clock.c
+++ b/sound/usb/clock.c
@@ -708,6 +708,8 @@ static int set_sample_rate_v2v3(struct snd_usb_audio *chip,
 int snd_usb_init_sample_rate(struct snd_usb_audio *chip,
 			     const struct audioformat *fmt, int rate)
 {
+	rate = snd_usb_cm6632a_dsd_bus_rate(chip, fmt, rate);
+
 	usb_audio_dbg(chip, "%d:%d Set sample rate %d, clock %d\n",
 		      fmt->iface, fmt->altsetting, rate, fmt->clock);
 
diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 4e92c4db9..9f8166a2c 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -170,6 +170,17 @@ static int synced_next_packet_size(struct snd_usb_endpoint *ep,
 		return ep->maxframesize;
 
 	guard(spinlock_irqsave)(&ep->lock);
+	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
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
@@ -188,6 +199,30 @@ static int next_packet_size(struct snd_usb_endpoint *ep, unsigned int avail)
 	unsigned int sample_accum;
 	int ret;
 
+	if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
+		unsigned int base = ep->packsize[0] & ~1U;
+		unsigned int rem = ep->cur_rate - base * ep->pps;
+		unsigned int step = 2 * ep->pps;
+
+		if (ep->fill_max)
+			return ep->maxframesize & ~1U;
+
+		sample_accum = ep->sample_accum + rem;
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
 
@@ -221,6 +256,23 @@ int snd_usb_endpoint_next_packet_size(struct snd_usb_endpoint *ep,
 
 	packet = ctx->packet_size[idx];
 	if (packet) {
+		if (snd_usb_is_cm6632a_dsd(ep->chip, ep->cur_audiofmt)) {
+			unsigned int maxf = ep->maxframesize & ~1U;
+			unsigned int carry;
+
+			guard(spinlock_irqsave)(&ep->lock);
+			packet += ep->sample_accum;
+			carry = packet & 1U;
+			packet &= ~1U;
+			if (packet > maxf) {
+				carry += packet - maxf;
+				packet = maxf;
+			}
+			if (avail && packet >= avail)
+				return -EAGAIN;
+			ep->sample_accum = carry;
+			return packet;
+		}
 		packet = min(packet, ep->maxframesize);
 		if (avail && packet >= avail)
 			return -EAGAIN;
@@ -1163,8 +1215,10 @@ static int data_ep_set_params(struct snd_usb_endpoint *ep)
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
@@ -1336,7 +1390,8 @@ static int update_clock_ref_rate(struct snd_usb_audio *chip,
 				 struct snd_usb_endpoint *ep)
 {
 	struct snd_usb_clock_ref *clock = ep->clock_ref;
-	int rate = ep->cur_rate;
+	int rate = snd_usb_cm6632a_dsd_bus_rate(chip, ep->cur_audiofmt,
+						ep->cur_rate);
 
 	if (!clock || clock->rate == rate)
 		return rate;
@@ -1459,7 +1514,7 @@ static int init_sample_rate(struct snd_usb_audio *chip,
 		return 0;
 
 	if (!ep->fixed_rate) {
-		err = snd_usb_init_sample_rate(chip, ep->cur_audiofmt, rate);
+		err = snd_usb_init_sample_rate(chip, ep->cur_audiofmt, ep->cur_rate);
 		if (err < 0) {
 			if (clock)
 				clock->rate = 0; /* reset rate */
diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
index d4db7ac8b..e7a2bab61 100644
--- a/sound/usb/pcm.c
+++ b/sound/usb/pcm.c
@@ -1632,6 +1632,10 @@ static int prepare_playback_urb(struct snd_usb_substream *subs,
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
index c6dbe5457..82523dc16 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2260,9 +2260,15 @@ void snd_usb_ctl_msg_quirk(struct usb_device *dev, unsigned int pipe,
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
+	    fp->channels == 2)
+		return SNDRV_PCM_FMTBIT_DSD_U32_LE;
+
 	struct usb_interface *iface;
 
 	/* Playback Designs */
@@ -2689,6 +2695,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x0d8c, 0x0014, /* C-Media */
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+	DEVICE_FLG(0x0d8c, 0x0062, /* SMSL T1 (CM6632A) */
+		   QUIRK_FLAG_DSD_CM6632A | QUIRK_FLAG_ALWAYS_SET_RATE),
 	DEVICE_FLG(0x0d8c, 0x0102, /* C-Media CM6206 */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x0db0, 0xa073, /* MSI MAG X570S Tomahawk/Torpedo Max (ALC4080) */
@@ -3019,6 +3027,7 @@ static const char *const snd_usb_audio_quirk_flag_names[] = {
 	QUIRK_STRING_ENTRY(PLAYBACK_URB_FIXUP),
 	QUIRK_STRING_ENTRY(ALWAYS_SET_RATE),
 	QUIRK_STRING_ENTRY(SWAP_RATES),
+	QUIRK_STRING_ENTRY(DSD_CM6632A),
 	NULL
 };
 
diff --git a/sound/usb/usbaudio.h b/sound/usb/usbaudio.h
index c6d59218d..1a380aad2 100644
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
 
@@ -338,5 +343,24 @@ enum {
 #define QUIRK_FLAG_PLAYBACK_URB_FIXUP		QUIRK_FLAG(PLAYBACK_URB_FIXUP)
 #define QUIRK_FLAG_ALWAYS_SET_RATE		QUIRK_FLAG(ALWAYS_SET_RATE)
 #define QUIRK_FLAG_SWAP_RATES			QUIRK_FLAG(SWAP_RATES)
+#define QUIRK_FLAG_DSD_CM6632A			QUIRK_FLAG(DSD_CM6632A)
+
+static inline bool snd_usb_is_cm6632a_dsd(const struct snd_usb_audio *chip,
+					  const struct audioformat *fmt)
+{
+	return chip && (chip->quirk_flags & QUIRK_FLAG_DSD_CM6632A) &&
+	       fmt && fmt->dsd_raw && fmt->channels == 2 &&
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
 
 #endif /* __USBAUDIO_H */
-- 
2.52.1

