Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798839745;
	b=CMpblZ1f2kTYnKNxVQB6rbpyTxAzhc5fYzeUya5pN1mmAlHfudYDfGdP4Ul94RVRcTCC
	 GsqyMvrY1VBN1Oj+6aRCmY1KhdebyTyP+4gjMbkkK74fk/r1s/AlovnSIJ5FvbKL3zVWR
	 bIOkLTFjNMR/dViM/ckiG9Svmcj5Y4CLtTk/rosESEyS7Br9aCwhxiQDYRT+xrm5l4fk+
	 SRRS5hgo5ChQpBrjNxrrbv1wgIgKXqDDU5BFzfZWL3tpOmtIEnrw/diczyucTrwfvjPPR
	 a2w4UMe9MxUy5kOtpTdwlX4nQE5hr/gj5okXwvBNuLN+AlYAhmWDf+ZV1PH/S1vemVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798839745;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=Gp62FYw3Bmn3wD4HVvJMHoYpvW3vVAEWva8PGTgSnHM=;
	b=iAWNomGj0gjynPUaGQ/SL0EHLI0E+iJrkbC/kArfdU8LreisqjJ0jAOgPSBRNvvex+DI
	 uti0XX4IiyaYXguI1vwTS5BYnDwafA82bE2BEKEfnC2iR65FrTXFjbdnhkYSxU5jWvawQ
	 F7iXy2WZCOXAQKv3tPSdtlmISlZSUj/1gH+91mRYtgVkKXTa5z6iPJvWP79KDsMbchn+b
	 gMVclE3tvpiMOKsIOZyDdM5OWXYcz1fG2ibGY3akjzjmkysKfZ7cyO000xreH79fcrTDB
	 nCFrRvujl4zQl/6YIXukJPsDyrZDypuXSaLFaevPvWJ91EM0aOHIQzOJs9yAuE5ozkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=pP0f2H0k;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE77606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 21:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=pP0f2H0k
Received: from [192.168.2.221] (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 322EB4C442F80E;
	Fri, 01 Jan 2027 22:42:11 +0100 (CET)
Message-ID: <6a5cb538-986a-4b51-9250-e8a5ceaa5247@molgen.mpg.de>
Date: Fri, 1 Jan 2027 22:42:09 +0100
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
Subject: Re: [PATCH] ASoC: hdmi-codec: Don't parse an empty ELD on plug-in
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Takashi Iwai <tiwai@suse.de>, linux-sound@vger.kernel.org
References: <20270101213328.156823-1-pmenzel@molgen.mpg.de>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20270101213328.156823-1-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798839731; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=Gp62FYw3Bmn3wD4HVvJMHoYpvW3vVAEWva8PGTgSnHM=; 
	b=pP0f2H0kjWqtagHCD5ExLDsH4AdaQ/ZtgBhtwbZYPn8TS0snuBheKE0kuLlOSBEEa3dsj6j/XSnL
	FdFLurujRjCTtPp87JFN4/Z2l8iXvXqDB7qLEIQE5dH7DfMCgWmRi7BvXXST7H0ty839X1i5lUlwwq
	AvEtOeKRZfLYLAu+F63D/lqcCWpyYi1XxN0MqEx9wWCDI4C8vmTPpxa88kBiGRuTMJhW/nHeAQjiTT
	xmMudnm9eJnzCUeVtJPrGeeBqv6Tvc4WwoLqIVfTMHvZWyYORyOHdiNHkH3oSuzx1QKgTAA4xpLrFB
	x8AIY0EcwcBGdpx+ksTDSDS4/Si6FfNw==

Dear Linux folks,


I forgot the Signed-off-by line, and sent v2 [1], whose reply also has 
the test instructions.


Kind regards,

Paul


[1]: 
https://lore.kernel.org/all/20270101213459.156928-1-pmenzel@molgen.mpg.de/
