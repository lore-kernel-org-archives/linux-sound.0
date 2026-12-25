Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.82.102.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175202;
	b=oPmpJn9QiG8EMg/vRWxf8iMuJjXgW8y3+/8e1FcImnVKbj9Ks4hFfYKMBA5TBuhCzp7+
	 we81+DtyyqkWcezrkto18P6MjerjyKaRMsvcea22JaopcqYH7GJskjpSnAHT61DUN89NR
	 /Qc5xWJhq2t1xwqXcRqJB6g7nwlZvx7r2mGU1xHl+shdVJThccRzPAkd4Bi1l0J3qHdYD
	 0apUepRTXcwyKxM8aVKsK0pHK9MRlb+VGQlq/nPttKc4ItZ9aPxgPfDVaPAOw/TmgtDTS
	 iBjqa5O1vD+xl/8A8FCT81XcooC/foLcl+XH4CfVTP33furWVJRFtcSqTKaJB/rBfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175202;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G4jiOaF3FlO2rhhMHlDHP+ZvlLcoOTk9E8RS0VnFuGw=;
	b=Jp+Q24qe5UPsNOuMlzGHeZNkcI6dZ2wxrVFAE63rSIzFC8ZP7EXF4yVjYOqjnYUN+0Tc
	 hJccvLoFDCHKD0zN4G/KAg8WesbAm9NTlrh7/YLMliqRehivKkz6QPdaQIBB378xHTcw1
	 tWaKYooWdlCS7pjkkfPIy44kXboKoEGPq0hKfyvUOg00il/flxzYeZvIOBpNlPuk7wg/z
	 bY343gFof+nhbqI+pfLKZc3wMDAe4zEUfHlcGmyYsUuO5AGfICkb3M91feV4hKblymgQd
	 VCbbXX2OMALr77n9iedG8G2sHBKbWGPB4UGt0/y8owj48gn4dlPaxtlIYIFdk9y9HIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=parsaj.dev;
	spf=pass smtp.mailfrom=parsaj.dev;
	dkim=pass header.d=parsaj.dev header.i=@parsaj.dev header.a=rsa-sha256 header.s=default header.b="EKRMP/tp";
	arc=none smtp.remote-ip=35.82.102.206
Received: from hognose1.porkbun.com (hognose1.porkbun.com [35.82.102.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AE1606A31A;
	Fri, 25 Dec 2026 05:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23AE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=parsaj.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parsaj.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=parsaj.dev header.i=@parsaj.dev header.a=rsa-sha256 header.s=default header.b=EKRMP/tp
Received: from parsaj.dev (unknown [185.184.222.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	(Authenticated sender: hi@parsaj.dev)
	by hognose1.porkbun.com (Postfix) with ESMTPSA id 49B80463BC0;
	Fri, 25 Dec 2026 05:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parsaj.dev;
	s=default; t=1798175201;
	bh=G4jiOaF3FlO2rhhMHlDHP+ZvlLcoOTk9E8RS0VnFuGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EKRMP/tpECCZeZYDIQ0DgISjmQDl9eUvMHeIhHuz2SdUmutdqO1GIcF0p+c2eTVSK
	 KmFQuE226xjlk+O3ej1xuFZbr0iVyOAPlvUMX3BTCDmfuVJtSBn6zn+9Icd8OhGi82
	 /S5Srk709AzGCjmKWG4xjA0BlWFfnBu5XIP5CZd0=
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
Date: Thu, 24 Dec 2026 23:06:31 -0600
Message-ID: <20261225050631.2468183-1-hi@parsaj.dev>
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
