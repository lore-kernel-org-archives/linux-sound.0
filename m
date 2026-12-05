Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499211;
	b=lzGfSb0aZ6hazJyK0Rjxnvt0eVomb5o0kJzJp2P6R0XVl4QhRb6VH7Q80bYERtlKxJEh
	 VUjqAGowymvx4GnQFFgo603B9ZdmNbENkgsWvph4khyhPUHWkpKx7bF+EJiaw8zFMYOWh
	 WzEaOXj+SpD4Q6AN+ACbUThjWbYUKlJunBN79G2cREW7PVU3mwzS52IXt2GCWKBm3oIfj
	 PoDX2IE1JrI4qOm2ITtPm/HwT6v4nrhrPT509biO1Tc9o2H2YmVlRtyRGncp8/YoaShJH
	 uTWPAxN5DkNWnmuTEGKZxkoRlZRFqm369A0cE4AFpzTQVKmUuexst9CjCBZea1XX0aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RLjlr2gj8O6O1Gw95uC6I1JKPhXNFql2Z4igcLCQT3A=;
	b=Q1hfXJ+QZOR6ofIhgcoBPNNd4QoyY+S9jG+HENZXDK0loddSnD113PbRYJku5s1zczdB
	 TWqe0QsHYA7y0sWrzrG1w52uWOC0MCzszl7J2GqH5X3sOIL1X+gukBw2GizFtbOtR3SbB
	 qQRhq+HJKCOXLSjljVOVB/QTkGq9J9z5PiFI6OZQqELL8j4d0azVftKGXgRuQyU/Ahom8
	 Ns14QTRbY9GC6oH9Bu1ZyU3MuKD/uc/9iFHZtBCf4hzaAmvG27UW91vgyT4YGQRrxL0IU
	 IXD5WrvDN8tZl8/SYmUeXNj6aC/PlPHA3BnQWhMuSZCjS4Fdbwq7B229hU+Hx9LxnRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSeOLr9q;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F63606A31F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 19:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSeOLr9q
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso17797911fa.1
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 11:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499209; x=1797104009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLjlr2gj8O6O1Gw95uC6I1JKPhXNFql2Z4igcLCQT3A=;
        b=DSeOLr9qzdXKnGSOrBRGRArpHXtSdK1tt+CJKfMV2paDm6QGfknX0v95ynY8m4duYG
         GeKv8xyYMjOshaqrhgaX5kkIg96dmov225kHqCIrVV88S01o57ZK8qeSgwMn+2Zj5aL3
         HQiRXpE4fZ8KhABoCRDXtros88Y4/biqbKxKGIS0BVWU6vGSAt47oRnLf0uf8dd/OxjG
         TealKwOJBGuDAr+PQLX03/ZaMk3GbCnwpmMTM+p77/Kcgu5Vhw3iHT9Vf1xaEiiK1zuz
         ufbV5e7i9rQVxUNGDx56cfOXyoN9xiWnr1kTx0qUvESrnuj9QrTd+aarg9NZXXVVg7Yg
         utIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499209; x=1797104009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLjlr2gj8O6O1Gw95uC6I1JKPhXNFql2Z4igcLCQT3A=;
        b=ghoQXIArgLYCF2zuPFpHYER2hkINoENaCQhC04RNGtGVakUHBI8jegVjsU00HeNuYr
         ouKS3JatjYQQWaAbHBjmfHco5b06O8lr6Qy/RadK6Ig/jq16OqLESKQi7FFaLZXRNrUY
         xPixuY8P0+Ixxv9eGaQfS3TE36AnA/h5nAMpO+x4op6eYyS3wbUFQNHt1Ujwl2qf6lWZ
         uWG6h2lTip5E3D8Hb2D+WJccd0p/bH9AvP9eU/5EMvpndjrJLzOyeYKTEa9ohU5JJm8V
         I/vMMfzdmZEq96PQWXEo223FPRrUDwvojjM8oyzEVT6WudAHIZJLVrVqTCvIJ36XA/q1
         IG3Q==
X-Gm-Message-State: AB4q+uGmiJ8cBAGN/wQ/n9O7nygSpSoxrE/OSuqTjFl6rs0tPES8W30e
	tznWNIuo6RgakgbdkDeqBSRn/MW0FMxnC/PFYQfGtgfKqMU6enPH7dynexlZSnax
