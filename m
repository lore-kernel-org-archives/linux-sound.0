Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035795;
	b=jwdG2nkCZVcS2e6oTzd8J1O7tTFW3JgLaJePFy9CNkzMhtH9CZYMuPKmw4SH08f3i9OI
	 xnCGe1LPgBn54RGze9zxwwU/NT4P6j0BKREn4Lps3/qsyR08PGR38FtT2EZrYiuQVOw3x
	 AwvwtrLSGRECY8XP4HbsHNF47uBp0RsHYwZY0zEpQ/WI6j3F/Nv4BGfruE2OxDN6OCd4D
	 2X7E+YKZrWBabgPcyU/fCtWKIgmSOtGApbGhI/zNnKAl77j0pTKs1+RzqxEAacA12K6q+
	 /czrUMFW/mlVY3hQe4d6d9nMC8gvxIueD4wnC+VOs+Rgwgqu2sPKd7UBwhINfHiwrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r7A1xPT2f1Bd+zRqZ1fE9xEWJ2m1yrnJLkKtHf2jL6M=;
	b=B5lrZeGTWju6gkrH+ljsNgIDMeGW2dHnlreMJ0DrnsxGliIuoWeP33uSXm1z22M54P+A
	 A216unlPf4soOfGvJf1l4jVXgHEzvQsBmc9/b0cJJa8Q8gCarWUF+ngoIqZaSx0m8zCx/
	 ljBp79rTNyRE3WpboOnN+j/A+V+igh3OTDFy07kIKSZc4r00H2VrgCoM7iKzTwxQGFqQn
	 Nh4cSD1+f6ksMrflZXngAYARhya2wAqpYMBADejbvTYvfWSBWYlNkQn+Xk5XVhRdXa6ft
	 sXaZhJLERhDEebgJ6cq18piL4UGP+xv/gqd5FCw0MmHHUepZ3QkiMN2hTT6rim1zdiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyCINDGr;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87228606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87228606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyCINDGr
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb684859cbso5973677a12.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 02:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035795; x=1796640595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r7A1xPT2f1Bd+zRqZ1fE9xEWJ2m1yrnJLkKtHf2jL6M=;
        b=lyCINDGrzhCkfw6mjhqNT0U86Q5Aut8rp0lHqWsJ1htlQzNxauu1coob7cLwzQsADp
         FLXkSFnHI8IN4+6Jyy8rYe4VdMstCBsiGax8zPSAiQob7Ticx8Ksf4rvAZ4LaNwb9Mwa
         6akVYIZBm3Cu5M197mnJ/3fuv3TRA0ctAMTy972AHcp6uO4LDz0jacO8+b5tLz+rrQ1M
         X6Xve9cKB7rixzOl87OQkX4UF77LHcPe3w8CLWfVogELHezdbyHpPF35v0psG5fRnVsM
         o5p1X0TPP9FUcYwjk9+70mvHuOgDWB378P/VszeTI0KDypkoWpDNKmiCjRBODiY7SXLe
         wu0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035795; x=1796640595;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r7A1xPT2f1Bd+zRqZ1fE9xEWJ2m1yrnJLkKtHf2jL6M=;
        b=DkEnfpqCwsnMz5M6dnp0M+HatQ/gvyf3q1IZqAqB7R8x2KKemvwBBxNzlKcgb/GQmd
         JYIPubtU68iCKeZjT+2dktoFl9/l9AACPzVXZ+2WUIW9fKUU3OnRZjQxzlvO2Zd2KzoC
         CkQKDoGc/d7gUx1MLLBh7QgIV38H5ojYFu4990rKkaGHGRfSjDFWl/TOQeqvg6rqddbr
         QwiBkrz23AN3+5ofy8xDNnI/negRRJ/PHMqZLxCgwwRGf5lBoesRLrxNb+HLarkoolV2
         8BKc2In3pqPS1h08wYzfBrFcz/OBzmQJnjwf3fSoNRZgC8IjBLKfBsZlO7wRl1Zbi93t
         Vm1g==
