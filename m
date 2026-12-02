Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235168;
	b=Hhb42XAW0h8K+FnuTjxA4oWHliahSwMniJW1cIo0pWZEoKr3jQeLkM9x+glekDJBbM6E
	 q4ptBzdilogGXH+vslh+UIaABfHdgsrz5+aK/Nm4WpHu1CiXc+YX0mBl/gwYt2uqqs2nO
	 rTyDvsSGUxZzdnErve1+8vKjVM2FR9hV3LXjH3tEoPgUC8GRVdapzae7v+ZCt/ZVXVUQE
	 KsyxqlwkoF66NakKWfQyUtaCI8GwauzSr7MCWp5APE+c22CocllZjnAI0fwj8T/jRwC/b
	 80WR+JTtp2zh/vpwDPBNPdqWLAIQHmV7/mv5LH50Xb6XPpQU5hsRo3ecnFmitvZS1hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Of5oGCc9Ihl/fBFaHO/W0GgFaOnWieKAMYf2NitBGGo=;
	b=RARPvkk7UzO/wno5AK4plrYLm5tL35u0Iae66nyZShN7E3+SUnXePxFEqMmN/l7J9b9m
	 C3d6ev9MqsJWYX8rUMVa0YY/IhkuXOZEbr92JwjkuJU72LGfjmTriehcTLF587AD5Xpbb
	 cOk46R7hMezh6IvgwXQAKYzkLZ0NtbXSilLkwyRHB3ixCiiYDOYILLCN3OBGVrjJosdz5
	 drV0gR11pnWHxtM2nDFcgBB1rpNg+//tAGTgDJFM2ZGakxA6nYSyw8RYgIliJiOzDrD5O
	 w78KaYGTPnxe18DgnWL+2agUG5ZcCK4+dabXb5h2U/K7UUCL5RR4e7uPH6xRvKUVe6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOy6X6d4;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F26606A681
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 18:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F26606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOy6X6d4
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso10914123e87.3
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 10:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235166; x=1796839966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Of5oGCc9Ihl/fBFaHO/W0GgFaOnWieKAMYf2NitBGGo=;
        b=bOy6X6d4+fxArVHHu7BsD1nkAXGanpkUSs7mfmXmh131L4O/NwFTYPm+uXUGnp3ifD
         JnRtKzFXWFNGxo8+yORmU7osMhTPmILPdgTJ3C1+SJ0fcVL5NodAvLIrXZHtSqiFvFSR
         NhEUbc6YUPb43Q4m1MAh+LmCB+t9Q1i8lW6Ry2YLZ1BYfu5shx6Qm6It3tID5mKlxDkY
         tyy27sy402cVxuGfDXi8fHDrFn64/oiVuLxt/nAJ8NlmIrcHBTCyYQHSYgNC0lHvk9Lj
         45Bae8z9yowVQYAo+jnP9O4jrynpfgJYjmQXQCZMvq47jF76FBf1cyx0v7CdyXiR6FYb
         f9zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235166; x=1796839966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Of5oGCc9Ihl/fBFaHO/W0GgFaOnWieKAMYf2NitBGGo=;
        b=dgLBhagtXQYJvm0m9rhFjt/9PxRGmTPOvAT0QYc/muDGuZLrqEk+hcvB+czXH+h3if
         A+4EnnfbxEnkieO4PpJiCAZqtv8LzdNLYNcYFn3l/alvjDmldivTGw3GDuAL1mBYj8gY
         k8NrZpWsdIA6efuPQTveVGk7OEia2wUqkDJvkreGU5qEaoEIIcQkLN4BuN4XuQMXte4r
         3rdwgM7jGJRKjGBmWjDpZnl/gq4abrwE8iLdKkNhBFapJYM767AhPT/zha15KA1Jf3ph
         BeG4Miwmd56edZks7i146ZI94gxDpWfvoAy4we8YiiGzmJM9TzBE17z/OffPkSQapZwl
         KQEQ==
X-Gm-Message-State: APuU4Z+OcbAKFj1PghtxDKroczVU3SKJcxkk2MllB5Z8ezc0fRa7Yn37
	etgNjgdmZuDOaDiX7cyQjgdumM09cCF6Qwu3K6y36FvFu7ZiEU8RPDi+
X-Gm-Gg: AZFdTZf5VoqdsoRfSXpSSuwgKGW30Qnh8YkzlNk9jdhEdHAn7yPCO15hXLFlzS+avTc
	1dFEe3aqcGVNU6JHJ71j1fccpQ4toKPS4NGLPGhVcsNf9WrROsfJHDaLhtA8iU1J+rsKQS/ZMPU
	GQ5IoiTQ3y2ScfZw+MAhnif8AtzDsVp1xeeDCGkCuifcpxUNKMFHkLD34yinpbFTU+gW/fwtas2
	b/AGojD8W5F+9LzP9wJauDyV9UN25g7Zr9E+U7hnqdyPGTr9rGlhalgnT58ZjNCzs65oA2hz9YO
	OXbaoIQMGC2hwFe9fVcWFD63+Z6ntyHM9l3xsnoXEBt9GIgbHCajyO9M0mOWqK7m58A2gSuaOXh
	IV8Zp5/vlIxAdWVtUf4A2SKgWRQp+WUmFnbAGgdaP+dPUnLW3/EoSoXLdiKiWg15EfdDaoo1FnA
	ajuccakuGdteBGkya9OrCerG+hsgJNcGkJse/NqCuWTM5mG8I4CR2feQ4qKbY1OUK/R6Ng38Maf
	JwseJms0pznvG0baNnub/xJzuchb/bidgo/1lzhih+fM6ew7v+PZlrJ/ENbAPTvX4lHKD6xMcVd
	VQSPzaFfQlmSsZJwrdUy+FlQOb294+xQlGAV1mF5EuXfG2DORmL+5PJz3uGeNJQwrw==
X-Received: by 2002:a05:6512:1052:b0:5c1:5703:8b36 with SMTP id 2adb3069b0e04-5c1bc7168a8mr12208266e87.9.1796235165827;
        Wed, 02 Dec 2026 10:12:45 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36b51dcffsm850790e87.55.2026.12.02.10.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:45 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>
Subject: [PATCH 0/2] ALSA: usb-audio: Fix Solid State Logic SSL 12 192 kHz duplex
Date: Wed,  2 Dec 2026 21:10:11 +0300
Message-ID: <20261202181013.145045-1-voilthuman@gmail.com>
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

Lee Volkov (2):
  ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL
    12
  ALSA: usb-audio: Reuse active sync endpoint format for implicit
    feedback

 sound/usb/format.c   | 30 ++++++++++++++++++++++++++++++
 sound/usb/implicit.c | 24 +++++++++++++++++++++++-
 2 files changed, 53 insertions(+), 1 deletion(-)

-- 
2.55.0

