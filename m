Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911595;
	b=EAjg7k5MefRiKp10xO71SueXG/ZDCjzn9HHa7jjzE7aE78PKmEDfpp4ksaD+7sP1r6zy
	 7dcUMtbr0mN12+qlwPzppRL0lWT+SfvlFhC/mnNy45Pf1HMjCVtp5Y8b1jdvcktDDdO06
	 HDNf75iDXxTBW0skMtPxWDlh3zpUm3Eaug4nVF2Iyfq2fX1spYxDpU+cWZtG4esPILkEc
	 xVa+VFXbjDIid6QpiIKZGl2IVBEgmEWtK7YlNSKoy4j8ZAso6UHcvzoQwk4Ckfqkcro8f
	 Ml6fCB4r/8D3g/+CCKiYrLbtgmFvRXQxfUPfefxeIpLihRsbrpY7Gl/41zuvAqIFMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
	b=yMAkx8P4/E+Kq86KysUQNJxczkqGPhU0w/kGRNjpKj6oLEf4497EtwvIIuJTi0sd6IqJ
	 5wVsCcBI+tnL8Aavxrfk/TpCOEgbV6j/tqWWvAJEbn83hIgHqCT2Cc81YXhQwLyyejAso
	 5Yk1Yk1xHzUmaL7S7qLjqCnSPh6csof/refpMSwkcZUmD+w5dQAuMRF76XnYj7BehaE9X
	 chuiphO46rsAkWbzJZFv6lEDTLzfMC5lULxe1a4n2hJQ9G/4ULzbSSoXieBw00uh32L+H
	 Z+5rCtenBzO1YrELOhFZEgk7i6vUMfxLpMrydgDY4CpCvCA1HnkmpTBy54KhjAeIzvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coq0Aw4V;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA1B606A323
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA1B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coq0Aw4V
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso8219011f8f.2
        for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911593; x=1796516393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
        b=coq0Aw4VC9P0f5+1gnG2V69p3nbmKOrJpUufyKhCskoo0yDIM8tKTVCCpNC3xbYRgg
         0Xl2lOytQPK87Og3lh5yN/4XGXG1b36MAS24MSux+CEMFsmuI5xwBx6Y+5XHZpGRjckO
         LGUnQj6p5Zh7LdURuF09q2wiDp/3zLq68DCtXepU2NifSJNi44wz34wBqebLzZw/wtSi
         jkzOQmuvY6Q/ThuNA0Ovtzt8kVBg4ZMbG54yyTf6FKp1q+BH+1fghL7ZWEwvO8qsC0aH
         e73e0EnRdwQDiNdqEoaaAv/CZx2cVp3tY1rbH3GCVmQD8bYCHwKKt8m3nZc5fze+1zy7
         edYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911593; x=1796516393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
        b=PVVI1mALYxfWKWrHHy7owLIDoPvAHgnQuIIMLm/laWKh+5wqeGm5p4RUpz/zMuI9yR
         8ZOWgxP4amdyuOy84IAvLp2DSeFnkr1BZbx1THiKXnMJaHaLTZ7DXMwRYwHPfZTuooF2
         PR8vFqpr9RxHIwOc68DwkTEvuhdhoX0sa2K7jCaOsMJ0CmM9whiUk+3U9XQ8PY+XTY2h
         5Vcwz8uu9cWrWw62cY7eq4skO63Ms91t08/Gl/otwD4JIr7SIaacN56J+GdgXg+YGlXA
         nZap4g2httmZeru7Vtqx0Y04DjcSfQL/ISzkO1YdXf5s08XjGUKVTcylqgyjapzrkdqR
         0M/A==
X-Forwarded-Encrypted: i=1; AL+hErHuHnHZ+DEJgkDw0jvuCv5aWdqTbVH5Whz4ZnNqe+3ozBthnn5BSJlFmrzfOEu5/3J7VMGd4WZM/Bjdww==@vger.kernel.org
X-Gm-Message-State: APuU4Z9x72SwXKPZC9okKNG9F+BYtPeO1kp9Pon0ppCjiDTBKeEIQiQk
	4CSLmuAAbNr3KLr/ATzAhE+b1j9zU2kgk1tj02CoueGPcT4yen0oP691XLe5CxOkIIEy/g==
X-Gm-Gg: AZFdTZegn6UOjAi+gm4NCHS9VabstnxInu7TAVkHG2qxoTtUWxR6IWOg4HBudydV1ac
	FRZ+oZhGZjqbCmFNFj3L1PotVhzcte61Sjht9xQhRH6sp3D6La8uGCJ9Nd6RlI3wp2P1NJLBYYV
	VFDyywqTX3GzPzatixMYugAg/euQpFEv4YGle9+vNUqRI3lBx5wJ09o69qsABo+C98w9Ia2RZ+Z
	HFi1SXF8UAvZJFSmRt3XC2T5YPscP9Fd3hTJPuSxsY/hGwHZD+nmCDcd7E15BQI0bLHTGYXCr5V
	uno1qrcbHKG7Wbt+lgQg3hTRRLvQOpi6yTpuOl7q9VSRM5345jQ7Xi4cGQ0XSyfhEQr3YiAERjT
	+t3KYsy/gxHl2IsgH8KIxc0hTeQ+s2F1BSsqsu8Gy80i2IMNH3kcy7MMxvI0u0beJqlfjgG3eKo
	vh8rrJI30IiZoM1Hxu1UAYaKD4iXdQxGar/Egt0AP0oqN5V++ojNVQf0u8BYjvitgMWNhZeWZOE
	Mo+GkOzy+hFtXU3Z+0uKCgZA7/3e1ON/W/g+jNrXaE82CnVcShHzzdXFmgnwRL9mE+U+0vB5brq
	HgnUhabWzO1RFbK+/7AQHsiSIe6EGXoCAwljT+czXJRaTN3EW90EMOfxsGCF3cRBVhMHcAS80Pv
	TlDnWq4CpqZ6NYIRmlHZx
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr628124175e9.7.1795911592947;
        Sat, 28 Nov 2026 16:19:52 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:52 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 03:19:49 +0300
Message-ID: <20261129001951.991080-1-vlwwwwww@gmail.com>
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
Content-Transfer-Encoding: 8bit

On older QDSP6 SoCs with small SMD FIFOs (such as MSM8916), queuing a
burst of playback periods in q6asm_dai_ack() via rpmsg_trysend() can
temporarily fill the FIFO and return -EAGAIN, aborting playback right
at start.

This 2-patch series fixes both sides of -EAGAIN handling:

- Patch 1 keeps ac->lock held across apr_send_pkt() in
  q6asm_write_async() and q6asm_read() and only advances port->dsp_buf
  when the packet is queued, so a failed send does not leave dsp_buf
  out of sync on retry.
- Patch 2 introduces a locked q6asm_dai_queue_playback() helper in
  q6asm-dai that stops cleanly on -EAGAIN (also handling
  runtime->boundary wrap-around and initializing prtd->lock on PCM open)
  and retries when the DSP completes a buffer (DATA_WRITE_DONE).

Tested on MSM8916 (Samsung Galaxy A3, SM-A300F).

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 58 +++++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/q6asm.c     | 30 ++++++++---------
 2 files changed, 61 insertions(+), 27 deletions(-)


base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
-- 
2.43.0