X-Forwarded-Encrypted: i=1; AL+hErEnNiKNZAhWI4YnyWWBlERym1AHtHxUsjPimzKN1XGn+cIcvlDw2yCQVBYXE7e0gjXI6oMM60oNFF/bDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9rlBYGwWtyHy66ReLB7x7LIhszGaY/LpS6CGwztZz1lc59fd3S
	B1ZJL8lkyAZRzcx4x4jl5Tfy3Yaq4fOc1M2VTbdu3JywTzhXryxAvCwEMzMqZw==
X-Gm-Gg: AZFdTZfahS+iY25HlYLZa/B4rlP0anHwNbgtQivoT2SwgaxXzGjfWIGJzIFzbp1Abxb
	8JbrbyWzEHMd6jEtJaNRyRO6fiZyNFF/Ez5OEDVD76XO2V96fSy6Ly43O5VCWMHAVOnDEBA0pNC
	5szRYKuh6q75qWp3tnyaB9udk5ucB3VbnG2vhsbAuf1RgdW69dSP5/TCVwBwA2WypncDsfQqInz
	VR3GZ0qf/aUPfsRaE8e3a/cdvVHAPtaB9qzATGgxDcqKDZm34dufPYERCI1Ip23tSWeQeirTa8O
	X/lYz61zT1c47CvXjSIZxKQ6bnjh4GD4YHXldKnXieJY0S384VqWfCIvZ7KGf8W3unqmbB35QrP
	lr74mCsMkSVRdFGfTSTxdiw8GZCYlXA7iizMsV1rHUdPxVJOiaiz278x3a1pvxAE1zOe7WPS6Bn
	9eDoMDegSYlztjcCYCxftvCFJxVaWZofuVyt/ZjivoKomyddkjglw57MpQBSVWXjQy2clYPi7mL
	rPmi48ajOYR/KHWB9jVOu2lnEdeTCbLjkdpVKxi7wNzzy8UAqJs5q9U/ZdslAbN9epVj2M0mAEe
	4uGKgLVXlVS8bgqhYFJLqloKClzlpkFgljGmGfEoKYPGfjy+7wW1bQ==
X-Received: by 2002:a17:90b:2b46:b0:3ac:7f4c:a68c with SMTP id 98e67ed59e1d1-3b41cb0d0e2mr35756228a91.49.1796035794714;
        Mon, 30 Nov 2026 02:49:54 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad46ef5sm52391623a91.8.2026.11.30.02.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:54 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] ALSA: bebob/oxfw: bound AV/C response walks to the response length
Date: Mon, 30 Nov 2026 18:49:46 +0800
Message-Id: <20261130104949.2216908-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The BeBoB and OXFW drivers walk three AV/C responses by counts that the
device puts into the response. None of the walks is checked against the
length of the response. A count that is too large reads past the
response buffer, or later past a stored copy of the format.

Each patch rejects such a response with -EIO. A complete response is
handled as before. The formats in the Griffin FireWave dump at [1] pass
the new check. I found no such dump of a BeBoB device.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harnesses and these patches.

Changes in v2:
- Patch 3 checks the length in snd_oxfw_stream_parse_format() instead of
  a new function, as Takashi Sakamoto suggested. The stored formats keep
  their length for the later calls.
- Patches 1 and 2 are unchanged.

v1: https://lore.kernel.org/all/20261125121238.1602172-1-maoyixie.tju@gmail.com/

[1] https://lore.kernel.org/all/543FD6AA.5080004@sakamocchi.jp/

Maoyi Xie (3):
  ALSA: bebob: bound the channel position walk to the response length
  ALSA: bebob: bound the stream format entries to the response length
  ALSA: oxfw: bound the stream format entries to the response length

 sound/firewire/bebob/bebob.h         |  2 +-
 sound/firewire/bebob/bebob_command.c |  5 +--
 sound/firewire/bebob/bebob_stream.c  | 15 +++++++--
 sound/firewire/oxfw/oxfw-pcm.c       | 44 +++++++++++++++++++------
 sound/firewire/oxfw/oxfw-proc.c      |  6 ++--
 sound/firewire/oxfw/oxfw-stream.c    | 48 +++++++++++++++++++++-------
 sound/firewire/oxfw/oxfw.h           |  3 ++
 7 files changed, 95 insertions(+), 28 deletions(-)

-- 
2.34.1

