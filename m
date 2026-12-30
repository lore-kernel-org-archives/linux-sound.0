Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635010;
	b=jMBt2ahDx0VTXdAAqJHBRNvRZEopGG7vBo2l1kspyPsy3dxBJnqtjIyrHOdgfk0WI8d9
	 5jTxDRbxC+ZxE1RIOeBz8pMGbi2D/VM+5NJM5puK4ejC1l1M26zRnMnWBRG8soG+2qXEl
	 duuke9SERIRVte5kxCXYSGa9XYGeE2kHG/JjysiOxY/mnBefOzSD+2FnxvSVMCueHOADK
	 2JWt0N5qpvk1JsBtmYEGiRMLD8zQI8jDkCYkHJJtzxiGedfsK1004asiXPZYlfAWE2dNN
	 wzYjM609V64Y/PXQmFSdQ/BGpOCDZtnjzaBevPN8T+3FZwndfKOJtFgTrBgxl+jtlxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
	b=IvZLUQAQCHd/OYJkQ/rBER7O0eXtqiFeH3R+Z7x2DHacQCrerVA+JUqR4N2mP2ocEekk
	 d7pJ/2aObsYKH5oZpVl3LYiW9oNn6u+Y+Cele0ATJ4G5PqJPzq4JHK8tcmmGGh5RKpgpS
	 271D4craiLy8nT7AwoLcTbBXfUU0Okw/oYxymksueoBjda5FfsXfZ41Hx5gIarpZCtgTw
	 N8SJT14NHjlowxzFQJzqyQ4lDHiYI3pruJq2XsELVa1q7v3ltxfZV4Gz5YzdAjR7NRE9Q
	 jYZBhKcLAkiSLTH/sP0NO1psb15AGwretZ/PMiQEC/PVmMGdOtqIQYFD0/ZKfNVwyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4KG6YN;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D83606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 12:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4KG6YN
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso2741781f8f.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 04:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635008; x=1799239808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
        b=Hn4KG6YN9YlROEX2g0Ry/EI5NAhg8Mj8BbtXUwIqzKzmzVG2JWjIgDhJLgqZ4M+I/8
         lSjqn7PqMzZKGX3HiN732FZPUw0urmEnt/svmyZKMl2zbKi/XduJ0aiIjB4bkyi4P0fu
         Wm41ffgWG0JTAyK0TukiXsOB+BIewy7mn3riZG+RDcdxrZ82DYlIyqpWwMLhPzDqLH+4
         qX/QqDpp8VP2ZrEoiuUWblHiDY/iTp/A22wY88NnhX7jZgDDIzarZRqtZAjmxKGoF95J
         FJVvcNPs7fMn6yYYYLrJKevvPMGiOCgtWlc5wOjcrETdg5vN9L97kajXMyJbRJmchhwJ
         VzNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635008; x=1799239808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
        b=ROktlPOCWqXkQR6MJrOo6C3r7eQlfh/deeUctM1WUnU6AMRCPwNzK5TzKROrZhfAq3
         v3PzB53kTRe9QcfH2gghMqblF3yefiE+5VoqtdVcWrpk4bYKXM2e0CsuZ+vMpge4kCYc
         1Ohgb+vmMuw7lJGXXWt3Pp24zst/j3Myzh51t+FeGEMVLcF1z+Hp9x3Bh73xHIdUshsR
         63+tLTGajpma+VgSQjBhyJeNjijHug2z3t0Kz7RsElQ3SwqAft/Wf09+dlIkd4k8yLLx
         yT4ezhJcQBh9kJJYgJMq3H74y+36GcKkJ7t7FU0o15iPTFgVBUOEB6g3hPjpMksssqD1
         iG5g==
X-Forwarded-Encrypted: i=1; AL+hErGStg8h+bXqpP1+i9DzwtJbuPpD84FWCNLl3gEyjiluUjYorDS7l0zlS3p5oOTOTUJzvslTLCL79oLxnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHX5anWSpeI3kwY7+sn2vnkP6eUGCSgh/aMegRNj9O3HBxxtOsS
	3m4bbUEnOtK54XdUiYrWXeRryVEqem2H2oOlzazWapSyk+vK2Cvm2xHT
