Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551104;
	b=V4Ifgnz4pPysM6B4agoeH3Hm3DdpV+SiVecZq2shiZxWbpaeIyKaxEZ1ZX0J7FbEDp09
	 492OXUyM2nK5jS08NARTbzfxb4VGiLzQqm5D4U/Y1S3Nb7O2FepOpNEXyFojDKI6vcE1+
	 ozm4YzlPBNjNdG9/yiUNB85aspiJikvs8337Qbodwm8MsDQYtP9wJpbsFSNCFdgi/q9Kk
	 oXG7bvTSiLExlYpPIDi5hZreccQY6if88X7weC6Ut27MET8l0m2S3A2Lzy2aUsHt5IF2G
	 PtXRYSPcRZNU3EEHPnW5iIes8J+unGv6wwUU3A7jvEEQZYrMFNHch+mJh/E/FUnS7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
	b=5rB4pVFSpfp58d+XW+o0QkmizL+xgf/HwFDOsFbspM2zsmelmOkbx8cdVsCqyqGDOFeo
	 pvdnBKjbEZfLJaWCepJrFrELnuAAZEkJK2XRv4huL8bkF+J9S5SkTG+QvKSVrYSAdrqQd
	 C19lyCwN6s512H/IEG/gc2veE6fS4RthFc2n5DT2rkuDFcQg6699PAs2WZS+CLc7+zzv8
	 NC6h60WotRvGlaNsHBe6gLFmHlQpDDbRt9xOHkx7uMarrA7czeg4zkewxLc02goakXVYN
	 IcS/nIhGLvp+XBimaKkLmJY3z9/dcg1HYQh9VHdFJ9dkYS/JPcENYKXHZGgQFsXNw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hE6bAssU;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BE6606A683
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 13:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BE6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hE6bAssU
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so3961088f8f.0
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 05:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798551102; x=1799155902; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
        b=hE6bAssUrt2jfqCY/xafq+g+bi/pcWLlZ7e0+liesJSYYKdfTAuBSuNJlZLI+vSBdy
         W0QfrATKDxdssYywRLB/9JWkD42qKRRj6MGCRsBqO1K3xuS8FW1f1Saoj+3PoIyNJ3oK
         oMfFEw/F5VAlEWVwalDi4/5BrrT+pEdVPg0DqhPrmVMLY5gARe2CQa48qyRsINP5gZVQ
         /60GC5R/BZaNZWfi9h7EL2E+e4W7ZU7UUZkwLvRJ2pUncisi/0OsAQpCgI6y6IHpQxUS
         0ikYThZ+zyouf/sb03B4EoAXnBeJmYudKfx68k+JWq+mT+YDCRztq3UYCSzQFTzju2mP
         GYww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551102; x=1799155902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
        b=A/2PBtswK+0Lib/lCMYcJL92ebI9MPQwmnu+Xq2gD6dVX1ddPGSHPfTxbiuZS40zv2
         dABGfjyGd1B+32ZBjle3UGZu/8Y5gYm1docZaP4c6xen/tfW7sTMhTLcYSfk35UpO391
         /5xxtkNUiq3YcuAeskwGxKA22EnFEQoZduLbv6dOfXDGEfWjZalENZEA5XL3gT+DDdoG
         0WVd3ucZNUnxjHBcR5BBH8BHP6+YGzjl+gyWHj6U5Od7KAaeNazLdYdkhN8lMlFDDJNZ
         p8Q8XdaLMYYb5pyBCEMwpvNuMzopD1UnA0HPGPc8wO/U0qirZf9m9/+dwtOYUXG5mRf7
         xBLA==
X-Gm-Message-State: AB4q+uEolZeI2WP6R61bLJIp8DeNAMmXyHHsslZH8hcq8xnnAVVC2K2t
	LzaypBKBKV8PBPDcNSsdPzz8aWaKUR+cjh96byFBmGv57DhoaBvti0gYes5w3haiWo4=
X-Gm-Gg: AZFdTZfLHEI99woJ+CTox4+hYVHboFn+/Figqhf6kR/7wSvalNbnsRA2O8k0zoN/PEN
	zlk/vVfi8cE9kdPYKTlCYwAKI11diVFv4SJGmEMJibyJ/ht4rsIUtFsaRhxwMoBS9n2S/7bHBra
	oa5TJlZVgbbUZP1nZK1oF7Yym7DG4vjTM/J38DDp6xp2AeiBgaBAypYrwahF6Ccv1gnYjAPl+Fn
	3XRi7JJQ1opZNGnC3S5UMpQ2RoqA/RA//YwZKCc+1iB4CEwRpS1yppuzjaWxNnK0NrMagPZH7z0
	3h7NBuD3B7cgYQbSQpaQZFg5YrrKZSMVaGBoFXXWxs9rhNO8TDidrO0gA6P9HWP3GGwbbUY4nN3
	ZBrb/UMaArU4UsbjvcvKuD/8u19SAhbBlUgoFYcymy4r2W4oz/JmJ+sRQMGvIOL/04ogtINHJGa
	Px7rUzDDkN7KY0hxCHFZHw0BtgGISX5q94BHB18A6r131NTbNblUMlweZA7tSYa0+K81AGO440d
	toZ8u/cZaJkmLsTNNrviOi0kdqnNa4RbiHj8glZ4CYz0iDeKjGOfi5Sh2RQYHtwia7qWSXiWjoR
	Q0wQfZHa+2RCmR1DmLaVNpDAiFot0tSnzvDuwUyxpcf1XBh2B33NJo9fTLN/V7pw5uOaD72qhIs
	9SedHNqhCOHMaZFomQcCrSd7QrGKA0rGNillX2syw3JgiH8UOEUg1+cFjuQ==
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr348692855e9.29.1798551102042;
        Tue, 29 Dec 2026 05:31:42 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm840441995e9.13.2026.12.29.05.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:31:41 -0800 (PST)
Date: Tue, 29 Dec 2026 14:31:40 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
Message-ID: <azOxKofVyLIcSo4v@macbook.tail959722.ts.net>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
 <sashiko-outbox-291459@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291459@kernel.org>

On Tue, Dec 29, 2026 at 11:52:41 +0100, sashiko-bot@kernel.org wrote:

...
> [Severity: Medium]
> Should amlogic,s7-toddr require the amlogic,axg-toddr fallback compatible?

Sashiko is right in a way here because the AXG settings can't drive the
S7 TODDR. I added it as a fallback because the AXG sound card uses it to
find the capture FIFOs (as it already does for G12A and SM1 though).

Unless someone objects in v2 I will make amlogic,s7-toddr standalone and
match it directly in axg-card.c.

Ciao,

--
Carlo Caione
