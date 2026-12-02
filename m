Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235172;
	b=X52Xn0hoZJcCTMR0QCz678PYK6Bgw1xy73CT8Tqlc9YtgQeKo76JKszsSAhKjkcGfovR
	 8QxEW2zpwWQJg3emB66QGmQMg2n32SrFsg/bgiJnZnug/Zm3EXhp/pikIIBesXayqw0SD
	 YkJPiLlSJOrbcve7PMYoQFrJwaaIDxK5hwJMAHA1IsKOxEjbOpsR5OKXuQmcOT22Am/Uc
	 wdqU0ZVsFMPF4M5TfZjwAr8w9IIvJvjdOrrtIBH1KSFjOgU5nztS5mXz2O8r5QjGw144U
	 q287p7PfR6jqkaQJZnNuSaC3I7AN0hZ7ffGjmaONsiYZtMBiGYK2OXn101/ait74AXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
	b=s0cCYh0LbMCLNfLwJQx+oc+pEYM0RYqmQcvPuS9omQ3KGbZxDDmO7OyEq/bnAji1Hm0l
	 MkQNJ7E/37n6lhwAjQUQRq8p21uklc75adysKtJfeJxAnUdDCdzUksKPQuFVoSvM9GeQG
	 7DQwZT6BI6Zq67VzdTJ+g7QfPxbXO/tYbtBqBQC9rRYu/s3IVteBDCN8akbSX2S3oq010
	 nxqYXWZTxdlANYEylKX0ySM3Qn5Gv/quV7CyvmUvt9yHstAjfrYoQ4G7K6qOR0t2pYuX8
	 NlhGLpMV9IBGgh6Ca6HLdDFIN7Fzqcf39p1t2gu5uKON7CX954FNW/Na7vlk/K4qTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymioqZxY;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A676D606A33C
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 18:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A676D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymioqZxY
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso9041016e87.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 10:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235170; x=1796839970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=ymioqZxYFhAW7M8kto5edSG7/lIwIIBhIDe+dMVkcqeq4jq4Bwuyrgrdhaz/5XvkZt
         2TbfRqNFe3aKv5NpXOWr6ASZc5A5U9WO4Xct+asVqZ3gkKopzmj/EsA6GWmABZDjNTGa
         3oLvP/iBIxpOLFxH9GF9icOI5gwsDVFBPmvm4UZbEhkEpXSwcvu0CUFsXsVx5qcN+PEN
         3SdL8Nh7sUiMhlXvB2tCqkasLKNpJoTPnnvwguCSCJRMobUc/Y/N0HB19BLajXaZrk1r
         KVAXYM7PGyWMdJSaoGtbGBc8VLz2Jm4w7sqopNxd30sXWNjCLNlGt5cI+fOhp5C6fwwm
         XEbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235170; x=1796839970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=xrYZjO+Ooh669V7/nvfqHlfQT+OphNWLeye2yGx6L+HOOy+dTEPc5Od00ulstM11sn
         dQGKm09Z8FnbE4OdsgWd7Rr2PmTmK9tCcwDjJk47FVA/DwrjuHMsOxgdYstrkwnVuZV0
         fqDBBrGeM2Q252nocnv9aT2CciFeq/Nagq5EtfKAPZLszFsQbutTcNk1YrZ5eIpCSrG9
         JucK48/lNoY/N0x/fbvquwsiD+FHifmXjAEA2iFXeDTN5BvnN5IVnO5QAA+6yEVW0gIi
         PyW+cSI5U0stnFX8O1HairCqf72L+ZC5/YBqald7QD+hCdeSDzDV58lFO05K4/lDhFRJ
         TxHA==
X-Gm-Message-State: APuU4Z/2DdCoABwuagTaexTYJK9x6yvMcY2t6UM38cVg9RkLF8LgU/sa
	H/pG5ZB+QHmcKkmSNUyFMneIxyRSpJRFmDyYJMPsnI4gpDwi1W0PrwG+3TfT9BG4
X-Gm-Gg: AZFdTZf8jrldU8Qln+P2XdrTGxThe4hYyxMNpmepX/KCfCFqt6nVIFWkkpjHqXxix8G
	JTrOz3Flsxn1N5y+AOTZ9uVEzTjtu9FR6R65E/ixbihMtThuKFs5xSCOrkfL23NyihRCYcFGXh3
	8iFfkb3Yoery0QD1bLGxXpyY/oteXTQscpVGtcouYVy4Pa3WsNppROpJSRdUT35mI+MJ2Hm+ySv
	wP9ZFaCGWhnA5jAbMe6iwnsFNM9jTZ2Ddlg30CeapY4WWwPvpyRT69wjWwec9+RB9QsITUy6hew
	HbudBAqZQzxFtBt6hrxARQKMBvduVsPpx9YeEfhqZzvm1t4ogHBO+FqrRffHuomtX6gTKQYzIo6
	mvhshfV3OKyd49Jt3tPdUJEOEKk5RO14fz9vtSXKNSGFFS+v+YfbRsbbHL3p1FyGEIJQpkDowoq
	r9PtDrRSNsPWexDfwRelNmi86QgzF0UaS8B+diKUSikrs04k+FbJDmRY3ncs6CVBZEnd5vXyaFx
	FvxeeZt5n6elBTCYfAIReXWqZ4pWd6A8h0PHLMOcNadUyf5AsrWqTmnBBZ9Nnq2l0K1tGtf4WQb
	SwzOdwsxfHAePKEK5XcUh1dD86+Wsz66/8BL1oj+Sh24kV05MF4Ak9HawNH0ELk5hA==
