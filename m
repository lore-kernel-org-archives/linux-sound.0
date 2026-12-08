Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734408;
	b=gdNUXfOY0r5tljDdOV7J6WE2H9DLAecBA8VpwUfn59VjeSlJvUWs37IAoURtASmCQx6n
	 LlUZk2lmpJVB1FlhkuKlnPzKrK5XI1fI7qBxju+iY7UbBp+bV3+7MRNn/9K3QInadJSyS
	 yW0rQj/gPrHACaA7HTCuh7mH3z/0LEKHLP4jh/+8Mzl8hiCF1nDDdZlRqAZlnRBoyAojS
	 i3pGrtlQEJ7+4K9A4jbaJ+BOluI9kAZIfnsTnnz7L6SKRII/E8q+Rg6w5CiYvz24O/8+f
	 M+5ye4YgOaUY9EFU2mJ3HA/brwYJBUbv6ddDv7u6sRAOanelFnG+fteqs9wNid1MAuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734408;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VjNUYXQjz+8Tm6EukZaq7V35/EaU9eVEc7NFqKPpx14=;
	b=gvpF79UTVhzeCNbVMc8B19bFTLGtfuZWluIQ8KWrNcL30pgz0LoJI3yn6JUQgFTyKkNv
	 Jrdu86ip7GBoBq/aJhMecCxMfoNunfHd1d9Rz4mrsH9ADjDujsJnOtFjkOiGsMm28LgSi
	 yXqS12P8bPqUoHAZ5sfLtdgbRE6TIixsHUREIKLWMB5wrKm3kO+ln95MWB1NvL4mlK5B1
	 09FLGOycDBQyjH9El6+zFR+HIeue8f8eI1CIOK1Qt7PYVjoNHn0NBG9H8VpBcTotn6m0O
	 hRp0vM/YSHZlDVoX1OLsmYD9AyKyH54ea8np/+zW5x/lF4HsclmgN8ph80ci610jZ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmXjbhA2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7222606A31D;
	Tue,  8 Dec 2026 12:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmXjbhA2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C861F0092B;
	Tue,  8 Dec 2026 12:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734407;
	bh=VjNUYXQjz+8Tm6EukZaq7V35/EaU9eVEc7NFqKPpx14=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AmXjbhA2/7lygABn4cCKvyX2rJsjlVoBuYh4jgXulovW7WcQNIZOXi/s4umFJ3I60
	 mKXR1UN8BYNNeh0RBMI99afoXCZEr24dqkV1CD89nFdkI92mTqga4vtF1uajB3gxQh
	 JsIKZakUIK6NQcdnBR4n9Mvnb0x0ADMUMXECOB97Iph8DyoQ2vT9yTZn7Q3Tvv8E5Y
	 FDNp/eHXWBZ/X9W5uDR3/n6ViwGdc+M8/keVEUBFaJOZnXRTRs0SB4KMbBqnM9UNN+
	 OQqp3KdNGTcH+6LkPRUl6H7McrmCGrWsW+Fpz2ElUuS0k5JxKKAdjV10Vim7tpjibP
	 QULaKDPoBD74w==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/4] ASoC: codecs: da7213: Use
 devm_pm_runtime_enable()
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Oder Chiou <oder_chiou@realtek.com>, 
 Shengjiu Wang <shengjiu.wang@nxp.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Cezary Rojewski <cezary.rojewski@intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, amade@asmblr.net, 
 Hemanth Selam <hemanth.selam@gmail.com>, Chancel Liu <chancel.liu@nxp.com>, 
 Kees Cook <kees+treewide@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 Myeonghun Pak <mhun512@gmail.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, 
 Tristan Madani <tristan@talencesecurity.com>, patches@opensource.cirrus.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261208111315.58981-4-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
 <20261208111315.58981-4-phucduc.bui@gmail.com>
Date: Tue, 08 Dec 2026 12:53:20 +0000
Message-Id: <179673440060.6344.15255639697635349480.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=571; i=broonie@kernel.org;
 h=from:subject:message-id; bh=b1VYbIlctcU8fCZuLOoK6fkZNDImgYNELo+2Ey5QpUU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF/x6s/GmgH7uk7FODN7fuHo9pc6smz1PcmrtzUULhL
 nn+3K1TO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRqV6MDH/+JM9ozn+drre2
 m1v+wUlrzj0FM3q/flquGFjR7LWERY6RoUtZ4LLmvdQn9UyMfukvGGZcOzUhpmP+tIVdYpUrVeL
 LWQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Replace pm_runtime_enable() with devm_pm_runtime_enable()
> to handle runtime PM cleanup automatically and remove the
> redundant remove callback.
> 
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

> @@ -2206,7 +2209,9 @@ static int da7213_i2c_probe(struct i2c_client *i2c)
>  	if (ret < 0)
>  		return ret;
>  
> -	ret = devm_add_action_or_reset(&i2c->dev, da7213_power_off, da7213);
> +	pm_runtime_set_active(&i2c->dev);

It looks like this has issues with leaving regulators enabled like the
wm8962 did.

-- 
Mark Brown <broonie@kernel.org>
