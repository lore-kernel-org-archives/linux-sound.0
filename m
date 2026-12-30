Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.128.243.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633113;
	b=pWFxUg5XwkOl9G7x2JC5GbhAvSz+ArDLWNpKgZKhP4uj5XFw+qg0MWuHEhtupRhj4IRu
	 lH6lifoTJtoIV3c5r7ySv4wZ51P5bp4eDURrEYMcn/kgeDXBPfQ43OC5Skdh+9stVdr4C
	 IpAd9KpBKxKJuDT+RMfalne+kbbzGSmZGsTwoY4+oxTyWGnVkXvuaKaWvUY5UYRw8Ynt5
	 ds1iSYN80cf35k9pTVVUSCZrs2Bjuid1VGifZXxQ0vcAWEOhTWkIVbJEj9DwUPC64XHCW
	 9VMFFvrwQ1LIDKbtLlFjJjKltG74kTHY5qcQLTsnKROf/b/tras5n1CIfNgjkVDP+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633113;
	h=DMARC-Filter:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BXgeE3AfENf0uDZoIiOLruMAnlIl+yhcLTBIB6zWJAI=;
	b=Iwt+d2Yiy1OwFKYkpSsry8RX7otWRzdWuOMzXLzm9Gffkftom2cEJcLTpOXlj0kHiFqm
	 z+B3ZS7bOrj0QfnfzRNnLezBCNTYuZLq6nIxJXTBZzw8CGx22jwl2eE4qv22LELdcGi7G
	 a6leS+lv/vCzX0I3cLLEZolDlZLV+hQythkWQZud4+983ky3VvduT7bcVMxOR7k2Ze3+3
	 Ng69UYRRQZOE+hQl4Vpan8eCe95GMOCfkymeebrQXV5zPi+B5hgeClQwEqicfp29X6YVx
	 Nn1UTUGnHbmV25hxMv7NGK0b8CcDeurZNcUDN0sd7Vij/p38yJURQdyjLKTmR12z7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmblr.net;
	spf=pass smtp.mailfrom=asmblr.net;
	dkim=pass header.d=asmblr.net header.i=@asmblr.net header.a=rsa-sha256 header.s=1706450368.internal header.b=jqSuoJe7;
	arc=none smtp.remote-ip=85.128.243.59
Received: from shared-aoh59.rev.nazwa.pl (shared-aoh59.rev.nazwa.pl [85.128.243.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0864E606A31F;
	Wed, 30 Dec 2026 12:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0864E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=asmblr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmblr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asmblr.net header.i=@asmblr.net header.a=rsa-sha256 header.s=1706450368.internal header.b=jqSuoJe7
X-Virus-Scanned: by amavisd-new using ClamAV (17)
X-Spam-Flag: NO
X-Spam-Score: -0.625
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=asmblr.net;
	s=1706450368.internal; t=1798633104;
	bh=BXgeE3AfENf0uDZoIiOLruMAnlIl+yhcLTBIB6zWJAI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jqSuoJe7++4rjS1Un8jdHvLVyDw4Mti7w7vJzfIFr1SuVqSkQjoMBFFKK5WaIIj4b
	 T9GAeteaMpxOWbYkUZSMujk08MVjbeN8ZeBbc441FMDODE+WdLp419AKhQkCcnbxGo
	 QQdV/qHuIXyvCpUJ11nfuyZWfioY8lAjyaFdRix4DYxt0/N7W8Qb2AIbMKmQJ8/t/W
	 cscHiHA2hQcuS2gnvI6H2gP46uXdovcG223HEqf+Cg3XY1av6Irhbxa4OFUHJjn0ot
	 TK5VaPFxu6HHrxpUy4yvUB25j6/uQ7KIteqxfyvUvRKpC2Ujfc31zKOJflUFe6b7Bj
	 D683IVzwjphow==
Received: from milkyway (91-150-221-120.dynamic.play.pl [91.150.221.120])
	by server753313.nazwa.pl (Postfix) with ESMTP id C40501BE787;
	Wed, 30 Dec 2026 13:18:23 +0100 (CET)
Date: Wed, 30 Dec 2026 13:18:23 +0100
From: Amadeusz =?UTF-8?B?U8WCYXdpxYRza2k=?= <amade@asmblr.net>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 David Gow <david@davidgow.net>, Jaroslav Kysela <perex@perex.cz>, Takashi
 Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: topology-test: Fix the platform name
Message-ID: <20261230131823.70b27dca@milkyway>
In-Reply-To: <20261229113039.1090383-1-sammiee5311@gmail.com>
References: <20261229113039.1090383-1-sammiee5311@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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

On Tue, 29 Dec 2026 20:30:39 +0900
HyeongJun An <sammiee5311@gmail.com> wrote:

> KUnit names a device "<test>.<name>", so the platform name in the DAI
> link does not match the test component. The card is never bound and the
> component is never probed. All 11 tests pass without calling
> snd_soc_tplg_component_load().
> 
> Take the platform name from the device.
> 
> Fixes: e57cdff0ddc4 ("ASoC: topology: Replace fake root_device with kunit_device in tests")
> Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
> ---

Reviewed-by: Amadeusz Sławiński <amade@asmblr.net>