X-Gm-Gg: AZFdTZf+jpTQ7tRrWJzA+8RxuekdiG0hxXvNfM58ocFVN+gFqXpduo1DPbkZqsaNONb
	9Yz/pUkkLZs8DB9c8kXo2ladeqUueK8zsF4SQ6uO90brY13wbUfDasc9uLrgAxBOsBDiWoOkOz1
	mCTS4Pz5AkxDmdlf6h3rBRSWosOzLLk9zR/nedQqXXp683d/VhB3JVJym5pxCxGKlxDzWI5y1d7
	AsLMteMSdXdfCOirEn+13GKWN1IbjYHj18g0nYpWuqbrWAktiSDqbfqn6G8djdyrxSyPMJZmy6h
	5z88xa2aPtLD8Tf+nEYFUfZbGMqUkyadOAX/0HAXnNHU0kSddtyBjaAWCrZZzMkLCriziIwJBBf
	mjx0qyrnuFPU+KN4pr4n+aFWVW1HmNdhUWuod7rRbfaQi/XmmJ+nAFC43MyeeoRwAJBS6uw2Kob
	VMa6DiY37epU9aRkpAaHolEK/VGczp3qgVKSPq7OpGJn13WQezOocRwon4dRW/Xcm4rq7yII7OT
	TxrKG2jhaefbAC2+La/4anyKntN2axx5urmEs1rsJjpox5ayTEkCo+z+Q+Apgv15XwwXw2+m0Al
	7efJKxfWSTjEkD/39s9fXhI6NvvxUMFQxHi8dy4TZgj1qfVOa38zlYare4OL7zMSUwHI54KGwfU
	F1N4tXIru7zyjzlusRqERccnrYxXbLNIvyW5mBPpq
X-Received: by 2002:a5d:64c7:0:b0:4f1:625a:b64b with SMTP id ffacd0b85a97d-4f1625aba72mr25502480f8f.33.1798635008238;
        Wed, 30 Dec 2026 04:50:08 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm46290061f8f.39.2026.12.30.04.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:07 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: sfsarfe@gmail.com
Cc: srini@kernel.org,
	broonie@kernel.org,
	linux-sound@vger.kernel.org,
	srinivas.kandagatla@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
Date: Wed, 30 Dec 2026 14:49:58 +0200
Message-ID: <20261230124958.676-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <CANcvtg2jrFnQBCGcOohTH6XqowHmnjHwSy==qfLL=rriiDGt8A@mail.gmail.com>
References: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com> <20261229212501.383-1-tvlad744@gmail.com> <CANcvtg2jrFnQBCGcOohTH6XqowHmnjHwSy==qfLL=rriiDGt8A@mail.gmail.com>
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

Hi,

Thanks for the logs and for publishing the tree.

I think the silence comes from the wcd9320 driver in your tree, which
does not recover from an underrun. My commit makes that visible, because
the underrun is now detected. I have only read the code and the logs, so
this needs a test on your side.

xrun_counter is 1 and trigger_time is 63.70s, while the last playback
hw_params in dmesg is at 62.8s. So there was one xrun shortly after the
start, and the stream was restarted with prepare and start only. After
that Q6ASM looks fine: the trace has a period interrupt every 10 ms and
no further xrun.

On that path I see two problems in wcd9320.c:

1. wcd9320_prepare() writes 0x03 to WCD9320_CDC_CLK_RX_B1_CTL. This
   clears bit 6, the clock of "RX7 MIX2" used by the speaker. DAPM still
   has that widget powered up, so it does not set the bit again. The
   earpiece uses RX1, which is bit 0 and stays set.

2. wcd9320_trigger() disables the SLIMbus ports on STOP
   (disable_ports_on_stop), but only hw_params enables them again.
   Mainline's wcd9335 leaves them enabled.

With the old pointer calculation the underrun was probably missed, so
the stream was never stopped. aplay probably did not have an underrun.

Could you test this on the same 7.3.11 tree, with q6asm unmodified?

- Remove the WCD9320_CDC_CLK_RX_B1_CTL write from wcd9320_prepare().
  DAPM already controls these bits.
- Before starting playback, run:

  echo 0 > /sys/module/snd_soc_wcd9320/parameters/disable_ports_on_stop

If the speaker then keeps playing through PipeWire with xrun_counter
at 1 or more, please repeat it with disable_ports_on_stop back at 1, to
see if the second problem matters too. If it does, the ports could be
disabled in hw_free instead of on STOP.

If it still goes silent, please send a snd_pcm trace and dmesg that
cover the start of playback until the sound stops. The attached trace
starts at 108s, after the xrun.

xrun_counter while the earpiece plays would be useful too.

Thanks,
Vladyslav
