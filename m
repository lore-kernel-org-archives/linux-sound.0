Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273546;
	b=OcXieYgvjq/ozvXoBxsPd4MOBLKMsFwitA1D/CB6BaM5+DUxqMNk/ptbWUrI0W9B4Euo
	 4Woy5XzsRK9mlVO6RBVBHRd3LVhl7vlyjjRd1RzTXQGv4L77ZBB5EVRoFB+QWCO+1DDjl
	 NnNOQNRyEVoMz1YeQjDUY1OqFqiPlV2qVBI7zU/bpMqdim7AX1YYCisfysknd82kIllpG
	 KhyAZ7wyUEgawx5GCaxCp5YfE9/ToYb20gEhL5ORDA0hJgYe6K2gEeJJzWN8sXtdr9AV3
	 mtm32fAp/9xr331tX4kZS0gaeDrJrP4jw5BKd0aH7/HlKW4xX4r4o2jy7zMdnK6/VDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
	b=ErNfsmTcHDtDEwUexRo4FJ9jttnXPWGfJddDuySwQrnBgH73M1fRazLlMEkbnOKmm3tA
	 tLFMUPcq+SegTbiZahWw4asfr2b/YHF2I3kIAj/DW9UoaDuL+WRF6a/FW6SHUTX3ztSpT
	 N9wJ26fZ5yF9/4Vy3m12H0dkkjBY6OGeY5FMy3joSlPl39hYre30y3PNu9kgsMRF4dvNu
	 g4MVK7sDKYv3OeJwHMzYN1inZVer+tGaKmgc1qR0n+UZkBQjup6XEFxuNKagAkutQJWWL
	 5CZ0gpVT1vE+pTNoRrxmpdDwdoCdiYSR0K4Dt66AzhInXmECvxBMMEZTwLsmUQlZuTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdo7RB75;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A73606A320
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 08:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A73606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdo7RB75
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f712c0186cso23667485ad.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 00:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273545; x=1798878345; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=vdo7RB755b+fHo7DPbRpTWsAoW6yVLkEHNYRv3mo0wA5+LI1tBCFJO5AmdIwH3Wqk8
         rv1ZzwPQXIdidoFAtbQX9IdyL6mXu6v9VlFxh0t+PoS+wL4x6X6t8NkI/M7iGV/z99J6
         4g0aRsSxzxcZ3fpSY449+8FBvZVjy0gbisExnJQLYczA6G15ACLIYCAcas5z9/D/P/TA
         17mBTq0naelbr6y6V/a+oDYgP9o9ftztxWjK0kJyDBkC+Y/K6pfC2e31iI1ojT6r+l4f
         D0+UaYbu/0QUe2Dpxgkp2Wg9ld3+6fLaHoy+rjmWaFI/Y/cTK+xwmQXY2vMbQZUp2BKM
         f3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273545; x=1798878345;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IyD7xApZhQ5EeAV43CqeckHdNZ2ZssyMEgmUroPI304=;
        b=IZ2jPD+1G9azQhpc/7JvZ6OheU6EJZETiGFSxleIMGpW2KUCc6/1H1jRHXS/TjmsLi
         BWFvYUUP/Mrqt6kQUxLPlbF4QPnZ/W/TXo2GbFGwo59rE33SExIRau2OWJ8K0oNW1+Ti
         hX1yshaw1begYvzPEUsK3Q3TBktQBwUXszT3iwky4MX60Fd6zFtmAy+BJmjcymUVrpiA
         VNpBN8ACDqt9IsEh9+6ioCg8o99gcXrqUdweHBgQIekzVr47PA1oTGVhbLPmBOT0rgBI
         8WJgpl7KY+vQle8XSPfVFx+KY0nm5jgOdLDsitLK300NS9ufE+qCWd9vxAuZ8/K31oQI
         0YUQ==
