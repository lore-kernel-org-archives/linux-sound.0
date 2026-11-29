Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944033;
	b=1DhUsGpLPBKDeNr5RNrEsOQeMgHFXzeRAtELwkjv2qISxbPXiUpGbjO1TrZ9Kyzwvnbu
	 2icCWU/H38oZmGtGUt/j6XC6hfLntyQquNFx3w5B5F+B0nRK1VcnXhqVxEaBi47fP2DFP
	 xf1byELQ7j7X1/gvlvFh+vk6Aj1lGTmHVrMVn+ekXC1Ok6SaQA7P01saqWNY6cLQ2ZvTS
	 yEgryWtdbPTe9P7ICySxMUHZeDshgs+7gjgaxlMyowep9QmZlsItnJt8mfRhNRvv1yVQK
	 nKgjEa8LBB5hhe9rRY3Ka7aKPD/HNbttLfhWs5BXyxRqOG4AvdW4Rvw/PkgRDy+LTGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
	b=38rCZ0BbJjpNHpRDvKI34rURPFtFf56D6y+fuTYlOpvzmmilFtONPImFOzwgYIXR7pI/
	 xgCygCnLPAfMR26/bH2t+3NGD76YRaCucI9hFMCJP3FyKMq6w3/E6UPX4de1lH+BT/B5O
	 2donQuDxATna6yIR/zLlqifMc0RRLLt9vPKcUBd/bt6WsICviHsvhLlQdGQW6XvVeXeoX
	 dKqxRA6Oyl8Vy4sCY7a0+T+h4ZQD02HK4J+3cM05uHNuOKsvLZSvQbknl/kiAZyOFY1rm
	 kkQrjcr/pWfHTkSvsiIpcm9QWQNe16/wUNMN2UmtTkgaZr4NhyXpDHDX8ZUFKl2QqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DVxdAgM;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A25606A323
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 09:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A25606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DVxdAgM
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso8452549f8f.0
        for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 01:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944032; x=1796548832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
        b=0DVxdAgM+x1Rns4sKaK2nZSN8C7PtoasZJeiKQLSOSU9yQCH0dVGPAs4nAounGtDjE
         t87BK6w1YlDq7BCwt+KtKz/6E6JwNC5IWC1ERMsQZayuWdPMm5PUjdviwpRtBHRqGWih
         oAxxnFOH3V88wVp9J4JiECRpOLnt3dGgi4LomGn4W1TFrPqz/PCyOCXBx4rsWbmdbHL5
         DoFFl4EOkEk9W5PXmeyVajFVFU/4egL2Y43tXRKOpS7WVJOULAYcJNIQyNs5SApRitNG
         B/s5+5L5q4O+P0KPALFEXi7VOZGOqv/eIZEzrGXhehMHGylczcR/AOQL/+ex7+q391Rh
         +29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944032; x=1796548832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
        b=e7+OgqumSnM5sSIlTYhJQSXMx4erQl2QdragSYzQ7LbjB08TldiIjMk0kUjQUNj6G3
         g5Ta2w7YY2g6Yl9jxLscOY1NchEO0W/Nm9FOfMKHlwaZSIw1UV+hmQJVccjfA7ohFJ76
         /zemjviJYf8x2Mdq6rXIA8neXN2N4YnVjo8zP+a9NMsPL/M/DfQ6NwERshd7U5zw6ciL
         VKJdg1pyuPzzIw+02Dx6LJO9GWHGGOzt4adhzT1fN1gs4T1kL4jNnBiqDzUW0Dva0cVa
         9fDn1IUY0UYU8kYVw/t1If4tBde1hZVtPTn+ZEu8AWSrMokTo0EabTX+SEcGrjE11Vd/
         8TZw==
X-Forwarded-Encrypted: i=1; AL+hErG4U096Ea6RDS7R2/iRYzIkT+8QEkVV55Vh8Cute06aqDeRwwutl30gnrckxebyHbMvnrzYsXPPMb9pYg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9EB8ntlwotNYKBOzhNsmODwhSC4HxUtTxRIBnT5i9wP3LOuo8B
	92UNaYVsRPTIcgpFT7MgSuWTjTojqXWu38qonQfsWv40TNxeWUXx1TBm
