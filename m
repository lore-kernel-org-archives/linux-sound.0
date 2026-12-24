Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078812;
	b=mPOXI3lep5Vzu1b+Aqh4ZV3db4Sl5ohg5GrjRCh8+uSX+eA5brSLeDVVSSVZG4mwf/Xx
	 trZEGKaNAZoZEZExc3jNsHLWJxsheLIUQ9xazR7K9d7A+fYjY169FXx6MXoaPT/9fX4Nm
	 LKCOqMoZKID7L2JZrXzHRXclosaseWdZRh+qcBbsmmU5M6PnRqAzmlF/5a+WBctaKXAfJ
	 b1HIQw2LlKnKJRXMW0cqnl2gyAA/QjvJoyyVZWHAxuftXA1Ck071x4N12ciqf1ZnaPNVX
	 r0Wgia493kmSo3OZl2y4wy9VaiFtU0aYN7RPK5RoOqUwY8DFELvel5PgVJ5ZhsLk4Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+xZRtn1vRya2Ui50avfP15Mf2SI6N8Z4tUcHgHTfvmY=;
	b=FCnSohjakWSPjR90P5CtdDP3zfEgnGf7e6RXcGbUJ5X+6adOJdh+afJmHTUxof1gijs8
	 /gNQH2U847TIwC/wOWNnDegaGkkWPGS900dlP9gkhEc63Fwy94ISYiPNHAqX2E21vIvHQ
	 lp0F/fPKqdarv0a/CP+o4ODYc5UzVgxcFyyXVJ+DiwGdXnDucuEoJ2wdsUeXwrivmM07g
	 zjMD9ZK0mLdb1/8coNwE/f1n11Rs10aq9/uSibCqcVH3FA98ym3Rws/bUuiklBUTA0ZBF
	 syYLr9owNn5qp+XGOd5zzV7Xhk8iAB5rHEjV/WGa0Pk3HeYxUI7zJk/lR/7i88Ev2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpwResLB;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F242D606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 02:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F242D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpwResLB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso22802155e9.0
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 18:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078810; x=1798683610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+xZRtn1vRya2Ui50avfP15Mf2SI6N8Z4tUcHgHTfvmY=;
        b=GpwResLBigcnzbNuiSNZf1YQE42ZnYlu90gIlUdP8uqy/LDMIoG4J/M5sO1fZD2/GP
         LHl+3R/995K3hFLIgr/9DlyGr+iiaZ5lDXobw9MTSa/swy0i52Zrkcsyx304Lo7wkxlV
         1FkF1Jlva2M1T5YdqBMcb3+rLrmqUt+yEmYjbyHi91JelkzDVA4u5OGmfO2oixPiwBwk
         mNojpZLvQRHSNhOeiluGq/zcQlXV3aWFVgcw4ETPB5amvvj4hIB9CYRgjSBQ9EUTH6GG
         jq0jnu8PzQQbkO2LgybshLE7RP8HnGE0TccYaH7VFRB2RUzSWA6Z0ZVvwuy/v/GioEed
         pQ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078810; x=1798683610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+xZRtn1vRya2Ui50avfP15Mf2SI6N8Z4tUcHgHTfvmY=;
        b=sUT+MCWMHxBVRYMVcgUcP2lRL46nZXAQcjB/cFB3HpQLPRe38kEAfy1yhaSmg23xO5
         eYPkaruS/VT+lQy0yj4qs69lr8jJfcsZVfip6JHBLhlLXz344eA4kK31HxCD14ezdIVH
         rmRhb5s9ZLEC2so+1W5JibKti6sSDe7aKRoQGDot2afECC9umbPojdON6dolXs519/8e
         ombenigYyc4oZ26swfF7LA5kgG+SogwLSXgiNLSMBXvLD+x4/l3YdShPIQ3NQamm+Wwy
         aNatoPCwb35T1tikShYqg+eIpmO47xJGk/z0hkpz2h6p+gpHo3bdXdl81XSnmhApOQ4I
         40oQ==