X-Forwarded-Encrypted: i=1; AL+hErFjV03p3+5GWFycoiiU1FG2YR1nDBY9kpyBQhWNramhLOMTMi8DOCfC6GFt9XAm+hM43LBP9xtEZJHF2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFW6xyNs27UWlDn6xNwg1aMUyQeVEEhK3+s0T6BHMiHaPXsgrd
	X7yBdhP1lBkqnNqRM/sNfnEXNVTPKZFTMlbjrWKuXlunWAP9qVooP3FV
X-Gm-Gg: AZFdTZelSi4UHrmI/bvMwq3BRlCgCxfwX1dcIlIEKqS8oBJXo5IoY969elpeWcdOvW1
	BpamFYDrXwlKQT/SozDnjIvMzhOcrhs6icBfZy6WfBCORKy9ppmLkvm/4f0BR5RX9HE4OcLpUBn
	RSmofMO7KVfgYLr+DAR7a1O5NGeab3I8ipHB3GHcmhxLqo7/3TXKqUpuxYH9E4RBKafUYIUkK61
	BQ10fyFz7Jzti9kyu4ECtylrPPLNLAUxh9uOqavysqf7EenmbPyp9bvriI8ML/KVfDBTgUtuuZZ
	dmnzE3NRI9VJYfS0XAuFyl03hOLyoEYNgggoczkXb9j+1G26yhdy3n4wVgips7wGtN7f83oRX3n
	Kinb4We6aLy8t0q/fg/OsDkJbSV+WXka8Kz3wrX2WoX5WORiaExB0AVtT5jsAVQZ9ptloPSE9Ue
	csnvRU/HHM4jAI+4+d5eNsI6AxOHZ9BzbLzCydny/8pAKEpwf3BIzG2zaK58lGZ0OHP42oZwV0A
	Ktqm0vwdgBbKC77ODzaYd1/dNuz6VOHZtvbyikPhKb8Bc+ieF7cvFDc/iQY7U7SbZ3CEzFd7svZ
	0y/ZJnBlTmsewRd5fdqT1juuOqeYWHO2CK/FxYMCpHcZNL7tH04pc+l9NjAkJdJUxIlUE5hLrAQ
	qFIAC17NM2FsB30Xd8i01Zn9xZ0DOH1C2KSYeL4e0LQH+dTprQLwfN/iitnE+6jzoGCO4I6k8uD
	HBzMPbb5Z1F8oBD50kz8u04cEI75VHRHLnsQZUrRkv
X-Received: by 2002:a17:902:ce81:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f77228eb5cmr126087005ad.10.1798273545324;
        Sat, 26 Dec 2026 00:25:45 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (cm-110-169-31-154.revip16.asianet.co.th. [110.169.31.154])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm69622685ad.5.2026.12.26.00.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:44 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] ASoC: mediatek: mtk-btcvsd: synchronize IRQ before
 clearing substream on close
In-Reply-To: <179805380349.962067.12850616260889876947.b4-review@b4>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-3-iasnezhkov@gmail.com>
 <179805380349.962067.12850616260889876947.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 15:25:38 +0700
Message-ID: <179827353827.71063.3096957111192100203@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

On Wed, Dec 23, 2026 at 07:23:23PM +0000, Mark Brown wrote:
> 	mtk_btcvsd_snd_set_state(bt, bt_stream, BT_SCO_STATE_IDLE);
> +	synchronize_irq(bt->irq_id);
> 	bt_stream->substream = NULL;
> 	return 0;
> }
>
> What stops control writes scheduling more work between the sync and the
> stream reset?

Nothing at the moment. btcvsd_loopback_set() calls
mtk_btcvsd_snd_set_state() without locking against open/close, and
clearing loopback puts both tx and rx into BT_SCO_STATE_RUNNING even if
a stream is closing or already closed.

I already sent v2 [1] dropping patch 1/2, though this close() change
stayed the same as v2 3/3 and still has that race. In v3 I'll serialize
open/close/prepare and btcvsd_loopback_set() with a mutex, keep closed
streams idle when loopback is cleared, and update state directly in
trigger() instead of calling mtk_btcvsd_snd_set_state().

[1] https://lore.kernel.org/r/20261217140017.38344-1-iasnezhkov@gmail.com

Thanks,
Ilia
