Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798691065;
	b=YtnmAk8q4PThuRgom41pq3qccV9HYRWvwnQT2VUaMPR1LXK8aRF2714YkEVdFIvB/Kob
	 W6TZdydPOFPaqXFO5LtYEpf3awFzghEqEUSQvQ06sYrsam6PJ2MsrtzgTsQNQY12ypmvL
	 Y6UzX43Bz9fLM/jzfBWMSpqpNOk/xWUxZc/IZG4g1Zr7OUTd8rS795SQOpi2HaH2aQH0e
	 B/ek/Nv1iRye1UXyY36Sn71RYEKdkxQh8odNktzRJGNvfjUe82W51egWJePBRKgCh20hU
	 oLivExwAxiWXhLjfciVnU0Pqmlu35R8V5J7YeCORaRfBjLyBPqXFPv8/QMmU9wgx9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798691065;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5PcuDd1ZDAAOrrbFbU0uRJYXtvnmiKOuNn4u4YmIbN8=;
	b=Y6jJOzO7+yLXuvES8U/Whe7RNjJTREt2Cpya0RQDQB68OKLGkgM3vwSkAenU2ddnmKQq
	 Z3pEP5bR5SKQi5M8EgarKOLky0rfZ5ZU6PmbMScYaWHAVEwLKyJ8V1/n16CzWJWAKk7JJ
	 IQ63KA39de1f5uU/Y6dnaY7maJzmzhTv7ic8JKv7tV4zkT8PIhezqwtakBOidu+658jNC
	 j9ELo5fHk8/tnc19k+PCqW7U5AxMcLAIuD9k2jpCSxdEFYgAa0U22mYzm2MEXr56OTGZd
	 OK0P9DoqYKgDujgTEilGJb3piyEaEQ/rWBOuOjasd4TQNiQOgXPch8WAAe7kC1gf3tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89C9606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 04:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so3104556eaf.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 20:24:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798691064; x=1799295864;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5PcuDd1ZDAAOrrbFbU0uRJYXtvnmiKOuNn4u4YmIbN8=;
        b=c4jYBV3MMk6gUdW1663bXu1k0YGpMgsh6YPGof1O0D5XE/CNR0TTJ0np0FKoSAOpKR
         Afq0gzUYwwKZzcH4VFukkIChKVislVpbYyeF0upKkcDdd8Irrypdlg23kNzShJSenBfN
         WFjhUGVbFan3lmlPQWfX8Uik+nSbjYtOnCc/ZfuJ1B3VTQvfVb4RjSTKFegkHfgqlBQ6
         zwSHjx5XzMBnm5SkrZEspR8VlAXpeuZJHlU+RBKF0jdkCtfirkAUbTvneQWLaWnsHNzx
         bg8VUN8GW/Ed89H2TZK/sa9Bm8GmKSIsuXE4GJBDDCAxoJE8+EC1w+8mqEiiXFBQYrge
         J94Q==
X-Gm-Message-State: AB4q+uH8ONQd0MoCszlWXBqcBe3BHuAglc2ZwA7sfhMUVqlkIPhdpn31
	b9spwK3DFYA1w3yGVosrTRjqz6/ityJoobBbFB8idj9LVKZKIxBtrRAh
X-Gm-Gg: AZFdTZcy99Dpm/8FDyeVqxNYU8XQ9oUSL7qGkJKIQIJpQoHiX0D9vS6qov6tGlRvamy
	5olyLYOjRDieKRa1ZEV1aNea5NpENb5H8N5J0tpzNFdfaN0+pqfeOzJCksFd3/Yu/LeuOtjKNjo
	1S3WM9c1XRm1CdfpdPBU5sQ0A58L670TRUxCUNi2OPvBQIGUDJQ72uO+u9kZokU46sHk2ivozuR
	F88TAwdq1aKODdQoQCKaq2Y4Mc4A101VVSzbyXqdCS+cXQVJxkTDDFknqwDis5XwrYeW0sO/pcv
	ZkrLa2phIV/F6TSeTLGnhXjHlu05phTwp4ycCGZ2gipjx2PJbo6OANP4/crHmdbsA7w+DrgyU2L
	GsDE+uQaKuoO/L45atD3M8y1Y34XM4UOBW0nhtW02nFpFf7WTAAGiGjVPvYCsn3p3ETG9oMcFJ5
	2J4DyhEIZYH3gvWuQDO6R3X2LLLw0XSSAS/Jwe7DXBXHTTKxQKqSQbhI14yC+kxsRRtLPaESa7M
	mUpekreWVMXP7toAlZF/fXBUH8fp7EpkNT3d7OLsVOFw5R4xpx0GWjrdbnYWiDbQp08NA7ZbDQd
	Ma9S6cSr/Y/GHwt2YEJ8OSzYUxyPyQZfuPl7TLipPzVtuQA=
X-Received: by 2002:a05:6808:3c47:b0:568:1649:9c3a with SMTP id 5614622812f47-589a376b31bmr23220212b6e.43.1798691063816;
        Wed, 30 Dec 2026 20:24:23 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:fd93:1f59:9fcb:4d5e])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad3d7sm25377501b6e.3.2026.12.30.20.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:24:23 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: usx2y: Release the URBs when the format or rate changes
Date: Wed, 30 Dec 2026 22:24:22 -0600
Message-ID: <20261231042422.4151101-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230-kbug-v159-v1-1-6fd0b4b3ab8a@illinois.edu>
References: <20261230-kbug-v159-v1-1-6fd0b4b3ab8a@illinois.edu>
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

On Wed, 30 Dec 2026 21:53:32 -0600, Weidong Wang wrote:
> Re-check against the
> running substreams first, to reject a conflicting request rather than
> tear a stream down.

This sentence is inaccurate. It should read:

  Repeat the hw_params check against the other substreams first, as
  concurrent hw_params calls can both pass it with different settings.

The PCM core sets runtime->format and runtime->rate only after the
driver's hw_params callback has returned and dropped pcm_mutex.
No code change.

Weidong
