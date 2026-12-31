Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696028;
	b=0ENtW6vbEbgY+70czZYg9hMdIm6ZaU/u3SemEToEErhwkGMeoahxF/Irw4g3GNofWnHp
	 gXxV9n4gtErjdtv0vuw/oVPXnIEhRsvixHWt910dGMx1PTqUtN0jL8uQPB7EjK0xgnJjs
	 T4vkSpAra1MuUNN1OpNGTvgPyLV22jYCm6RIOaW+GuztE0FRXHbcIfdOi04KI12jUfQO3
	 fENgvetWy/7TviHF01/MDhfi6Uv8sB0mP39fd4SCb9IAbA5+z3Y0ufA0JxD3bkNq0AmxQ
	 BoGs/sb1xvtRzSmB1xxvp55kFBodK+b2kKFpvaW2sEW4AQgV6hFX1DU0LEw2TfwVR5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GF8KDxZWTXqTUwF/K/OGmmim4oBOgk0XjsT4qzzWlc8=;
	b=b5lvIQO/JE0cwmAA2u3j7GiOk2TAWSBZNjWFN0FGCpxxzkNCY4u8oLjsJYyFvnvOS28s
	 KRjUcSXlsewjlU3jRqRgGIc7B8PgeTbBGWnDK/nDqDFKsgHQxIkhlZx84q6QUqAOgUg5A
	 dRBqGrmI2ju312qlHCc8TAEZYTpFinWWJCtiBg9pvCZE6tJIwoUCz7hlCcgIzofX+H3vz
	 SJpGdiZEmr3hqSjfpciVjVas8uwqg/RXGwv5h1jVEhgZBNuPAHMd7nNgT9NSRxVpx1WQ1
	 ekXqNyCzreLLe7PEDfaGyBsOma4ENCOZ1F6GYpUoYan2/ilvuXHfXQ7lxc31kwDrVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr1cOsoP;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3B5606A68E
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 05:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3B5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr1cOsoP
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso1341819a91.1
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 21:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696028; x=1799300828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GF8KDxZWTXqTUwF/K/OGmmim4oBOgk0XjsT4qzzWlc8=;
        b=Zr1cOsoP58AqC9X282lOm/+X0KRzkc5NrJ/oLCUhs+MLPzc4IFOQymq696aVdIE+5+
         QB/C0v2mTbThK80F/PBnFx9OsyZfMbR8NErxLlGQABpL2d7paA7lLaAaVgNcn9w34FP1
         yL/QLrUWNGtgh2JIiMgKeuCh+bT+zXymHJTQL5wDHM443wLRQLntPyxD7lIwjPokjJqI
         P3oz6AUm+cGX0Vrs2zzf7XhpxCwZi42k1TNPC2rCsrunxnQJhKlOdvcdi+ueG5Y3Vc5n
         Gx9JwAN9CyXNzc1aKuakz9qiEBHtIEQj8Gg/GtZFJdV2I87CTCrkfCmjUl9FM9E8LrG5
         Ryaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696028; x=1799300828;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GF8KDxZWTXqTUwF/K/OGmmim4oBOgk0XjsT4qzzWlc8=;
        b=VFiGUSa5obMQ7IuGShgILh8sKhV2FUMcLcd8Agj+G7wiroX/M02qRS2B0NNIJ8kvgL
         qjnKYGQxQuPDxwvakUh1cQ4Nhz6Wc9ubAtoD18Ne9Gu2qs4dwyf8zCukbJkY9lGWcGuE
         o1ZQ5XODWeFlNt5MGnps0BAjvyLpFyTKSe23dtOSsqDgLQ4eM5Uf4nkIA346eyhUqour
         LwQ9IXaamwNKC5gdvra2Vl52SRfT9MDtRb+e3g+raDbtjGmQ4B9i4CPK0gUVhYrR14fb
         KEUeeCctL7PX2kOfE7E3aYw5TXCtltACVbHwI7fHsXA2yXK6LOyaW/+nUJTRz+zsNyTw
         fNnw==
