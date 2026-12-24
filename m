Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122913;
	b=iMQmlMGMApttm+UU9e2iHCZlaPplxO3wMV2XpprX84+bDblxkNZKWIGkiZ/0PUDIsnif
	 pdbv4sn8Mr+MxsmD7Yx+jxnQs5KnFzFGJxP5dNqMHN0fRoNLji5I63fNSWUFAgRkTH7Ee
	 FpXH0ZXV5TcSKWIXN4s15oshrbb1Ai8sP6DfmIFotyIjPv5oqgk0vUkXnpDCRY7T0kXVM
	 Sn0YZLRAcj6gXYtwBjFvj4DSbHtWqKkBzMdHsZ4+JUWHehdCZi89n/5Fh0x1afSX3qDe+
	 LAqz5Id20hCZU37hM95iyXALbDBBOdP0YMdKbqj8Vr6Sn8tLVTYq0Yh/R4bGodP8GGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i/KAfBvXrHCGm8lxubD2WGM3IczuzBeeUTACBvMW9ZE=;
	b=m1ZBhiZ6rwkJomxOilcK81gDGaEumnnEpMX2yXD3zHXRCnKRXBRJtGak3vrqoQ1MoA6T
	 wJH9E+GiUXpMRizntKfBJGNBHCcTH00R4/5Iq+RZKpTNwvRtHuYmayJYnWWKoTOvfpz64
	 EJY4IqRQCEJwpxIe6u23MHLwCx0K1BiVnW8S7LiyEulqbpuJmHBqY3q+0nju9rXIEhIbN
	 6Se3ye/jFvbZz/yieO7DIujo2ZcYWDT8tKDsoFvP2n4kuBtIAUVd/EoesoBH+QxM5Ys84
	 RDYvXmGM/tSl7TmN8cVvt09I63lChWtmyC4JDEgcLUYLAT19VwoEpegfXH+zjg3VYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=VMDxuTNq;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28655606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 14:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28655606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=VMDxuTNq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so22452695e9.2
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 06:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122910; x=1798727710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/KAfBvXrHCGm8lxubD2WGM3IczuzBeeUTACBvMW9ZE=;
        b=VMDxuTNqymuLPp7KjeG1g8/oRFgXDsqmvA+tPxdtfpluz+PByY6I5yUB9Z/MpYwVEg
         +Y4+8TsbPMZA+XZnhCu4gj8mf/durP9kFIRBGyEfp/LhaOHRZ2Dhdt/gpvbhVrynsNvu
         z8BZF4MHNIhu53HcjOOUbigFYZ2gAfET58y+v5BJ1Ja/JswJvv8R+9zM4xZuzRQpJwwf
         Q239+KOO6ZEc2p7dRzAJX5T6zJxJO01OwouuBKwiVU7n/idoRPhV6XgIPMHlowRNg8Gk
         dIz5J0smX9Lgwr9wDgQatf2RWAIUjDD9IpdsoCN5sDc2XOD0S3B9TTs0dujvbkLtzz7K
         x/qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122910; x=1798727710;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i/KAfBvXrHCGm8lxubD2WGM3IczuzBeeUTACBvMW9ZE=;
        b=Ht5kt3VMsn5e98jqEL/CyeR/L6pPMMcHu/eU3dNUnBOUNJmNTAQ9ZI7eB6mtGLL7+E
         hmP9vRuwfGZS+LT8J0OTiqWcTwsya0cKXtC4bC8CxxV4M11Jy81axPUPRc9x4/w4nEpz
         DMhx1tOCLhOar88dbx2xGhXezJihhRgYWzgIVfZvj5QvKoS6BaTmO7K/LX4fcL9x0V8/
         RIY9oUVOcJrqst9b9QbR5SabVIao981sjlc4Da+1M1FDd12CvxCYwvaX+3CPFBSHdllg
         GEhPsPBai5CPJH81DerVXWioWdviRZZvv94kvmxro0cxKbj1ol4+ZsixqQZXvgDz3Kny
         Ahrw==
