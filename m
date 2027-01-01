Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780608;
	b=c/XHuHQZFAG3bRp4LlIarYBn8PElC1e0EIbPDQ9/i+b+hbaAHOhuQ1ecjfAhDov/jQT3
	 dJTZQnqCD8DahGKKeiBOTHfGP4GRl700MwgXcoAqnjOJ0NNREOxycxXXx7rGvwTADsThl
	 cIEfH/+toxS6uxC4oMPDV0MjdyqShkUk+PhmYXid9ff8o2bklkd0nmMDx35ghlA2953a+
	 C0au/DNdcztRxlkTmUkdcI+jQSWjFgJ96CVMcrrYFFwg8nOrFKEzJbms5yVUU8APwkxaF
	 0vLN5Ej9mdYLBi6iddJLrsJApG10WvG+/jeZnb/E7S4mCnFKnQkWayjYRrMr3ywd1EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780608;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Virus-Scanned:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Feedback-ID:X-SES-Outgoing;
	bh=kaVItLChSskliAK/5jTv7Zoag4ovpRtZAdSA+5O1E6o=;
	b=mZ1RqMR+TZgVL7x4ZwUhsltNEQbqxaewQPjc25dzYKBLa4WPpacfMcCC8E2d3/Ln8ZL8
	 VptLP7ftusBIpSnAFeEIgComZ/b7OUWj7VvwAHUkK0v37pYAnexzbHdXHJG9nvOZx+DYA
	 pQfGyd8uYQt6WuP6oLTduEr161A6HjxDYpd+Ije+EM89eKJz5JilU2sZ4Aq8AID8n4I7Y
	 Wgq7tbzFvZ+KINFXuEeMNCsir9hGjvOMywMApmsjLUjcWuXYtcNVnBvTbo3NLgnljvm4D
	 VH0SSSpqhvlMNPOfGCRp6NKzT39s6libdC9HIcUawmAkWKW+1sdiSMujtaOVieVsRYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=retsim.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=temperror header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=cUtTjiWI;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=IarX4qbi;
	arc=none smtp.remote-ip=54.240.27.35
Received: from a27-35.smtp-out.us-west-2.amazonses.com (a27-35.smtp-out.us-west-2.amazonses.com [54.240.27.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC0D606A683;
	Fri,  1 Jan 2027 05:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC0D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=retsim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=cUtTjiWI;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=IarX4qbi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798780602;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kaVItLChSskliAK/5jTv7Zoag4ovpRtZAdSA+5O1E6o=;
	b=cUtTjiWIhwh4RiMopWvC0yEfQsjcH/f/LFBNuujM18Mc6I563h8ZKKkmPLhfHu46
	OmUv/HwnkAdIz+lrpHeOMALJmiqClp/IIwWY00/WWLPqs9zTKciUbP5b57Cm1xgOfYO
	ZN/QBetDF0FEwmvZ4JOE8jjBKbDE0udRIo/QNHwQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798780602;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=kaVItLChSskliAK/5jTv7Zoag4ovpRtZAdSA+5O1E6o=;
	b=IarX4qbi9ROegAiYFn8VkQ1SHkBm+r+OGpWUwMe755Dbeubo7OgDYsGjIAj0C9SK
	6hwr4GPdrCbbxH6ZUsvXvqQPeCk2xV5H1aS1q/JrYfTYQJWgSViswlH/yaGwzLUZ3/B
	h7Pm31GVyvUXIoSYuiJQZfAgcRcofeHmQceslrvo=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lewis Lakerink <lewis@retsim.com>, Oder Chiou <oder_chiou@realtek.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Derek Fang <derek.fang@realtek.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: codecs: rt5682s: Register the DAI clocks in the i2c probe
Date: Fri, 1 Jan 2027 05:16:41 +0000
Message-ID: <010101a2cfadc643-22c79e72-a498-41ee-9af9-8b233ece36e2-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <sashiko-outbox-294501@kernel.org>
References: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com> <20270101-upstream-rt5682s-card-rebind-v1-1-795f0f015a4a@retsim.com> <sashiko-outbox-294501@kernel.org>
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
X-SES-Outgoing: 2027.01.01-54.240.27.35

On Fri, 01 Jan 2027 04:34:41 +0000, sashiko-bot@kernel.org wrote:
> Can registering the DAI clocks before devm_snd_soc_register_component()
> cause a use-after-free of rt5682s->component during device removal?

Yes, and it's this patch that makes it possible. I can't hit it
normally, because the codec isn't the clock provider on my MT8196
Chromebook, but it does happen if I force it with a test module.

In v2 I'll clear master[] in rt5682s_remove(), so that later clock ops
return before they use the component. It doesn't cover one that's
already past the check, but as far as I can tell the in-tree users only
call them from PCM and DAPM callbacks, and those have finished by then.

> Does exposing the DAI clocks before rt5682s_probe() also allow a NULL
> pointer dereference in the remaining component-using clk_ops callbacks?

In theory, but a callback would have to read rt5682s->component before
rt5682s_probe() sets it, and then be held up until the card has set the
DAI format. I don't think that's worth handling, so I'll leave it as it
is.

Thanks,
Lewis
