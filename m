Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887202;
	b=JMKb8PidsuV6+dbArnr8MsdTATjNen3s9+mBsNndClZGy2NFAUzHrD0GJx5/jRVtLjdZ
	 ZLiZHr5cGYBmZCmpS343Q7HfOR8xbWUiAOKjFefccWwL2x46pjn3XySFVV5L6g8goy87/
	 6HMy0jeqVFhahMYMGa4ivqZPh3UIU95vfICj7hQKvUH9HENdcUkKzn9G/i/eSmztotmC5
	 PQyVeR0bLbATe1icSfUhr01bJCxsBDb5D/47ni4ymJQaeFRGcLVjSxDUELFI4uEQfcmhu
	 x0iU/5nE2j0KGGmHx+GNSy7MwVbAGc3nlNzqrv5UQv8tNGTYCs8ZhsjoqfUoG2tc29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qjGDk4zxKBYvCESaUXfMrUmDZrimRpGOtIIPVpLjpE=;
	b=c7rZ8lxG/S1DzpYSBK4uzKCnAhw2O8AdWmJoc5kWPqV2jA7DMnkNLSiMlkPtIfCFrU0Z
	 Smvo6UHtmjq+lAp/bh+FLHnHKyQhsNsUArsKLA0RmmmONzcbVTk9PO1DzEiGLJZozllbx
	 VLPBbPpb9C34NHkfOtBDv/yiWostp1eVmuymArAI+M01ricvXsg0y9EHttk2hrKt0LqXE
	 +MQsPv8ynxM4kQOpsn34kzCBfSRgduQwWrjjz3RS+IblmcSo5lP2Cg7x71c5289xWkfvA
	 KzL2So1AKxZrxQF/7uEkd7cjsa6hN459ArZQS8x07WuUTb7FL/Udn+KgXG7YZFzbijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBMxbIZN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F0C606A323
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 07:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F0C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBMxbIZN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so2246465e9.3
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 23:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796887200; x=1797492000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qjGDk4zxKBYvCESaUXfMrUmDZrimRpGOtIIPVpLjpE=;
        b=NBMxbIZNAmhFnGyryZ8LwGteOq58D3lhYI6ucxxmv+Xa6gU0bWYZqZcDZxy8QHYOAE
         g967TAilGVQOimcAHwQru5qMsnfwbc8F+X/NTVn6iGSLF5qomRnSfM49qAiRTBdedqPz
         0+hQ1058zpkFEkYhYDNxLFsvdJDi24WIkGoa+LnjaAuoGmzony+Fzrz4F3OP+b14pCw7
         YKwUKg3qbRNI69qbh5VqncS42Oa1ajSsXSxc9SGT4m6DYREpDrtfHbIEBRbPfVH6HSUv
         ZzrgdzVT2Rjz7w3Acc6RZO8gcW4/DapaAE22Wt0DKH3Apu9Emtw6pkfRWvabB72LvNAe
         7zJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887200; x=1797492000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qjGDk4zxKBYvCESaUXfMrUmDZrimRpGOtIIPVpLjpE=;
        b=jQIwv93o45YiiuO26IlPwfNmlfhQAx95sJv6fCdTg6Rd+PfRMrujeq9uf/f0OjQdUa
         88S4GWqdRutENN3NZHsSHkbY5hI98YpOkNjNhOGevonNEuCcj9IiKmQbWSAJCXG/i1nn
         OrT+BiSBJl7DMx8rx5GCToNOxAKe1So7G9CBtve6G1XbAds8cA990OkdzBaHEia5f5zQ
         xakJ11BdJTSydFI+WBdpHdlv/jZCmVFCou70VdZNHSELNzj7/69VNEr55SaPjY3y7BwP
         7hkywFxT/OwPCKegSTL1Z8wBZMnqlfO92YLPHaDqF8c2PaNQY03xaC+HwzPTm6GJTQuN
         uqxQ==
X-Forwarded-Encrypted: i=1; AL+hErFfcTz1d/1lzd3HpwBNAKvCv66vxW3HTTMTwsY8NztjeeBlhs97kJ1iuC57n6fpFYo+ONY17P4emzqWkQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+6PURz209+9mBPXhPyuoUnhj4V8Nzmvp1EzLwJbHuXANYijey8
	HCfNn25wCaxgsSf++cOPvy4ENBoFFq7RxfxaPYv3v5QjEnsUTkQjqDMc
