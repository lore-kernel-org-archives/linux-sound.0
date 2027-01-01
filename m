Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.198.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836371;
	b=ETYVZqdzgyFZkmEh2eWVrMcrMj/JJjxKAylzBUpkBz2c1I1ljJdgkImtkj5w2sgpzOEJ
	 BDUHjPK9ESGAWjaKJxTsDNC4KcjlzyAdGFTTqe4p5r5KN03G9OkurCipsKs4OKbG4zI7q
	 mv182G7paVbzfrN1X8aWomqraCiCgBF4OEEHlqzUMaDgAY1CS37HMjDEZRbZwy+VmSCsd
	 HTBHuGQ2LDG3TJB9HvvRJUUT+gn8onAgt3Y8shou0wCe8GZWRnBITZ7+/Kl8R9VpoQid5
	 CQ2PZmeAfp3X1IWMx1VD7tlyy8GvsBLuKA5j3zYNKrUPaflyl2srZV2OyYqPy3bUrdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836371;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2JoFe8+4rqncz0g8s/1KhTab8jZ/ZLIpl1SmPlBtc94=;
	b=PakMGA1wicUnwO4/ZvpQuMeELloPymWDWij4FDl9J+8ewvSt9vyR+OM/HogoBqT4TRC+
	 DDwJsSo02EJH45D7lsl0b8i/eYNR1fLTJtRA0Zj8UXtUI/XhDZF7x3N6dVnuMkeUD2Gif
	 IqPg3TsxNYVhccujn0gs1XhQhRzYn30z5R1kIFOSjbJn0Y/+eFObfY6/mOrCArjAK8YnJ
	 +jehCqupP2Twhrb+8VMz2mX3m0Q2nknjX/GRNpkaR4i5b1jPjcGvXhBVjZovkbtgojzY0
	 D4Rg+8MYuKB4iNgFEDAGtv+Sj3b5mylYqw4Lu8fviM/OhwvVWAdHn3Z6p2PsCy19Xlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=minlexx.ru;
	spf=none smtp.mailfrom=minlexx.ru;
	dkim=pass header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=FifBpw1k;
	arc=none smtp.remote-ip=31.31.198.150
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819F4606A31F;
	Fri,  1 Jan 2027 20:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=minlexx.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=FifBpw1k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru;
	s=dkim; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:
	Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2JoFe8+4rqncz0g8s/1KhTab8jZ/ZLIpl1SmPlBtc94=; b=FifBpw1k4GtGYuMK3TkpWUzXew
	Zq5F/ddxV4wQ7Pw6lfvrQxi77nntbfaeB+lN/1FxelCgHlN2bOBbeAdsaqc6zgavOYUNreUsz4Z2N
	PrZLQoWeX7dAK9waYcKUKbHLjDWxSpW3MFeX4XsXA9+uReyFO6EKz8g9Ka4QjkhiC6P0=;
Received: 
	by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(envelope-from <alexeymin@minlexx.ru>)
	id 1xjjVm-00000008d09-0JSG;
	Fri, 01 Jan 2027 23:46:06 +0300
Message-ID: <b8c7154e-c9a4-4650-9b6a-7359e49fccda@minlexx.ru>
Date: Fri, 1 Jan 2027 23:46:05 +0300
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] ASoC: max98927: add the DRE switch on the MAX98927
 only
To: Miguel Sobral Teixeira <mest2011mest@gmail.com>,
 Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>
Cc: Ryan Lee <ryans.lee@maximintegrated.com>,
 Franco Ortiz <franqitto@gmail.com>, linux-sound@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20270101134048.59477-1-mest2011mest@gmail.com>
 <20270101134048.59477-5-mest2011mest@gmail.com>
Content-Language: en-US
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
In-Reply-To: <20270101134048.59477-5-mest2011mest@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 1/1/27 16:40, Miguel Sobral Teixeira wrote:
> The MAX98937 has no DRE control register. Its translated regmap reads
> 0 from MAX98927_R0039_DRE_CTRL and drops writes to it, so on a MAX98937
> the "DRE Switch" control was listed but did nothing.
> 
> Move the switch out of the common controls and add it from the
> component probe only on a MAX98927, as max98090 does for the controls
> that only the MAX98091 has.
> 
> On a MAX98927 the switch is now added after the other controls. ALSA
> restores saved controls by name, so the new order does not affect
> saved mixer state.
> 
> Signed-off-by: Miguel Sobral Teixeira <mest2011mest@gmail.com>
> ---
>   sound/soc/codecs/max98927.c | 17 +++++++++++++++--
>   1 file changed, 15 insertions(+), 2 deletions(-)
> 

Thanks!
This worked fine on my Redmi Note 7 with MAX98937.

Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru>

--
Regards,
Alexey Minnekhanov