X-Forwarded-Encrypted: i=1; AL+hErHZzNsl1I40OhUGIfs3Du4pMskshOPz3wJXa7LUAgegl3wP+4/GzHBKbX5+fUGD65SvDuHgEuClHBfHlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWUUkEIS6MT6OnN2aRO4LRqIUGVaPbiRZIxzqE2tNqxI/QoY+V
	74lYb7RivAHItvRX6hpY+Jlwq9cf9XOjXyizN9fnbO1Xmvt5o6qGPYL5
X-Gm-Gg: AZFdTZfn8gmhgY0gc9Ny8NBOuuSOAgxx+amI01GA5tdJWJhzLlSqo17RQCWQvIvsi7G
	/O9K/EXfmBm687k0ftA1JQctaV7xj2lXhZqc2sL3lNF4rRrquSYA2gis5G+lIps3zrVd8gkmdbI
	6blcRqi0JGGto1736BcdS42MtkcyDFwejVL9lo6KYRO+YKj1TvzpFqXRpc6d2zmHjFjHiDOhTAt
	9NPGZv2GXRxrf6D9GiylzLqBynFLGl2M6MrEQmdZPm1vniGJU0JqounpFUHaBmzmN8iwe5As1tK
	K1/8bacZB6OetnOmsVSgcYEdErUQnPK+22Bg8B9l1jgy//pI0eemoOJloJEWqB4B9da6fZSCPfr
	C2hvoM9RB/Xgxp3qael2ZiQtkmJMOvb7PG+LmytvNHgMkjPgcyaLjf2WRivsFYTgzOGlFf3FmZv
	RNagSARBi+WTcqLmRRELiAxv5XQNwdP5BXncix0XmM5drFjTcEbv/zTwvqEEtR0xFeKSA7hFkp9
	hn5FhghluOlvmbN9UfSgVf7vUFc9eirvfparRmIWorIoWaMa8e5ynXc45A7LtT9eTkJTRlW3BTh
	fT0ml9d5GHgwE6hJQqe1Bk3phggOBYa/hq4luqKzG1aYWSCKkWhFtOKeX5XJ0RIA/VOZUcTMZO9
	0o77FHNI1SuLbYfR2aD5oZcHWeBNY9kbSd4g6/85eXHJT3cGLG+Tdqj7bcUUhkw==
X-Received: by 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id 98e67ed59e1d1-3bbbaeb5c2fmr24047952a91.2.1798696027596;
        Wed, 30 Dec 2026 21:47:07 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm52182739a91.4.2026.12.30.21.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:47:07 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: ASoC: KUnit tests for DPCM without hardware
Date: Thu, 31 Dec 2026 14:47:00 +0900
Message-ID: <20261231054700.2689495-1-sammiee5311@gmail.com>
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

Hi Mark, Morimoto-san,

In the soc-pcm2.c thread, Mark said that a good testing setup for DPCM
that needs no specific hardware would be a massive win [1]. I would like
to add KUnit tests for the current soc-pcm.c, and I have a small
prototype working.

It registers a card with two fake front ends and two fake back ends,
opens the front end PCMs from the kernel and records the DAI callbacks.
So far it checks the trigger order, a back end shared by two front ends,
and the unwind after a back end fails hw_params(). It also fails when I
revert commit 7ef99fcfbbac ("ASoC: soc-link: Correct stream stop
operations in snd_soc_link_trigger") or commit 6b382bdfe26a ("ASoC:
soc-pcm: Apply snd_soc_dai_link_ch_map.codec_ch_mask to codec params").

I know about test-component.c and its card2 samples. I used KUnit
because it needs no Device Tree and can check the callbacks
automatically.

Is a new sound/soc/soc-pcm-test.c the right place for this? And
Morimoto-san, should I wait for your card series, so that you do not
have one more test to convert?

I can post what I have as an RFC if that is easier to look at.

[1] https://lore.kernel.org/all/aX4D1VodQ8Ksrad6@sirena.co.uk/

Best regards,
HyeongJun An