X-Gm-Gg: AZFdTZfIKC3bAXFhLmDIDoh4VnXVsWkV/SHrU+vT8c9ELFKStt+WyDyuivsIlOnIPJN
	jIL9JJ3Zp9Ml9a9mBfXUQUs3E1ElKKXm2v1hZaOsANlhXPQNqaxZe/sCZPwtEg66L/2R1I5PCcn
	G21u3gJ3UXMY7CJ1VGtwM90x6cJQNjbea5QvrTFulsNI4Ay1KWA7k1/qmKbmVgoxYsUvsnSPFT8
	9gl8tkON0pYF+eCeDm/9YydfG120m12riwkwfrd0XczpJBtB/OXiZSgsseTiC8iM/73opz0iWCC
	flx9xGyKChkDLDXUordv4mx4K9+ZvTyyFeFlwH7P3K4KgnoZRv5JsvimfdWhIWsUhvOdBSpDJAB
	JilZIevDVZOhY5CrX2ThaV1Znw8KjgIzILIEQuwxltAW90reKYoJGoDnxIJPp0AJSL6cPqq1I6W
	GO8A4/Z7NfnF6V4+vEggYZKjVaIcuwCc6yNJlZkxFQZJ0jjELNalr+zweHxmkSOcDjNv+FvbOtD
	FRgdD6TxHXZm96vNmxoG6TZRSXj3cOAz+ANMX2g6Ri66RVSxzTes+6ZuSXFnTnA/jDX9mw141ol
	lMVboGOrD/8Qw46pqevemDrmThpNKbHLN+PyuIE130vSUVpBu4wseQHlm1VtK7OGQxtKOsovnjM
	P9cjlYF9WEac9j31/9SyfWg==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr47328847f8f.38.1795944031531;
        Sun, 29 Nov 2026 01:20:31 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm60800423f8f.39.2026.11.29.01.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:20:30 -0800 (PST)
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
Subject: [PATCH v3 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 12:20:26 +0300
Message-ID: <20261129092028.239529-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129011802.1025539-1-vlwwwwww@gmail.com>
References: <20261129011802.1025539-1-vlwwwwww@gmail.com>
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

On SoCs with a small SMD FIFO (such as MSM8916), a playback burst in
q6asm_dai_ack() can fill the FIFO so rpmsg_trysend() returns -EAGAIN.
Today q6asm_write_async() still advances port->dsp_buf on that failed
send, and q6asm_dai_ack() fails the write with -EAGAIN.

Patch 1 keeps port->dsp_buf unchanged when apr_send_pkt() fails and
protects port->buf teardown under ac->lock.  Patch 2 defers queuing
until trigger start, stops cleanly on -EAGAIN, and retries on
CMD_RUN_DONE and DATA_WRITE_DONE under the PCM stream lock while the
stream is running.

Changes in v3 (addressing Sashiko AI review):
- Patch 1: fix Fixes: trailer subjects and add Fixes: fdbb53d318aa.
- Patch 2:
  - Defer playback queuing in q6asm_dai_ack() until
    snd_pcm_running(substream) and queue after q6asm_run_nowait() in
    q6asm_dai_trigger() (with CMD_RUN_DONE retry) so a full SMD FIFO
    before start cannot fail SNDRV_PCM_TRIGGER_START with -EAGAIN.
  - Combine snd_pcm_period_elapsed_under_stream_lock() and
    q6asm_dai_queue_playback() under a single pcm_stream_lock_irqsave.
  - Fix the Fixes: trailer subject.

Changes in v2:
- Patch 1: clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() and check !port->buf || !port->num_periods
  in q6asm_write_async() and q6asm_read().
- Patch 2: bound avail <= runtime->buffer_size; serialize event_handler()
  with ack/stop/XRUN/prepare/close via pcm_stream_lock_irqsave and
  snd_pcm_running(substream).

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 75 ++++++++++++++++++++++++++------
 sound/soc/qcom/qdsp6/q6asm.c     | 44 +++++++++++--------
 2 files changed, 88 insertions(+), 31 deletions(-)


base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
-- 
2.43.0