X-Gm-Gg: AZFdTZdB8zQjuwDo4acuOyRKVchbpLWQbvgKxnzeoX8PrGKZmJa24YMfmNekoJ1AkEX
	8ZDb9HSMOyUyORjOPyrjWB0sjbHy/gKKk5MCBGE1UpIfRvI3zat3BNaME7JsmJQ8i7Ch6jAqOHK
	Z43D0FTDBG5tWOasZv8EO6lyFcXyFq0xX2k8sKV40KO2BKb18VR+BZO7QQrW9+HCee/bsY0HN1z
	sSMbzhaAcUOZFl2CUa6TOXyK4zNs1pilH48bVcEZeuLjJk1YAqnT87+EVcJ0obKurS38e3BTmS7
	xkO85IqlUfyg+3nPgxktFUs7bpc6BZMxVKXaeUG4TMJBLxSiQtq+8vB59gF91x0C1O6KGb/CVOP
	IYIUCeD0+xFJ1lMiV6ZvtKVuP1sin7JGwRNoRYaZWC78iT5w0f53+eH55vDJ/BKaQSxOFRbZrJ4
	X7xLOsjgo6Ahwuasp2afuYLpW2z/WcUJBqJhwtmRPWfD7kIWt1fDpGs3DbtxwJleljmglcj6rA2
	BvGUxYM5wpWRreHlAR/E0qCL2ZZzuGz+oE+xf/rGmXnJtONfA7h65YloTrublr6pGgwFCQ50uAN
	fPKAcqj/gdjrzlv9T7KSCQDJ0dnWkx8+R33X5dG3ldG1uRo7Wa0SyaLA2y7cfeNVFKY15NSSzn4
	5yDIa0OdVo4Q=
X-Received: by 2002:a05:651c:1b04:b0:3a6:660d:a83b with SMTP id 38308e7fff4ca-3b0040bceb3mr16784221fa.3.1796499208618;
        Sat, 05 Dec 2026 11:33:28 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0035cd9cfsm19865031fa.0.2026.12.05.11.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:33:27 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>
Subject: [PATCH v2 0/2] ALSA: usb-audio: Fix Solid State Logic SSL 12 192 kHz duplex
Date: Sat,  5 Dec 2026 22:29:26 +0300
Message-ID: <20261205192928.27775-1-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This two-patch series fixes 176.4/192 kHz full-duplex operation with
implicit feedback on the Solid State Logic SSL 12 (USB ID 31e9:0005):

1. Filter out sample rates above 96 kHz for capture Altsets 1 (16 ch)
   and 2 (12 ch), whose 1024-byte wMaxPacketSize cannot fit 176.4/192 kHz
   microframes, leaving Altset 3 (10 ch, 1000 B) and playback (Altset 1,
   8 ch, 800 B) able to operate up to 192 kHz.
2. Reuse an already opened compatible cur_audiofmt on the shared sync
   endpoint in snd_usb_find_implicit_fb_sync_format() so starting
   playback while 10ch Altset 3 capture is open at 48/96/192 kHz keeps
   implicit feedback enabled instead of failing with -EINVAL.

Tested on SSL 12 (31e9:0005) on Linux 7.2.10 with direct ALSA duplex
(both stream open orders at 192 kHz (10ch) and 48/96 kHz (16ch), and
capture-first duplex at 48/96 kHz (10ch)) and PipeWire/WirePlumber
rate transitions (192000 <-> 48000 <-> 96000 Hz) with implicit feedback
active and no xHCI/USB errors.

Changes in v2:
- Patch 2: drop superfluous #include <linux/cleanup.h> (Takashi Iwai).
- Patch 2: pass subs->sync_endpoint (ref_ep) to
  snd_usb_find_implicit_fb_sync_format() and check
  (ep != ref_ep || ep->opened > 1) before reusing ep->cur_audiofmt so
  a repeated hw_params() call without hw_free() cannot pin a stale
  sync format (Sashiko AI review / Takashi Iwai).
- Patch 1: unchanged.

Lee Volkov (2):
  ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL
    12
  ALSA: usb-audio: Reuse active sync endpoint format for implicit
    feedback

 sound/usb/format.c   | 30 ++++++++++++++++++++++++++++++
 sound/usb/implicit.c | 25 ++++++++++++++++++++++++-
 sound/usb/implicit.h |  6 +++++-
 sound/usb/pcm.c      |  1 +
 4 files changed, 60 insertions(+), 2 deletions(-)

-- 
2.55.0

