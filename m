Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.82.102.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175087;
	b=wfUqgYkxWFOGf62Fk89KpkkUwtKCgukc5/6Io/JbSou7u0dcRhT07JHPwVx7KCogoeBm
	 hfsHQ91Q0Lc5EoAFZiaO9wnaTUXyDKvm3i7WOdrPIIxLsiSgwi7wopUGczFlfSP76UHNT
	 d9B8HwHRsA/NjReK1GlNaHRpprpUb3SYpCPvlsndpGjGSpygQ3omEt1VnhbJeuLmbXjrI
	 gc6OPCHpeSIvyaLBAvTEuqnrKfhFpQhqj4tutw0uTGrhl5jBl/WM1Ro8mNR+u/JRmcCHx
	 BcSxMzgeQGi9J/FjhyWDyoij/Eq0kMWny0CTmjs8kLoa6pFESOSHqWyy4QM5R/4XWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175087;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G4jiOaF3FlO2rhhMHlDHP+ZvlLcoOTk9E8RS0VnFuGw=;
	b=MlzIrbDHGQuno6rbN+Fv/FkvViCdzdDyk5uBNwBiGfMGw4jRt5t4KreK53oLoLuvTxlE
	 gt62E3tXga5WWn6AYDoqjY4fP0yqkpmm3OBsOSQdWFCUlNsuDbG5Jhf/1k0zTT3wPOyTo
	 TH6ZQgiVrJkl6qhJQLpDmtmaCIUMBD+WF2O17vOlkEXhge6CHkNo1qPHc9q71UumNLklr
	 IpcLo2m6x+YSLMo/Sa033jgCkyBE7OaZwkK5Snrrgf+B8uf7JzUdg56QG4h8jaCiSaV3W
	 xhSxNxbQYyvbMCN7Qzcepjfj30TMVE/a4SlCTarmBnA6CHPYCMqvrn3TDkza0JOcX7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=parsaj.dev;
	spf=pass smtp.mailfrom=parsaj.dev;
	dkim=pass header.d=parsaj.dev header.i=@parsaj.dev header.a=rsa-sha256 header.s=default header.b="tiQC/xbP";
	arc=none smtp.remote-ip=35.82.102.206
Received: from hognose1.porkbun.com (hognose1.porkbun.com [35.82.102.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18716606A31A;
	Fri, 25 Dec 2026 05:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18716606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=parsaj.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parsaj.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=parsaj.dev header.i=@parsaj.dev header.a=rsa-sha256 header.s=default header.b=tiQC/xbP
Received: from parsaj.dev (unknown [169.150.196.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	(Authenticated sender: hi@parsaj.dev)
	by hognose1.porkbun.com (Postfix) with ESMTPSA id 127D7463BC0;
	Fri, 25 Dec 2026 05:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parsaj.dev;
	s=default; t=1798175080;
	bh=G4jiOaF3FlO2rhhMHlDHP+ZvlLcoOTk9E8RS0VnFuGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tiQC/xbPrye1SOiMJjsGdNTduu136MoRkSE+IKBCmfzpSF2KjjAglQ/RBWsEuqj4s
	 4ZdlU2fw5I/78WGgJOWh4zcNXC7d1fWLyBrRIhmgwdkoDh3h0QJ5h+TuWIpl45zH3j
	 JQhA2UBdIDUm7HRk3Cno57xJItWco66kJ6MyvYNc=
From: Parsa Jafari <hi@parsaj.dev>
To: Yun Wang <arsenova@a7snv.com>
Cc: srini@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	neil.armstrong@linaro.org,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd939x: Use gpiod_set_value_cansleep() for the reset GPIO
Date: Thu, 24 Dec 2026 23:04:30 -0600
Message-ID: <20261225050430.2438978-1-hi@parsaj.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224185637.4131275-1-arsenova@a7snv.com>
References: <20261224185637.4131275-1-arsenova@a7snv.com>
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

On Thu, 24 Dec 2026 18:56:43 +0000, Yun Wang wrote:
> wcd939x_reset() runs in probe and calls usleep_range() after each write,
> so it can sleep anyway.  Use gpiod_set_value_cansleep() here as well.

Same change as the wcd937x one, and wcd939x_reset() is likewise only
called from wcd939x_probe().

Reviewed-by: Parsa Jafari <hi@parsaj.dev>