X-Forwarded-Encrypted: i=1; AL+hErG2CELuz+FkGTt0JmXdZ+E9NuO5lHKFk3h6KNTEoGgdUOwMDvQcFkN734rwdZxb/6ExcUe8sHEWorku2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVflAOcmV/XnfSkgpUzTQBLYXwABPTBW1SZGy6ztb6WyMHHk7q
	axi80VbGtcfeDpCrLAmQeulwWSjVnOlHuT9NtskwU1jBREDX4OuQSksF
X-Gm-Gg: AZFdTZe5e+Q87Adz/g19lHZkLQ36+ettuirtPgLwfDa7ni+IJMdawApbFYEg0o0jYl4
	mXeeUoWKg9ULuaG+CzOjFPdin/hMEF3/Tf51Syz+ekbTowGBL6WbWwZzOkNdPMS4bm0SSJEVZac
	ebTcoKYzXeWv/xG0RljL4fVWOmQFWOkOGE2NwX0+IOVMnz2j9OtgmeHHlsYuf/UfrRwk5bZyX4P
	+CRymJh1wQs6cPEhYOMMAuDhC/XBeMw4YmNxAsq+uygeJjalCP3w2C+fP9+ZaeMC2XhvTG7ngRb
	gU6gXaidlUsFFqGKyZVY9aLwuVmJh+sTSkCzULSwZqC8g5Y2a7ubYf2C1Ks2hf9r1e5zt7JA/m7
	fjyAwRCxhTIPwscdM2eWpXDHQkzbl6Uzfy646PzfdhIriscz5/4pOGA8RFMs29jTmQ6RDPPzKr8
	wJAusgF1eOjWJSPtQS+UGDGG60xaL2bwpRRcWNhYPy+CZ0ujtYA73KrGMkLTbbjnEj0+lskrvN1
	SlmSgWInZJL9MfmlbSECD0LIs49eREEZzGTkGogDpWVQUazOyso9vsmuYx9tACF4kNU6+AdAH5G
	FIPZ43Fu+2u617xkgNIDUDzGedHM0mJiidRDgYVWsquQDekAG85RPueVxlMVK3cVjgJWNgoKjTb
	5L+htkfgvT3+7X8nt4W+W9cDyQGZTPhcP+2c=
X-Received: by 2002:a05:600d:2:b0:4bd:d38b:41f5 with SMTP id 5b1f17b1804b1-4bdd38b44c4mr88821585e9.35.1798078810235;
        Wed, 23 Dec 2026 18:20:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm7720544f8f.29.2026.12.23.18.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:20:09 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com
Subject: [PATCH v4 0/6] ASoC: Yoga Book headset buttons and GPIO handling
Date: Thu, 24 Dec 2026 03:19:58 +0100
Message-ID: <20261224022004.1746487-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The TS3A227E can lose button detection after a headset swap. On
the Yoga Book, enabling keys before the RT5677 supply settles can
also produce false volume events.

This supersedes v3.
https://lore.kernel.org/r/20261223232038.1335323-1-mauriziocasciano7@gmail.com/

Changes since v3

- Clear the jack association if ALSA registration fails and check
  the final bind barrier once per registration.
- Wait for DSP release through a notifier. Queue work outside the
  DAPM path and recheck bias after the settling interval.
- Serialize RT5677 VAD transitions, initialize the lock at I2C
  probe and force reference writes after register errors.
- Keep suspend_pre for direct SST calls alongside the machine PM
  wrappers that can return quiesce failures.
- Move the GPIO lookup from the proposed platform quirk into ASoC.
  Use a private consumer node without reprobe of the codec.
  Please omit the old platform v4 codec quirk.

The companion platform series instantiates the TS3A227E client.
The machine driver still needs that device to bind.

I tested on a YB1-X91L with the companion changes on Linux 7.4.
The JBL headset was detected with its microphone. One play/pause
press before s2idle and one after wake produced two press/release
pairs. Removal switched bias off. No extra keys appeared in this
run. The short test did not repeat the swap or exercise playback,
capture or dedicated volume buttons. It cannot rule out intermittent
events during removal. Idle power was not measured on this revision.

The recovery and DSP contention tests used simulated hardware.
Sashiko identified issues in earlier drafts. OpenAI Codex assisted
with analysis, implementation, testing and patch descriptions.

Base commit 62c222565af6c8af3b2cee6ce60ff7b53606b60b

With Best Regards,
Maurizio Casciano
