Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708184;
	b=asoC20VnYzF1PgyyzA3QL9SDa0ALUPYiQ4CeSEgTRy47SYrFJh3BQE6LabZhMkr1SWDR
	 NP479znOSNj+4FK4qa4kZ3B9k6FruIY8W70aAdnTNR0YaSn6SjmESFzHMCuGQuvSq+7eo
	 MHq8Lz140rmenfdHfm8k5kLdVgOjkrTpZVByQWJ0NGlJ6v3RCt0SUII2Sn2woZJwaTEHO
	 TwwTh+SuhrgxleskOhjGf1B1qlS0CkV6QMMsuFw3doc0s0dlCzcBrQYN5QvHLhlmLTz6D
	 ns0l/9yWIQb4LHrVmlU5s0J99HNEBaepHd1A9C4XhWDN6J3iR+lDh2QfT7hTi58MIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tsTzbuTFyERc/eOUu4elrtBzhdmDsxorlHUgdAzzJpI=;
	b=3X8U2moBS2z+vk7JW5As+xlRL7Qek32evSBbb1tvaHNFXrX6RhNoU5WYldNA/kZhyVz7
	 PwPg+pA3jN0h2byQTJWc8/hZKvr2O+xbMTax67uOKTk54WZ5ZFnAxdCo+SqNVj4kOvilI
	 q5kpnsKxY9/wajkvNdVlasx+pXqzC2M/cn5PxpqlhjcB6h2i7Bcv6F7OaR/tWmOf1fIF7
	 dXXXA1Iz9MSSkMwvKuSYYRIDbqwsthmsT7+Kv6djV/FcesMZvAXGYVCQ5ezkpcgel+qz9
	 sGVw4u8cfCdLVYh2f+EdSUZgVNDeJOBoAPIMgH8NM0nmeQ8eSf5LMxQOo1Gl5G8nhLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rGd8zRi/";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29CA606A685
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 09:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29CA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGd8zRi/
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso75557795e9.1
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 01:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798708182; x=1799312982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tsTzbuTFyERc/eOUu4elrtBzhdmDsxorlHUgdAzzJpI=;
        b=rGd8zRi/z8izn7nBMOtuXwVSkKhYwzct9zG9hLaID0G7y3Q2RGHeMuodM8JL4QKKG0
         MAYZD+gaosFEBni1u/jV+zNGITkL3wuopHFXackqar14+FE0xeFQEVu1dg7lCpxzQhhp
         HDD12LQsBgI3woggAdp4W9JQ48h6G784EVFnW9pxoa47gUss9Qk32VtHj5SdNT+RmVvP
         YaPZu8XvyKF6m90xs6JGi76Z3yEm/MCX5FWEOfo26JlXr9Us6pjoy7Sr04keb8ZQbEkz
         OzglSl9tJqrIXU7EP3A+pGdJNupivhGKUu87mT68IcR7e3bdgAXraY7qn7Dk26p0pQ6O
         jZ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708182; x=1799312982;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsTzbuTFyERc/eOUu4elrtBzhdmDsxorlHUgdAzzJpI=;
        b=EQ9VO7/SMlBKfHO+m981WLl3mgKBxNzNaXPqVeixjda13ET9yC5MW7jTsj99+glR/U
         Lqe7E0OW28DPu58mgp4fcPqYMseuCNmR1wYLzaqjxMNfwZTux2rck5CsN6U97sxuoBp+
         gXAqOrt4D99Vkre9/bdN2mLO3HoOXsv8jYdHv80UayyY41dmQecyGHHml38stHS2C3+h
         AljHytPUUoy3tOebs+U5F61QlEfedUPa7K3G/u7WTS30t+bPprmNcmeG81wXbKKhvLwc
         +A42hpmKPLZIwHb0WZd7EYFpwbEX/1trhoafZe4++hM+imL+u8oV/xiUzfysyWTINXdp
         gYZw==