X-Received: by 2002:a05:6512:3042:b0:5bf:cfcc:5440 with SMTP id 2adb3069b0e04-5c1bc67eccdmr12709596e87.8.1796235169880;
        Wed, 02 Dec 2026 10:12:49 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36b51dcffsm850790e87.55.2026.12.02.10.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:49 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL 12
Date: Wed,  2 Dec 2026 21:10:12 +0300
Message-ID: <20261202181013.145045-2-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202181013.145045-1-voilthuman@gmail.com>
References: <20261202181013.145045-1-voilthuman@gmail.com>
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

The Solid State Logic SSL 12 (USB ID 31e9:0005) exposes three capture
altsettings on interface 2 (EP 0x81 IN, bInterval 1, 32-bit PCM), all
sharing the same UAC2 clock source that advertises sample rates up to
192 kHz:

  Altset 1: 16 channels, wMaxPacketSize 0x0400 (1x 1024 bytes)
  Altset 2: 12 channels, wMaxPacketSize 0x0400 (1x 1024 bytes)
  Altset 3: 10 channels, wMaxPacketSize 0x03e8 (1x 1000 bytes)

On a 125 us high-speed microframe, 176.4/192 kHz requires 22-25 frames
per microframe. At 4 bytes per sample, 16 channels need 1408-1600 bytes
and 12 channels need 1056-1200 bytes, exceeding wMaxPacketSize (1024 B)
and causing xHCI buffer overruns and stream failures when Altset 1 or 2
is opened above 96 kHz. Only Altset 3 (10 channels, up to 1000 bytes at
25 frames) fits 176.4/192 kHz. Playback (interface 1, Altset 1, EP 0x01
OUT, 8 channels, wMaxPacketSize 800 bytes) supports all rates up to
192 kHz.

Filter out sample rates above 96 kHz for capture Altsets 1 and 2 on SSL 12
using the existing skip_rate path, leaving Altset 3 and playback able to
use the full rate range up to 192 kHz.

Cc: stable@vger.kernel.org
Signed-off-by: Lee Volkov <voilthuman@gmail.com>
---
 sound/usb/format.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/sound/usb/format.c b/sound/usb/format.c
index e2219aeb9..51e60928f 100644
--- a/sound/usb/format.c
+++ b/sound/usb/format.c
@@ -309,6 +309,31 @@ static bool s1810c_valid_sample_rate(struct audioformat *fp,
 	return false;
 }
 
+/*
+ * Solid State Logic SSL 12 reports all sample rates (up to 192 kHz) for every
+ * capture altsetting, even though Altset 1 (16 ch, wMaxPacketSize 1024) and
+ * Altset 2 (12 ch, wMaxPacketSize 1024) exceed their 125 us microframe packet
+ * limit above 96 kHz. Only Altset 3 (10 ch, wMaxPacketSize 1000) fits
+ * 176.4/192 kHz. Playback (EP 0x01, 8 ch, wMaxPacketSize 800) supports all
+ * rates up to 192 kHz.
+ */
+static bool ssl12_valid_sample_rate(const struct audioformat *fp,
+				    unsigned int rate)
+{
+	if (fp->endpoint != (USB_DIR_IN | 1))
+		return true;
+
+	switch (fp->altsetting) {
+	case 1:
+	case 2:
+		return rate <= 96000;
+	case 3:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /*
  * Focusrite devices use rate pairs: 44100/48000, 88200/96000, and
  * 176400/192000. Return true if rate is in the pair for max_rate.
@@ -470,6 +495,11 @@ static int parse_uac2_sample_rate_range(struct snd_usb_audio *chip,
 			    !focusrite_valid_sample_rate(chip, fp, rate))
 				goto skip_rate;
 
+			/* Filter out invalid rates on Solid State Logic SSL 12 */
+			if (chip->usb_id == USB_ID(0x31e9, 0x0005) &&
+			    !ssl12_valid_sample_rate(fp, rate))
+				goto skip_rate;
+
 			if (fp->rate_table)
 				fp->rate_table[nr_rates] = rate;
 			nr_rates++;
-- 
2.55.0

