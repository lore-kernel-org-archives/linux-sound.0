Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798801095;
	b=l1iSlOTdL0/L8P2YqWbvwHkjNx6T27YSTMBFqfOg3sstTW2L2WZWq4dtXFUMszo8AieB
	 vN0i8Dul/cuj+EHwJjmQ90E7cGHIptckzwhznqUwpeVYfvOA4AygFZZcvfL6+szEkWPe7
	 Wpod4kGKDZrHMEbvt6U/P5IlihCvDqkP0v/nplBE4fDMd3/BA/e0PcXpQHZ9DyK4+jlPO
	 b77b5IiAyb9gRjn12JAfTVkHJi7FRSOqU7eDwWtOY8D7JGE00IE0f3KYP+iY4sP9tR203
	 HgKCYizxb2ZqX8On2onXtDEL+QLoiUf8jOLEM7patiM4F59BQjQDlBA8IhMrz+7xxdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801095;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X1QaBFOL6/HyDElzL9OxTzPHF9D/UYWtmDnKMalmGDk=;
	b=KRngPFW7WD9Wk7plU5qiz0ST8ZmtSBskTiC22ppQXcpLCYhGQqVOsD+dPUuk8Kf25r+Z
	 Fi1rRU175DWyZx8gEOAIV2m8witJUUJ6raf+1YHPmDSAtE4hKgsD94l2lTzx4b7Nn71p6
	 8eMizneMLkL0JAde5sMaf/NEsBkc5ZJfhwAajkM1V6R6HETFpuOax/CujDl0XF1zfAHc6
	 0CdjyMr9QWI6JqvVGCQ6NBNzmKER3JiXNORLbbDwK7MWnffpA51Mg/wgWucuwD+9/j9Xp
	 t1ExKcHil5/rwzSZJCA1ysWyePn9ZU/mUyd9+wtX47SJN+qz0dBftprYfI8B4zgSSbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxwxkf5U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD769606A31F;
	Fri,  1 Jan 2027 10:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxwxkf5U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798801095;
	b=rrwXmKKozEdpkJ/fs29Bg2dPxQJKc1QF89EjQp8VfFt+j9oJQre+vNgubVtk+LNu/e7t
	 ku5pBSCaCchiLY5/bTwGynpeRn5G4QwLQ9SxbQ5hkFQHIkxbtZCXW4fDgWKqakQdAuwYP
	 UNYyaZ1R1FSFQqSoYph7LX6ZuF4WX9dJSQY4qb19CqzSFHMUSH+OMJlfk91tMb/sANw9y
	 rBTND2ft1gFr/51s7k8jT2ZyfzBLWpTHcihFkt4mB9thDS49zu5GmnCp4ufZEpYufKfOV
	 +PWfjxBY1cMdpUmkDj8bJbMNKEBSo4bHLvmmTBEWz+pTEajtoFhd1UGg9CUlNDgYC3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798801095;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X1QaBFOL6/HyDElzL9OxTzPHF9D/UYWtmDnKMalmGDk=;
	b=OikhBrSRSUZ/4p4VanShfoPfDPplrkemZg44ykkeTMA6MNWpUjbSIO+fLWewGUwI7HpA
	 RdvbBhWU0c8IjUYBbMRQynC+I3mjWUdXcOxp6TAu2rEkQifdGZ0/KSx55gw3uKR/4RWur
	 hoK/0CHe5f9USVnHmp9AntDLsvwXzKyLt7e8fpXk716gKrUtxhAt27sT9F+PTr/AcAjW+
	 znnynRKHVZxemFDbxfUPw4WOW740DwZIlmhh8EooizaYsYN48Wq0X1k6mCnfce4SszlDa
	 KLLLw6sOxmSDu+iYTqWFUO5ZZysZ6EE/d1ui1nCrM9765PETdz/DmmB9QLFu7mIT9mA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D338D1F000CA;
	Fri,  1 Jan 2027 10:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798801095;
	bh=X1QaBFOL6/HyDElzL9OxTzPHF9D/UYWtmDnKMalmGDk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dxwxkf5UBD8sZMxuf2zh9MJcyH7XiHYVq91QbxCnj4+2z96eBR1sx9NbAtxaqrr2t
	 B4gxyUS8QYtfuO/yRPrBJeZaG3A1YT5C0dxTyYXdk0DByzr9wk0b+rcoieYBblVaJn
	 BtPw34IDC15KlZWmV3e+EUfLKRtCNraskb6kU2rN9Ftdle3hqq+vpCUH5cx/LMQQk4
	 P7NdbF/R/Um201uLqR/7fx/2J4sVpLnEbg5Ja+VNtzmirfYljE/VkTqcf+X9fdNGrW
	 LH2qAAqS941y4kj6zAYkw1fFgfEdAZCc7npMGUtNqBT73GcYGwAvZp2eG2yzdSH48m
	 qjkeo62PweBKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5166D5505A;
	Fri,  1 Jan 2027 10:58:14 +0000 (UTC)
From: Zhe Zhang via B4 Relay <devnull+me.zzlab.ing@kernel.org>
Date: Fri, 01 Jan 2027 21:27:45 +1030
Subject: [PATCH] ALSA: usb-audio: Add native DSD support for Fostex HP-A4BL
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
Message-Id: <20270101-fostex-hp-a4bl-dsd-v1-1-7be6f78524d3@zzlab.ing>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDQAxA0atI1gZmRFF6leIiTqJGRGWiIoh37
 7RdvsX/N5hEFYNXdkOUU03XJcHnGYSRlkFQORkKV9TOO4/9artcOG5IZTcjG2PwVBE3TFXDkMI
 tSq/Xb/pu/7ajmyTs3xM8zwfSgvRXdgAAAA==
