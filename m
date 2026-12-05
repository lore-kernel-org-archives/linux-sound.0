Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499214;
	b=W6B9dJPy+YmcqVFedK7DMbjMGLFU0HTIdlZT42WO5875x7BR1itdYwYPz7irVoKZl0WZ
	 lLbfdFHQEtiiyNOoBSy+BWHNKKK+UDinl0Ieq6fEQ++54UoH/LnVgWMrkfz3IycDmfpKZ
	 gEXOpXDE/29TA/eYKvomGIaTHC+/GXylTUw+iaHTrvtv893SA8GC/G7Jl3+Lj21v9yR65
	 RD67n/UWIcVhrVDymUkSVEfq9zeAhJuTTVdxO31xTKe04z24WueTMsPVgJfhfCRX7ktpT
	 pR/ORRUfnGXj94L6+u3zaT3eRDIdeKnPfYoWpRmxWwhUo0B0ZyOiPQNj5P583sz2Svw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
	b=CIPr+XurrDRYbm8Z2HoHzvxHAyThdvWJBtzrlROWkZqfxrBU1u0hPYp/RVhxDBkvT1MJ
	 sJeijQTzVcNfTO0/h8tujHki21vKx54s7H0IcvdMhIDVQtuv8a16xYwYW77dEz/GjMLR9
	 hx+hK9hvRdBx1v8pP9fqCKxnkrGh1pswinz5626LiHNhqoinaBZqTOGZRAasVJ3Vs0JtD
	 gzWBTAtLjBepjm5+/htqMNovTf0La98+PCPcJEC58K40HLDgN8i0MX+z/kXxWbpaigPLI
	 3AiXX5uMtt2O/ubjMIkZzHeG7Z0ZwmSN/QfdHHZckhuSDX5d1B1yv2kbdCMfU/9W6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfNFhuOf;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AA2606A336
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 19:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AA2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfNFhuOf
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so1980081fa.3
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 11:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499212; x=1797104012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=XfNFhuOfCjps1K3ufpN3jlWcIIZ4bS96hy2/rzhdjFkp8indjUf805RLPoLl0iJT4W
         Z/6+gTZPk2iCq+fo0FFeEgf7Nq++1y5trdoYBwL+hbatNCWvBYN8CnDvcQyBQCfmc0y/
         96LO83JdiCIfKToD0wIC7lhNyHhXAqbktvBczGHFdk1uyi4Y1ZgkKz4SKbJqVzQY4Pc/
         nTRGS9vWfzvMDuhC3nYsjeJ/FWlMgCZOhQq7e545zdq2gPxCNEm0eMVvjfxj21hSNOf6
         FrRL/0RSXbaJof/dboL1su0w6RSqFZmELNawVH+dwZckF78pFi7F0a209MkI9d1jsgUx
         eOmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499212; x=1797104012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=qMXdh0ayF2TC0BLz/KibW3kqOLfSsRgmurJEt1ZAZyIVq83o7ttrhL4i2908fxS1u4
         ANF7yWxsNhUciihqBc3rHle8Tow4710ir2oOgRSANQbseG3nBukPP2nCLBUuim+S19uR
         LP+2ParrmfT045EHxWZJ9vF7VOCBJGVgOuLwRhlpZTO8Wf/+JSAewIK8X3RuL4/IxNUW
         5p+kBB7O5OUtmtRdWAk4mktTS0aYyGb+HFumpKZuw7eo4wPmFHklLZMrm3087P98wIw4
         MHH+DOPK1qWZGu/34OZLmb2ySHWW3KeB37TxIQEF6zaxKDqmO104SnDVUMIrvDec63QS
         2q0g==
X-Gm-Message-State: AB4q+uGh23vKSFLDceYS98iUggVv1YK4gw3uuUQ8PTT1N+Lp7Y7UKuwW
	dO7Ou9ksUDtsMlQC2P/KczBZ003zK/ytxoGq/2oN5O5DNNHb3LNbcbay
X-Gm-Gg: AZFdTZdgz906Im+8v/GsSf6cpJ9HhNWP9KGbjAYEXn8N6e28LtFKWsPYHfsY5mM7ZGV
	0gbZJD9hTesOBQ/2MkuB+bYuthE+jF2O0J3fajsHIS4BEO53iNOrV/4Witx7Cp7/5EBJqdEhK/Q
	eWnxz2f/F2UBx6wTtba5+OXhK7QQkYDQZ6IZrJGCPuK6XHc0FP3u+uMY1v0hiXF1Ce7hrOxFNso
	d7TbXz1M4SBwU6MWvfsctfpfXYDD4vksSQqg03ajDyOpl3kPN1TSnrQTF46aZFmTZCKALzGqrEi
	bX+PFIHK48NZsc4O8vZGRkg66+10VOmOqvWzE5pGChI88mcNMX7Vu+IvYPZnx6SPXFd+gX9B+Yd
	Hfb8chJUSAw25zroc+cqOGO5rwpSGU+7kDMc8YBEoJc1a5Aq4yyqm7bWZFC/FnvFLsz+iW24ZpI
	UoDUBkkbmeMn2CSONLZ/EplwUBkzqvJ2Wl8oP9jm9GPQvKOLNzdw+MkV8Oovi+Hfmx6VrOM7J3k
	iDOc5vcsERFr7X5858ZTq7WsShziTzeASNqU0pAmj5v3f9lDnh5ZgHyrEhWc51XaVfLQ/yJ8cVW
	WgtWin6JHHEsCrYUEg8BoZXo/vprtEOe65N2Do/gXavjradHeLSm547/3Luio6iI3YpFJdn1vFJ
	P+700dW1qYgc=
X-Received: by 2002:a05:6512:3088:b0:5c1:57d3:9f06 with SMTP id 2adb3069b0e04-5c3861858a6mr1392526e87.31.1796499212176;
        Sat, 05 Dec 2026 11:33:32 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0035cd9cfsm19865031fa.0.2026.12.05.11.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:33:31 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL 12
Date: Sat,  5 Dec 2026 22:29:27 +0300
Message-ID: <20261205192928.27775-2-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205192928.27775-1-voilthuman@gmail.com>
References: <20261205192928.27775-1-voilthuman@gmail.com>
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