X-Forwarded-Encrypted: i=1; AL+hErFAxu+anX2sl2JpNj+6Ubp97N3fh6WePEjMZt1WoV+hAtzsIRO0LhHyeMj4xp4P5hyVFcWipVUWYNguVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYLsY8SSoa86cVex2xju6c3iaVvbO8QCHQ0n8w5ZToNeAqkRem
	PfNP8bB5OeshsTNhL8D+GvUTtYDf+CHzvV7r+0tDpLQyquGO8EE8oVfR
X-Gm-Gg: AZFdTZeDwlv4n8+g4xiwzx0HfvTFprJETOqLyPGtTLWOsUxOVa1KJrqNdUm9hTMRRB8
	C8m7T+5Jc+LhgspRfhMYcLNWl15GnXebdosq6W4Z0Az4nSueAC2WPGhM97I9kRmJHvoceEOprjh
	3D2ipzw9LaNsW62+ZsVVFDS7Ozmvnzfxz/WEyQ2/GkhvJP3+I1oTjTMT/8GlliQVnemcUR6nv+t
	sO7uwKVEqp1cRw8h+ZW6lJIyMIvGiwM8Q/QhEWhOhQ1qmoP4RbUXPdAwLVW4V3Xwvtx6YW9Q+z0
	XYtHgJaKVK5ixSSOejXjsgIGwmlTkwMo6/WEceXPic5FtyhSeFytarCiHf90dcAbX6r2ngt3yLE
	KkjjfngdnA07BdVj+2iG9zaLqmfPBFUfx6dz4rp/zzStlXDjwXlrYmoe/kWwqrSkPnjbfflR6Fw
	Io79RSuj17hH6Y5XzQzd5oLPH97PRvDELC3hjVzbYdoFOfBisYctUIsgNptgNxUpBu33Hf+WuXD
	ljeHmabeb21dDhRMZX6bcK9RUrZMZA/X2UN22R8jHpa50rm+ZjAG4jUIlU+roIoFmV9o8AakfXm
	dRm1I07KZw7s2a578Wsw/k5G3CJMv80rUwNuTHu0iEnTYKhW3QRVE3G49RfL3rJ4naORmzphmOv
	loADdoxrDyZ86APqypAlYD/yIK7AJYzppNiNiI8SISy/1rjOfDJdqoPbdBb4m8TT8QGY+kIxOy1
	0R85LpBGqQ2+LHMIQy4lHsJpLp2trOlfJNgUsd/Q==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr399457155e9.9.1798708182032;
        Thu, 31 Dec 2026 01:09:42 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm71461035f8f.21.2026.12.31.01.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:09:41 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: wenst@chromium.org
Cc: lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	jbrunet@baylibre.com,
	rongh7426@gmail.com,
	stable@vger.kernel.org,
	linux-sound@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 1/2] ASoC: hdmi-codec: Clear jack on component remove
Date: Thu, 31 Dec 2026 10:09:28 +0100
Message-ID: <20261231090928.133915-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231041320.615640-2-wenst@chromium.org>
References: <20261231041320.615640-1-wenst@chromium.org> <20261231041320.615640-2-wenst@chromium.org>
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

On Thu, Dec 31, 2026 at 12:13:18PM +0800, Chen-Yu Tsai wrote:
> Clear hcp->jack to NULL in hdmi_remove() after unhooking plugged_cb.

Thanks for this. I hit the same bug on a Surface Pro 11 (X1E80100): with a
USB-C dock and a TV connected, resuming from hibernation oopsed in
snd_soc_jack_report(), called from hdmi_probe(), and the sound card was
gone.

Both patches of this series were tested on top of f69035c81d76 in an arm64
QEMU VM with KASAN. A small test driver binds the card, unbinds it, changes
the plug state and binds it again:

- without the series: KASAN use-after-free, 2 of 2 runs
- with the series: no report, and the new jack gets the right state,
  2 of 2 runs

The test does not exercise the race fixed by patch 2.

I have not run this series on the Surface itself. There I use a 7.4 kernel
with an equivalent change (hcp->jack = NULL at the same place), and the
sound card came back after hibernation in 2 of 2 attempts.

The VM test was written and run with an AI assistant (Claude).

Tested-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