X-Change-ID: 20270101-fostex-hp-a4bl-dsd-c1a5ad8da58d
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798801093; l=3409;
 i=me@zzlab.ing; s=20270101; h=from:subject:message-id;
 bh=0k5NM+Pt0X3J5HlP9bB9coDYDGQUns2O7jHWu5vU/gY=;
 b=8hH7Gu5iqH5mbcfhLsOVLf+7WO9L1I5fEDQTY0+542wTsERsQT8JfcP15tdosYWlj8gLjatj5
 EXEycYpgehrCL5EbQURN3JSO2/HR95iMICLwvqL0WYg2WU+Ek8B5QyE
X-Developer-Key: i=me@zzlab.ing; a=ed25519;
 pk=e41K5bPv/tz6d7NgjN0+CXo/bVvehYkX1dE9OlsWFgs=
X-Endpoint-Received: by B4 Relay for me@zzlab.ing/20270101 with
 auth_id=2072
X-Original-From: Zhe Zhang <me@zzlab.ing>
Reply-To: me@zzlab.ing
Content-Transfer-Encoding: 7bit

From: Zhe Zhang <me@zzlab.ing>

Enable native DSD_U32_BE playback on Fostex HP-A4BL (1019:0013) by
restricting native DSD to alternate setting 3 and filtering its
rate table to 88.2/176.4/352.8 kHz, since it shares the UAC2 clock
entity with the PCM/DoP settings. Preserve PCM and DoP on alternate
settings 1 and 2, skip probe-time interface setup, and always
reprogram the clock so same-rate mode switches latch.

Signed-off-by: Zhe Zhang <me@zzlab.ing>
---
Tested on real Fostex HP-A4BL (1019:0013) hardware:
- 7.4.0-rc6 (VM USB passthrough): cold/hot plug enumeration, 17-case
  USB control/payload capture, and 44-transition PCM/DSD/DoP matrix
  all pass.
- Bare-metal Linux listening: PCM (44.1-192 kHz), native DSD
  (DSD64/128/256), and DoP (DSD64/128) playback and panel LED states
  all verified clean.
- Boundary note: during back-to-back zero-gap DoP128 reopen stress
  testing, brief ticks aligned with a transient 0x81 feedback dip
  were observed while 0x01 OUT audio bytes remained bit-exact; normal
  DoP128 playback and mode transitions are unaffected.
---
 sound/usb/format.c | 20 ++++++++++++++++++++
 sound/usb/quirks.c | 12 ++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/sound/usb/format.c b/sound/usb/format.c
index e2219aeb9..91bc56b82 100644
--- a/sound/usb/format.c
+++ b/sound/usb/format.c
@@ -805,6 +805,26 @@ static int parse_audio_format_i(struct snd_usb_audio *chip,
 		return -EINVAL;
 	}
 
+	/* The HP-A4BL shares its clock with the PCM and DoP settings. */
+	if (!ret && chip->usb_id == USB_ID(0x1019, 0x0013) &&
+	    fp->altsetting == 3 && fp->formats == SNDRV_PCM_FMTBIT_DSD_U32_BE) {
+		unsigned int i, n = 0;
+
+		if (!fp->rate_table || (fp->rates & SNDRV_PCM_RATE_CONTINUOUS))
+			return -EINVAL;
+
+		for (i = 0; i < fp->nr_rates; i++) {
+			unsigned int rate = fp->rate_table[i];
+
+			if (rate == 88200 || rate == 176400 || rate == 352800)
+				fp->rate_table[n++] = rate;
+		}
+		fp->nr_rates = n;
+		if (!n)
+			return -EINVAL;
+		set_rate_table_min_max(fp);
+	}
+
 	return ret;
 }
 
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457..40682df80 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2337,6 +2337,14 @@ u64 snd_usb_interface_dsd_format_quirks(struct snd_usb_audio *chip,
 			return SNDRV_PCM_FMTBIT_DSD_U32_BE;
 		break;
 
+	case USB_ID(0x1019, 0x0013): /* Fostex HP-A4BL */
+		if (fp->protocol == UAC_VERSION_2 && fp->iface == 1 &&
+		    !(fp->endpoint & USB_DIR_IN) && fp->channels == 2 &&
+		    sample_bytes == 4 && fp->fmt_bits == 32 &&
+		    fp->altsetting == 3)
+			return SNDRV_PCM_FMTBIT_DSD_U32_BE;
+		return 0;
+
 	default:
 		break;
 	}
@@ -2707,6 +2715,10 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x0fd9, 0x00a6, /* Elgato XLR Dock */
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
+	DEVICE_FLG(0x1019, 0x0013, /* Fostex HP-A4BL */
+		   QUIRK_FLAG_ITF_USB_DSD_DAC |
+		   QUIRK_FLAG_SKIP_IFACE_SETUP |
+		   QUIRK_FLAG_ALWAYS_SET_RATE),
 	DEVICE_FLG(0x1038, 0x1294, /* SteelSeries Arctis Pro Wireless */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x1101, 0x0003, /* Audioengine D1 */

---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20270101-fostex-hp-a4bl-dsd-c1a5ad8da58d

Best regards,
--  
Zhe Zhang <me@zzlab.ing>


