Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780611;
	b=CscHME5W576LvM8d0O8U3pv9oq16cEppFeZ5676ucz7/g8ee7eUAFb7lCar7HT2TInTO
	 8oxZ4z4UOZsJOrEEmxXpgEpWZ2IBHXA1gklCQsThN4QSfVcNxEsR+27bFZNSxUsP2iAt4
	 wNimeeTnWE/TNOJqGZxlEiwVeGF+rQAagMWVAOMTzfk62gdbf8qbM2LhqdbpaNr8cWG3r
	 4QT9cytpCZ52wyRuMFcLpzDqieGB2Ch/J5zxerWs2uGm4Txmp5oUlSdA0JhlKusARBIgV
	 SlFlTjVCboz3jPeoOEtbK8gG3kM4iQw/TZXgWRDWCrtUGTpHLLi52vvXeK/680ZOfiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780611;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Virus-Scanned:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Feedback-ID:X-SES-Outgoing;
	bh=K4VtVtYhSPxP0We0zkncD0HlqR106vL6sfkyglULqpY=;
	b=o5st1SM3Cqvm4/mmI8DCFEmCaiVCNOtWdJUWyKzDzsFXwWoIC2oi6+Y4VA7e3qpszLlH
	 Mv6K+2G29w9I/Ioukh3YQ7yQc36yrCn5q1j/1uCkIynKB5vHUYUYBJWYu/FHSkPGVdAV6
	 hWhwQzQdugNXLSYuhqTR3WO3cWpMez32Wx5NX1mwX450vr1KT21bijh+6RPwTSISDCoQh
	 szW7yhtjwswwL8Ed9c++ev3yylCCU0APkv+lIc+wQMT5TlQJBVwh9pLBIM+k4a57ueXc+
	 Oa8rTOUS6xGcCmIknkLiDFeKmvOBD94NtLCN7mkkpxBgiyKxDNmg9m88MBT6It03prA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retsim.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=KV5VK6Yl;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=tn6UyKDn;
	arc=none smtp.remote-ip=54.240.27.38
Received: from a27-38.smtp-out.us-west-2.amazonses.com (a27-38.smtp-out.us-west-2.amazonses.com [54.240.27.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4133A606A31F;
	Fri,  1 Jan 2027 05:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4133A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retsim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=KV5VK6Yl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=tn6UyKDn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798780610;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=K4VtVtYhSPxP0We0zkncD0HlqR106vL6sfkyglULqpY=;
	b=KV5VK6YlxoOhk1JQBVgggT54PtT18T99IPa3IRXEQkQz62EFFXgTsqKfZ8CePzCr
	tei+a2cwT3dpFTIdP/TG1a1S8BHvV3JX7D+3ZEz/ZbWjKmr807CuiFh46z4XOMbpN+1
	uCX+0wvLQWpa1rj990oGkR4XHKXEV3MczCIDxSHs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798780610;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=K4VtVtYhSPxP0We0zkncD0HlqR106vL6sfkyglULqpY=;
	b=tn6UyKDn4Y8Z/EbIjOPbT60hRXAPJHKNv1x3IBx8R9xPrgh85JuYsmcOGPFx4dkK
	LwpXTeWTl4qWXAYA544iw2TY6reRM/PjBfpP4hdDafaQxqUBKI0y9f6v+bZ/sobyHC5
	yAiLmpBO3OFdP6Ebin6rdAFjkZsA3ZbM2cZznqzk=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lewis Lakerink <lewis@retsim.com>, Oder Chiou <oder_chiou@realtek.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Derek Fang <derek.fang@realtek.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ASoC: codecs: rt5682s: Don't reset the codec when the card goes away
Date: Fri, 1 Jan 2027 05:16:50 +0000
Message-ID: <010101a2cfade846-28b641d7-b6eb-440f-9817-762845f9b8e0-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <sashiko-outbox-294499@kernel.org>
References: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com> <20270101-upstream-rt5682s-card-rebind-v1-2-795f0f015a4a@retsim.com> <sashiko-outbox-294499@kernel.org>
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
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.38

On Fri, 01 Jan 2027 04:33:02 +0000, sashiko-bot@kernel.org wrote:
> Can these regmap_update_bits() calls undo the hardware reset performed in
> rt5682s_i2c_remove()?

Yes. I checked this on an MT8196 Chromebook by unbinding the codec
driver while the card was still bound, and then reading the registers
over i2c. With this patch, one register wasn't at its reset value with
nothing plugged in, and five weren't with a headset plugged in. With the
v7.4 driver they were all reset.

In v2 I'll make the regmap cache-only after the reset in
rt5682s_i2c_remove(). I tried that, and they're all reset again.

> Can an in-flight rt5682s_irq() thread still re-queue jack_detect_work
> after this cancel_delayed_work_sync() returns?

Yes, but I only got it to happen by waking the IRQ thread during
rt5682s_remove() and holding it up on purpose. The same thing happens
with the v7.4 driver. I'll add synchronize_irq() before the last cancel
in v2.

> This problem wasn't introduced by this patch, but rt5682s_suspend() just
> below cancels these two works in the opposite order [1], allowing
> jack_detect_work to be revived during suspend.

That looks right, but it was there before this series, so I'll leave it
out.

I'll wait for other feedback before I send v2.

Thanks,
Lewis