X-Forwarded-Encrypted: i=1; AL+hErFNfXW9spkh3vMoNi64B2STHouZFYsC5JUyrmbNAZGpuyeIuBwFhSZwgFLga+ZcWnrMCNO8GdCPxjsL0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/b3UzT/OY3IL/u8DHP8KTT2fwICfSKoChGfuZYhoTacO6ASDR
	S/1OBoF8Yhdm7u1BV5kF9hw6Mo951GZjfauJfB/ok0H31UARSLEIuUrMSLjVzTUc2TI=
X-Gm-Gg: AZFdTZcHqWkUYZ0msICMINNvc3nOKpxiJqAvL68nPAX2oD+T25HGI1zBftLmJp7ux5e
	4hMbto3bmrCA9MmmTjDSlZy2KCGlzmh5EfO4Jt59YmRw0Sz/ykSNHHViBS82hSLLmQ5iwcnZ8d6
	p1wQdCBY0Fffs9ByRgCanIWelH0gqvFyd0vGxsGvtJUUxfSs7+YkOFbNR+TDAQ7JtxCoaSTzcIk
	gDOHss5AUMFGompd1aanhxdwTzqK2uJReNZdMUMfAqkkC7Qdcl1xn5T4VJUmCM6pRO3JvjS+Vh3
	aRf0ya1upezxxmM2TLMUSLD4Pb1SEtIe5Ry6rCkfLQC+OpDr82ug+Ps1FUr1ONB9/nHzWQ/zXOi
	Eukc/7JFJRGYOYwn4drnO4g2cT5zTETl2you0/ZHiuvUTQQJyYz9PygxBeS6izXXXL3KKpHalsv
	4sS38IzLn+5I++PMr7EtrRePYKCdUwClRiz0celnNRFoSHhsRfcsZK0TGYm2ZkL6u5+DRZb9YMe
	fii0y3U+UviHt2QVUvKX7/9QYAA+jTNnzGR0ZOHFhH+1oWgRDC8ojH55sHJ0Fwh2PTRBGIoepCL
	UtA/ppNdcEwJ5MP6N4YgwqKimqPjXaz0OwKnW97B3152bap+15+KaioUAn71mfLq9od+wWmp4n1
	GYS6akxrOX5bROfWURylMkZrp/OU=
X-Received: by 2002:a05:600c:e554:b0:4bd:ccde:eb3f with SMTP id 5b1f17b1804b1-4bdcf8b8a85mr139330435e9.30.1798122910427;
        Thu, 24 Dec 2026 06:35:10 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:09 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 0/6] ASoC: renesas: rz-ssi: Fixes
Date: Thu, 24 Dec 2026 16:34:41 +0200
Message-ID: <20261224143447.519469-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

This series adds fixes for the rz-ssi driver.

Patch 1: Fixes the channel swap issues. Several problems are addressed
         (but all to fix the channel swap) each described in the patch
         description.
Patch 2: Fixes the period elapsed reporting with a single period.
Patch 3: Fixes synchronization issue between the trigger function and
         the interrupt handler.
Patch 4: Properly sets the DMA address width.
Patch 5: Fixes the SSI state change timeout and scales it with the
         stream's sampling rate.
Patch 6: Drops the read-modify-write approach for clearing the status
         flags.

Please provide your feedback.

Thank you,
Claudiu

Claudiu Beznea (6):
  ASoC: renesas: rz-ssi: Fix channel swap
  ASoC: renesas: rz-ssi: Fix period elapsed reporting with a single
    period
  ASoC: renesas: rz-ssi: Set substream in startup/shutdown and sync IRQs
  ASoC: renesas: rz-ssi: Set DMA address width per stream in hw_params
  ASoC: renesas: rz-ssi: Scale SSI state change timeout with sample rate
  ASoC: renesas: rz-ssi: Do not use read-modify-write to clear status
    flags

 sound/soc/renesas/rz-ssi.c | 205 +++++++++++++++++++------------------
 1 file changed, 107 insertions(+), 98 deletions(-)

-- 
2.43.0

