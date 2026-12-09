Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.108.3.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800075;
	b=o2fxtRXnle29bP73kzyOPSjIHd98H6CnsN0PxrgGoKwk7zp4+fkzKAcSnL/jxQLgy27X
	 7kJtP33zukfcuUhZwqza5RTr4I6ktApAAZuKyUSMBtPnbiPaCE67gdsH9qiOnTvPlWf1M
	 UNpWBAfInwJRJERIsXjQUgyIoMxQCatm/kElAje/FuNz2ZeMS6WCzpDDRqn2+T7nUb+El
	 /DcS7tK/DiMmRzxm2tcKawLV7YWwf4reSK0UhJFyqrnp96psnNiwy/4ZVt364ZUINcqZk
	 vWI+DGqhLpSeYiOAt/uj/blnHdfSOkkV7IhQje5Ff7TWjXQ1D8dKDqqqp8WLH4sFGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800075;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References;
	bh=tAa6IhYWls/falKeQDnua6WOTGhVjOIRnHWCkSlyvgE=;
	b=XLb4Y+pTNW6QExUJ+chbGtJ7ORxxyQL8t2BjzT829eawWdBcXZPyva5XRqW8WZtFnNAU
	 LAqQRhr2OlV3wEzHDB6zfsOgfcIEiHNxHAvFELZAmW1Kv0995dKofPJqSCvdqifPw50qX
	 vohkAXoD1vwRMgwiYUjD2UsuFO44BELjG//LlF/6VF2CGgKZNHHKDq2Gaz6J7mPav0W3a
	 rFb+76q5Wgkm03JYXEFsUY04io6A0tT3v7qSQIZqHu7Ekf1rT2+WYrT1VViaH9hRX/yLG
	 UoNqvDxRXkxrUEFVQIt+jMlf6vI7KBPxf8EaoR06MMz0oBGHv6A/BgKWrOZV/NLoF0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=202.108.3.57
Received: from r3-57.sinamail.sina.com.cn (r3-57.sinamail.sina.com.cn [202.108.3.57])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57A0606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 07:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO zy-virtual-machine.localdomain)([58.38.107.94])
	by sina.net (10.54.253.36) with ESMTP
	id 6B18FE3F0000730A; Wed, 9 Dec 2026 15:07:43 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: 47AD3F80CBB84204BB68B6A9C3A463AC
X-SMAIL-UIID: 47AD3F80CBB84204BB68B6A9C3A463AC-20261209-150743
From: Zhang Yi <zhangyi@everest-semi.com>
To: broonie@kernel.org
Cc: tiwai@suse.com,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: ES8389: Fix CSM_JUMP write condition
Date: Wed,  9 Dec 2026 15:07:41 +0800
Message-Id: <20261209070741.11847-1-zhangyi@everest-semi.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <179673430783.6344.4659808046569296344.b4-review@b4>
References: <179673430783.6344.4659808046569296344.b4-review@b4>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

> > ES8389_CSM_JUMP should only be written when ES8389_CSM_STATE1 is not
> > ES8389_STATE_ON. Commit e41691f44469 ("ASoC: codecs: ES8389: Modify the
> > startup configuration") moved this write outside the condition, so it is
> > executed unconditionally.
> > 
> > Move the ES8389_CSM_JUMP write back into the condition.
> > 
> > Fixes: e41691f44469 ("ASoC: codecs: ES8389: Modify the startup configuration")
> > Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
> > ---
> >  sound/soc/codecs/es8389.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
> > index 040ee141318a..c5362f4a60c1 100644
> > --- a/sound/soc/codecs/es8389.c
> > +++ b/sound/soc/codecs/es8389.c
> > @@ -873,8 +873,8 @@ static int es8389_mute(struct snd_soc_dai *dai, int mute, int direction)
> >  		regmap_read(es8389->regmap, ES8389_CSM_STATE1, &regv);
> >  		if (regv != ES8389_STATE_ON) {
> 
> There's two fields in the register, we need to mask the value before we
> check it.  The driver writes to the register when setting the clock
> dividers.

OK