X-Gm-Gg: AZFdTZfcq1i2IjX7FiHNFbe+HFKztYk6JQOQQiFpHUXfSJlE++4Uj6O/5d77B5go34w
	T3QCPunMSQF0zjwMK8qKT21g8GKMUp+GlAncbMbpMaUEySh013Nrn5TtSYHmIkToNa89YgPG6OV
	hr2dbXapLBGIAf7at8YcAdLUeZzfFJa9V1r0GbafcmhX+GZ1arLB33jYw+kw1qCZYj6l8cz6jd9
	9tcbl4CGv69mRP+edfJ5A2VYjZ6q6vrJW7h1d1S8pniL+CJrhaIOWG/szu+PlqGLA3rQSa0qme+
	bfqgKRw+neavDXQm73ru2D7cNeNAKurMt3Cpa9TWkip48NV/bd6tytYaauGUISvUIZJIa0C3AKb
	NsrZlCKUqSWRTUA3hufX5/guc86KCJh0n7IptmFQRqvTnx98/bbVvU2HBdkRON9oPe8w02bqUew
	gZnylD1WJj/mRbbdYBzBTfTYvqPMVVuAJXlgiZLeyLp3ndtDUnpl92SuorJVQjRt/YrkxR2Vb7q
	har4JVM50la3KV8nkncYfKShipwT/rWBmYSfCKab8GVDjO8Ti8yikpBWnHvy7L5jxQaJxuHsAyS
	O8aDAnURKIshKfC4ujXYNrbhl8NKanQZRDf+ZDFFeJYR/fgYgFxFoN267b4YouHstdXUPXS05q1
	siXcuG+tL2pGQFy3g4kQt7YcDj/w+ymKb9qYgRekUAxowahmTAj09I/NB8aDqisNt4fl0XWeUUH
	A0fgyBodFzYAJFcJjGa11Jhh/GfVEQj0Vz/CTc+0nLsJx+79gImS1H8W1PKx0AT42wOwrSztbTP
	N/a1ooapka8TRMYmJ4=
X-Received: by 2002:a05:600c:3553:b0:4bb:e92c:f0eb with SMTP id 5b1f17b1804b1-4bc0ed1916cmr97029925e9.17.1796887200050;
        Wed, 09 Dec 2026 23:20:00 -0800 (PST)
Received: from px13.tail3a7e86.ts.net (91-201-161-69.ip4.as24916.net. [91.201.161.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a036d0asm46110635e9.15.2026.12.09.23.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:19:59 -0800 (PST)
From: Lee Mann <leepaulmann@gmail.com>
To: Ken Tobias <l1a-kernel@proton.me>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Andrey Golovko <andrey.golovko@gmail.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: tas2783-sdw: restore speaker volume and amp gain on resume
Date: Thu, 10 Dec 2026 07:19:50 +0000
Message-ID: <20261210071950.259669-1-leepaulmann@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-fix-tas2783-restore-volume-on-resume-v2-1-ea24eb3c55eb@proton.me>
References: <20261209-fix-tas2783-restore-volume-on-resume-v2-1-ea24eb3c55eb@proton.me>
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

On Thu, 10 Dec 2026 at 03:17, Ken Tobias wrote:
> Replaying the entire regcache via regcache_sync() after reset is not
> suitable here because tas_update_status() and tas2783_fw_ready()
> intentionally drop the cache across TAS2783_SW_RESET and firmware/init
> writes. Instead, mirror the pattern already needed for cluster state:

Hi Ken,

Thanks for picking this up. There is earlier discussion you may not
have seen, so I've added Pierre-Louis and Matthew to Cc.

Matthew posted a fix in October that also keeps the two volume
settings in the driver and writes them back after init [1].
Pierre-Louis objected to that design [2]: the firmware download writes
AMP_LEVEL and DVC with sdw_nwrite_no_pm(), behind regmap, so the
cache, the firmware's per-platform tuning and the user's setting can
disagree, and keeping a copy of the two registers in the driver works
around that rather than fixing it. He suggested making the registers
the firmware writes volatile, routing those writes through regmap, or
limiting the raw writes to DSP memory, and asked TI for their view.
That question is still open, and it applies to this patch too.

I'm on a PX13 as well and can test whichever approach is agreed.

[1] https://lore.kernel.org/r/20261018200009.1493438-2-matthew.schwartz@linux.dev
[2] https://lore.kernel.org/r/c04f287c-f4d9-4633-925c-1010e0b91b17@linux.dev

Thanks,
Lee
