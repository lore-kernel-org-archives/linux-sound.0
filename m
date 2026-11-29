Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915087;
	b=zdzhB/1oxO1HZDNmqJNvELGEticAsXDeASkZ7LD0AUCPZY9fnNVHJzuNjRxQ9YVl/nFv
	 oIFIZPSP/XDnqC3zVLoHH5v3oNIR92CwiwY+HK0WsF0bWI1ZiIE9h9Czx10LYzHAWi0hH
	 imzVhlNd/ByiwhG/PN68WMcLfwEvYfjLk16pkUYHjdaaItjZjNfJf3hxCK224/O01+6Xl
	 HlV00MCxyvd2IYtjOLq0pZu6bK/bW6rWOr9xXqnDBKyHWFHvS/MsF4u9HJ3Yi/fZw2lEx
	 xDSdWo2eWpJlLiW15FSLX1y/tdd4ybe7hn0FBly238J4CnJsQTO25fOU4ZqFxZ5c0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
	b=YAq8LXp/YP5/maBXLEBWRBM8rQ2tUFO78UB1Pn940iCiDszAECNftTeJ/a/x7SXDrkYx
	 +Mmml/6jICNATJ3+KfJsHnQNP4LTEa6ee53u7pVd57RQLbiCYENpbPCYpmW+VHZp1yrKR
	 uzW1tmSWTkLufyq9jaeiZUVHNQd+/I5A0oIAgEFu5BctOk1Xjh44IImHg3QR3CR6KaMDJ
	 QzzL3DjdHiFWEreM7LJLu5sR/ckvU8POH0agVGOrQQYb8s/Ecj7OrvZ5I7uBLbDb0Pxtr
	 WPpyrsHWqHOnTFS0HrBwZSFKzKodr2JO1hxv2AKyWA8tU9ruXBPy8FvUk5+s7AumyFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaeNyDLG;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45338606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 01:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45338606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaeNyDLG
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so5285751f8f.3
        for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 17:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915086; x=1796519886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
        b=uaeNyDLG/54jFqyh80V5Car3SXYPbwTYVpWHQUmbQZzMmhPIFRhchD1Z5CtPrki5A+
         XGRpSIBXxSrlMkLT1gx02i9jx1onTzvmOQIhJTfHTrgr/6HLGBPQvDlLINXl3mTtoBHu
         wCC8u6yZhXJrDiWYqvzXlYrwyd5AVWNIO74OcUlBdhYBWueE8LWR8FnfZ9gZxqC21Fgh
         1Q+db9WWdAGDgdqqBlUohrwm9+UNBH4WRoW6iRk7KNzFOjCnxltGDzHDaxpg7hf0uRHY
         n3jbuGjuWrW/T09t+r0eM+wBFT9K7GBo/uHHRlFWo6xvRWbXzLbkXeJgFaUATxpP4k2F
         I/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915086; x=1796519886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
        b=qG6gc3q9p+XzUyTQkx/61Talh9CEPsjCqGPJKbwS59G6v/x6Yi/M1fQBo3OI45TXRs
         eLOo7FAqlKDpOQ4vFdZnw/utrDkUUcEbXc9XE1FSpCwl5oQDtNjFFV/bOflvmVPBUUOW
         3AXujpzTNYfV/lGjEkmBFL7YvF848IMN5dksFasd/M+jDKPrEHt0jdkMFMLgDtgNQI7D
         lnVKOIuLZdflw/nkPAFWFMtg10+pB4qAQsO3KWLyRwmuXDhhskzr//BHrlp/7aq2hJg3
         xouYLdwH3k1WubXcuyZNYW+23ZEk0saYM29kAx52O7HRhGsVfJrE4mvtd1kpxcVQrruP
         WFNQ==
X-Forwarded-Encrypted: i=1; AL+hErEx+zhwkBwhkeF/KSUdMqMsdoYKvM729HlzAwoqa29Jzq9LPCzls2gE2zZb3gTGPipyLxQMss9SzTr1fw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/vifBZKtiZlhCaCV84hgHYaFBYay/QH+dfC1oucIDLixQ2gD4a
	/gJIXldZC+ueJ3861Uh3RhfhLJF+LnutiM/646ySfj+Vw2Wo4yu7zLlX
X-Gm-Gg: AZFdTZdds0CLekRc0QSl3xJWxDQ9ngRH4Yi99/YfVEVjamDmhEGXJNLi6vItiMk8mYV
	yrpRipMAUBhvcy7qyv8w1RHeF3gB+50RDywaCMRmTeArrlP5DuUCp97TnCuRD7uUQJuZX7DBASs
	pjBqT8//TUbRJFlJEOzs153VzMLMvFNlQfwXIOb3X4WvDgmkKHOF7FxwLq/B39ZCISyAv3YnyMW
	es5HWr90TuNmF5fsCkhecYDu4QtMFYoeJ9TeFDabavrLz1tEfHukPghiZqmk8F/tMzyNgCFz+vr
	WLGFmCXCmw+o31RSjg/mLAOejtjMEzuUwd+LKYCY3VbO/3W270uTlKdRvhW5/x+8h367Futkgh6
	wivcyTHaPbEJ7Cg4NMJbCyVAySPqFDEQN7lDSSISIA61MMWOGVJ3CQH4HaqM3SKtwZSlA7HNAib
	6vYosx0GeZ0i50mG88Ng6HbtAt2G2gr4IfXjWOgPrUjU6OMREqTd7uiRmBZoU+OydU8oGTBvCuO
	d9/pwi//uF8CfRLVGyjYSPutrrYPIA6TTsytKw5VqnaXQOTrAeQ0ZXptEuZY4KHZ/OAvvf7OGZN
	auJRCJOpnzqTLBbPRPLFTrToN9zxQ1AK3JmfWyru+GL7fIvkKsLj6khUdgczIqGVCggFGsfh/LR
	g5d/NFY5mafR2y4hzIY05
X-Received: by 2002:a5d:5e02:0:b0:493:1004:96f7 with SMTP id ffacd0b85a97d-4abb4c7aa66mr46720589f8f.54.1795915085612;
        Sat, 28 Nov 2026 17:18:05 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm56066062f8f.42.2026.11.28.17.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:04 -0800 (PST)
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
Subject: [PATCH v2 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 04:18:00 +0300
Message-ID: <20261129011802.1025539-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001951.991080-1-vlwwwwww@gmail.com>
References: <20261129001951.991080-1-vlwwwwww@gmail.com>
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
protects port->buf teardown under ac->lock.  Patch 2 stops queuing on
-EAGAIN and retries on ASM_CLIENT_EVENT_DATA_WRITE_DONE under the PCM
stream lock while the stream is running.

Changes in v2 (addressing Sashiko AI review):
- Patch 1: clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() and check !port->buf || !port->num_periods
  in q6asm_write_async() and q6asm_read().
- Patch 2: bound avail <= runtime->buffer_size so a rewind/reset of
  appl_ptr behind queue_ptr cannot wrap avail to ~runtime->boundary;
  serialize event_handler() with ack/stop/XRUN/prepare/close via
  pcm_stream_lock_irqsave and check snd_pcm_running(substream) instead of
  using prtd->lock.

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 61 +++++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/q6asm.c     | 44 ++++++++++++++---------
 2 files changed, 75 insertions(+), 30 deletions(-)

-- 
2.43.0

